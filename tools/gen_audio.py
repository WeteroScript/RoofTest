#!/usr/bin/env python3
"""Процедурная генерация звуков для Rooftest (моно 22050 Гц, 16 бит WAV).

Никаких внешних сэмплов: всё синтезируется формулами, поэтому звуки
воспроизводимы и лежат в репозитории вместе с генератором.
"""
import math
import os
import random
import struct
import wave

SR = 22050
OUT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "assets", "audio")


def write(name, samples, peak=0.85):
    if not samples:
        return
    m = max(abs(s) for s in samples) or 1.0
    k = peak / m
    data = b"".join(struct.pack("<h", int(max(-1.0, min(1.0, s * k)) * 32767)) for s in samples)
    path = os.path.join(OUT, name + ".wav")
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(data)
    print("%-16s %6.1f КБ  %.2f с" % (name, len(data) / 1024.0, len(samples) / SR))


def loopify(s, fade):
    """Склеить конец с началом, чтобы петля была без щелчка."""
    n = len(s)
    m = n - fade
    out = s[:m]
    for i in range(fade):
        w = i / float(fade)
        out[i] = s[i] * w + s[m + i] * (1.0 - w)
    return out


def step(seed):
    rnd = random.Random(seed)
    n = int(0.15 * SR)
    out = []
    lp = 0.0
    for i in range(n):
        t = i / SR
        env = math.exp(-t * 42.0)
        nz = rnd.uniform(-1.0, 1.0)
        lp += (nz - lp) * 0.22
        grain = rnd.uniform(-0.4, 0.4) * math.exp(-t * 90.0)
        thump = math.sin(2 * math.pi * (78.0 - 20.0 * t) * t) * math.exp(-t * 26.0) * 0.55
        out.append((lp * 1.1 + grain + thump) * env)
    return out


def creak():
    rnd = random.Random(11)
    n = int(0.95 * SR)
    out = [0.0] * n
    pos = 0.0
    while True:
        f = 17.0 + 70.0 * pos
        period = 1.0 / f
        start = int(pos * n * 0.9)
        if start >= n - 40:
            break
        length = int(min(0.05, period) * SR) + 10
        amp = math.exp(-pos * 1.4)
        for k in range(length):
            if start + k >= n:
                break
            e = math.exp(-k / (length * 0.32))
            out[start + k] += rnd.uniform(-1.0, 1.0) * e * amp
        pos += period / 1.1
    for i in range(n):
        t = i / SR
        out[i] += 0.07 * math.sin(2 * math.pi * (210.0 + 40.0 * math.sin(t * 6.0)) * t) * math.exp(-t * 0.7)
    return out


def slam():
    rnd = random.Random(3)
    n = int(0.4 * SR)
    out = []
    for i in range(n):
        t = i / SR
        nz = rnd.uniform(-1.0, 1.0) * math.exp(-t * 70.0)
        thump = math.sin(2 * math.pi * 62.0 * t) * math.exp(-t * 14.0) * 0.8
        rattle = math.sin(2 * math.pi * 1180.0 * t) * math.exp(-t * 34.0) * 0.12
        out.append(nz * 0.7 + thump + rattle)
    return out


def ding():
    n = int(1.1 * SR)
    out = []
    for i in range(n):
        t = i / SR
        s = 0.0
        if t < 0.42:
            s += 0.55 * math.sin(2 * math.pi * 1046.5 * t) * math.exp(-t * 3.4)
        if t >= 0.34:
            tt = t - 0.34
            s += 0.45 * math.sin(2 * math.pi * 784.0 * tt) * math.exp(-tt * 3.0)
        out.append(s)
    return out


def motor():
    rnd = random.Random(5)
    n = int(2.4 * SR)
    out = []
    lp = 0.0
    for i in range(n):
        t = i / SR
        nz = rnd.uniform(-1.0, 1.0)
        lp += (nz - lp) * 0.06
        hum = (math.sin(2 * math.pi * 55.0 * t) * 0.5
               + math.sin(2 * math.pi * 110.0 * t) * 0.25
               + math.sin(2 * math.pi * 165.0 * t) * 0.1)
        wobble = 1.0 + 0.08 * math.sin(2 * math.pi * 3.0 * t)
        out.append((hum * 0.6 + lp * 0.5) * wobble)
    return loopify(out, int(0.4 * SR))


def slide():
    rnd = random.Random(9)
    n = int(0.8 * SR)
    out = []
    lp = 0.0
    for i in range(n):
        t = i / SR
        env = math.sin(math.pi * min(1.0, t / 0.8)) ** 1.5
        nz = rnd.uniform(-1.0, 1.0)
        lp += (nz - lp) * (0.05 + 0.3 * (t / 0.8))
        out.append((lp * 1.4 + nz * 0.15) * env)
    return out


def clang():
    rnd = random.Random(21)
    n = int(1.3 * SR)
    partials = [(418.0, 5.0, 0.5), (1147.0, 8.0, 0.32), (1793.0, 11.0, 0.22),
                (2611.0, 15.0, 0.14), (3407.0, 20.0, 0.08)]
    out = []
    for i in range(n):
        t = i / SR
        s = 0.0
        for f, d, a in partials:
            s += a * math.sin(2 * math.pi * f * t) * math.exp(-t * d)
        s += rnd.uniform(-1.0, 1.0) * math.exp(-t * 120.0) * 0.6
        out.append(s)
    return out


def click():
    n = int(0.06 * SR)
    out = []
    for i in range(n):
        t = i / SR
        out.append((math.sin(2 * math.pi * 1400.0 * t) * 0.6
                    + math.sin(2 * math.pi * 2200.0 * t) * 0.3) * math.exp(-t * 90.0))
    return out


def ambience():
    rnd = random.Random(33)
    n = int(8.6 * SR)
    out = []
    wind = 0.0
    rumble = 0.0
    for i in range(n):
        t = i / SR
        nz = rnd.uniform(-1.0, 1.0)
        wind += (nz - wind) * 0.02
        rumble += (wind - rumble) * 0.002
        gust = 0.6 + 0.4 * math.sin(2 * math.pi * 0.13 * t) * math.sin(2 * math.pi * 0.047 * t)
        city = 0.12 * math.sin(2 * math.pi * 48.0 * t) * (0.5 + 0.5 * math.sin(2 * math.pi * 0.21 * t))
        out.append(wind * 1.6 * gust + rumble * 5.0 + city * 0.15)
    return loopify(out, int(0.6 * SR))


def main():
    os.makedirs(OUT, exist_ok=True)
    for k in (1, 2, 3):
        write("step_%d" % k, step(k * 17))
    write("door_creak", creak(), peak=0.7)
    write("door_slam", slam(), peak=0.75)
    write("lift_ding", ding(), peak=0.6)
    write("lift_motor", motor(), peak=0.5)
    write("lift_slide", slide(), peak=0.6)
    write("hatch_clang", clang(), peak=0.7)
    write("click", click(), peak=0.5)
    write("ambience_city", ambience(), peak=0.45)


if __name__ == "__main__":
    main()
