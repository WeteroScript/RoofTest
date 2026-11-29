class_name CityBuilder
extends Node3D

## Сборка района: карта 2×2 км, десять домов на размеченных площадках,
## один «играбельный» 9-этажный дом с четырьмя подъездами, лифтами,
## люками и выходом на кровлю.

const MAP_PATH := "res://assets/models/city_map.glb"
const SHELL_9 := "res://assets/models/soviet_9_floor.glb"
const SHELL_12 := "res://assets/models/soviet_12_floor.glb"
const SHELL_16 := "res://assets/models/soviet_16_floor.glb"

const PLAIN_FORBIDDEN := ["leaf", "leaf_dark", "leaf_light", "bark", "light_glow",
		"white", "sign", "paint_white", "paint_yellow", "paint_red", "paint_blue"]

## Площадки из validation_report карты: центр (X, Y карты), размер, поворот здания.
const PADS := [
	{"pos": Vector2(-790.0, 770.0), "yaw": 0.0, "shell": "12", "playable": false},
	{"pos": Vector2(-675.0, 770.0), "yaw": 0.0, "shell": "9", "playable": true},
	{"pos": Vector2(-560.0, 770.0), "yaw": 0.0, "shell": "12", "playable": false},
	{"pos": Vector2(-735.0, 600.0), "yaw": 0.0, "shell": "16", "playable": false},
	{"pos": Vector2(-620.0, 600.0), "yaw": 0.0, "shell": "9", "playable": false},
	{"pos": Vector2(550.0, -770.0), "yaw": -90.0, "shell": "12", "playable": false},
	{"pos": Vector2(670.0, -770.0), "yaw": -90.0, "shell": "9", "playable": false},
	{"pos": Vector2(790.0, -770.0), "yaw": -90.0, "shell": "16", "playable": false},
	{"pos": Vector2(610.0, -590.0), "yaw": -90.0, "shell": "12", "playable": false},
	{"pos": Vector2(730.0, -590.0), "yaw": -90.0, "shell": "16", "playable": false},
]

## Габариты моделей закрытых домов в координатах glTF (Z вверх).
const HOUSE_BOUNDS := {
	"9": AABB(Vector3(-33.0, -11.2, -0.18), Vector3(66.0, 20.7, 29.455)),
	"12": AABB(Vector3(-27.335, -9.52, 0.0), Vector3(54.67, 17.96, 38.173)),
	"16": AABB(Vector3(-22.335, -10.12, 0.0), Vector3(44.67, 18.295, 49.472)),
}

signal build_progress(step: String, done: int, total: int)

var player: Node3D = null
var hud: Node = null
var _steps_done := 0
var _steps_total := 1
var _lazy_tick := 0.0
var _decor_tick := 0.0
var _decor_active := false
var _decor_queue: Array = []
var ground: StaticBody3D = null
var map_root: Node3D = null

## Безопасный режим: прошлый запуск на этом устройстве не дошёл до игры.
## Тогда не грузим тяжёлый декор (карту и девять домов) — сначала геймплей.
var safe_mode := false
var use_lite_models := false

var spawn_position := Vector3(-682.5, 1.6, -750.0)
var spawn_yaw := 0.0

var buildings: Array = []
var towers: Array = []
var playable_root: Node3D = null
var stats := {}


