class_name EntranceTower
extends Node3D

## Подъезд-башня: собирается из готового модуля советского подъезда
## (soviet_entrance.glb). Модуль содержит 5 этажей, поэтому промежуточные
## этажи нарезаются клонированием типового этажа, а сверху ставится
## собственный потолок, люк, лестница, будка выхода на кровлю и дверь.
##
## Всё внутри строится в «пространстве модуля»: Z вверх, дверь подъезда
## смотрит в -Y. Узел-обёртка model повёрнут на -90° по X, поэтому модуль
## встаёт вертикально в мире.

const MODULE_PATH := "res://assets/models/soviet_entrance.glb"
const FLOOR_H := 2.8

## Размеры модуля, на которые опирается процедурная часть (метры, Z вверх).
const MOD_HALF_W := 3.22
const MOD_FRONT_Y := -3.85
const MOD_BACK_Y := 3.00

const HATCH_X := 1.50
const HATCH_Y := 1.70
const HATCH_SIZE := 1.00

var floors := 9
var roof_y := 26.68          ## Y поверхности кровли (в системе родителя)
var base_y := 1.2            ## Y пола первого этажа
var player: Node3D = null
var hud: Node = null

var model: Node3D
var elevator: Elevator
var ceiling_z := 0.0
var roof_z := 0.0
var built := false

var _hatch_lid: HingeDoor
var _roof_exit_door: HingeDoor
var _stats := {}
var _building := false

## На слабых мобильных GPU (PowerVR и подобных) модуль подъезда на 891 меш
## валит драйвер. В этом режиме подъезд строится из простых боксов.
static var use_lite := false
var _visual_boxes := false

## Колбэк прогресса: `progress.call(текст, доля 0..1)`.
var progress: Callable = Callable()


func building() -> bool:
	return _building


func _note(text: String, frac: float) -> void:
	if progress.is_valid():
		progress.call(text, frac)
	print("TOWER %s %.2f" % [text, frac])


