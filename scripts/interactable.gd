class_name Interactable
extends StaticBody3D

## Невидимая "зона использования" на 4-м слое физики.
## Игрок наводится взглядом (RayCast3D) и жмёт «действие».
## Подпись динамическая: prompt_provider — Callable без аргументов,
## возвращающий строку (например «Открыть дверь» / «Закрыть дверь»).

signal used(player: Node)

var label := "Использовать"
var enabled := true
var prompt_provider: Callable = Callable()
var payload: Variant = null


static func create_box(center: Vector3, size: Vector3, text: String) -> Interactable:
	var it := Interactable.new()
	it.label = text
	it.collision_layer = 8
	it.collision_mask = 0
	var cs := CollisionShape3D.new()
	cs.shape = GUtil.box_shape(size)
	cs.position = center
	it.add_child(cs)
	return it


func get_prompt() -> String:
	if prompt_provider.is_valid():
		return str(prompt_provider.call())
	return label


func use(player: Node) -> void:
	if not enabled:
		return
	Sfx.play_3d(self, "click", global_position, -14.0, randf_range(0.95, 1.06), 8.0)
	used.emit(player)
