#!/usr/bin/env python3
"""Уменьшить размер текстур внутри GLB-моделей.

Зачем: на телефоне модели разворачиваются в RGBA-текстуры и съедают
сотни мегабайт. `soviet_entrance.glb` — 44 текстуры 1024x1024, это 182 МБ
видеопамяти на один подъезд; `city_map.glb` — 129 текстур, ещё 32 МБ.
Android убивает приложение на таких объёмах.

Скрипт пережимает каждую встроенную картинку до заданного максимума
(по умолчанию 512 px) и пересобирает GLB. Геометрия не меняется:
буферы мешей переносятся байт-в-байт, сдвигаются только смещения.

Использование:
    python3 tools/slim_models.py 512                  # все модели
    python3 tools/slim_models.py 256 city_map.glb     # только одна
"""
import json
import os
import struct
import subprocess
import sys
import tempfile

MODELS_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "assets", "models")
JSON_CHUNK = 0x4E4F534A
BIN_CHUNK = 0x004E4942


def read_glb(path):
    data = open(path, "rb").read()
    magic, version, length = struct.unpack("<III", data[:12])
    if magic != 0x46546C67:
        raise SystemExit(f"{path}: не GLB")
    offset = 12
    js, binc = None, b""
    while offset + 8 <= len(data):
        clen, ctype = struct.unpack("<II", data[offset:offset + 8])
        chunk = data[offset + 8:offset + 8 + clen]
        if ctype == JSON_CHUNK:
            js = json.loads(chunk.decode("utf-8"))
        elif ctype == BIN_CHUNK:
            binc = chunk
        offset += 8 + clen + ((4 - clen % 4) % 4 if clen % 4 else 0)
    if js is None:
        raise SystemExit(f"{path}: нет JSON-чанка")
    return js, binc


def image_kind(blob):
    if blob[:8] == b"\x89PNG\r\n\x1a\n":
        return "png"
    if blob[:2] == b"\xff\xd8":
        return "jpeg"
    return "unknown"


def image_size(path):
    res = subprocess.run(["identify", "-format", "%w %h", path], capture_output=True, text=True)
    if res.returncode != 0:
        return (0, 0)
    parts = res.stdout.split()
    if len(parts) != 2:
        return (0, 0)
    return (int(parts[0]), int(parts[1]))


def resample(blob, max_side, kind):
    """Пережать картинку через ImageMagick.

    Дополнительно подрезаем размеры до кратности четырём: ETC2/ASTC
    (VRAM-сжатие на телефоне) требует сторон, кратных 4.
    """
    suffix = ".png" if kind == "png" else ".jpg"
    with tempfile.TemporaryDirectory() as tmp:
        src = os.path.join(tmp, "in" + suffix)
        dst = os.path.join(tmp, "out" + suffix)
        open(src, "wb").write(blob)
        cmd = ["convert", src, "-resize", f"{max_side}x{max_side}>"]
        if kind == "jpeg":
            cmd += ["-quality", "88"]
        cmd.append(dst)
        res = subprocess.run(cmd, capture_output=True)
        if res.returncode != 0 or not os.path.exists(dst):
            return None
        w, h = image_size(dst)
        cw, ch = max(4, w - w % 4), max(4, h - h % 4)
        if cw != w or ch != h:
            crop = os.path.join(tmp, "crop" + suffix)
            subprocess.run(["convert", dst, "-gravity", "center",
                            "-crop", f"{cw}x{ch}+0+0", "+repage", crop],
                           capture_output=True)
            if os.path.exists(crop):
                dst = crop
        out = open(dst, "rb").read()
    return out if out else None


def rebuild(path, js, binc, out_path, max_side):
    views = js.get("bufferViews", [])
    image_views = {}
    for idx, im in enumerate(js.get("images", [])):
        if "bufferView" in im:
            image_views[im["bufferView"]] = idx

    new_bin = bytearray()
    new_offsets = []
    replaced = 0
    before = 0
    after = 0
    for vi, view in enumerate(views):
        off = view.get("byteOffset", 0)
        length = view.get("byteLength", 0)
        blob = binc[off:off + length]
        if vi in image_views:
            before += length
            kind = image_kind(blob)
            new_blob = resample(blob, max_side, kind) if kind != "unknown" else None
            if new_blob is not None and len(new_blob) < length:
                blob = new_blob
                replaced += 1
            after += len(blob)
        while len(new_bin) % 4:
            new_bin.append(0)
        new_offsets.append((len(new_bin), len(blob)))
        new_bin.extend(blob)

    for vi, (off, length) in enumerate(new_offsets):
        views[vi]["byteOffset"] = off
        views[vi]["byteLength"] = length
    js["buffers"][0]["byteLength"] = len(new_bin)
    while len(new_bin) % 4:
        new_bin.append(0)

    js_bytes = json.dumps(js, separators=(",", ":")).encode("utf-8")
    while len(js_bytes) % 4:
        js_bytes += b" "
    total = 12 + 8 + len(js_bytes) + 8 + len(new_bin)
    with open(out_path, "wb") as f:
        f.write(struct.pack("<III", 0x46546C67, 2, total))
        f.write(struct.pack("<II", len(js_bytes), JSON_CHUNK))
        f.write(js_bytes)
        f.write(struct.pack("<II", len(new_bin), BIN_CHUNK))
        f.write(bytes(new_bin))
    return replaced, len(image_views), before / 1048576.0, after / 1048576.0


def verify(path_a, path_b):
    """Геометрия должна остаться байт-в-байт идентичной."""
    js_a, bin_a = read_glb(path_a)
    js_b, bin_b = read_glb(path_b)
    for key in ("meshes", "accessors", "nodes", "materials", "scenes"):
        if json.dumps(js_a.get(key), sort_keys=True) != json.dumps(js_b.get(key), sort_keys=True):
            raise SystemExit(f"{path_b}: изменился раздел {key}")
    imgs = {im["bufferView"] for im in js_a.get("images", []) if "bufferView" in im}
    for vi, view in enumerate(js_a["bufferViews"]):
        if vi in imgs:
            continue
        a = bin_a[view.get("byteOffset", 0):view.get("byteOffset", 0) + view["byteLength"]]
        vb = js_b["bufferViews"][vi]
        b = bin_b[vb.get("byteOffset", 0):vb.get("byteOffset", 0) + vb["byteLength"]]
        if a != b:
            raise SystemExit(f"{path_b}: данные bufferView {vi} разошлись")
    return True


def main():
    args = sys.argv[1:]
    if not args:
        raise SystemExit(__doc__)
    max_side = int(args[0])
    names = args[1:] or sorted(f for f in os.listdir(MODELS_DIR) if f.endswith(".glb"))
    for name in names:
        src = os.path.join(MODELS_DIR, name)
        tmp = src + ".tmp"
        js, binc = read_glb(src)
        replaced, total, before, after = rebuild(src, js, binc, tmp, max_side)
        verify(src, tmp)
        os.replace(tmp, src)
        size = os.path.getsize(src) / 1048576.0
        print(f"{name:26s} текстур {replaced}/{total} пережато до {max_side}px  "
              f"встроенно {before:6.1f} -> {after:5.1f} МБ, файл {size:5.1f} МБ")


if __name__ == "__main__":
    main()
