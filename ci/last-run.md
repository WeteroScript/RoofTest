# Последний прогон CI

- run: 46183731167 / arena/0697b059-rooftest
- commit: 93e31b965ac79919f4e4bedb566827b3eef8b71c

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
## walktest.log (хвост)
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
WALK up ray off=(0.3, 0.0) -> /root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-680.7, 29.259, -769.05)
WALK up ray off=(-0.3, 0.0) -> /root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.3, 29.259, -769.05)
WALK up ray off=(0.0, 0.3) -> /root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.0, 29.259, -768.75)
WALK up ray off=(0.0, -0.3) -> /root/Game/City/House_9_1/Tower_-7/model/RoofHouse @ (-681.0, 29.259, -769.35)
WALK column[ladder] center=(-681.0, 23.8, -769.05)
WALK  mesh @MeshInstance3D@572 aabb=[P: (-680.735, 27.695, -770.0029), S: (0.169983, 0.188, 0.080994)]
WALK  mesh @MeshInstance3D@571 aabb=[P: (-681.51, 27.603, -770.21), S: (1.02002, 0.296001, 0.281006)]
WALK  mesh @MeshInstance3D@549 aabb=[P: (-682.1, 26.709, -768.3), S: (2.300049, 2.549999, 0.150024)]
WALK  mesh @MeshInstance3D@547 aabb=[P: (-681.22, 27.63, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@546 aabb=[P: (-681.22, 27.33, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@545 aabb=[P: (-681.22, 27.03, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@544 aabb=[P: (-681.22, 26.73, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@543 aabb=[P: (-681.22, 26.43, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@542 aabb=[P: (-681.22, 26.13, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@541 aabb=[P: (-681.22, 25.83, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@540 aabb=[P: (-681.22, 25.53, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@539 aabb=[P: (-681.22, 25.23, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@538 aabb=[P: (-681.22, 24.93, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@537 aabb=[P: (-681.22, 24.63, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@536 aabb=[P: (-681.22, 24.33, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@535 aabb=[P: (-681.22, 24.03, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@534 aabb=[P: (-681.22, 23.73, -769.075), S: (0.439941, 0.040001, 0.050049)]
WALK  mesh @MeshInstance3D@533 aabb=[P: (-680.8051, 23.6, -769.075), S: (0.050049, 4.159, 0.050049)]
WALK  mesh @MeshInstance3D@532 aabb=[P: (-681.245, 23.6, -769.075), S: (0.050049, 4.159, 0.050049)]
WALK  mesh @MeshInstance3D@529 aabb=[P: (-681.53, 26.1361, -769.8326), S: (1.060059, 1.049311, 0.279114)]
WALK  mesh @MeshInstance3D@523 aabb=[P: (-681.5, 26.08, -770.35), S: (1.0, 0.200001, 0.800049)]
WALK  mesh @MeshInstance3D@522 aabb=[P: (-680.52, 26.08, -770.35), S: (1.23999, 0.200001, 1.800049)]
WALK  mesh @MeshInstance3D@521 aabb=[P: (-685.72, 26.08, -770.35), S: (4.23999, 0.200001, 1.800049)]
WALK  mesh @MeshInstance3D@520 aabb=[P: (-685.72, 26.08, -768.56), S: (6.439941, 0.200001, 5.060059)]
WALK  mesh @MeshInstance3D@328 aabb=[P: (-685.664, 1.2075, -768.509), S: (5.987976, 22.425, 5.02301)]
WALK  mesh @MeshInstance3D@323 aabb=[P: (-685.5425, 1.2, -770.225), S: (6.084961, 23.46, 6.549988)]
WALK  mesh @MeshInstance3D@322 aabb=[P: (-685.5425, 2.26, -770.225), S: (6.084961, 24.14, 6.549988)]
WALK  mesh @MeshInstance3D@321 aabb=[P: (-685.06, 1.26, -770.0775), S: (5.664978, 24.48, 5.834961)]
WALK  mesh @MeshInstance3D@320 aabb=[P: (-685.215, 1.45, -770.0), S: (5.807556, 23.51, 5.797546)]
WALK  mesh @MeshInstance3D@319 aabb=[P: (-685.72, 0.96, -770.5), S: (6.439941, 25.44, 7.040039)]
WALK  mesh @MeshInstance3D@318 aabb=[P: (-685.5175, 1.2, -770.2), S: (6.157532, 25.065, 6.514954)]
WALK  mesh @MeshInstance3D@1216 aabb=[P: (-680.5, 26.409, -769.55), S: (14.0, 0.299999, 1.0)]
WALK  mesh @MeshInstance3D@1214 aabb=[P: (-695.5, 26.409, -769.55), S: (14.0, 0.299999, 1.0)]
WALK  mesh @MeshInstance3D@1210 aabb=[P: (-705.075, 26.409, -776.575), S: (60.15002, 0.299999, 7.025024)]
WALK  mesh @MeshInstance3D@1208 aabb=[P: (-705.075, 26.409, -768.55), S: (60.15002, 0.299999, 5.125)]
WALK  mesh Фасадные панели _ panel_yellow aabb=[P: (-704.991, 1.209, -776.42), S: (59.98206, 25.182, 12.83997)]
WALK  mesh Фасадные панели _ panel_gray aabb=[P: (-705.12, 1.209, -776.42), S: (60.23999, 25.182, 12.83997)]
WALK  mesh Фасадные панели _ panel_cream aabb=[P: (-704.991, 1.209, -776.42), S: (59.98206, 25.182, 12.83997)]
WALK  mesh Следы эксплуатации _ stain aabb=[P: (-703.7833, 4.02299, -776.439), S: (57.64893, 20.35135, 12.87805)]
WALK  mesh Парапет _ metal_light aabb=[P: (-705.12, 27.4025, -776.63), S: (60.23999, 0.055, 13.26001)]
WALK  mesh Парапет _ concrete aabb=[P: (-705.08, 26.64, -776.59), S: (60.16003, 0.780001, 13.18005)]
WALK  mesh Основной корпус _ concrete aabb=[P: (-704.8, 1.2, -776.175), S: (59.59998, 25.2, 12.34998)]
WALK  mesh Оконное остекление _ glass_blue aabb=[P: (-705.2275, 2.072625, -776.3325), S: (60.45496, 23.93475, 12.66504)]
WALK  mesh Окна _ frame_aged aabb=[P: (-705.19, 1.905, -776.64), S: (60.38, 24.185, 13.28003)]
WALK  mesh Окна _ metal_light aabb=[P: (-704.38, 1.8825, -776.72), S: (58.76001, 23.2375, 13.43994)]
WALK  mesh Окна _ frame_white aabb=[P: (-704.36, 1.905, -776.64), S: (58.71997, 24.185, 13.28003)]
WALK  mesh Межпанельные швы _ seam aabb=[P: (-705.141, 1.1975, -776.435), S: (60.28198, 25.205, 12.87)]
WALK  mesh Кровельные надстройки _ metal_light aabb=[P: (-699.06, 27.69, -774.17), S: (50.32001, 1.082499, 4.339966)]
WALK  mesh Кровельные надстройки _ metal_dark aabb=[P: (-699.41, 26.65, -774.41), S: (50.45996, 2.625, 8.819946)]
WALK  mesh Кровельные надстройки _ concrete aabb=[P: (-698.31, 26.555, -774.31), S: (46.62, 2.449999, 8.619995)]
WALK  mesh Водостоки и коммуникации _ metal_light aabb=[P: (-704.24, 1.27, -776.75), S: (58.47998, 22.46, 13.5)]
WALK  mesh Водостоки и коммуникации _ metal_dark aabb=[P: (-704.205, 0.7, -776.73), S: (58.41003, 26.0, 13.45996)]
WALK climb t=0.3 y=24.36 contacts=1 on_floor=false cols=
WALK climb t=0.6 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=0.9 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=1.2 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=1.5 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=1.8 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=2.1 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=2.4 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK climb t=2.7 y=24.96 contacts=1 on_floor=false cols= [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)] [/root/Game/City/House_9_1/Shell/soviet_9_floor/world/Основной корпус/Основной корпус _ concrete/Основной корпус _ concrete_col n=(-0.2, 0.0, -0.98) p=(-680.94, 26.4, -768.77)]
WALK ladder y=24.96 (пол тех-этажа 26.71)
WALK ladder pos=(-681.0109, 24.96096, -769.1026) below=/root/Game/City/House_9_1/Tower_-7/model/TowerCollision @ (-681.0109, 23.6, -769.1026)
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
