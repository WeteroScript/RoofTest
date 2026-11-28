# Последний прогон CI

- run: 46189378904 / arena/0697b059-rooftest
- commit: 13a73189fee0fc8201670d227c816b32f6c03489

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
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1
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
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1
WALK start
WALK street target=@StaticBody3D@1232 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@1229 @ (-683.0, 1.9, -763.455)
WALK door ray after=none
WALK ok: дверь до открытия перекрывала проём
WALK ok: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK FAIL: панель этажей найдена
WALK FAIL: лифт доехал до 9-го этажа
WALK lift rise=0.00 y=1.16
WALK FAIL: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
WALK exit_cabin in_cabin=false y=3.10 pos=(-684.1, 3.100166, -765.8709) cols= [/root/Game/City/House_9_1/Tower_-7/model/Cabin/@StaticBody3D@409 n=(0.0, 1.0, 0.0) p=(-684.1, 3.14, -765.87)]
...
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1
WALK start
WALK street target=@StaticBody3D@1232 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@1229 @ (-683.0, 1.9, -763.455)
WALK door ray after=none
WALK ok: дверь до открытия перекрывала проём
WALK ok: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK FAIL: панель этажей найдена
WALK FAIL: лифт доехал до 9-го этажа
WALK lift rise=0.00 y=1.16
WALK FAIL: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
WALK exit_cabin in_cabin=false y=3.10 pos=(-684.1, 3.100166, -765.8709) cols= [/root/Game/City/House_9_1/Tower_-7/model/Cabin/@StaticBody3D@409 n=(0.0, 1.0, 0.0) p=(-684.1, 3.14, -765.87)]
WALK ok: игрок вышел из кабины
WALK FAIL: игрок стоит на площадке 9-го этажа
WALK ok: люк найден
WALK hatch prompt=Открыть люк на тех-этаж
WALK ok: зона лестницы сработала
WALK hatch is_open=true hinge=(-681.0, 26.18, -769.55)
WALK hatch hole rect=[P: (-6.5, 0.45), S: (1.0, 1.0)]
WALK up ray center=/root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.0, 29.259, -769.05)
WALK climb t=0.8 y=25.48 contacts=1 on_floor=false cols=
WALK climb t=1.6 y=26.74 contacts=0 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)]
WALK climb t=2.4 y=26.74 contacts=0 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)]
WALK ladder y=26.74 (пол тех-этажа 26.71)
WALK ladder pos=(-681.0, 26.739, -769.8172) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-681.0, 26.709, -769.8172)
WALK ok: игрок поднялся на тех-этаж
WALK ok: дверь на кровлю найдена
WALK roof door prompt=Выйти на кровлю
WALK ok: дверь на кровлю открылась
WALK roof module_y=8.66 (стена будки 3.00)
WALK ok: игрок вышел из будки на кровлю
WALK roof pos=(-680.95, 26.66982, -776.0074) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-680.95, 26.709, -776.0074)
WALK ok: игрок на поверхности кровли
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
