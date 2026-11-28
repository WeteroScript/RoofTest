class_name Player
extends CharacterBody3D

## Контроллер от первого лица: WASD + мышь на ПК, виртуальный стик + свайп
## на телефоне. Умеет ходить по лестницам (наклонные коллайдеры), ездить в
## лифте и подниматься по вертикальной лестнице к люку.

const WALK_SPEED := 4.2
const SPRINT_SPEED := 6.6
const JUMP_SPEED := 5.2
const CLIMB_SPEED := 2.4
const GRAVITY := 18.0
const EYE_HEIGHT := 1.58
const REACH := 3.2

var head: Node3D
var camera: Camera3D
var ray: RayCast3D
var hud: Node = null

var move_input := Vector2.ZERO        # x — вправо, y — назад
var sensitivity := 0.0024
var touch_sensitivity := 0.0055
var ui_mode := false                  # открыта панель лифта
var frozen := false

var _ladder_contacts := 0
var _step_acc := 0.0
var _bob_phase := 0.0
var _bob := 0.0
var _ladder_anchor := Vector3.ZERO
var _has_anchor := false
var _ladder_exit := Vector3.ZERO
var _has_exit := false
var _target: Node = null
var _pitch := 0.0
var _yaw := 0.0


func _ready() -> void:
	collision_layer = 2
	collision_mask = 1 | 4
	floor_max_angle = deg_to_rad(50.0)
	floor_snap_length = 0.45
	floor_constant_speed = true
	slide_on_ceiling = true

	var cap := CapsuleShape3D.new()
	cap.radius = 0.32
	cap.height = 1.70
	var col := CollisionShape3D.new()
	col.shape = cap
	col.position = Vector3(0, 0.89, 0)
	add_child(col)

	head = Node3D.new()
	head.position = Vector3(0, EYE_HEIGHT, 0)
	add_child(head)
	camera = Camera3D.new()
	camera.fov = 76.0
	camera.near = 0.05
	camera.far = 1400.0
	camera.current = true
	head.add_child(camera)

	ray = RayCast3D.new()
	ray.target_position = Vector3(0, 0, -REACH)
	ray.collision_mask = 8
	ray.collide_with_areas = false
	ray.collide_with_bodies = true
	ray.enabled = true
	camera.add_child(ray)


func set_look(yaw_deg: float, pitch_deg: float) -> void:
	_yaw = deg_to_rad(yaw_deg)
	_pitch = deg_to_rad(pitch_deg)
	rotation.y = _yaw
	if head != null:
		head.rotation.x = _pitch


func get_yaw_deg() -> float:
	return rad_to_deg(_yaw)


func add_ladder_contact() -> void:
	_ladder_contacts += 1


func remove_ladder_contact() -> void:
	_ladder_contacts = maxi(0, _ladder_contacts - 1)


## Ось лестницы: игрока мягко «ведёт» к центру проёма, чтобы не заклинивало.
func set_ladder_anchor(p: Vector3) -> void:
	_ladder_anchor = p
	_has_anchor = true


func clear_ladder_anchor() -> void:
	_has_anchor = false


## Точка выхода с лестницы на верхнюю площадку (тех-этаж) и уровень её пола.
func set_ladder_exit(p: Vector3) -> void:
	_ladder_exit = p
	_has_exit = true


func clear_ladder_exit() -> void:
	_has_exit = false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and not ui_mode:
		var mm := event as InputEventMouseMotion
		_yaw -= mm.relative.x * sensitivity
		_pitch = clampf(_pitch - mm.relative.y * sensitivity, deg_to_rad(-89.0), deg_to_rad(89.0))
		rotation.y = _yaw
		head.rotation.x = _pitch


func apply_touch_look(rel: Vector2) -> void:
	if ui_mode:
		return
	_yaw -= rel.x * touch_sensitivity
	_pitch = clampf(_pitch - rel.y * touch_sensitivity, deg_to_rad(-89.0), deg_to_rad(89.0))
	rotation.y = _yaw
	head.rotation.x = _pitch


func effective_move() -> Vector2:
	var kb := Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_back") - Input.get_action_strength("move_forward"))
	if kb.length() > 0.05:
		return kb
	return move_input


