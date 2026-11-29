extends Node3D

## Точка входа. Собирает район, игрока и интерфейс.
## Служебные режимы: --selftest (проверка сборки в CI), --capture (скриншоты).

const BOOT_LOG_PATH := "user://boot.log"

var _boot_layer: CanvasLayer = null
var _boot_label: Label = null
var _boot_detail: Label = null
var _boot_file: FileAccess = null
var _boot_tail: Array = []
var _prev_fail := ""
var _device_info := ""

## Прошлый запуск не дошёл до игры — стартуем в облегчённом режиме.
var safe_mode := false

var city: CityBuilder
var player: Player
var hud: Hud
var world_env: WorldEnvironment
var sun: DirectionalLight3D
var fill: DirectionalLight3D


func _ready() -> void:
	_init_boot_log()
	_setup_environment()

	player = Player.new()
	player.name = "Player"
	add_child(player)

	hud = Hud.new()
	hud.name = "Hud"
	hud.player = player
	add_child(hud)
	player.hud = hud
	hud.look_delta.connect(_on_look_delta)

	_build_boot_overlay()
	await _boot()

	_handle_dev_args()


func _boot() -> void:
	await get_tree().process_frame
	# На Android используем процедурный подъезд и облегчённое окружение.
	var adapter := RenderingServer.get_video_adapter_name().to_lower()
	var lite := (safe_mode or OS.has_feature("android")
			or adapter.contains("powervr") or _has_user_arg("--lite"))
	EntranceTower.use_lite = lite
	GUtil.use_lite_materials = lite
	if lite:
		sun.shadow_enabled = false
		get_viewport().scaling_3d_scale = 0.75
	_mark("BOOT подъезд: " + ("лёгкий (боксы)" if lite else "модуль soviet_entrance"))
	city = CityBuilder.new()
	city.name = "City"
	city.player = player
	city.hud = hud
	add_child(city)
	city.safe_mode = safe_mode
	city.use_lite_models = lite
	city.build_progress.connect(_on_build_progress)
	await city.build_city_async()

	player.global_position = city.spawn_position
	player.set_look(city.spawn_yaw, 0.0)

	if not hud.touch_mode:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	_setup_ambience()
	hud.show_message("Двор советского района. Подойди к подъезду, открой дверь, вызови лифт.\nНа верхнем этаже — люк на тех-этаж, из него дверь на кровлю.", 9.0)
	_hide_boot_overlay()
	_mark("BOOT game ready ms=%s" % str(city.stats.get("build_ms", 0)))
	print("BOOT done ms=%d towers_built=%s safe=%s" % [city.stats.get("build_ms", 0), str(city.stats.get("towers_built", 0)), str(safe_mode)])
	if safe_mode:
		hud.show_message("Безопасный режим: прошлый запуск не дошёл до игры, поэтому карта района отключена.\nИграть можно: двор, подъезд, лифт, люк, кровля.", 10.0)


## Журнал загрузки в `user://boot.log`. Пишем и сбрасываем на диск после
## каждой отметки: если приложение убьют, на следующем запуске видно, на чём.
## Отметки же показываются на экране загрузки — по фото уже всё понятно.
func _init_boot_log() -> void:
	_device_info = _describe_device()
	var args := OS.get_cmdline_user_args()
	var dev := false
	for a in args:
		if a == "--selftest" or a == "--walktest" or a == "--capture":
			dev = true
	var prev := ""
	if FileAccess.file_exists(BOOT_LOG_PATH):
		var f := FileAccess.open(BOOT_LOG_PATH, FileAccess.READ)
		if f != null:
			prev = f.get_as_text()
			f.close()
	var lines: PackedStringArray = prev.split("\n", false)
	var start := -1
	for i in lines.size():
		if lines[i].find("BOOT start") >= 0:
			start = i
	var reached := false
	for i in range(maxi(start, 0), lines.size()):
		if lines[i].find("BOOT game ready") >= 0:
			reached = true
	if not dev and start >= 0 and not reached:
		safe_mode = true
		_prev_fail = str(lines[lines.size() - 1]) if lines.size() > 0 else "(пусто)"
	_boot_file = FileAccess.open(BOOT_LOG_PATH, FileAccess.WRITE)
	_mark("BOOT start %s%s" % [_device_info, " [БЕЗОПАСНЫЙ РЕЖИМ]" if safe_mode else ""])
	if safe_mode:
		_mark("BOOT прошлый запуск оборвался: " + _prev_fail)


