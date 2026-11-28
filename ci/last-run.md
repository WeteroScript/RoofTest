# Последний прогон CI

- run: 46187949162 / arena/0697b059-rooftest
- commit: 728b57b087b722e7089853d7515de2ab63138732

## import.log (хвост)
```
	_update_scan_actions: step 19: 07_top_hatch.png
	_update_scan_actions: step 20: 08_tech_floor.png
	_update_scan_actions: step 21: 09_roof_house.png
	_update_scan_actions: step 22: 10_roof.png
	_update_scan_actions: step 23: 11_roof_air.png
	_update_scan_actions: step 24: 12_building.png
	_update_scan_actions: step 25: 13_district.png
	_update_scan_actions: step 26: icon.svg
_update_scan_actions: end
reimport: begin: (Re)Importing Assets steps: 27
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
	reimport: step 14: Preparing files to reimport...
	reimport: step 15: Preparing files to reimport...
	reimport: step 16: Preparing files to reimport...
	reimport: step 17: Preparing files to reimport...
	reimport: step 18: Preparing files to reimport...
	reimport: step 19: Preparing files to reimport...
	reimport: step 20: Preparing files to reimport...
	reimport: step 21: Preparing files to reimport...
	reimport: step 22: Preparing files to reimport...
	reimport: step 23: Preparing files to reimport...
	reimport: step 24: Preparing files to reimport...
	reimport: step 25: Preparing files to reimport...
	reimport: step 26: Preparing files to reimport...
	reimport: step 0: Executing pre-reimport operations...
	reimport: step 0: icon.svg
	reimport: step 1: 13_district.png
	reimport: step 2: 12_building.png
	reimport: step 3: 11_roof_air.png
	reimport: step 4: 10_roof.png
	reimport: step 5: 09_roof_house.png
	reimport: step 6: 08_tech_floor.png
	reimport: step 7: 07_top_hatch.png
	reimport: step 8: 06_stairs.png
	reimport: step 9: 05_cabin.png
	reimport: step 10: 04_lift_landing.png
	reimport: step 11: 03_lobby.png
	reimport: step 12: 02_entrance.png
	reimport: step 13: 01_street.png
	reimport: step 14: roof_membrane_normal.png
	reimport: step 15: roof_membrane_basecolor.png
	reimport: step 16: painted_old_steel_normal.png
	reimport: step 17: painted_old_steel_basecolor.png
	reimport: step 18: old_green_door_paint_normal.png
	reimport: step 19: old_green_door_paint_basecolor.png
	reimport: step 20: aged_concrete_normal.png
	reimport: step 21: aged_concrete_basecolor.png
	reimport: step 22: soviet_entrance.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 23: soviet_16_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 24: soviet_12_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 25: soviet_9_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 26: city_map.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 27: Finalizing Asset Import...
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
reimport: begin: (Re)Importing Assets steps: 27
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
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
WALK ok: лифт доехал до 9-го этажа
WALK lift rise=22.40 y=23.88
WALK ok: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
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
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
WALK ok: лифт доехал до 9-го этажа
WALK lift rise=22.40 y=23.88
WALK ok: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
WALK exit_cabin in_cabin=true y=23.88
WALK FAIL: игрок вышел из кабины
WALK ok: игрок стоит на площадке 9-го этажа
WALK ok: люк найден
WALK hatch prompt=Открыть люк на тех-этаж
WALK ok: зона лестницы сработала
WALK hatch is_open=true hinge=(-681.0, 26.18, -769.55)
WALK hatch hole rect=[P: (-6.5, 0.45), S: (1.0, 1.0)]
WALK up ray center=/root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.0, 29.259, -769.05)
WALK climb t=0.8 y=25.52 contacts=1 on_floor=false cols=
WALK climb t=1.6 y=26.74 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)]
WALK climb t=2.4 y=26.74 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)] [/root/Game/City/House_9_1/Tower_-7/model/Hatch/leaf/@StaticBody3D@527 n=(0.0, 0.0, -1.0) p=(-681.0, 27.21, -769.67)]
WALK ladder y=26.74 (пол тех-этажа 26.71)
WALK ladder pos=(-681.0, 26.739, -769.8045) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-681.0, 26.709, -769.8045)
WALK ok: игрок поднялся на тех-этаж
WALK ok: дверь на кровлю найдена
WALK roof door prompt=Выйти на кровлю
WALK ok: дверь на кровлю открылась
WALK roof module_y=8.64 (стена будки 3.00)
WALK ok: игрок вышел из будки на кровлю
WALK roof pos=(-680.95, 26.70916, -775.9897) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-680.95, 26.709, -775.9897)
WALK ok: игрок на поверхности кровли
WALK ok: под игроком твёрдая кровля
WALK failures=1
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