## Сборка района по кадрам: телефон не должен получать «заморозку» на
## несколько секунд, иначе Android убивает приложение по ANR.
##
## На старте строим только то, без чего нельзя играть: землю, свой дом с
## подъездами и один ближайший подъезд. Архивная карта и остальные девять
## домов — декор, он догружается уже во время игры (`_decor_step`).
func build_city_async() -> void:
	var t0 := Time.get_ticks_msec()
	_steps_total = 6
	_steps_done = 0
	_emit("Земля двора", 0.0)
	await get_tree().process_frame
	_build_ground()
	_advance("Свой дом: корпус")
	await get_tree().process_frame

	var playable_pad: Dictionary = {}
	for pad in PADS:
		if bool(pad.get("playable", false)):
			playable_pad = pad
	if not playable_pad.is_empty():
		var b := _build_building(playable_pad)
		buildings.append(b)
		playable_root = b
		_advance("Свой дом: подъезды, кровля, двери")
		await get_tree().process_frame
		await _build_playable_interior(b, playable_pad)
	_advance("Ближайший подъезд")
	await get_tree().process_frame
	# В безопасном режиме подъезд достраивается уже в игре, в фоне: если он
	# и валит приложение, игрок успевает увидеть двор и мы знаем виновника.
	if not safe_mode:
		await _ensure_nearby_towers(true)
	_advance("Готово")

	_decor_queue.clear()
	if not safe_mode and not use_lite_models:
		_decor_queue.append({"kind": "map"})
	for pad in PADS:
		if not bool(pad.get("playable", false)):
			_decor_queue.append({"kind": "house", "pad": pad})
	_decor_active = true
	stats["decor_total"] = _decor_queue.size()
	stats["decor_done"] = 0
	stats["build_ms"] = Time.get_ticks_msec() - t0
	_write_stats()


func _write_stats() -> void:
	stats["buildings"] = buildings.size()
	stats["towers"] = towers.size()
	stats["towers_built"] = _built_towers()


## Догрузка декора по одному объекту за вызов (из `_process`, раз в 1.5 с).
func _decor_step() -> void:
	if _decor_queue.is_empty():
		_decor_active = false
		_write_stats()
		print("CITY decor done buildings=%d" % buildings.size())
		return
	var item: Dictionary = _decor_queue.pop_front()
	var kind := str(item.get("kind", ""))
	if kind == "map":
		_note("Карта района", 100)
		await get_tree().process_frame
		_build_map()
	else:
		var pad: Dictionary = item.get("pad", {})
		_note("Дома: %d из %d" % [10 - _decor_queue.size(), 10], 100)
		await get_tree().process_frame
		buildings.append(_build_building(pad))
	stats["decor_done"] = int(stats.get("decor_done", 0)) + 1
	_write_stats()


## Синхронно достроить весь декор — нужно тестам и скриншотам.
func build_all_decor() -> void:
	while not _decor_queue.is_empty():
		var item: Dictionary = _decor_queue.pop_front()
		if str(item.get("kind", "")) == "map":
			_build_map()
		else:
			buildings.append(_build_building(item.get("pad", {})))
		stats["decor_done"] = int(stats.get("decor_done", 0)) + 1
	_decor_active = false
	_write_stats()


## Земля под ногами: огромная плита с коллизией. Карта даёт только вид,
## без физики, поэтому играть можно даже если карта не загрузилась.
func _build_ground() -> void:
	if ground != null:
		return
	ground = StaticBody3D.new()
	ground.name = "Ground"
	add_child(ground)
	var size := Vector3(2400.0, 4.0, 2400.0)
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	shape.position = Vector3(0.0, -2.02, 0.0)
	ground.add_child(shape)
	var vis := MeshInstance3D.new()
	vis.name = "GroundMesh"
	var mesh := BoxMesh.new()
	mesh.size = size
	vis.mesh = mesh
	vis.position = Vector3(0.0, -2.02, 0.0)
	vis.material_override = GUtil.mat("concrete")
	vis.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	ground.add_child(vis)
	stats["ground"] = true


func _advance(step: String) -> void:
	_steps_done += 1
	_emit(step, 0.0)


## Промежуточная отметка внутри шага: нужна, чтобы в логе загрузки было
## видно, на чём именно оборвался запуск.
func _note(step: String, pct: int) -> void:
	build_progress.emit(step, pct, 100)


func _emit(step: String, extra: float) -> void:
	var frac := clampf(float(_steps_done) / float(maxi(1, _steps_total)) + extra, 0.0, 1.0)
	build_progress.emit(step, int(frac * 100.0), 100)


func _built_towers() -> int:
	var n := 0
	for t in towers:
		if (t as EntranceTower).built:
			n += 1
	return n