func _has_user_arg(flag: String) -> bool:
	for a in OS.get_cmdline_user_args():
		if a == flag:
			return true
	return false


func _describe_device() -> String:
	var mem := OS.get_memory_info()
	var phys := int(mem.get("physical", 0)) / 1048576
	var free := int(mem.get("free", 0)) / 1048576
	var gpu := RenderingServer.get_video_adapter_name()
	var api := "GL" if RenderingServer.get_current_rendering_method() == "gl_compatibility" else "VX"
	return "%s %s · RAM %d/%d МБ · %s (%s)" % [OS.get_name(), OS.get_model_name(), free, phys, gpu, api]


func _mark(text: String) -> void:
	var video := int(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)) / 1048576
	var ram := int(OS.get_static_memory_usage()) / 1048576
	var line := "%d мс · %s · ОЗУ %d МБ · видео %d МБ" % [Time.get_ticks_msec(), text, ram, video]
	print("BOOTLOG ", line)
	_boot_tail.append(line)
	if _boot_tail.size() > 3:
		_boot_tail.pop_front()
	if _boot_file != null:
		_boot_file.store_line(line)
		_boot_file.flush()
	_update_boot_detail()


func _update_boot_detail() -> void:
	if _boot_detail == null:
		return
	var text := "\n".join(PackedStringArray(_boot_tail))
	if safe_mode:
		text = "Прошлый запуск упал на: " + _prev_fail + "\n" + text + "\nБезопасный режим: карта района отключена"
	else:
		text += "\n" + _device_info
	_boot_detail.text = text


func _build_boot_overlay() -> void:
	var cl := CanvasLayer.new()
	cl.name = "Boot"
	cl.layer = 20
	add_child(cl)
	var bg := ColorRect.new()
	bg.color = Color(0.05, 0.06, 0.08, 1.0)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(bg)
	var title := Label.new()
	title.text = "ROOFTEST"
	title.set_anchors_preset(Control.PRESET_CENTER_TOP)
	title.position = Vector2(-300, 150)
	title.size = Vector2(600, 60)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 42)
	title.add_theme_color_override("font_color", Color(0.9, 0.88, 0.8))
	cl.add_child(title)
	_boot_label = Label.new()
	_boot_label.text = "Загрузка…"
	_boot_label.set_anchors_preset(Control.PRESET_CENTER)
	_boot_label.position = Vector2(-300, 0)
	_boot_label.size = Vector2(600, 40)
	_boot_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_boot_label.add_theme_font_size_override("font_size", 20)
	_boot_label.add_theme_color_override("font_color", Color(0.8, 0.85, 0.95))
	cl.add_child(_boot_label)

	_boot_detail = Label.new()
	_boot_detail.text = ""
	_boot_detail.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_boot_detail.position = Vector2(14, -96)
	_boot_detail.size = Vector2(1200, 88)
	_boot_detail.add_theme_font_size_override("font_size", 13)
	_boot_detail.add_theme_color_override("font_color", Color(0.62, 0.7, 0.82))
	_boot_detail.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(_boot_detail)
	_boot_layer = cl
	_update_boot_detail()


func _on_build_progress(step: String, percent: int, _total: int) -> void:
	if _boot_label != null:
		_boot_label.text = "%s… %d%%" % [step, percent]
	_mark("%s %d%%" % [step, percent])


func _hide_boot_overlay() -> void:
	if _boot_layer != null and is_instance_valid(_boot_layer):
		_boot_layer.queue_free()
		_boot_layer = null
		_boot_label = null


func _setup_ambience() -> void:
	var amb := AudioStreamPlayer.new()
	amb.name = "Ambience"
	amb.stream = Sfx.loop_stream("ambience_city")
	amb.volume_db = -20.0
	add_child(amb)
	if amb.stream != null:
		amb.play()


func _on_look_delta(rel: Vector2) -> void:
	if player != null:
		player.apply_touch_look(rel)


