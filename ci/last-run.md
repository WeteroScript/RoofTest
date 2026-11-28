# Последний прогон CI

- run: 46196907350 / arena/0697b059-rooftest
- commit: b9362bdd4a354ffd330f233ef233fd01bbc5b8ac

## import.log (хвост)
```
	_update_scan_actions: step 13: soviet_12_floor.glb
	_update_scan_actions: step 14: soviet_16_floor.glb
	_update_scan_actions: step 15: soviet_entrance.glb
	_update_scan_actions: step 16: aged_concrete_basecolor.png
	_update_scan_actions: step 17: aged_concrete_normal.png
	_update_scan_actions: step 18: old_green_door_paint_basecolor.png
	_update_scan_actions: step 19: old_green_door_paint_normal.png
	_update_scan_actions: step 20: painted_old_steel_basecolor.png
	_update_scan_actions: step 21: painted_old_steel_normal.png
	_update_scan_actions: step 22: roof_membrane_basecolor.png
	_update_scan_actions: step 23: roof_membrane_normal.png
	_update_scan_actions: step 24: icon.svg
_update_scan_actions: end
reimport: begin: (Re)Importing Assets steps: 25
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
	reimport: step 0: Executing pre-reimport operations...
	reimport: step 0: icon.svg
	reimport: step 1: roof_membrane_normal.png
	reimport: step 2: roof_membrane_basecolor.png
	reimport: step 3: painted_old_steel_normal.png
	reimport: step 4: painted_old_steel_basecolor.png
	reimport: step 5: old_green_door_paint_normal.png
	reimport: step 6: old_green_door_paint_basecolor.png
	reimport: step 7: aged_concrete_normal.png
	reimport: step 8: aged_concrete_basecolor.png
	reimport: step 9: icon.svg
	reimport: step 10: roof_membrane_normal.png
	reimport: step 11: roof_membrane_basecolor.png
	reimport: step 12: painted_old_steel_normal.png
	reimport: step 14: old_green_door_paint_normal.png
	reimport: step 15: old_green_door_paint_basecolor.png
	reimport: step 16: aged_concrete_normal.png
	reimport: step 17: aged_concrete_basecolor.png
	reimport: step 18: step_3.wav
	reimport: step 19: step_2.wav
	reimport: step 20: city_map.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 21: soviet_9_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 22: soviet_12_floor.glb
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
	reimport: step 24: soviet_entrance.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 25: Finalizing Asset Import...
reimport: end
update_script_paths_documentation: begin: Updating scripts documentation steps: 10
	update_script_paths_documentation: step 0: city_builder.gd
	update_script_paths_documentation: step 1: elevator.gd
	update_script_paths_documentation: step 2: entrance_tower.gd
	update_script_paths_documentation: step 3: game.gd
	update_script_paths_documentation: step 4: hinge_door.gd
	update_script_paths_documentation: step 5: hud.gd
	update_script_paths_documentation: step 6: interactable.gd
	update_script_paths_documentation: step 7: player.gd
	update_script_paths_documentation: step 8: sfx.gd
	update_script_paths_documentation: step 9: util.gd
update_script_paths_documentation: end
reimport: begin: (Re)Importing Assets steps: 25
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
CITY solid_box_colliders_skipped=1 colliders=40
BOOT done ms=2650 towers_built=1
SELFTEST start
SELFTEST buildings=10 towers=4
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST tower floors=9 elevator_floors=9 ceiling_z=25.08 roof_z=25.51
SELFTEST roof_cut=0
SELFTEST audio=11/11
SELFTEST ambience_loop end=35704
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
CITY solid_box_colliders_skipped=1 colliders=40
BOOT done ms=2638 towers_built=1
WALK start
WALK street target=@StaticBody3D@81 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@73 @ (-683.0, 1.9, -763.455)
WALK door pre-use ui_mode=false target=/root/Game/City/House_9_1/EntranceDoor_R_-7/@StaticBody3D@81
WALK door dbg is_open=true busy=true anim=0.85 leaf_ry=-0.276 in_tree=true processing=false
WALK door dbg is_open=true busy=false anim=0.85 leaf_ry=-1.658 in_tree=true processing=false
WALK door ray after=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@73 @ (-683.0, 1.9, -763.455)
WALK ok: дверь до открытия перекрывала проём
WALK FAIL: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
...
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1 colliders=40
BOOT done ms=2638 towers_built=1
WALK start
WALK street target=@StaticBody3D@81 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@73 @ (-683.0, 1.9, -763.455)
WALK door pre-use ui_mode=false target=/root/Game/City/House_9_1/EntranceDoor_R_-7/@StaticBody3D@81
WALK door dbg is_open=true busy=true anim=0.85 leaf_ry=-0.276 in_tree=true processing=false
WALK door dbg is_open=true busy=false anim=0.85 leaf_ry=-1.658 in_tree=true processing=false
WALK door ray after=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@73 @ (-683.0, 1.9, -763.455)
WALK ok: дверь до открытия перекрывала проём
WALK FAIL: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
WALK ok: лифт доехал до 9-го этажа
WALK lift rise=22.40 y=23.56
WALK ok: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
WALK exit_cabin in_cabin=false y=23.56 pos=(-684.1, 23.55984, -764.1202) cols= [/root/Game/City/House_9_1/Tower_-7/model/TowerCollision n=(0.0, 1.0, 0.0) p=(-684.1, 23.6, -764.12)]
WALK ok: игрок вышел из кабины
WALK ok: игрок стоит на площадке 9-го этажа
WALK ok: люк найден
WALK hatch prompt=Открыть люк на тех-этаж
WALK ok: зона лестницы сработала
WALK hatch is_open=true hinge=(-681.0, 26.18, -769.55)
WALK hatch hole rect=[P: (-6.5, 0.45), S: (1.0, 1.0)]
WALK up ray center=/root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.0, 29.259, -769.05)
WALK climb t=0.8 y=25.48 contacts=1 on_floor=false cols=
WALK climb t=1.6 y=26.74 contacts=0 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)]
WALK climb t=2.4 y=26.74 contacts=0 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@928 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)]
WALK ladder y=26.74 (пол тех-этажа 26.71)
WALK ladder pos=(-681.0, 26.739, -769.885) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-681.0, 26.709, -769.885)
WALK ok: игрок поднялся на тех-этаж
WALK ok: дверь на кровлю найдена
WALK roof door prompt=Выйти на кровлю
WALK ok: дверь на кровлю открылась
WALK roof module_y=8.66 (стена будки 3.00)
WALK ok: игрок вышел из будки на кровлю
WALK roof pos=(-680.95, 26.66982, -776.0074) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-680.95, 26.709, -776.0074)
WALK ok: игрок на поверхности кровли
WALK ok: под игроком твёрдая кровля
WALK failures=1
WALK FAILED
WARNING: ObjectDB instances leaked at exit (run with --verbose for details).
     at: cleanup (core/object/object.cpp:2378)
ERROR: 7 resources still in use at exit (run with --verbose for details).
   at: clear (core/io/resource.cpp:614)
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