## Достраиваем подъезд, когда игрок подходит к нему.
func _ensure_nearby_towers(nearest_only: bool) -> void:
	if player == null:
		return
	var best: EntranceTower = null
	var best_d := 1e12
	for t in towers:
		var tower: EntranceTower = t
		_prepare_tower(tower)
		if tower.built or tower.building():
			continue
		var d: float = tower.global_position.distance_to(player.global_position)
		if d < best_d:
			best_d = d
			best = tower
		if not nearest_only and d < 34.0:
			await tower.build()
	if nearest_only and best != null:
		await best.build()


## Прогресс подъезда выводим в общий прогресс сборки: 50–58 %.
func _prepare_tower(tower: EntranceTower) -> void:
	tower.progress = _on_tower_progress


func _on_tower_progress(text: String, frac: float) -> void:
	build_progress.emit("Подъезд: " + text, 50 + int(round(clampf(frac, 0.0, 1.0) * 8.0)), 100)
	stats["tower_step"] = text


func build_all_towers() -> void:
	for t in towers:
		var tower: EntranceTower = t
		while tower.building():
			await get_tree().process_frame
		if tower.built:
			continue
		_prepare_tower(tower)
		await tower.build()


func _process(delta: float) -> void:
	if _decor_active and player != null:
		_decor_tick += delta
		if _decor_tick > 1.5:
			_decor_tick = 0.0
			_decor_step()
	if player == null or towers.is_empty():
		return
	_lazy_tick += delta
	if _lazy_tick < 0.5:
		return
	_lazy_tick = 0.0
	for t in towers:
		var tower: EntranceTower = t
		if tower.built or tower.building():
			continue
		if tower.global_position.distance_to(player.global_position) < 34.0:
			_prepare_tower(tower)
			tower.build()


## Архивная карта района — только вид. Коллизии здесь не строим: 187 тысяч
## треугольников физики на телефоне съедают память и время старта, а ходить
## по двору достаточно по плите из `_build_ground()`.
func _build_map() -> void:
	if map_root != null:
		return
	var packed: PackedScene = load(MAP_PATH) as PackedScene
	if packed == null:
		push_error("Нет карты города: " + MAP_PATH)
		return
	var holder := Node3D.new()
	holder.name = "CityMap"
	holder.rotation_degrees = Vector3(-90, 0, 0)
	var inst: Node = packed.instantiate()
	holder.add_child(inst)
	add_child(holder)
	map_root = holder
	stats["map_meshes"] = GUtil.collect_meshes(inst).size()
	print("CITY map meshes=%d (без физики)" % int(stats["map_meshes"]))


func _shell_path(kind: String) -> String:
	match kind:
		"12":
			return SHELL_12
		"16":
			return SHELL_16
		_:
			return SHELL_9


func _build_building(pad: Dictionary) -> Node3D:
	var root := Node3D.new()
	var p: Vector2 = pad.pos
	root.name = "House_%s_%d" % [pad.shell, buildings.size()]
	root.position = Vector3(p.x, 0.0, -p.y)
	root.rotation_degrees = Vector3(0, pad.yaw, 0)
	add_child(root)

	var holder := Node3D.new()
	holder.name = "Shell"
	holder.rotation_degrees = Vector3(-90, 0, 0)
	root.add_child(holder)
	if use_lite_models and not bool(pad.get("playable", false)):
		var bounds: AABB = HOUSE_BOUNDS[pad.shell]
		var body := StaticBody3D.new()
		body.name = "ShellCollision"
		holder.add_child(body)
		_add_solid_box(body, bounds.get_center(), bounds.size, GUtil.mat("concrete"))
		_add_locked_notice(root)
		return root
	var packed: PackedScene = load(_shell_path(pad.shell)) as PackedScene
	if packed == null:
		push_error("Нет модели дома")
		return root
	var inst: Node = packed.instantiate()
	holder.add_child(inst)
	root.set_meta("holder", holder)
	root.set_meta("instance", inst)

	if not bool(pad.get("playable", false)):
		_add_shell_collision(holder, inst)
		_add_locked_notice(root)
	return root