## Сборка идёт по кадрам: телефон не должен получать ни длинную заморозку
## (ANR), ни разовую аллокацию под весь подъезд (OOM). Каждая фаза сообщает
## о себе через `progress`, отметки видны на экране загрузки и в boot.log.
func build() -> bool:
	if use_lite:
		return await build_lite()
	if built or _building:
		return built
	_building = true
	_note("загрузка модуля", 0.0)
	var packed: PackedScene = load(MODULE_PATH) as PackedScene
	if packed == null:
		push_error("Не найден модуль подъезда: " + MODULE_PATH)
		_building = false
		return false
	await get_tree().process_frame

	_note("инстанцирование модуля", 0.04)
	var src: Node = packed.instantiate()
	await get_tree().process_frame

	_note("разбор мешей", 0.10)
	model = Node3D.new()
	model.name = "model"
	add_child(model)

	ceiling_z = FLOOR_H * float(floors - 1) + 2.68
	roof_z = roof_y - position.y

	var l1_static: Array = []
	var mid_static: Array = []
	var cabin_items: Array = []
	var roof_door_items: Array = []
	var l1_leaves := {"left": [], "right": []}
	var mid_leaves := {"left": [], "right": []}
	var shared_items: Array = []

	for mi in GUtil.collect_meshes(src):
		var n := GUtil.norm(str(mi.name))
		var g := GUtil.group_of(mi)
		var item := {
			"mesh": mi.mesh,
			"mat": GUtil.surface_mat(mi, 0),
			"xf": mi.transform,
			"n": n,
		}
		if mi.mesh == null:
			continue
		# Наружный входной блок модуля не нужен: он уже есть в фасаде здания.
		if g.find("entrance") >= 0:
			continue
		if g.find("elevator_cabin") >= 0:
			cabin_items.append(item)
			continue
		if g.find("roof_door") >= 0:
			roof_door_items.append(item)
			continue
		if g.find("roof_lock") >= 0:
			roof_door_items.append(item)
			continue
		if g.find("roof_access") >= 0:
			continue
		# Полотна дверей шахты лифта анимируются отдельно.
		var is_leaf: bool = n.find("landing_door_left_leaf") >= 0 \
			or n.find("landing_door_right_leaf") >= 0 \
			or n.find("landing_leaf_") >= 0
		if n.find("_l1_") >= 0:
			if is_leaf:
				var side := "left" if n.find("_left") >= 0 or n.find("_l_") >= 0 else "right"
				l1_leaves[side].append(item)
			else:
				l1_static.append(item)
		elif n.find("_l2_") >= 0:
			if is_leaf:
				var side2 := "left" if n.find("_left") >= 0 or n.find("_l_") >= 0 else "right"
				mid_leaves[side2].append(item)
			else:
				mid_static.append(item)
		elif n.find("_l3_") >= 0 or n.find("_l4_") >= 0 or n.find("_l5_") >= 0:
			continue
		else:
			if _is_hidden_shared(n):
				continue
			shared_items.append(item)

	src.free()
	await get_tree().process_frame

	# --- статика: первый этаж и общие стояки -------------------------------
	_note("статика 1 этажа", 0.16)
	var first: Array = []
	first.append_array(_with_offset(l1_static, 0.0))
	first.append_array(_with_offset(shared_items, 0.0))
	GUtil.merge_items(model, first)
	await get_tree().process_frame

	# --- остальные этажи: по одному за кадр -------------------------------
	var top := FLOOR_H * float(floors - 1)
	for f in range(2, floors + 1):
		var dz: float = FLOOR_H * float(f - 1) - FLOOR_H
		var is_top: bool = f == floors
		var floor_items: Array = []
		for it in mid_static:
			var nm: String = it.n
			if is_top and (nm.find("stair_") >= 0 or nm.find("half_landing") >= 0):
				continue
			floor_items.append({"mesh": it.mesh, "mat": it.mat, "xf": it.xf.translated(Vector3(0, 0, dz))})
		_note("этаж %d из %d" % [f, floors], 0.16 + 0.34 * float(f - 1) / float(maxi(1, floors - 1)))
		GUtil.merge_items(model, floor_items)
		await get_tree().process_frame

	# --- лифт -------------------------------------------------------------
	_note("лифт", 0.52)
	elevator = Elevator.new()
	elevator.name = "Elevator"
	elevator.floors = floors
	elevator.setup(model.global_transform.basis * Vector3(0, 0, 1))
	model.add_child(elevator)
	await get_tree().process_frame

	_note("двери шахты", 0.58)
	for f in range(1, floors + 1):
		var dz2: float = FLOOR_H * float(f - 1)
		var src_leaves: Dictionary = l1_leaves if f == 1 else mid_leaves
		var left := _make_leaf("LandingDoor_L_%d" % f, src_leaves.left, dz2)
		var right := _make_leaf("LandingDoor_R_%d" % f, src_leaves.right, dz2)
		var blocker := _make_blocker(dz2)
		elevator.add_landing_doors(f, left, right, blocker)
	await get_tree().process_frame

	_note("кабина", 0.66)
	_build_cabin(cabin_items)
	await get_tree().process_frame

	_note("потолок и лестница", 0.74)
	_build_structure(top)
	await get_tree().process_frame

	_note("люк", 0.80)
	_build_hatch(top)
	await get_tree().process_frame

	_note("стремянка", 0.85)
	_build_ladder(top)
	await get_tree().process_frame

	_note("будка на кровле", 0.90)
	_build_roof_house(roof_door_items, top)
	await get_tree().process_frame

	_note("панели", 0.95)
	_build_panels()

	elevator.player = player
	elevator.hud = hud
	built = true
	_building = false
	_note("готов", 1.0)
	return true


# ─────────────────────────── лёгкий режим ──────────────────────────────────
## Подъезд без модуля soviet_entrance.glb: каркас, двери шахты, кабина и будка
## строятся из боксов. Драйвер PowerVR на 891 меше падает, а на сотне боксов
## всё работает; геймплей (лифт, люк, лестница, кровля) тот же.
func build_lite() -> bool:
	if built or _building:
		return built
	_building = true
	_note("лёгкий режим: каркас", 0.10)
	model = Node3D.new()
	model.name = "model"
	add_child(model)
	ceiling_z = FLOOR_H * float(floors - 1) + 2.68
	roof_z = roof_y - position.y
	var top := FLOOR_H * float(floors - 1)
	await get_tree().process_frame

	_note("лёгкий режим: лифт", 0.25)
	elevator = Elevator.new()
	elevator.name = "Elevator"
	elevator.floors = floors
	elevator.setup(model.global_transform.basis * Vector3(0, 0, 1))
	model.add_child(elevator)
	await get_tree().process_frame

	_note("лёгкий режим: этажи", 0.40)
	_visual_boxes = true
	_build_structure(top)
	_visual_boxes = false
	await get_tree().process_frame

	_note("лёгкий режим: двери шахты", 0.55)
	for f in range(1, floors + 1):
		var dz: float = FLOOR_H * float(f - 1)
		var left := _make_box_leaf("LandingDoor_L_%d" % f, dz, -2.03)
		var right := _make_box_leaf("LandingDoor_R_%d" % f, dz, -1.17)
		elevator.add_landing_doors(f, left, right, _make_blocker(dz))
	await get_tree().process_frame

	_note("лёгкий режим: кабина", 0.68)
	_build_cabin_lite()
	await get_tree().process_frame

	_note("лёгкий режим: люк", 0.80)
	_build_hatch(top)
	await get_tree().process_frame

	_note("лёгкий режим: стремянка", 0.85)
	_build_ladder(top)
	_note("лёгкий режим: стремянка собрана", 0.85)
	await get_tree().process_frame

	_note("лёгкий режим: будка", 0.90)
	_build_roof_house_lite()
	_build_panels()

	elevator.player = player
	elevator.hud = hud
	built = true
	_building = false
	_note("готов", 1.0)
	return true


