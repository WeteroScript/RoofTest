# Последний прогон CI

- run: 46184426761 / arena/0697b059-rooftest
- commit: 7dd2be1678838ffd28dd37bbccbb4da7023fcf1e

## import.log (хвост)
```
first_scan_filesystem: begin: Project initialization steps: 5
	first_scan_filesystem: step 0: Scanning file structure...
	first_scan_filesystem: step 1: Loading global class names...
	first_scan_filesystem: step 2: Verifying GDExtensions...
	first_scan_filesystem: step 3: Creating autoload scripts...
	first_scan_filesystem: step 4: Initializing plugins...
	first_scan_filesystem: step 5: Starting file scan...
first_scan_filesystem: end
update_scripts_classes: begin: Registering global classes... steps: 9
	update_scripts_classes: step 0: CityBuilder
	update_scripts_classes: step 1: Elevator
	update_scripts_classes: step 2: EntranceTower
	update_scripts_classes: step 3: 
	update_scripts_classes: step 4: HingeDoor
	update_scripts_classes: step 5: Hud
	update_scripts_classes: step 6: Interactable
	update_scripts_classes: step 7: Player
	update_scripts_classes: step 8: GUtil
update_scripts_classes: end
_update_scan_actions: begin: Scanning actions... steps: 14
	_update_scan_actions: step 0: city_map.glb
	_update_scan_actions: step 1: soviet_9_floor.glb
	_update_scan_actions: step 2: soviet_12_floor.glb
	_update_scan_actions: step 3: soviet_16_floor.glb
	_update_scan_actions: step 4: soviet_entrance.glb
	_update_scan_actions: step 5: aged_concrete_basecolor.png
	_update_scan_actions: step 6: aged_concrete_normal.png
	_update_scan_actions: step 7: old_green_door_paint_basecolor.png
	_update_scan_actions: step 8: old_green_door_paint_normal.png
	_update_scan_actions: step 9: painted_old_steel_basecolor.png
	_update_scan_actions: step 10: painted_old_steel_normal.png
	_update_scan_actions: step 11: roof_membrane_basecolor.png
	_update_scan_actions: step 12: roof_membrane_normal.png
	_update_scan_actions: step 13: icon.svg
_update_scan_actions: end
reimport: begin: (Re)Importing Assets steps: 14
	reimport: step 0: Preparing files to reimport...
	reimport: step 1: Preparing files to reimport...
	reimport: step 2: Preparing files to reimport...
	reimport: step 3: Preparing files to reimport...
	reimport: step 4: Preparing files to reimport...
	reimport: step 5: Preparing files to reimport...
	reimport: step 6: Preparing files to reimport...
	reimport: step 7: Preparing files to reimport...
	reimport: step 8: Preparing files to reimport...
	reimport: step 9: Preparing files to reimport...
	reimport: step 10: Preparing files to reimport...
	reimport: step 11: Preparing files to reimport...
	reimport: step 12: Preparing files to reimport...
	reimport: step 13: Preparing files to reimport...
	reimport: step 0: Executing pre-reimport operations...
	reimport: step 0: aged_concrete_basecolor.png
	reimport: step 1: aged_concrete_normal.png
	reimport: step 2: old_green_door_paint_basecolor.png
	reimport: step 3: old_green_door_paint_normal.png
	reimport: step 4: painted_old_steel_basecolor.png
	reimport: step 5: painted_old_steel_normal.png
	reimport: step 6: roof_membrane_basecolor.png
	reimport: step 7: roof_membrane_normal.png
	reimport: step 8: icon.svg
	reimport: step 9: city_map.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 10: soviet_9_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 11: soviet_12_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 12: soviet_16_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 13: soviet_entrance.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 14: Finalizing Asset Import...
reimport: end
update_script_paths_documentation: begin: Updating scripts documentation steps: 9
	update_script_paths_documentation: step 0: city_builder.gd
	update_script_paths_documentation: step 1: elevator.gd
	update_script_paths_documentation: step 2: entrance_tower.gd
	update_script_paths_documentation: step 3: game.gd
	update_script_paths_documentation: step 4: hinge_door.gd
	update_script_paths_documentation: step 5: hud.gd
	update_script_paths_documentation: step 6: interactable.gd
	update_script_paths_documentation: step 7: player.gd
	update_script_paths_documentation: step 8: util.gd
update_script_paths_documentation: end
reimport: begin: (Re)Importing Assets steps: 14
	reimport: step 0: Executing post-reimport operations...
reimport: end
loading_editor_layout: begin: Loading editor steps: 5
	loading_editor_layout: step 0: Loading editor layout...
loading_editor_layout: end
cannot connect to daemon at tcp:5037: Connection refused
```
## selftest.log
```
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=0
ERROR: Parameter "static_body" is null.
   at: create_trimesh_collision (scene/3d/mesh_instance_3d.cpp:252)
SELFTEST start
SELFTEST buildings=10 towers=4
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST roof_cut=0
SELFTEST spawn=(-682.5, 1.6, -750.0)
SELFTEST args=[]
SELFTEST ok
```
## export.log (хвост)
```
(нет файла)
```
## walktest.log
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=0
ERROR: Parameter "static_body" is null.
   at: create_trimesh_collision (scene/3d/mesh_instance_3d.cpp:252)
WALK start
WALK street target=@StaticBody3D@1236 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col @ (-682.5, 1.9, -763.825)
WALK door ray after=/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col @ (-682.5, 1.9, -763.825)
WALK ok: дверь до открытия перекрывала проём
WALK FAIL: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
WALK ok: лифт доехал до 9-го этажа
WALK lift rise=22.40 y=23.88
WALK ok: игрок поднялся вместе с кабиной
...
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=0
ERROR: Parameter "static_body" is null.
   at: create_trimesh_collision (scene/3d/mesh_instance_3d.cpp:252)
WALK start
WALK street target=@StaticBody3D@1236 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col @ (-682.5, 1.9, -763.825)
WALK door ray after=/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col @ (-682.5, 1.9, -763.825)
WALK ok: дверь до открытия перекрывала проём
WALK FAIL: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
WALK ok: лифт доехал до 9-го этажа
WALK lift rise=22.40 y=23.88
WALK ok: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
WALK ok: люк найден
WALK hatch prompt=Открыть люк на тех-этаж
WALK ok: зона лестницы сработала
WALK hatch is_open=true hinge=(-681.0, 26.18, -769.55)
WALK hatch hole rect=[P: (-6.5, 0.45), S: (1.0, 1.0)]
WALK up ray center=/root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.0, 29.259, -769.05)
WALK climb t=0.6 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=1.2 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=1.8 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=2.4 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=3.0 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK ladder y=24.96 (пол тех-этажа 26.71)
WALK ladder pos=(-681.0108, 24.96096, -769.1026) below=/root/Game/City/House_9_1/Tower_-7/model/TowerCollision @ (-681.0108, 23.6, -769.1026)
WALK FAIL: игрок поднялся на тех-этаж
WALK ok: дверь на кровлю найдена
WALK roof door prompt=Выйти на кровлю
WALK ok: дверь на кровлю открылась
WALK roof module_y=1.70 (стена будки 3.00)
WALK FAIL: игрок вышел из будки на кровлю
WALK roof pos=(-681.0, 26.40027, -769.05) on_roof=false
WALK FAIL: игрок на поверхности кровли
WALK ok: под игроком твёрдая кровля
WALK failures=4
WALK FAILED
## capture.log (хвост)
```
(нет файла)
```
## captures
```
(нет папки)
```
## build
```
(нет папки)
```