func _add_shell_collision(holder: Node3D, inst: Node) -> void:
	var box := AABB()
	var first := true
	for mi in GUtil.collect_meshes(inst):
		var a: AABB = mi.get_aabb()
		if first:
			box = a
			first = false
		else:
			box = box.merge(a)
	if first:
		return
	var body := StaticBody3D.new()
	body.name = "ShellCollision"
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(box.size * Vector3(1.0, 1.0, 1.0))
	cs.position = box.get_center()
	body.add_child(cs)
	holder.add_child(body)


func _add_locked_notice(root: Node3D) -> void:
	var it := Interactable.create_box(Vector3(0.0, 2.1, 6.9), Vector3(4.0, 2.2, 1.4),
			"Дверь заперта — этот подъезд закрыт")
	it.prompt_provider = _locked_prompt
	it.used.connect(_on_locked_notice)
	root.add_child(it)


func _locked_prompt() -> String:
	return "Дверь заперта — этот подъезд закрыт"


func _on_locked_notice(who: Node) -> void:
	if who == null:
		return
	var hud_node: Variant = who.get("hud")
	if hud_node != null and hud_node is Node and (hud_node as Node).has_method("show_message"):
		(hud_node as Node).show_message("Закрыто: в этой версии открыт только подъезд дома №2.", 4.5)


func _build_playable_interior(root: Node3D, _pad: Dictionary) -> void:
	await _build_playable_interior_inner(root)


func _build_playable_interior_inner(root: Node3D) -> void:
	_note("Кровля и будка", 55)
	var holder: Node3D = root.get_meta("holder")
	var inst: Node3D = root.get_meta("instance")
	var roof_y := 25.0

	# Прячем створки подъездных дверей карты: у них нет отдельных узлов,
	# поэтому на их место ставим собственные анимируемые полотна.
	for mi in GUtil.collect_meshes(inst):
		var n := GUtil.norm(str(mi.name))
		if n.find("door_brown") >= 0 or n.find("door_glass") >= 0:
			mi.visible = false
		if n.find("кровля") >= 0:
			var a: AABB = mi.get_aabb()
			roof_y = maxf(roof_y, a.end.z)

	# Четыре подъезда: x из манифеста дома, фасад на y = -6.5 (модуль Y).
	var entrances: Array = [-22.5, -7.5, 7.5, 22.5]
	var hole_rects: Array = []
	for ex in entrances:
		var tower := EntranceTower.new()
		tower.name = "Tower_%d" % int(ex)
		tower.floors = 9
		tower.roof_y = roof_y
		tower.base_y = 1.2
		tower.roof_z = roof_y - 1.2
		tower.player = player
		tower.hud = hud
		root.add_child(tower)
		tower.position = Vector3(ex, 1.2, 2.65)
		tower.rotation_degrees = Vector3(-90, 0, 0)
		towers.append(tower)
		hole_rects.append(tower.get_roof_hole_rect_gltf())

	# Кровля в исходной модели — это пара крупных треугольников, аккуратно
	# вырезать в ней проём нельзя. Поэтому прячем её и собираем свою плиту
	# с четырьмя проёмами под люки.
	var roof_box := AABB()
	var roof_found := false
	for mi in GUtil.collect_meshes(inst):
		var n2 := GUtil.norm(str(mi.name))
		if n2.find("кровля") >= 0:
			var a: AABB = mi.get_aabb()
			roof_box = a if not roof_found else roof_box.merge(a)
			roof_found = true
			mi.visible = false
			mi.queue_free()
	if roof_found:
		_build_roof_slab(holder, roof_box, hole_rects)

	# Вырезаем стальные полотна входных дверей оболочки — иначе они перекрывают
	# проём, который открывают наши распашные двери.
	_note("Вырез дверей", 60)
	if not entrances.is_empty():
		_cut_door_openings(inst, root, entrances)

	# В оболочке под будкой выхода на кровлю остаётся бетон перекрытия и
	# надстройки — вырезаем колонну над каждым люком, иначе игрок не пролезет.
	_note("Вырез люков", 65)
	_cut_hatch_columns(inst, towers)

	# Коллизия оболочки дома. «Основной корпус» — сплошная коробка без проёмов:
	# она запечатывает вход и перекрытие над люком, поэтому коллизию ей не даём,
	# фасад и парапет остаются как есть.
	var skipped := 0
	var made := 0
	for mi2 in GUtil.collect_meshes(inst):
		# между кадрами часть узлов могла быть освобождена нарезкой проёмов
		if not is_instance_valid(mi2):
			continue
		if not mi2.visible:
			continue
		var nm3 := GUtil.norm(str(mi2.name))
		if nm3.find(GUtil.norm("Основной корпус")) >= 0:
			skipped += 1
			continue
		if mi2.mesh == null or mi2.mesh.get_surface_count() == 0:
			continue
		_note("Коллизии дома: %d" % (made + 1), 70 + made)
		mi2.create_trimesh_collision()
		made += 1
		if made % 4 == 0:
			await get_tree().process_frame
	print("CITY solid_box_colliders_skipped=%d colliders=%d" % [skipped, made])

	if use_lite_models:
		_simplify_facade(inst)

	# Входные двери подъездов.
	for ex2 in entrances:
		_make_entrance_doors(root, float(ex2))