## Полотно двери шахты: бокс в держателе, который лифт сдвигает по X.
func _make_box_leaf(node_name: String, dz: float, x: float) -> Node3D:
	var holder := Node3D.new()
	holder.name = node_name
	holder.position = Vector3(0, 0, dz)
	model.add_child(holder)
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(0.86, 0.08, 2.20)
	mi.mesh = bm
	mi.material_override = GUtil.mat("steel")
	mi.position = Vector3(x, -1.86, 1.10)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	holder.add_child(mi)
	return holder


## Кабина из боксов: те же габариты и коллизии, что в модуле.
func _build_cabin_lite() -> void:
	var cabin := Node3D.new()
	cabin.name = "Cabin"
	cabin.position = Vector3(0, 0, Elevator.CABIN_OFFSET)
	model.add_child(cabin)

	var steel := GUtil.mat("steel")
	var panels := [
		{"c": Vector3(-1.60, -0.82, 0.10), "s": Vector3(1.44, 1.52, 0.20)},  # пол
		{"c": Vector3(-1.60, -0.82, 2.30), "s": Vector3(1.44, 1.52, 0.16)},  # потолок
		{"c": Vector3(-2.36, -0.82, 1.24), "s": Vector3(0.12, 1.52, 2.20)},  # левая стена
		{"c": Vector3(-0.84, -0.82, 1.24), "s": Vector3(0.12, 1.52, 2.20)},  # правая стена
		{"c": Vector3(-1.60, -0.05, 1.24), "s": Vector3(1.44, 0.12, 2.20)},  # задняя стена
	]
	for p in panels:
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = p.s
		mi.mesh = bm
		mi.position = p.c
		mi.material_override = steel
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		cabin.add_child(mi)

	var body := StaticBody3D.new()
	var shapes := [
		{"c": Vector3(-1.60, -0.82, 0.28), "s": Vector3(1.44, 1.52, 0.40)},
		{"c": Vector3(-1.60, -0.82, 2.34), "s": Vector3(1.44, 1.52, 0.16)},
		{"c": Vector3(-2.36, -0.82, 1.24), "s": Vector3(0.16, 1.52, 2.20)},
		{"c": Vector3(-0.84, -0.82, 1.24), "s": Vector3(0.16, 1.52, 2.20)},
		{"c": Vector3(-1.60, -0.05, 1.24), "s": Vector3(1.44, 0.16, 2.20)},
	]
	for s2 in shapes:
		var cs := CollisionShape3D.new()
		cs.shape = GUtil.box_shape(s2.s)
		cs.position = s2.c
		body.add_child(cs)
	cabin.add_child(body)

	var zone := Area3D.new()
	zone.name = "CabinZone"
	zone.collision_layer = 0
	zone.collision_mask = 2
	var zcs := CollisionShape3D.new()
	zcs.shape = GUtil.box_shape(Vector3(1.42, 1.50, 2.10))
	zcs.position = Vector3(-1.60, -0.82, 1.25)
	zone.add_child(zcs)
	cabin.add_child(zone)
	zone.body_entered.connect(_on_cabin_zone_enter)

	var panel := Interactable.create_box(Vector3(-1.14, -1.02, 1.42), Vector3(0.34, 0.52, 0.62), "Панель лифта")
	panel.prompt_provider = func() -> String: return "Панель лифта — " + elevator.status_text()
	panel.used.connect(_on_cabin_panel_used)
	cabin.add_child(panel)

	var lamp := OmniLight3D.new()
	lamp.position = Vector3(-1.6, -0.8, 2.15)
	lamp.omni_range = 3.2
	lamp.light_energy = 1.0
	lamp.light_color = Color(1.0, 0.92, 0.8)
	lamp.shadow_enabled = false
	cabin.add_child(lamp)

	elevator.cabin = cabin
	elevator.current_floor = 1
	elevator.target_floor = 1


