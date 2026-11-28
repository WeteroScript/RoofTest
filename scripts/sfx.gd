class_name Sfx
extends RefCounted

## Единая точка проигрывания звуков. Все сэмплы сгенерированы скриптом
## tools/gen_audio.py (моно 22050 Гц), поэтому лежат в репозитории как WAV.
## Одноразовые звуки живут в собственном AudioStreamPlayer3D и сами удаляются.

const DIR := "res://assets/audio/"

static var _cache: Dictionary = {}
static var _muted := false


static func set_muted(value: bool) -> void:
	_muted = value


static func stream(name: String) -> AudioStream:
	if _cache.has(name):
		return _cache[name]
	var path := DIR + name + ".wav"
	var res: AudioStream = null
	if ResourceLoader.exists(path):
		res = load(path) as AudioStream
	_cache[name] = res
	return res


## Зацикленная версия сэмпла (для гула лифта и эмбиента двора).
static func loop_stream(name: String) -> AudioStream:
	var base := stream(name)
	if base == null or not (base is AudioStreamWAV):
		return base
	var wav := (base as AudioStreamWAV).duplicate() as AudioStreamWAV
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_begin = 0
	var frames: int = wav.data.size() / 2
	if wav.format == AudioStreamWAV.FORMAT_8_BITS:
		frames = wav.data.size()
	elif wav.format == AudioStreamWAV.FORMAT_16_BITS and wav.stereo:
		frames = wav.data.size() / 4
	wav.loop_end = int(frames)
	return wav


## Одноразовый трёхмерный звук в точке.
static func play_3d(parent: Node, name: String, pos: Vector3, volume_db := 0.0,
		pitch := 1.0, max_distance := 26.0, unit_size := 7.0) -> void:
	if _muted or parent == null or not parent.is_inside_tree():
		return
	var st := stream(name)
	if st == null:
		return
	var p := AudioStreamPlayer3D.new()
	p.stream = st
	p.volume_db = volume_db
	p.pitch_scale = pitch
	p.max_distance = max_distance
	p.unit_size = unit_size
	p.attenuation_filter_cutoff_hz = 8000.0
	parent.add_child(p)
	p.global_position = pos
	p.finished.connect(p.queue_free)
	p.play()


## Одноразовый звук без привязки к точке (интерфейс, кабина лифта).
static func play_2d(parent: Node, name: String, volume_db := 0.0, pitch := 1.0) -> void:
	if _muted or parent == null or not parent.is_inside_tree():
		return
	var st := stream(name)
	if st == null:
		return
	var p := AudioStreamPlayer.new()
	p.stream = st
	p.volume_db = volume_db
	p.pitch_scale = pitch
	parent.add_child(p)
	p.finished.connect(p.queue_free)
	p.play()


## Зацикленный источник (гул лифта, эмбиент). Возвращает готовый узел.
static func make_loop(parent: Node, name: String, volume_db := -12.0) -> AudioStreamPlayer3D:
	var p := AudioStreamPlayer3D.new()
	p.stream = loop_stream(name)
	p.volume_db = volume_db
	p.unit_size = 8.0
	p.max_distance = 40.0
	parent.add_child(p)
	return p
