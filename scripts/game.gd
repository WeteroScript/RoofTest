extends Node3D

## Точка входа. Собирает район, игрока и интерфейс.
## Служебные режимы: --selftest (проверка сборки в CI), --capture (скриншоты).

var city: CityBuilder
var player: Player
var hud: Hud
var world_env: WorldEnvironment
var sun: DirectionalLight3D
var fill: DirectionalLight3D


func _ready() -> void:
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

	city = CityBuilder.new()
	city.name = "City"
	city.player = player
	city.hud = hud
	add_child(city)
	city.build_city()

	player.global_position = city.spawn_position
	player.set_look(city.spawn_yaw, 0.0)

	if not hud.touch_mode:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	hud.show_message("Двор советского района. Подойди к подъезду, открой дверь, вызови лифт.\nНа верхнем этаже — люк на тех-этаж, из него дверь на кровлю.", 9.0)

	_handle_dev_args()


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
	sun.light_color = Color(1.0, 0.94, 0.83)
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 220.0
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


func _run_selftest() -> void:
	print("SELFTEST start")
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

	var poses := [
		{"n": "01_street", "p": Vector3(-682.5, 0.5, -748.0), "yaw": 0.0, "pitch": 3.0},
		{"n": "02_entrance", "p": Vector3(-682.5, 0.6, -760.0), "yaw": 0.0, "pitch": 0.0},
		{"n": "03_lobby", "p": _mp(tower, Vector3(0.0, -3.1, 0.0)), "yaw": 0.0, "pitch": 0.0},
		{"n": "04_lift_landing", "p": _mp(tower, Vector3(-1.6, -2.6, 11.2)), "yaw": 0.0, "pitch": 0.0},
		{"n": "05_cabin", "p": _mp(tower, Vector3(-1.6, -0.8, 11.24)), "yaw": 180.0, "pitch": 0.0},
		{"n": "06_stairs", "p": _mp(tower, Vector3(0.5, 2.2, 11.2)), "yaw": 180.0, "pitch": -6.0},
		{"n": "07_top_hatch", "p": _mp(tower, Vector3(0.6, 0.9, 22.4)), "yaw": 0.0, "pitch": 26.0},
		{"n": "08_tech_floor", "p": _mp(tower, Vector3(1.5, 1.2, tower.roof_z + 0.02)), "yaw": 0.0, "pitch": -2.0},
		{"n": "09_roof", "p": _mp(tower, Vector3(-1.2, 3.9, tower.roof_z + 0.02)), "yaw": 180.0, "pitch": 0.0},
		{"n": "10_roof_air", "p": _mp(tower, Vector3(2.0, 9.0, tower.roof_z + 9.0)), "yaw": 12.0, "pitch": -38.0},
		{"n": "11_building", "p": Vector3(-660.0, 34.0, -735.0), "yaw": 14.0, "pitch": -18.0},
		{"n": "12_district", "p": Vector3(-640.0, 58.0, -700.0), "yaw": 20.0, "pitch": -28.0},
	]
	for pose in poses:
		player.frozen = true
		player.global_position = pose.p
		player.set_look(pose.yaw, pose.pitch)
		player.velocity = Vector3.ZERO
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