## Будка на кровле: стены как в модуле, дверь — бокс.
func _build_roof_house_lite() -> void:
	_build_roof_house([], 0.0)
	_roof_exit_door = HingeDoor.new()
	_roof_exit_door.name = "RoofExitDoor"
	_roof_exit_door.axis = 2
	_roof_exit_door.open_angle_deg = 92.0
	_roof_exit_door.open_prompt = "Выйти на кровлю"
	_roof_exit_door.close_prompt = "Закрыть дверь на кровлю"
	_roof_exit_door.open_sound = "door_creak"
	_roof_exit_door.close_sound = "door_slam"
	_roof_exit_door.sound_pitch = 0.82
	_roof_exit_door.sound_volume_db = -5.0
	_roof_exit_door.use_box_size = Vector3(1.3, 1.2, 2.1)
	_roof_exit_door.use_box_center = Vector3(0.55, -0.44, 1.15)
	_roof_exit_door.position = Vector3(1.02, 2.79, roof_z)
	model.add_child(_roof_exit_door)
	_roof_exit_door.add_visual_box(Vector3(1.06, 0.08, 2.12),
			Vector3(0.53, 0.0, 1.06), GUtil.mat("door_paint"))
	_roof_exit_door.add_collision(Vector3(0.53, 0.0, 1.06), Vector3(1.06, 0.08, 2.12))
	_roof_exit_door.finalize()


static func _is_hidden_shared(n: String) -> bool:
	for pat in ["rear_wall_top", "lift_machine", "traction", "sheave", "counterweight",
			"hoist_cable", "elevator_pit", "elevator_buffer", "rainwater_pipe_roof",
			"roof_drain_pipe_drop"]:
		if n.find(pat) >= 0:
			return true
	return false


static func _with_offset(items: Array, dz: float) -> Array:
	var out: Array = []
	for it in items:
		out.append({"mesh": it.mesh, "mat": it.mat, "xf": it.xf.translated(Vector3(0, 0, dz))})
	return out


func _make_leaf(node_name: String, items: Array, dz: float) -> Node3D:
	var holder := Node3D.new()
	holder.name = node_name
	holder.position = Vector3(0, 0, dz)
	model.add_child(holder)
	GUtil.merge_items(holder, items)
	return holder


func _make_blocker(dz: float) -> CollisionShape3D:
	var body := StaticBody3D.new()
	body.name = "ShaftBlocker"
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(Vector3(1.72, 0.12, 2.24))
	cs.position = Vector3(-1.60, -1.86, dz + 1.11)
	body.add_child(cs)
	model.add_child(body)
	return cs


func _build_cabin(cabin_items: Array) -> void:
	var cabin := Node3D.new()
	cabin.name = "Cabin"
	cabin.position = Vector3(0, 0, Elevator.CABIN_OFFSET)
	model.add_child(cabin)
	GUtil.merge_items(cabin, cabin_items)

	# Коллизия кабины (пол/стены/потолок) — двигается вместе с кабиной.
	var body := StaticBody3D.new()
	var shapes := [
		{"c": Vector3(-1.60, -0.82, 0.28), "s": Vector3(1.44, 1.52, 0.40)},   # пол
		{"c": Vector3(-1.60, -0.82, 2.34), "s": Vector3(1.44, 1.52, 0.16)},   # потолок
		{"c": Vector3(-2.36, -0.82, 1.24), "s": Vector3(0.16, 1.52, 2.20)},   # левая стена
		{"c": Vector3(-0.84, -0.82, 1.24), "s": Vector3(0.16, 1.52, 2.20)},   # правая стена
		{"c": Vector3(-1.60, -0.05, 1.24), "s": Vector3(1.44, 0.16, 2.20)},   # задняя стена
	]
	for s in shapes:
		var cs := CollisionShape3D.new()
		cs.shape = GUtil.box_shape(s.s)
		cs.position = s.c
		body.add_child(cs)
	cabin.add_child(body)

	# Зона «игрок внутри кабины».
	var zone := Area3D.new()
	zone.name = "CabinZone"
	zone.collision_layer = 0
	zone.collision_mask = 2
	var zcs := CollisionShape3D.new()
	zcs.shape = GUtil.box_shape(Vector3(1.42, 1.50, 2.10))
	zcs.position = Vector3(-1.60, -0.82, 1.25)
	zone.add_child(zcs)
	cabin.add_child(zone)
	zone.body_entered.connect(_on_cabin_zone_enter)

	# Панель лифта внутри кабины.
	var panel := Interactable.create_box(Vector3(-1.14, -1.02, 1.42), Vector3(0.34, 0.52, 0.62), "Панель лифта")
	panel.prompt_provider = func() -> String: return "Панель лифта — " + elevator.status_text()
	panel.used.connect(_on_cabin_panel_used)
	cabin.add_child(panel)

	var cabin_lamp := OmniLight3D.new()
	cabin_lamp.position = Vector3(-1.6, -0.8, 2.15)
	cabin_lamp.omni_range = 3.2
	cabin_lamp.light_energy = 1.0
	cabin_lamp.light_color = Color(1.0, 0.92, 0.8)
	cabin_lamp.shadow_enabled = false
	cabin.add_child(cabin_lamp)

	elevator.cabin = cabin
	elevator.current_floor = 1
	elevator.target_floor = 1