func _simplify_facade(inst: Node3D) -> void:
	var materials: Dictionary = {}
	for mi in GUtil.collect_meshes(inst):
		if not mi.visible or mi.mesh == null:
			continue
		var name_lower := str(mi.name).to_lower()
		if name_lower.begins_with("межпанельные швы") or name_lower.begins_with("следы эксплуатации"):
			mi.hide()
			continue
		for surface in mi.mesh.get_surface_count():
			var source := mi.get_active_material(surface) as StandardMaterial3D
			if source == null:
				continue
			if not materials.has(source):
				var material := StandardMaterial3D.new()
				material.shading_mode = BaseMaterial3D.SHADING_MODE_PER_VERTEX
				material.cull_mode = source.cull_mode
				material.albedo_color = source.albedo_color
				material.albedo_texture = source.albedo_texture
				materials[source] = material
			mi.set_surface_override_material(surface, materials[source])


## Расчистить колонну над люком в мешах оболочки (бетон перекрытия, надстройки).
func _cut_hatch_columns(inst: Node3D, tower_list: Array) -> void:
	var meshes: Array = GUtil.collect_meshes(inst)
	var removed := 0
	for t in tower_list:
		var tower: EntranceTower = t
		var r: Rect2 = tower.get_roof_hole_rect()
		var roof_world: float = tower.global_position.y + tower.roof_z
		var mid := Vector3(r.get_center().x, 0.0, r.get_center().y)
		var root_node: Node3D = tower.get_parent() as Node3D
		var c := mid
		if root_node != null:
			c = root_node.global_transform * mid
		c = Vector3(c.x, roof_world + 1.0, c.z)
		var world_box := AABB(c - Vector3(0.95, 1.45, 0.95), Vector3(1.90, 2.90, 1.90))
		for m in meshes:
			var mi: MeshInstance3D = m
			if not is_instance_valid(mi) or mi.mesh == null:
				continue
			var local_box: AABB = mi.global_transform.affine_inverse() * world_box
			removed += GUtil.cut_mesh_aabb(mi, local_box)
	print("CITY hatch_cut_triangles=%d" % removed)


func _cut_door_openings(inst: Node3D, root: Node3D, entrances: Array) -> void:
	var meshes: Array = GUtil.collect_meshes(inst)
	var removed := 0
	for ex in entrances:
		var c: Vector3 = root.global_transform * Vector3(float(ex), 1.25, 6.5)
		var world_box := AABB(c + Vector3(-0.86, -0.10, -0.50), Vector3(1.72, 2.30, 1.00))
		for m in meshes:
			var mi: MeshInstance3D = m
			if not is_instance_valid(mi) or mi.mesh == null:
				continue
			var local_box: AABB = mi.global_transform.affine_inverse() * world_box
			removed += GUtil.cut_mesh_aabb(mi, local_box)
	print("CITY door_cut_triangles=%d" % removed)