func _setup_environment() -> void:
	world_env = WorldEnvironment.new()
	world_env.name = "WorldEnvironment"
	var e := Environment.new()
	e.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.22, 0.30, 0.46)
	sky_mat.sky_horizon_color = Color(0.72, 0.68, 0.60)
	sky_mat.ground_bottom_color = Color(0.14, 0.14, 0.15)
	sky_mat.ground_horizon_color = Color(0.55, 0.52, 0.47)
	sky_mat.sun_angle_max = 18.0
	sky.sky_material = sky_mat
	e.sky = sky
	e.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	e.ambient_light_energy = 0.85
	e.ambient_light_sky_contribution = 1.0
	e.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	e.tonemap_exposure = 1.05
	e.fog_enabled = true
	e.fog_light_color = Color(0.66, 0.66, 0.68)
	e.fog_light_energy = 0.7
	e.fog_density = 0.0016
	e.fog_sky_affect = 0.35
	e.ssao_enabled = false
	world_env.environment = e
	add_child(world_env)

	sun = DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-38, 132, 0)
	sun.light_energy = 1.15
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
	sun.light_color = Color(1.0, 0.94, 0.83)
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 110.0
	sun.shadow_enabled = not safe_mode
	add_child(sun)

	fill = DirectionalLight3D.new()
	fill.name = "Fill"
	fill.rotation_degrees = Vector3(-18, -50, 0)
	fill.light_energy = 0.22
	fill.light_color = Color(0.70, 0.78, 0.95)
	fill.shadow_enabled = false
	add_child(fill)


func _handle_dev_args() -> void:
	var args: Array = []
	args.append_array(OS.get_cmdline_args())
	args.append_array(OS.get_cmdline_user_args())
	if args.has("--selftest"):
		_run_selftest()
	elif args.has("--capture"):
		_run_capture()
	elif args.has("--walktest"):
		_run_walktest()


func _run_selftest() -> void:
	print("SELFTEST start")
	await city.build_all_towers()
	city.build_all_decor()
	print("SELFTEST buildings=%d towers=%d" % [city.buildings.size(), city.towers.size()])
	var ok := true
	if city.towers.size() != 4:
		push_error("SELFTEST: ожидалось 4 подъезда")
		ok = false
	for t in city.towers:
		var tower: EntranceTower = t
		if tower.elevator == null:
			push_error("SELFTEST: у башни нет лифта")
			ok = false
			continue
		print("SELFTEST tower floors=%d elevator_floors=%d ceiling_z=%.2f roof_z=%.2f" % [
			tower.floors, tower.elevator.floors, tower.ceiling_z, tower.roof_z])
		if tower.elevator.floors != 9:
			ok = false
	print("SELFTEST roof_cut=%s" % str(city.stats.get("roof_triangles_cut", 0)))
	var snd_names := ["step_1", "step_2", "step_3", "door_creak", "door_slam", "lift_ding",
			"lift_motor", "lift_slide", "hatch_clang", "click", "ambience_city"]
	var snd_ok := 0
	for nm in snd_names:
		if Sfx.stream(nm) != null:
			snd_ok += 1
	print("SELFTEST audio=%d/%d" % [snd_ok, snd_names.size()])
	if snd_ok != snd_names.size():
		push_error("SELFTEST: не все звуки импортированы")
		ok = false
	var amb := Sfx.loop_stream("ambience_city") as AudioStreamWAV
	if amb == null or amb.loop_mode != AudioStreamWAV.LOOP_FORWARD or amb.loop_end <= 0:
		push_error("SELFTEST: эмбиент не зацикливается")
		ok = false
	else:
		print("SELFTEST ambience_loop end=%d" % amb.loop_end)
	print("SELFTEST spawn=%s" % str(city.spawn_position))
	print("SELFTEST args=%s" % str(OS.get_cmdline_args()))
	print("SELFTEST ok" if ok else "SELFTEST FAILED")
	await get_tree().process_frame
	get_tree().quit(0 if ok else 1)