func _physics_process(delta: float) -> void:
	if frozen:
		velocity = Vector3.ZERO
		return

	var move_in := effective_move()

	if _ladder_contacts > 0 and (not _has_exit or global_position.y < _ladder_exit.y - 0.05):
		var climb_axis := -move_in.y
		if absf(climb_axis) > 0.25:
			if _has_anchor:
				var flat := Vector3(_ladder_anchor.x, global_position.y, _ladder_anchor.z) - global_position
				global_position += flat.limit_length(2.5 * delta)
			# Переваливаем через край: у верхней площадки ставим игрока на пол.
			if _has_exit and climb_axis > 0.0 and global_position.y >= _ladder_exit.y - 0.20:
				global_position = _ladder_exit
				velocity = Vector3.ZERO
				_has_anchor = false
				move_and_slide()
				_update_target()
				return
			var lateral: Vector3 = transform.basis * Vector3(move_in.x, 0.0, 0.0)
			velocity = lateral * 1.4 + Vector3.UP * (signf(climb_axis) * CLIMB_SPEED)
			if Input.is_action_just_pressed("jump"):
				_ladder_contacts = 0
				velocity = Vector3.UP * 2.2
			move_and_slide()
			_update_target()
			return

	var input_dir := Vector3(move_in.x, 0.0, move_in.y)
	if input_dir.length() > 1.0:
		input_dir = input_dir.normalized()
	var dir := (transform.basis * input_dir)
	dir.y = 0.0
	dir = dir.normalized()

	var speed := SPRINT_SPEED if Input.is_action_pressed("sprint") else WALK_SPEED
	if input_dir.length() > 0.01:
		velocity.x = dir.x * speed
		velocity.z = dir.z * speed
	else:
		var damp: float = maxf(0.0, 1.0 - delta * 12.0)
		velocity.x *= damp
		velocity.z *= damp

	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_SPEED

	move_and_slide()
	_update_target()
	_update_footsteps(delta, speed)


## Шаги и лёгкое покачивание камеры при ходьбе.
func _update_footsteps(delta: float, speed: float) -> void:
	var horiz := Vector2(velocity.x, velocity.z).length()
	if not is_on_floor() or horiz < 0.9:
		_step_acc = maxf(0.0, _step_acc - delta * 0.4)
		_bob = lerpf(_bob, 0.0, clampf(delta * 8.0, 0.0, 1.0))
		if head != null:
			head.position.y = EYE_HEIGHT + _bob
		return
	_bob_phase += delta * horiz * 1.9
	_bob = lerpf(_bob, sin(_bob_phase * TAU * 0.5) * 0.022, clampf(delta * 10.0, 0.0, 1.0))
	if head != null:
		head.position.y = EYE_HEIGHT + _bob
	_step_acc += horiz * delta
	var stride := 0.62 if speed < WALK_SPEED * 1.15 else 0.78
	if _step_acc >= stride:
		_step_acc = 0.0
		Sfx.play_3d(self, "step_%d" % (randi() % 3 + 1), global_position,
				-13.0 if not _indoors() else -9.0, randf_range(0.9, 1.12), 16.0, 6.0)


## Грубая оценка «внутри помещения»: под перекрытием первого этажа.
func _indoors() -> bool:
	return global_position.y > 1.8 and global_position.y < 3.2


func _update_target() -> void:
	var hit: Node = null
	if ray != null and ray.is_colliding():
		var c: Object = ray.get_collider()
		if c is Node and (c as Node).has_method("get_prompt"):
			hit = c as Node
	_target = hit
	if hud != null and hud.has_method("set_prompt"):
		if hit != null:
			hud.set_prompt(str(hit.get_prompt()))
		else:
			hud.set_prompt("")


func get_target() -> Node:
	return _target


func interact_now() -> void:
	if ui_mode:
		return
	var t := _target
	if t != null and t.has_method("use"):
		t.use(self)


## Позиция глаз — для камеры/скриншотов.
func eye_position() -> Vector3:
	return camera.global_position if camera != null else global_position