func _make_entrance_doors(root: Node3D, ex: float) -> void:
	var facade_z := 6.5
	var door_y := 1.2
	var mat := GUtil.mat("door_paint")
	# Левая створка: петли слева, полотно уходит внутрь (-Z).
	var left := HingeDoor.new()
	left.name = "EntranceDoor_L_%d" % int(ex)
	left.axis = 1
	left.open_angle_deg = 95.0
	left.open_prompt = "Открыть дверь подъезда"
	left.close_prompt = "Закрыть дверь подъезда"
	left.position = Vector3(ex - 0.93, door_y, facade_z)
	left.use_box_center = Vector3(0.45, 1.1, 0.0)
	left.use_box_size = Vector3(1.0, 2.2, 1.3)
	root.add_child(left)
	left.add_visual_box(Vector3(0.90, 2.20, 0.07), Vector3(0.45, 1.10, 0.0), mat)
	left.add_collision(Vector3(0.45, 1.10, 0.0), Vector3(0.90, 2.20, 0.09))
	left.finalize()

	# Правая створка: петли справа.
	var right := HingeDoor.new()
	right.name = "EntranceDoor_R_%d" % int(ex)
	right.axis = 1
	right.open_angle_deg = -95.0
	right.open_prompt = "Открыть дверь подъезда"
	right.close_prompt = "Закрыть дверь подъезда"
	right.position = Vector3(ex + 0.93, door_y, facade_z)
	right.use_box_center = Vector3(-0.45, 1.1, 0.0)
	right.use_box_size = Vector3(1.0, 2.2, 1.3)
	root.add_child(right)
	right.add_visual_box(Vector3(0.90, 2.20, 0.07), Vector3(-0.45, 1.10, 0.0), mat)
	right.add_collision(Vector3(-0.45, 1.10, 0.0), Vector3(0.90, 2.20, 0.09))
	right.finalize()


## Ближайший подъезд к точке (для подсказок и отладки).
func nearest_entrance(pos: Vector3) -> Vector3:
	var best := Vector3.ZERO
	var best_d := 1e12
	for b in buildings:
		if b == playable_root:
			for ex in [-22.5, -7.5, 7.5, 22.5]:
				var wp: Vector3 = b.global_transform * Vector3(ex, 1.2, 6.9)
				var d: float = wp.distance_to(pos)
				if d < best_d:
					best_d = d
					best = wp
	return best


## Своя плита кровли в координатах мешей здания (Z вверх) с проёмами под люки.
func _build_roof_slab(holder: Node3D, box: AABB, holes: Array) -> void:
	if holes.is_empty():
		return
	var mat := GUtil.mat("membrane")
	var body := StaticBody3D.new()
	body.name = "RoofSlab"
	holder.add_child(body)
	var top: float = box.end.z
	var thickness := 0.30
	var y_min: float = box.position.y
	var y_max: float = box.end.y
	var hole_y0: float = 1e9
	var hole_y1: float = -1e9
	for h in holes:
		var r: Rect2 = h
		hole_y0 = minf(hole_y0, r.position.y)
		hole_y1 = maxf(hole_y1, r.end.y)
	var zc: float = top - thickness * 0.5
	for s in 2:
		var y0: float = y_min if s == 0 else hole_y1
		var y1: float = hole_y0 if s == 0 else y_max
		if y1 - y0 > 0.01:
			_add_solid_box(body, Vector3(box.get_center().x, (y0 + y1) * 0.5, zc),
					Vector3(box.size.x, y1 - y0, thickness), mat)
	# средняя полоса — куски между проёмами
	var xs: Array = [box.position.x]
	for h in holes:
		var r2: Rect2 = h
		xs.append(r2.position.x)
		xs.append(r2.end.x)
	xs.append(box.end.x)
	xs.sort()
	for i in range(0, xs.size() - 1, 2):
		var x0: float = xs[i]
		var x1: float = xs[i + 1]
		if x1 - x0 > 0.01:
			_add_solid_box(body, Vector3((x0 + x1) * 0.5, (hole_y0 + hole_y1) * 0.5, zc),
					Vector3(x1 - x0, hole_y1 - hole_y0, thickness), mat)


func _add_solid_box(body: StaticBody3D, pos: Vector3, size: Vector3, mat: Material) -> void:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = mat
	mi.position = pos
	body.add_child(mi)
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(size)
	cs.position = pos
	body.add_child(cs)
