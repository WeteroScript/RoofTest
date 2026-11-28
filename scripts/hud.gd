class_name Hud
extends CanvasLayer

## Интерфейс: прицел, подсказки взаимодействия, виртуальный стик и свайп
## для Android, кнопки «действие»/«прыжок», панель лифта.

signal look_delta(rel: Vector2)

var player: Player
var touch_mode := false
var move_vector := Vector2.ZERO

var _prompt: Label
var _msg: Label
var _msg_timer := 0.0
var _crosshair: ColorRect
var _joy_base: Panel
var _joy_knob: Panel
var _btn_action: Button
var _btn_jump: Button
var _panel: PanelContainer
var _panel_grid: GridContainer
var _panel_status: Label
var _elevator: Elevator

var _joy_index := -1
var _look_index := -1
var _joy_center := Vector2.ZERO
var _joy_radius := 92.0
var _diag: Label
var _diag_timer := 0.0


func _ready() -> void:
	layer = 10
	touch_mode = DisplayServer.is_touchscreen_available() or OS.has_feature("mobile")

	var root := Control.new()
	root.name = "Root"
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)

	_crosshair = ColorRect.new()
	_crosshair.color = Color(1, 1, 1, 0.75)
	_crosshair.custom_minimum_size = Vector2(4, 4)
	_crosshair.size = Vector2(4, 4)
	_crosshair.set_anchors_preset(Control.PRESET_CENTER)
	_crosshair.position = Vector2(-2, -2)
	_crosshair.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_crosshair)

	_prompt = Label.new()
	_prompt.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_prompt.position = Vector2(-320, -170)
	_prompt.size = Vector2(640, 60)
	_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_prompt.add_theme_font_size_override("font_size", 22)
	_prompt.add_theme_color_override("font_color", Color(1, 0.95, 0.82))
	_prompt.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	_prompt.add_theme_constant_override("outline_size", 6)
	_prompt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_prompt)

	_msg = Label.new()
	_msg.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_msg.position = Vector2(-420, 26)
	_msg.size = Vector2(840, 90)
	_msg.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_msg.add_theme_font_size_override("font_size", 20)
	_msg.add_theme_color_override("font_color", Color(0.92, 0.96, 1.0))
	_msg.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	_msg.add_theme_constant_override("outline_size", 5)
	_msg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_msg)

	_diag = Label.new()
	_diag.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_diag.position = Vector2(8, -26)
	_diag.size = Vector2(520, 20)
	_diag.add_theme_font_size_override("font_size", 12)
	_diag.add_theme_color_override("font_color", Color(0.85, 0.9, 1.0, 0.55))
	_diag.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
	_diag.add_theme_constant_override("outline_size", 3)
	_diag.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_diag)

	if touch_mode:
		_build_touch_controls(root)
	_build_lift_panel(root)


func _build_touch_controls(root: Control) -> void:
	_joy_base = Panel.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(1, 1, 1, 0.10)
	sb.set_corner_radius_all(100)
	sb.border_color = Color(1, 1, 1, 0.25)
	sb.set_border_width_all(2)
	_joy_base.add_theme_stylebox_override("panel", sb)
	_joy_base.size = Vector2(180, 180)
	_joy_base.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_joy_base.position = Vector2(40, -220)
	_joy_base.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_joy_base)

	_joy_knob = Panel.new()
	var sk := StyleBoxFlat.new()
	sk.bg_color = Color(1, 1, 1, 0.35)
	sk.set_corner_radius_all(45)
	_joy_knob.add_theme_stylebox_override("panel", sk)
	_joy_knob.size = Vector2(76, 76)
	_joy_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_joy_base.add_child(_joy_knob)
	_joy_knob.position = Vector2(52, 52)

	_btn_action = _touch_button("ДЕЙСТВИЕ", Vector2(150, 150), Color(0.95, 0.78, 0.35, 0.25))
	_btn_action.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_btn_action.position = Vector2(-200, -220)
	_btn_action.pressed.connect(_on_action)
	root.add_child(_btn_action)

	_btn_jump = _touch_button("ПРЫЖОК", Vector2(110, 110), Color(0.55, 0.75, 1.0, 0.22))
	_btn_jump.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_btn_jump.position = Vector2(-330, -180)
	_btn_jump.pressed.connect(_on_jump)
	root.add_child(_btn_jump)


func _touch_button(text: String, size: Vector2, tint: Color) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = size
	b.size = size
	b.focus_mode = Control.FOCUS_NONE
	var sb := StyleBoxFlat.new()
	sb.bg_color = tint
	sb.set_corner_radius_all(int(size.x * 0.5))
	sb.border_color = Color(1, 1, 1, 0.35)
	sb.set_border_width_all(2)
	b.add_theme_stylebox_override("normal", sb)
	b.add_theme_stylebox_override("hover", sb)
	b.add_theme_stylebox_override("pressed", sb)
	b.add_theme_font_size_override("font_size", 16)
	return b