func _run_capture() -> void:
	var dir := OS.get_environment("CAPTURE_DIR")
	if dir == "":
		dir = "res://captures"
	if dir.begins_with("res://"):
		dir = ProjectSettings.globalize_path(dir)
	DirAccess.make_dir_recursive_absolute(dir)
	print("CAPTURE dir=%s" % dir)

	await city.build_all_towers()
	city.build_all_decor()
	if city.towers.is_empty():
		print("CAPTURE нет башен")
		get_tree().quit(1)
		return
	var tower: EntranceTower = city.towers[1]
	var elev := tower.elevator
	# Ставим лифт на 5-й этаж и открываем двери, чтобы проверить шахту.
	elev.cabin.position.z = elev.level_z(5) + Elevator.CABIN_OFFSET
	elev.current_floor = 5
	elev.target_floor = 5
	elev.toggle_doors()

	await get_tree().create_timer(1.4).timeout
	var rz: float = tower.roof_z
	var poses := [
		{"n": "01_street", "p": Vector3(-682.5, 0.5, -747.0), "target": Vector3(-682.5, 3.4, -763.0)},
		{"n": "02_entrance", "p": Vector3(-682.5, 0.5, -756.5), "target": Vector3(-682.5, 2.0, -763.4)},
		{"n": "03_lobby", "p": _mp(tower, Vector3(0.0, -3.1, 0.0)), "target": _mp(tower, Vector3(0.2, 0.6, 1.5))},
		{"n": "04_lift_landing", "p": _mp(tower, Vector3(-1.6, -2.7, 11.2)), "target": _mp(tower, Vector3(-1.6, -1.9, 12.3))},
		{"n": "05_cabin", "p": _mp(tower, Vector3(-1.6, -0.75, 11.24)), "target": _mp(tower, Vector3(-1.6, -1.75, 12.5))},
		{"n": "06_stairs", "p": _mp(tower, Vector3(0.7, 2.3, 11.2)), "target": _mp(tower, Vector3(-0.4, -1.2, 13.2))},
		{"n": "07_top_hatch", "p": _mp(tower, Vector3(0.5, 0.7, 22.4)), "target": _mp(tower, Vector3(1.5, 1.6, 24.9))},
		{"n": "08_tech_floor", "p": _mp(tower, Vector3(1.5, 0.9, rz + 0.02)), "target": _mp(tower, Vector3(1.55, 2.9, rz + 1.3))},
		{"n": "09_roof_house", "p": _mp(tower, Vector3(1.6, 4.8, rz + 0.02)), "target": _mp(tower, Vector3(1.6, 2.95, rz + 1.2))},
		{"n": "10_roof", "p": _mp(tower, Vector3(-1.6, -4.2, rz + 0.02)), "target": _mp(tower, Vector3(-1.6, 6.0, rz + 0.5))},
		{"n": "11_roof_air", "p": Vector3(-652.0, 44.0, -734.0), "target": Vector3(-676.0, 26.5, -772.0)},
		{"n": "12_building", "p": Vector3(-702.0, 26.0, -729.0), "target": Vector3(-676.0, 14.0, -770.0)},
		{"n": "13_district", "p": Vector3(-598.0, 72.0, -686.0), "target": Vector3(-680.0, 18.0, -792.0)},
	]
	for pose in poses:
		player.frozen = true
		player.global_position = pose.p
		player.velocity = Vector3.ZERO
		var aim: Vector3 = (pose["target"] as Vector3) - (pose.p + Vector3.UP * Player.EYE_HEIGHT)
		var yaw := rad_to_deg(atan2(-aim.x, -aim.z))
		var pitch := rad_to_deg(atan2(aim.y, Vector2(aim.x, aim.z).length()))
		player.set_look(yaw, pitch)
		for i in range(8):
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var img: Image = get_viewport().get_texture().get_image()
		if img != null:
			var path: String = dir.path_join(str(pose.n) + ".png")
			var err: int = img.save_png(path)
			print("CAPTURE %s err=%d" % [path, err])
	player.frozen = false
	print("CAPTURE done")
	await get_tree().process_frame
	get_tree().quit(0)


func _mp(tower: EntranceTower, module_point: Vector3) -> Vector3:
	return tower.global_transform * module_point

## ---------------------------------------------------------------------------
## Сквозная проверка геймплея: дверь подъезда -> лифт -> 9-й этаж -> люк ->
## лестница -> тех-этаж -> дверь на кровлю -> кровля.
## ---------------------------------------------------------------------------

var _walk_fail := 0


func _check(cond: bool, msg: String) -> void:
	if cond:
		print("WALK ok: %s" % msg)
	else:
		_walk_fail += 1
		print("WALK FAIL: %s" % msg)


