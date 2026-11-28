# Последний прогон CI

- run: 46196005088 / arena/0697b059-rooftest
- commit: 899a648e1b230679ba6348205c594b381483596d

## import.log (хвост)
```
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
	reimport: step 27: Preparing files to reimport...
	reimport: step 28: Preparing files to reimport...
	reimport: step 29: Preparing files to reimport...
	reimport: step 30: Preparing files to reimport...
	reimport: step 31: Preparing files to reimport...
	reimport: step 32: Preparing files to reimport...
	reimport: step 33: Preparing files to reimport...
	reimport: step 34: Preparing files to reimport...
	reimport: step 35: Preparing files to reimport...
	reimport: step 36: Preparing files to reimport...
	reimport: step 37: Preparing files to reimport...
	reimport: step 0: Executing pre-reimport operations...
	reimport: step 0: old_green_door_paint_normal.png
	reimport: step 1: painted_old_steel_basecolor.png
	reimport: step 2: painted_old_steel_normal.png
	reimport: step 3: roof_membrane_basecolor.png
	reimport: step 4: roof_membrane_normal.png
	reimport: step 5: 01_street.png
	reimport: step 6: 02_entrance.png
	reimport: step 7: 03_lobby.png
	reimport: step 8: 04_lift_landing.png
	reimport: step 9: 05_cabin.png
	reimport: step 10: 06_stairs.png
	reimport: step 11: 07_top_hatch.png
	reimport: step 12: 08_tech_floor.png
	reimport: step 13: 09_roof_house.png
	reimport: step 14: 10_roof.png
	reimport: step 15: 11_roof_air.png
	reimport: step 16: 12_building.png
	reimport: step 17: 13_district.png
	reimport: step 18: icon.svg
	reimport: step 19: old_green_door_paint_basecolor.png
	reimport: step 20: aged_concrete_normal.png
	reimport: step 21: aged_concrete_basecolor.png
	reimport: step 22: old_green_door_paint_normal.png
	reimport: step 23: painted_old_steel_basecolor.png
	reimport: step 24: painted_old_steel_normal.png
	reimport: step 25: roof_membrane_basecolor.png
	reimport: step 26: roof_membrane_normal.png
	reimport: step 27: 01_street.png
	reimport: step 28: 02_entrance.png
	reimport: step 29: 03_lobby.png
	reimport: step 30: 04_lift_landing.png
	reimport: step 31: 05_cabin.png
	reimport: step 32: 06_stairs.png
	reimport: step 33: city_map.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 34: soviet_9_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 35: soviet_12_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 36: soviet_16_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 37: soviet_entrance.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 38: Finalizing Asset Import...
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
reimport: begin: (Re)Importing Assets steps: 38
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
SCRIPT ERROR: Invalid access to property or key 'visible' on a base object of type 'previously freed'.
          at: CityBuilder._build_playable_interior_inner (res://scripts/city_builder.gd:310)
BOOT done ms=2769 towers_built=1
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
SCRIPT ERROR: Invalid access to property or key 'visible' on a base object of type 'previously freed'.
          at: CityBuilder._build_playable_interior_inner (res://scripts/city_builder.gd:310)
BOOT done ms=2756 towers_built=1
WALK start
WALK street target=null prompt=
WALK FAIL: наведение на дверь подъезда
WALK door ray before=none
WALK door ray after=none
WALK FAIL: дверь до открытия перекрывала проём
WALK ok: после открытия проём свободен
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK ok: панель этажей найдена
WALK ok: панель этажей открылась
WALK ok: лифт доехал до 9-го этажа
WALK lift rise=22.40 y=23.56
...
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=12
SCRIPT ERROR: Invalid access to property or key 'visible' on a base object of type 'previously freed'.
          at: CityBuilder._build_playable_interior_inner (res://scripts/city_builder.gd:310)
BOOT done ms=2756 towers_built=1
WALK start
WALK street target=null prompt=
WALK FAIL: наведение на дверь подъезда
WALK door ray before=none
WALK door ray after=none
WALK FAIL: дверь до открытия перекрывала проём
WALK ok: после открытия проём свободен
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
WALK climb t=1.6 y=26.74 contacts=0 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)]
WALK climb t=2.4 y=26.74 contacts=0 on_floor=false cols= [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)] [/root/Game/City/House_9_1/Tower_-7/model/RoofExitDoor/leaf/@StaticBody3D@888 n=(0.0, 0.0, 1.0) p=(-681.0, 28.16, -770.1)]
WALK ladder y=26.74 (пол тех-этажа 26.71)
WALK ladder pos=(-681.0, 26.739, -769.8173) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-681.0, 26.709, -769.8173)
WALK ok: игрок поднялся на тех-этаж
WALK ok: дверь на кровлю найдена
WALK roof door prompt=Выйти на кровлю
WALK ok: дверь на кровлю открылась
WALK roof module_y=8.66 (стена будки 3.00)
WALK ok: игрок вышел из будки на кровлю
WALK roof pos=(-680.95, 26.66982, -776.0074) below=/root/Game/City/House_9_1/Shell/RoofSlab @ (-680.95, 26.709, -776.0074)
WALK ok: игрок на поверхности кровли
WALK ok: под игроком твёрдая кровля
WALK failures=2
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