func _build_lift_panel(root: Control) -> void:
	_panel = PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.09, 0.10, 0.12, 0.95)
	sb.set_corner_radius_all(10)
	sb.set_content_margin_all(18)
	sb.border_color = Color(0.85, 0.78, 0.55, 0.55)
	sb.set_border_width_all(1)
	_panel.add_theme_stylebox_override("panel", sb)
	_panel.set_anchors_preset(Control.PRESET_CENTER)
	_panel.position = Vector2(-190, -240)
	_panel.custom_minimum_size = Vector2(380, 0)
	_panel.visible = false
	root.add_child(_panel)

	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 10)
	_panel.add_child(vb)

	var title := Label.new()
	title.text = "ПАНЕЛЬ ЛИФТА"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 20)
	title.add_theme_color_override("font_color", Color(0.96, 0.9, 0.72))
	vb.add_child(title)

	_panel_grid = GridContainer.new()
	_panel_grid.columns = 4
	_panel_grid.add_theme_constant_override("h_separation", 8)
	_panel_grid.add_theme_constant_override("v_separation", 8)
	vb.add_child(_panel_grid)

	_panel_status = Label.new()
	_panel_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_panel_status.add_theme_font_size_override("font_size", 15)
	_panel_status.add_theme_color_override("font_color", Color(0.8, 0.86, 0.95))
	vb.add_child(_panel_status)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	vb.add_child(row)

	var doors_btn := Button.new()
	doors_btn.text = "Двери"
	doors_btn.pressed.connect(_on_doors_pressed)
	row.add_child(doors_btn)

	var close_btn := Button.new()
	close_btn.text = "Закрыть"
	close_btn.pressed.connect(close_lift_panel)
	row.add_child(close_btn)


func open_lift_panel(elevator: Elevator) -> void:
	if _panel == null or elevator == null:
		return
	_elevator = elevator
	for c in _panel_grid.get_children():
		c.queue_free()
	for f in range(elevator.floors, 0, -1):
		var b := Button.new()
		b.text = str(f)
		b.custom_minimum_size = Vector2(62, 52)
		b.focus_mode = Control.FOCUS_NONE
		if f == elevator.current_floor:
			b.modulate = Color(1.0, 0.9, 0.55)
		b.pressed.connect(_on_floor_pressed.bind(f))
		_panel_grid.add_child(b)
	_panel.visible = true
	_update_panel_status()
	if player != null:
		player.ui_mode = true
	if touch_mode == false:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func close_lift_panel() -> void:
	if _panel != null:
		_panel.visible = false
	if player != null:
		player.ui_mode = false
	if touch_mode == false:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _update_panel_status() -> void:
	if _panel_status == null:
		return
	if _elevator == null:
		_panel_status.text = ""
		return
	_panel_status.text = "%s\nэтажей: %d" % [_elevator.status_text(), _elevator.floors]


func set_prompt(text: String) -> void:
	if _prompt == null:
		return
	if _prompt.text == text:
		return
	_prompt.text = text


func show_message(text: String, seconds: float = 6.0) -> void:
	if _msg == null:
		return
	_msg.text = text
	_msg_timer = seconds
	_msg.modulate.a = 1.0


func _process(delta: float) -> void:
	_diag_timer += delta
	if _diag != null and _diag_timer > 0.7:
		_diag_timer = 0.0
		_diag.text = "FPS %d · узлов %d · %.0f МБ · нитей %d" % [
				int(Performance.get_monitor(Performance.TIME_FPS)),
				int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)),
				Performance.get_monitor(Performance.MEMORY_STATIC) / 1048576.0,
				int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))]

	if _msg_timer > 0.0:
		_msg_timer -= delta
		if _msg_timer < 1.0:
			_msg.modulate.a = clampf(_msg_timer, 0.0, 1.0)
		if _msg_timer <= 0.0:
			_msg.text = ""
	if _panel != null and _panel.visible and _elevator != null:
		_update_panel_status()


func _on_action() -> void:
	if player != null:
		player.interact_now()


func _on_doors_pressed() -> void:
	if _elevator != null:
		_elevator.toggle_doors()
	_update_panel_status()


func _on_floor_pressed(f: int) -> void:
	if _elevator != null:
		_elevator.request_floor(f)
	_update_panel_status()


func _on_jump() -> void:
	if player == null:
		return
	player.velocity.y = Player.JUMP_SPEED


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if _panel != null and _panel.visible:
			close_lift_panel()
		elif player != null:
			player.interact_now()


func _input(event: InputEvent) -> void:
	if not touch_mode:
		return
	var vp_size: Vector2 = get_viewport().get_visible_rect().size
	if event is InputEventScreenTouch:
		var t := event as InputEventScreenTouch
		if t.pressed:
			if _joy_index == -1 and t.position.x < vp_size.x * 0.5 and t.position.y > vp_size.y * 0.45:
				_joy_index = t.index
				_joy_center = t.position
				_update_joy(t.position)
			elif _look_index == -1 and (_panel == null or not _panel.visible):
				_look_index = t.index
		else:
			if t.index == _joy_index:
				_joy_index = -1
				move_vector = Vector2.ZERO
				if player != null:
					player.move_input = Vector2.ZERO
				_joy_knob.position = Vector2(52, 52)
			elif t.index == _look_index:
				_look_index = -1
	elif event is InputEventScreenDrag:
		var d := event as InputEventScreenDrag
		if d.index == _joy_index:
			_update_joy(d.position)
		elif d.index == _look_index:
			look_delta.emit(d.relative)


func _update_joy(pos: Vector2) -> void:
	var delta := pos - _joy_center
	if delta.length() > _joy_radius:
		delta = delta.normalized() * _joy_radius
	move_vector = delta / _joy_radius
	if player != null:
		player.move_input = Vector2(move_vector.x, move_vector.y)
	if _joy_knob != null:
		_joy_knob.position = Vector2(52, 52) + delta * 0.55