func _wait_frames(n: int) -> void:
	for i in range(n):
		await get_tree().physics_frame


func _wait_seconds(t: float) -> void:
	await get_tree().create_timer(t).timeout


func _place(p: Vector3, yaw: float, pitch: float) -> void:
	player.frozen = false
	player.velocity = Vector3.ZERO
	player.global_position = p
	player.set_look(yaw, pitch)


func _collect_interactables(n: Node, out: Array) -> void:
	if n is Interactable:
		out.append(n)
	for c in n.get_children():
		_collect_interactables(c, out)


func _pick_interactable(substr: String, near: Vector3, max_dist: float) -> Interactable:
	var all: Array = []
	_collect_interactables(self, all)
	var needle := substr.to_lower()
	var best: Interactable = null
	var best_d := max_dist
	for it in all:
		var inter: Interactable = it
		if not inter.enabled:
			continue
		if str(inter.get_prompt()).to_lower().find(needle) < 0:
			continue
		var d: float = inter.global_position.distance_to(near)
		if d < best_d:
			best_d = d
			best = inter
	return best


func _ray_hit(from: Vector3, to: Vector3, mask: int) -> Dictionary:
	var q := PhysicsRayQueryParameters3D.create(from, to)
	q.collision_mask = mask
	q.collide_with_areas = false
	q.collide_with_bodies = true
	return get_world_3d().direct_space_state.intersect_ray(q)


func _ray_info(from: Vector3, to: Vector3, mask: int) -> String:
	var hit := _ray_hit(from, to, mask)
	if hit.is_empty():
		return "none"
	var c: Object = hit.get("collider")
	var nm := "?"
	if c is Node:
		nm = str((c as Node).get_path())
	return "%s @ %s" % [nm, str(hit["position"])]


func _column_report(center: Vector3, label: String) -> void:
	print("WALK column[%s] center=%s" % [label, str(center)])
	var probe := AABB(center - Vector3(0.9, 0.2, 0.9), Vector3(1.8, 5.0, 1.8))
	var meshes: Array = GUtil.collect_meshes(city.playable_root)
	for m in meshes:
		var mi: MeshInstance3D = m
		if not mi.is_visible_in_tree():
			continue
		var ab: AABB = mi.global_transform * mi.get_aabb()
		if ab.intersects(probe):
			print("WALK  mesh %s aabb=%s" % [str(mi.name), str(ab)])


func _door_debug(tgt: Node) -> void:
	var hd: Node = tgt.get_parent()
	if hd == null:
		print("WALK door dbg нет родителя")
		return
	var leaf: Node3D = hd.get("leaf") as Node3D
	print("WALK door dbg is_open=%s busy=%s anim=%.2f leaf_ry=%.3f in_tree=%s processing=%s" % [
			str(hd.get("is_open")), str(hd.get("_busy")), float(hd.get("anim_time")),
			leaf.rotation.y if leaf != null else 0.0,
			str(hd.is_inside_tree()), str(hd.is_processing())])


