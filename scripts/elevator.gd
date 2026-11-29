class_name Elevator
extends Node3D

## Пассажирский лифт в габаритах советского подъезда.
## Живёт в «пространстве модуля» (Z вверх), кабина ездит по Z.
## Этаж 1 = уровень пола первого этажа (z = 0 модуля).

signal arrived(floor_index: int)
signal doors_changed(open: bool)
signal state_changed()

const FLOOR_H := 2.8
const CABIN_OFFSET := -0.48   # в модуле пол кабины поднят на 0.48 — выравниваем с площадкой
const DOOR_SLIDE := 0.68
const SPEED := 1.55

var floors := 9
var cabin: Node3D
var current_floor := 1
var target_floor := 1
var doors_open := false
var moving := false
var player: Node3D = null
var hud: Node = null

var _doors: Dictionary = {}
var _motor: AudioStreamPlayer3D = null
var _up_dir := Vector3.UP
var _last_cabin_z := 0.0


func setup(up_dir: Vector3) -> void:
	_up_dir = up_dir.normalized()
	_last_cabin_z = 0.0


func level_z(floor_index: int) -> float:
	return FLOOR_H * float(floor_index - 1)


func add_landing_doors(floor_index: int, left: Node3D, right: Node3D, blocker: CollisionShape3D) -> void:
	_doors[floor_index] = {"left": left, "right": right, "blocker": blocker}


func _physics_process(delta: float) -> void:
	if cabin == null:
		return
	_update_motor()
	if moving:
		var target_z: float = level_z(target_floor) + CABIN_OFFSET
		var diff: float = target_z - cabin.position.z
		var step: float = SPEED * delta
		if absf(diff) <= step:
			cabin.position.z = target_z
			moving = false
			_apply_carry(0.0)
			current_floor = target_floor
			arrived.emit(current_floor)
			Sfx.play_3d(self, "lift_ding", cabin.global_position if cabin != null else global_position,
					-8.0, 1.0, 30.0, 10.0)
			_open_doors(current_floor)
			state_changed.emit()
		else:
			var d: float = step * signf(diff)
			cabin.position.z += d
			_apply_carry(d)
	else:
		_last_cabin_z = cabin.position.z


## Гул привода, пока кабина едет.
func _update_motor() -> void:
	if cabin == null:
		return
	if _motor == null:
		_motor = Sfx.make_loop(cabin, "lift_motor", -17.0)
		_motor.position = Vector3(0, 0, 1.0)
	if _motor.stream == null:
		return
	if moving and not _motor.playing:
		_motor.play()
	elif not moving and _motor.playing:
		_motor.stop()


func _apply_carry(d: float) -> void:
	if player == null or not is_instance_valid(player):
		_last_cabin_z = cabin.position.z
		return
	if d != 0.0 and is_in_cabin(player):
		player.global_position += _up_dir * d
	_last_cabin_z = cabin.position.z


func is_in_cabin(node: Node3D) -> bool:
	if node == null or cabin == null:
		return false
	var local: Vector3 = cabin.global_transform.affine_inverse() * node.global_position
	return absf(local.x + 1.6) < 1.0 and absf(local.y + 0.85) < 1.1 and local.z > -0.1 and local.z < 2.3


## Нажатие кнопки вызова на этаже.
func call_from(floor_index: int) -> void:
	floor_index = clampi(floor_index, 1, floors)
	if moving:
		target_floor = floor_index
		return
	if floor_index == current_floor:
		_open_doors(current_floor)
		return
	_close_doors(current_floor, true)
	target_floor = floor_index
	moving = true
	state_changed.emit()


## Выбор этажа из кабины.
func request_floor(floor_index: int) -> void:
	floor_index = clampi(floor_index, 1, floors)
	if moving:
		target_floor = floor_index
		state_changed.emit()
		return
	if floor_index == current_floor:
		_open_doors(current_floor)
		return
	_close_doors(current_floor, true)
	target_floor = floor_index
	moving = true
	state_changed.emit()


func toggle_doors() -> void:
	if doors_open:
		_close_doors(current_floor, false)
	else:
		_open_doors(current_floor)


func _open_doors(floor_index: int) -> void:
	var d: Variant = _doors.get(floor_index, null)
	if d == null:
		return
	doors_open = true
	Sfx.play_3d(self, "lift_slide", cabin.global_position if cabin != null else global_position,
			-12.0, 1.0, 24.0, 8.0)
	var blocker: CollisionShape3D = d.blocker
	if blocker != null:
		blocker.set_deferred("disabled", true)
	_slide(d.left, -DOOR_SLIDE)
	_slide(d.right, DOOR_SLIDE)
	doors_changed.emit(true)


func _close_doors(floor_index: int, instant: bool) -> void:
	var d: Variant = _doors.get(floor_index, null)
	if d == null:
		return
	doors_open = false
	_slide(d.left, 0.0, instant)
	_slide(d.right, 0.0, instant)
	var blocker: CollisionShape3D = d.blocker
	if blocker != null:
		blocker.set_deferred("disabled", false)
	doors_changed.emit(false)


func _slide(leaf: Node3D, x: float, instant: bool = false) -> void:
	if leaf == null:
		return
	if instant:
		leaf.position.x = x
		return
	var tw := create_tween()
	tw.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(leaf, "position:x", x, 0.85)


func status_text() -> String:
	if moving:
		return "Лифт едет: %d → %d" % [current_floor, target_floor]
	if doors_open:
		return "Лифт на %d этаже, двери открыты" % current_floor
	return "Лифт на %d этаже" % current_floor
