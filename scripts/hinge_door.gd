class_name HingeDoor
extends Node3D

## Распашная дверь: узел ставится на линию петель, визуал и коллизия
## лежат в дочернем "leaf" и поворачиваются вокруг выбранной оси.
## axis: 0 = X, 1 = Y, 2 = Z (в локальном пространстве узла).

signal state_changed(is_open: bool)

var leaf: Node3D
var axis: int = 1
var open_angle_deg := -100.0
var anim_time := 0.85
var is_open := false
var is_locked := false
var locked_hint := "Заперто"
var open_prompt := "Открыть дверь"
var close_prompt := "Закрыть дверь"
var use_box_size := Vector3(1.4, 2.2, 1.4)
var use_box_center := Vector3.ZERO
var interactable: Interactable
var sound_volume_db := -8.0
var open_sound := "door_creak"
var close_sound := "door_slam"
var sound_pitch := 1.0

var _items: Array = []
var _busy := false
var _tween: Tween


func _init() -> void:
	leaf = Node3D.new()
	leaf.name = "leaf"
	add_child(leaf)


func add_visual(mesh: Mesh, xf: Transform3D, mat: Material) -> void:
	_items.append({"mesh": mesh, "xf": xf, "mat": mat})


func add_visual_box(size: Vector3, center: Vector3, mat: Material) -> void:
	var box := BoxMesh.new()
	box.size = size
	_items.append({"mesh": box, "xf": Transform3D(Basis(), center), "mat": mat})


func add_collision(center: Vector3, size: Vector3) -> void:
	var body := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(size)
	cs.position = center
	body.add_child(cs)
	leaf.add_child(body)


func finalize() -> void:
	if not _items.is_empty():
		GUtil.merge_items(leaf, _items)
	interactable = Interactable.create_box(use_box_center, use_box_size, open_prompt)
	interactable.prompt_provider = get_prompt
	interactable.used.connect(_on_used)
	add_child(interactable)


func get_prompt() -> String:
	if is_locked:
		return locked_hint
	return close_prompt if is_open else open_prompt


func toggle() -> void:
	set_open(not is_open)


func set_open(value: bool, instant: bool = false) -> void:
	if is_locked and value:
		return
	if _busy and not instant:
		return
	is_open = value
	var target: float = deg_to_rad(open_angle_deg) if value else 0.0
	if _tween != null and _tween.is_valid():
		_tween.kill()
	if instant:
		_apply_angle(target)
		state_changed.emit(is_open)
		return
	_busy = true
	var snd := open_sound if value else close_sound
	Sfx.play_3d(self, snd, global_position, sound_volume_db,
			sound_pitch * randf_range(0.94, 1.07), 22.0)
	var from: float = _current_angle()
	_tween = create_tween()
	_tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_tween.tween_method(_apply_angle, from, target, anim_time)
	_tween.tween_callback(_on_anim_finished)


func _on_anim_finished() -> void:
	_busy = false
	state_changed.emit(is_open)


func _current_angle() -> float:
	match axis:
		0:
			return leaf.rotation.x
		1:
			return leaf.rotation.y
		_:
			return leaf.rotation.z


func _apply_angle(a: float) -> void:
	var r := leaf.rotation
	match axis:
		0:
			r.x = a
		1:
			r.y = a
		_:
			r.z = a
	leaf.rotation = r


func _on_used(_player: Node) -> void:
	if is_locked:
		return
	toggle()