func _run_walktest() -> void:
	print("WALK start")
	_walk_fail = 0
	await city.build_all_towers()
	city.build_all_decor()
	await _wait_frames(4)
	var tower: EntranceTower = city.towers[1]
	var elev: Elevator = tower.elevator
	var tower_p: Vector3 = tower.global_position

	# --- 1. Дверь подъезда: наведение взглядом и открытие
	# Стоим строго напротив левой створки: зоны внимания створок стыкуются
	# около x=-682.5, и проверочный луч должен смотреть в ту же створку,
	# которую открывает игрок.
	_place(Vector3(-683.1, 0.55, -760.2), 0.0, 0.0)
	await _wait_frames(6)
	var tgt: Node = player.get_target()
	var prompt := "" if tgt == null else str(tgt.get_prompt())
	print("WALK street target=%s prompt=%s" % ["null" if tgt == null else str(tgt.name), prompt])
	_check(prompt.to_lower().find("дверь подъезда") >= 0, "наведение на дверь подъезда")
	print("WALK door ray before=%s" % _ray_info(Vector3(-683.0, 1.9, -761.4), Vector3(-683.0, 1.9, -764.2), 1))
	var blocked_before: bool = not _ray_hit(Vector3(-683.0, 1.9, -761.4), Vector3(-683.0, 1.9, -764.2), 1).is_empty()
	print("WALK door pre-use ui_mode=%s target=%s" % [str(player.ui_mode), str(tgt.get_path())])
	player.interact_now()
	await _wait_frames(3)
	_door_debug(tgt)
	await _wait_seconds(1.2)
	_door_debug(tgt)
	print("WALK door ray after=%s" % _ray_info(Vector3(-683.0, 1.9, -761.4), Vector3(-683.0, 1.9, -764.2), 1))
	var door_open := _ray_hit(Vector3(-683.0, 1.9, -761.4), Vector3(-683.0, 1.9, -764.2), 1).is_empty()
	_check(blocked_before, "дверь до открытия перекрывала проём")
	_check(door_open, "после открытия проём свободен")
	var used_door: Node = tgt.get_parent()
	_check(used_door != null and bool(used_door.get("is_open")), "створка открылась по действию игрока")

	# --- 2. Вход в тамбур и кнопка вызова лифта
	_place(Vector3(-682.5, 1.25, -764.6), 0.0, 0.0)
	await _wait_frames(4)
	var btn := _pick_interactable("вызвать лифт (1 ", player.global_position, 6.0)
	_check(btn != null, "кнопка вызова лифта найдена")
	if btn != null:
		print("WALK button prompt=%s" % btn.get_prompt())
		btn.use(player)
	await _wait_frames(8)
	_check(elev.doors_open, "лифт на 1-м этаже открыл двери")

	# --- 3. Кабина и панель этажей
	_place(Vector3(-684.1, 1.06, -766.4), 180.0, 0.0)
	await _wait_frames(8)
	_check(elev.is_in_cabin(player), "игрок внутри кабины")
	var panel := _pick_interactable("панель лифта", player.global_position, 5.0)
	_check(panel != null, "панель этажей найдена")
	if panel != null:
		panel.use(player)
		await _wait_frames(3)
		_check(player.ui_mode, "панель этажей открылась")
		elev.request_floor(9)
		hud.close_lift_panel()
	var y_before: float = player.global_position.y
	var arrived := false
	for i in range(1200):
		await get_tree().physics_frame
		if not elev.moving and elev.current_floor == 9:
			arrived = true
			break
	_check(arrived, "лифт доехал до 9-го этажа")
	await _wait_seconds(1.2)
	var rise: float = player.global_position.y - y_before
	print("WALK lift rise=%.2f y=%.2f" % [rise, player.global_position.y])
	_check(rise > 20.0 and rise < 23.0, "игрок поднялся вместе с кабиной")
	_check(elev.doors_open, "двери на 9-м этаже открыты")

	# --- 3b. Выход из кабины на площадку 9-го этажа
	_place(tower.global_transform * Vector3(-1.6, -0.75, 22.44), 180.0, 0.0)
	await _wait_frames(4)
	Input.action_press("move_forward")
	await _wait_seconds(1.3)
	Input.action_release("move_forward")
	await _wait_seconds(0.5)
	var exit_cols := ""
	for ci in range(mini(3, player.get_slide_collision_count())):
		var sc2: KinematicCollision3D = player.get_slide_collision(ci)
		var cn: Object = sc2.get_collider()
		exit_cols += " [%s n=%s p=%s]" % [str((cn as Node).get_path() if cn is Node else cn),
				str(sc2.get_normal().snapped(Vector3(0.01, 0.01, 0.01))), str(sc2.get_position().snapped(Vector3(0.01, 0.01, 0.01)))]
	print("WALK exit_cabin in_cabin=%s y=%.2f pos=%s cols=%s" % [str(elev.is_in_cabin(player)),
			player.global_position.y, str(player.global_position), exit_cols])
	_check(not elev.is_in_cabin(player), "игрок вышел из кабины")
	_check(absf(player.global_position.y - 23.6) < 0.3, "игрок стоит на площадке 9-го этажа")

	# --- 4. Выход на площадку, люк
	_place(tower.global_transform * Vector3(0.6, 0.7, 22.4), 0.0, 0.0)
	await _wait_frames(6)
	var hatch := _pick_interactable("люк", player.global_position, 6.0)
	_check(hatch != null, "люк найден")
	if hatch != null:
		print("WALK hatch prompt=%s" % hatch.get_prompt())
		hatch.use(player)
	await _wait_seconds(1.6)

	# --- 5. Лестница: подъём на тех-этаж (проверяет проём в перекрытии и кровле)
	_place(tower.global_transform * Vector3(1.5, 1.7, 22.45), 0.0, 0.0)
	await _wait_frames(6)
	_check(player.get("_ladder_contacts") > 0, "зона лестницы сработала")
	var lid := tower.model.get_node_or_null("Hatch")
	if lid is HingeDoor:
		print("WALK hatch is_open=%s hinge=%s" % [str((lid as HingeDoor).is_open), str((lid as Node3D).global_position)])
	var up_from: Vector3 = tower.global_transform * Vector3(1.5, 1.7, 22.6)
	print("WALK hatch hole rect=%s" % str(tower.get_roof_hole_rect()))
	print("WALK up ray center=%s" % _ray_info(up_from, up_from + Vector3.UP * 6.0, 1))
	Input.action_press("move_forward")
	for step in range(3):
		await _wait_seconds(0.8)
		var cols := ""
		for ci in range(player.get_slide_collision_count()):
			var sc: KinematicCollision3D = player.get_slide_collision(ci)
			var col_node: Object = sc.get_collider()
			cols += " [%s n=%s p=%s]" % [str(sc.get_collider().get_path() if col_node is Node else col_node),
					str(sc.get_normal().snapped(Vector3(0.01, 0.01, 0.01))), str(sc.get_position().snapped(Vector3(0.01, 0.01, 0.01)))]
		print("WALK climb t=%.1f y=%.2f contacts=%d on_floor=%s cols=%s" % [0.8 * (step + 1),
				player.global_position.y, player.get("_ladder_contacts"), str(player.is_on_floor()), cols])
	Input.action_release("move_forward")
	await _wait_seconds(1.6)
	var y_top: float = player.global_position.y
	print("WALK ladder y=%.2f (пол тех-этажа %.2f)" % [y_top, tower.global_position.y + tower.roof_z])
	print("WALK ladder pos=%s below=%s" % [str(player.global_position),
			_ray_info(player.global_position + Vector3.UP * 0.2, player.global_position + Vector3.DOWN * 1.5, 1)])
	_check(y_top > tower.global_position.y + tower.roof_z - 0.25, "игрок поднялся на тех-этаж")

	# --- 6. Дверь на кровлю и выход на кровлю
	var roof_door := _pick_interactable("кровлю", player.global_position, 6.0)
	_check(roof_door != null, "дверь на кровлю найдена")
	if roof_door != null:
		print("WALK roof door prompt=%s" % roof_door.get_prompt())
		roof_door.use(player)
	await _wait_seconds(1.6)
	var roof_hinge := tower.model.get_node_or_null("RoofExitDoor")
	if roof_hinge is HingeDoor:
		_check((roof_hinge as HingeDoor).is_open, "дверь на кровлю открылась")
	_place(tower.global_transform * Vector3(1.55, 2.55, tower.roof_z + 0.02), 0.0, 0.0)
	await _wait_frames(4)
	Input.action_press("move_forward")
	for i in range(6):
		await _wait_seconds(0.3)
	Input.action_release("move_forward")
	await _wait_seconds(0.8)
	var module_y: float = tower.global_position.z - player.global_position.z
	print("WALK roof module_y=%.2f (стена будки 3.00)" % module_y)
	_check(module_y > 3.15, "игрок вышел из будки на кровлю")
	var on_roof_pos := player.global_position
	print("WALK roof pos=%s below=%s" % [str(on_roof_pos),
			_ray_info(on_roof_pos + Vector3.UP * 0.1, on_roof_pos + Vector3.DOWN * 0.6, 1)])
	_check(on_roof_pos.y > tower.global_position.y + tower.roof_z - 0.2, "игрок на поверхности кровли")
	_check(_ray_hit(on_roof_pos + Vector3.UP * 3.0, on_roof_pos + Vector3.DOWN * 6.0, 1).size() > 0, "под игроком твёрдая кровля")

	print("WALK failures=%d" % _walk_fail)
	print("WALK done" if _walk_fail == 0 else "WALK FAILED")
	await get_tree().process_frame
	get_tree().quit(0 if _walk_fail == 0 else 1)