func _on_cabin_zone_enter(b: Node) -> void:
	if b is CharacterBody3D:
		elevator.player = b


func _on_cabin_panel_used(_who: Node) -> void:
	if hud != null and hud.has_method("open_lift_panel"):
		hud.open_lift_panel(elevator)


func _floor_prompt(f: int) -> String:
	if elevator == null:
		return "Лифт"
	return "Вызвать лифт (%d эт.) — %s" % [f, elevator.status_text()]


func _on_call_pressed(_who: Node, f: int) -> void:
	if elevator != null:
		elevator.call_from(f)


# --- процедурная структура: коллизия этажей, шахта, потолок верхнего этажа ---

func _build_structure(top_floor_z: float) -> void:
	var body := StaticBody3D.new()
	body.name = "TowerCollision"
	model.add_child(body)

	for f in range(1, floors + 1):
		var z: float = FLOOR_H * float(f - 1)
		# Площадки и полосы пола
		_box(body, Vector3(0, -2.94, z - 0.12), Vector3(6.44, 1.82, 0.24))
		_box(body, Vector3(0, 2.20, z - 0.12), Vector3(6.44, 1.60, 0.24))
		_box(body, Vector3(-2.91, -0.05, z - 0.12), Vector3(0.60, 4.34, 0.24))
		_box(body, Vector3(3.04, -0.10, z - 0.12), Vector3(0.28, 5.96, 0.24))
		_box(body, Vector3(-0.25, -0.15, z - 0.12), Vector3(0.56, 4.05, 0.24))
		# Стены этажа
		_box(body, Vector3(-3.13, -0.40, z + 1.40), Vector3(0.18, 6.80, 2.80))
		_box(body, Vector3(3.13, -0.40, z + 1.40), Vector3(0.18, 6.80, 2.80))
		_box(body, Vector3(0, 2.91, z + 1.40), Vector3(6.30, 0.18, 2.80))
		if f < floors:
			# Марш A: с площадки вверх к междуэтажной площадке
			_ramp(body, Vector3(0.775, -0.65, z + 0.70), Vector3(1.16, 3.16, 0.22),
					atan2(1.4, 2.82), 0.10)
			_box(body, Vector3(1.45, 1.02, z + 1.28), Vector3(2.40, 0.84, 0.26))
			# Марш B: обратно к площадке следующего этажа
			_ramp(body, Vector3(2.20, -0.65, z + 2.10), Vector3(1.16, 3.16, 0.22),
					PI - atan2(1.4, 2.82), 0.10)

	# Шахта лифта: стены на всю высоту и дно
	var shaft_top: float = ceiling_z
	_box(body, Vector3(-2.67, -0.825, shaft_top * 0.5), Vector3(0.18, 2.14, shaft_top))
	_box(body, Vector3(-0.53, -0.825, shaft_top * 0.5), Vector3(0.18, 2.14, shaft_top))
	_box(body, Vector3(-1.60, 0.20, shaft_top * 0.5), Vector3(2.32, 0.18, shaft_top))
	_box(body, Vector3(-1.60, -0.82, -0.12), Vector3(2.40, 2.20, 0.24))
	_box(body, Vector3(-1.60, -0.82, shaft_top + 0.10), Vector3(2.40, 2.20, 0.20))

	# Потолок верхнего этажа с проёмом под люк
	var zc: float = top_floor_z + 2.68 - 0.10
	_box(body, Vector3(0, -1.32, zc), Vector3(6.44, 5.06, 0.20))
	_box(body, Vector3(-1.10, 2.10, zc), Vector3(4.24, 1.80, 0.20))
	_box(body, Vector3(2.60, 2.10, zc), Vector3(1.24, 1.80, 0.20))
	_box(body, Vector3(HATCH_X, 2.60, zc), Vector3(HATCH_SIZE, 0.80, 0.20))

	var conc := GUtil.mat("concrete")
	_add_box_visual(Vector3(0, -1.32, zc), Vector3(6.44, 5.06, 0.20), conc)
	_add_box_visual(Vector3(-1.10, 2.10, zc), Vector3(4.24, 1.80, 0.20), conc)
	_add_box_visual(Vector3(2.60, 2.10, zc), Vector3(1.24, 1.80, 0.20), conc)
	_add_box_visual(Vector3(HATCH_X, 2.60, zc), Vector3(HATCH_SIZE, 0.80, 0.20), conc)

	# Надстройка стен шахты выше 13.9 м (модуль заканчивается там)
	if ceiling_z > 14.2:
		_add_box_visual(Vector3(-2.67, -0.825, (14.2 + ceiling_z) * 0.5),
				Vector3(0.18, 2.14, ceiling_z - 14.2), conc)
		_add_box_visual(Vector3(-0.53, -0.825, (14.2 + ceiling_z) * 0.5),
				Vector3(0.18, 2.14, ceiling_z - 14.2), conc)
		_add_box_visual(Vector3(-1.60, 0.20, (14.2 + ceiling_z) * 0.5),
				Vector3(2.32, 0.18, ceiling_z - 14.2), conc)


func _box(body: StaticBody3D, center: Vector3, size: Vector3) -> CollisionShape3D:
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(size)
	cs.position = center
	body.add_child(cs)
	if _visual_boxes:
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = size
		mi.mesh = bm
		mi.position = center
		mi.material_override = GUtil.mat("concrete")
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		model.add_child(mi)
	return cs


func _ramp(body: StaticBody3D, center: Vector3, size: Vector3, angle: float, sink: float) -> void:
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(size)
	cs.position = center - Vector3(0, 0, sink)
	cs.rotation.x = angle
	body.add_child(cs)
	if _visual_boxes:
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = size
		mi.mesh = bm
		mi.position = cs.position
		mi.rotation.x = angle
		mi.material_override = GUtil.mat("concrete")
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		model.add_child(mi)


func _add_box_visual(center: Vector3, size: Vector3, mat: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = mat
	mi.position = center
	model.add_child(mi)
	return mi


## Люк в потолке верхнего этажа.
func _build_hatch(top_floor_z: float) -> void:
	var zc: float = top_floor_z + 2.68 - 0.10
	_hatch_lid = HingeDoor.new()
	_hatch_lid.name = "Hatch"
	_hatch_lid.axis = 0
	_hatch_lid.open_angle_deg = -92.0
	_hatch_lid.open_prompt = "Открыть люк на тех-этаж"
	_hatch_lid.close_prompt = "Закрыть люк"
	_hatch_lid.open_sound = "hatch_clang"
	_hatch_lid.close_sound = "hatch_clang"
	_hatch_lid.sound_volume_db = -5.0
	_hatch_lid.sound_pitch = 0.85
	_hatch_lid.use_box_size = Vector3(1.5, 1.5, 1.2)
	_hatch_lid.use_box_center = Vector3(0, 0, 0.15)
	_hatch_lid.position = Vector3(HATCH_X, HATCH_Y + HATCH_SIZE * 0.5, zc)
	model.add_child(_hatch_lid)
	_hatch_lid.add_visual_box(Vector3(HATCH_SIZE + 0.06, HATCH_SIZE + 0.06, 0.06),
			Vector3(0, -HATCH_SIZE * 0.5, 0.04), GUtil.mat("steel"))
	_hatch_lid.add_collision(Vector3(0, -HATCH_SIZE * 0.5, 0.04),
			Vector3(HATCH_SIZE + 0.06, HATCH_SIZE + 0.06, 0.08))
	_hatch_lid.finalize()
	_hatch_lid.set_open(false, true)


## Вертикальная лестница от верхнего этажа до пола будки на кровле.
func _build_ladder(top_floor_z: float) -> void:
	var z_bottom: float = top_floor_z
	var z_top: float = roof_z + 0.45
	var height: float = z_top - z_bottom
	var steel := GUtil.mat("steel")
	var rail := BoxMesh.new()
	rail.size = Vector3(0.05, 0.05, height)
	var rung := BoxMesh.new()
	rung.size = Vector3(0.44, 0.05, 0.04)
	var parts: Array = []
	for x_off in [-0.22, 0.22]:
		var center := Vector3(HATCH_X + x_off, HATCH_Y, z_bottom + height * 0.5)
		parts.append({"mesh": rail, "xf": Transform3D(Basis(), center), "mat": steel})
	var steps: int = int(height / 0.30)
	for i in range(steps + 1):
		var z: float = z_bottom + 0.15 + float(i) * 0.30
		if z > z_top - 0.1:
			break
		var center := Vector3(HATCH_X, HATCH_Y, z)
		parts.append({"mesh": rung, "xf": Transform3D(Basis(), center), "mat": steel})
	GUtil.merge_items(model, parts)

	var zone := Area3D.new()
	zone.name = "LadderZone"
	zone.collision_layer = 0
	zone.collision_mask = 2
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(Vector3(0.85, 0.85, height + 0.4))
	cs.position = Vector3(HATCH_X, HATCH_Y, (z_bottom + z_top) * 0.5)
	zone.add_child(cs)
	model.add_child(zone)
	zone.body_entered.connect(_on_ladder_enter)
	zone.body_exited.connect(_on_ladder_exit)


func _on_ladder_enter(b: Node) -> void:
	if b.has_method("add_ladder_contact"):
		b.add_ladder_contact()
	if b.has_method("set_ladder_anchor"):
		b.set_ladder_anchor(model.global_transform * Vector3(HATCH_X, HATCH_Y, 0.0))
	if b.has_method("set_ladder_exit"):
		b.set_ladder_exit(model.global_transform * Vector3(HATCH_X, 2.45, roof_z + 0.03))


func _on_ladder_exit(b: Node) -> void:
	if b.has_method("remove_ladder_contact"):
		b.remove_ladder_contact()
	if b.has_method("clear_ladder_anchor"):
		b.clear_ladder_anchor()
	if b.has_method("clear_ladder_exit"):
		b.clear_ladder_exit()


## Будка выхода на кровлю (тех-этаж) + дверь на кровлю из модуля.
func _build_roof_house(door_items: Array, _top_floor_z: float) -> void:
	var conc := GUtil.mat("concrete")
	var h := 2.55
	var x0 := 0.40
	var x1 := 2.70
	var y0 := 0.80
	var y1 := 3.00
	var door_x0 := 0.93
	var door_x1 := 2.17
	var door_h := 2.20
	var body := StaticBody3D.new()
	body.name = "RoofHouse"
	model.add_child(body)

	var lamp := OmniLight3D.new()
	lamp.position = Vector3((x0 + x1) * 0.5, (y0 + y1) * 0.5, roof_z + 2.15)
	lamp.omni_range = 4.2
	lamp.light_energy = 1.35
	lamp.light_color = Color(1.0, 0.86, 0.68)
	lamp.shadow_enabled = false
	model.add_child(lamp)

	# передняя стена (со стороны фасада)
	_add_house_wall(body, Vector3((x0 + x1) * 0.5, y0 + 0.075, roof_z + h * 0.5),
			Vector3(x1 - x0, 0.15, h), conc)
	# боковые стены
	_add_house_wall(body, Vector3(x0 + 0.075, (y0 + y1) * 0.5, roof_z + h * 0.5),
			Vector3(0.15, y1 - y0, h), conc)
	_add_house_wall(body, Vector3(x1 - 0.075, (y0 + y1) * 0.5, roof_z + h * 0.5),
			Vector3(0.15, y1 - y0, h), conc)
	# задняя стена с проёмом под дверь
	_add_house_wall(body, Vector3((x0 + door_x0) * 0.5, y1 - 0.09, roof_z + h * 0.5),
			Vector3(door_x0 - x0, 0.18, h), conc)
	_add_house_wall(body, Vector3((door_x1 + x1) * 0.5, y1 - 0.09, roof_z + h * 0.5),
			Vector3(x1 - door_x1, 0.18, h), conc)
	_add_house_wall(body, Vector3((door_x0 + door_x1) * 0.5, y1 - 0.09, roof_z + door_h + (h - door_h) * 0.5),
			Vector3(door_x1 - door_x0, 0.18, h - door_h), conc)
	# перекрытие будки
	_add_house_wall(body, Vector3((x0 + x1) * 0.5, (y0 + y1) * 0.5, roof_z + h + 0.09),
			Vector3(x1 - x0, y1 - y0, 0.18), conc)

	if door_items.is_empty():
		return

	# Дверь на кровлю из модуля: переносим пакет по Z так, чтобы порог лёг на кровлю.
	var dz: float = roof_z - 12.58
	var leaf_prefixes := ["roof_door_leaf", "reinforcing_rib", "kick_plate", "weather_seal",
			"hinge_leaf_door", "roof_lock"]
	var static_items: Array = []
	var leaf_items: Array = []
	for it in door_items:
		var nm: String = it.n
		var to_leaf := false
		for p in leaf_prefixes:
			if nm.find(p) >= 0:
				to_leaf = true
				break
		if to_leaf:
			leaf_items.append(it)
		else:
			static_items.append(it)
	var moved: Array = _with_offset(static_items, dz)
	GUtil.merge_items(model, moved)

	_roof_exit_door = HingeDoor.new()
	_roof_exit_door.name = "RoofExitDoor"
	_roof_exit_door.axis = 2
	_roof_exit_door.open_angle_deg = 92.0
	_roof_exit_door.open_prompt = "Выйти на кровлю"
	_roof_exit_door.close_prompt = "Закрыть дверь на кровлю"
	_roof_exit_door.open_sound = "door_creak"
	_roof_exit_door.close_sound = "door_slam"
	_roof_exit_door.sound_pitch = 0.82
	_roof_exit_door.sound_volume_db = -5.0
	_roof_exit_door.use_box_size = Vector3(1.3, 1.2, 2.1)
	_roof_exit_door.use_box_center = Vector3(0.55, -0.44, 1.15)
	_roof_exit_door.position = Vector3(1.02, 2.79, roof_z)
	model.add_child(_roof_exit_door)
	for it in leaf_items:
		var xf: Transform3D = it.xf.translated(Vector3(0, 0, dz)).translated(Vector3(-1.02, -2.79, -roof_z))
		_roof_exit_door.add_visual(it.mesh, xf, it.mat)
	_roof_exit_door.add_collision(Vector3(0.53, 0.0, 1.06), Vector3(1.06, 0.08, 2.12))
	_roof_exit_door.finalize()


func _add_house_wall(body: StaticBody3D, center: Vector3, size: Vector3, mat: Material) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = mat
	mi.position = center
	model.add_child(mi)
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(size)
	cs.position = center
	body.add_child(cs)


## Кнопки вызова лифта на каждой площадке.
func _build_panels() -> void:
	if not use_lite:
		# Светильники на площадках: без теней, чтобы не грузить мобильный GPU.
		for f in range(1, floors + 1):
			var lz: float = FLOOR_H * float(f - 1) + 2.35
			var lamp := OmniLight3D.new()
			lamp.position = Vector3(-0.4, -2.9, lz)
			lamp.omni_range = 6.0
			lamp.light_energy = 1.25
			lamp.light_color = Color(1.0, 0.88, 0.72)
			lamp.shadow_enabled = false
			model.add_child(lamp)
	for f in range(1, floors + 1):
		var z: float = FLOOR_H * float(f - 1)
		var it := Interactable.create_box(Vector3(-0.60, -2.30, z + 1.15),
				Vector3(0.55, 0.45, 0.75), "Вызвать лифт (%d этаж)" % f)
		it.prompt_provider = _floor_prompt.bind(f)
		it.used.connect(_on_call_pressed.bind(f))
		model.add_child(it)


## Проём под люк в кровле здания — в координатах родителя башни (плоскость XZ).
func get_roof_hole_rect() -> Rect2:
	var c: Vector3 = transform * Vector3(HATCH_X, HATCH_Y, 0)
	return Rect2(c.x - HATCH_SIZE * 0.5, c.z - HATCH_SIZE * 0.5, HATCH_SIZE, HATCH_SIZE)


## Тот же проём в локальной системе мешей здания (glTF: Z вверх, Y = -Z_родителя).
func get_roof_hole_rect_gltf() -> Rect2:
	var r := get_roof_hole_rect()
	return Rect2(r.position.x, -(r.position.y + r.size.y), r.size.x, r.size.y)
