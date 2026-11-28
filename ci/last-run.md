# Последний прогон CI

- run: 46194219278 / arena/0697b059-rooftest
- commit: 72e476f13430d03808f7476fc0580a53ec8de745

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
CITY solid_box_colliders_skipped=1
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
WARNING: ObjectDB instances leaked at exit (run with --verbose for details).
     at: cleanup (core/object/object.cpp:2378)
```
## export.log (хвост)
```
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

first_scan_filesystem: begin: Project initialization steps: 5
	first_scan_filesystem: step 0: Scanning file structure...
	first_scan_filesystem: step 1: Loading global class names...
	first_scan_filesystem: step 2: Verifying GDExtensions...
	first_scan_filesystem: step 3: Creating autoload scripts...
	first_scan_filesystem: step 4: Initializing plugins...
	first_scan_filesystem: step 5: Starting file scan...
first_scan_filesystem: end
export: begin: Exporting for Android steps: 105
0 param: --xr_mode_regular
1 param: --xr-mode
2 param: off
3 param: --fullscreen
	export: step 0: Creating APK...
ADDING: classes.dex
ADDING: classes2.dex
ADDING: classes3.dex
ADDING: classes4.dex
ADDING: lib/arm64-v8a/libc++_shared.so
ADDING: lib/arm64-v8a/libgodot_android.so
ADDING: lib/armeabi-v7a/libc++_shared.so
ADDING: lib/armeabi-v7a/libgodot_android.so
ADDING: DebugProbesKt.bin
ADDING: kotlin/annotation/annotation.kotlin_builtins
ADDING: kotlin/collections/collections.kotlin_builtins
ADDING: kotlin/coroutines/coroutines.kotlin_builtins
ADDING: kotlin/internal/internal.kotlin_builtins
ADDING: kotlin/kotlin.kotlin_builtins
ADDING: kotlin/ranges/ranges.kotlin_builtins
ADDING: kotlin/reflect/reflect.kotlin_builtins
Adding permission android.permission.VIBRATE
Adding permission android.permission.WAKE_LOCK
ADDING: AndroidManifest.xml
ADDING: res/anim-v21/fragment_fast_out_extra_slow_in.xml
ADDING: res/animator/fragment_close_enter.xml
ADDING: res/animator/fragment_close_exit.xml
ADDING: res/animator/fragment_fade_enter.xml
ADDING: res/animator/fragment_fade_exit.xml
ADDING: res/animator/fragment_open_enter.xml
ADDING: res/animator/fragment_open_exit.xml
ADDING: res/drawable-hdpi-v4/notification_bg_low_normal.9.png
ADDING: res/drawable-hdpi-v4/notification_bg_low_pressed.9.png
ADDING: res/drawable-hdpi-v4/notification_bg_normal.9.png
ADDING: res/drawable-hdpi-v4/notification_bg_normal_pressed.9.png
ADDING: res/drawable-hdpi-v4/notify_panel_notification_icon_bg.png
ADDING: res/drawable-mdpi-v4/notification_bg_low_normal.9.png
ADDING: res/drawable-mdpi-v4/notification_bg_low_pressed.9.png
ADDING: res/drawable-mdpi-v4/notification_bg_normal.9.png
ADDING: res/drawable-mdpi-v4/notification_bg_normal_pressed.9.png
ADDING: res/drawable-mdpi-v4/notify_panel_notification_icon_bg.png
ADDING: res/drawable-v21/notification_action_background.xml
ADDING: res/drawable-v23/compat_splash_screen.xml
ADDING: res/drawable-v23/compat_splash_screen_no_icon_background.xml
ADDING: res/drawable-xhdpi-v4/notification_bg_low_normal.9.png
ADDING: res/drawable-xhdpi-v4/notification_bg_low_pressed.9.png
ADDING: res/drawable-xhdpi-v4/notification_bg_normal.9.png
ADDING: res/drawable-xhdpi-v4/notification_bg_normal_pressed.9.png
ADDING: res/drawable-xhdpi-v4/notify_panel_notification_icon_bg.png
ADDING: res/drawable/compat_splash_screen.xml
ADDING: res/drawable/compat_splash_screen_no_icon_background.xml
ADDING: res/drawable/icon_background.xml
ADDING: res/drawable/notification_bg.xml
ADDING: res/drawable/notification_bg_low.xml
ADDING: res/drawable/notification_icon_background.xml
ADDING: res/drawable/notification_tile_bg.xml
ADDING: res/layout-v21/notification_action.xml
ADDING: res/layout-v21/notification_action_tombstone.xml
ADDING: res/layout-v21/notification_template_custom_big.xml
ADDING: res/layout-v21/notification_template_icon_group.xml
ADDING: res/layout-v22/snackbar.xml
ADDING: res/layout/custom_dialog.xml
ADDING: res/layout/downloading_expansion.xml
ADDING: res/layout/godot_app_layout.xml
ADDING: res/layout/notification_template_part_chronometer.xml
ADDING: res/layout/notification_template_part_time.xml
ADDING: res/layout/snackbar.xml
ADDING: res/layout/splash_screen_view.xml
ADDING: res/layout/status_bar_ongoing_event_progress_bar.xml
ADDING: res/mipmap-anydpi-v26/icon.xml
ADDING: res/mipmap-hdpi-v4/icon.png
ADDING: res/mipmap-hdpi-v4/icon_background.png
ADDING: res/mipmap-hdpi-v4/icon_foreground.png
ADDING: res/mipmap-hdpi-v4/icon_monochrome.png
ADDING: res/mipmap-mdpi-v4/icon.png
ADDING: res/mipmap-mdpi-v4/icon_background.png
ADDING: res/mipmap-mdpi-v4/icon_foreground.png
ADDING: res/mipmap-mdpi-v4/icon_monochrome.png
ADDING: res/mipmap-xhdpi-v4/icon.png
ADDING: res/mipmap-xhdpi-v4/icon_background.png
ADDING: res/mipmap-xhdpi-v4/icon_foreground.png
ADDING: res/mipmap-xhdpi-v4/icon_monochrome.png
ADDING: res/mipmap-xxhdpi-v4/icon.png
ADDING: res/mipmap-xxhdpi-v4/icon_background.png
ADDING: res/mipmap-xxhdpi-v4/icon_foreground.png
ADDING: res/mipmap-xxhdpi-v4/icon_monochrome.png
ADDING: res/mipmap-xxxhdpi-v4/icon.png
ADDING: res/mipmap-xxxhdpi-v4/icon_background.png
ADDING: res/mipmap-xxxhdpi-v4/icon_foreground.png
ADDING: res/mipmap-xxxhdpi-v4/icon_monochrome.png
ADDING: res/mipmap/icon.png
ADDING: res/mipmap/icon_background.png
ADDING: res/mipmap/icon_foreground.png
ADDING: res/mipmap/icon_monochrome.png
ADDING: res/xml/godot_provider_paths.xml
ADDING: resources.arsc
	export: step 1: Adding files...
	export: step 103: Aligning APK...
	export: step 104: Signing debug APK...
Signing binary using: 
/home/runner/android-sdk/build-tools/34.0.0/apksigner sign --verbose --ks <REDACTED> --ks-pass pass:<REDACTED> --ks-key-alias <REDACTED> /home/runner/work/RoofTest/RoofTest/build/rooftest-debug.apk
Signed

	export: step 105: Verifying APK...
export: end
loading_editor_layout: begin: Loading editor steps: 5
	loading_editor_layout: step 0: Loading editor layout...
loading_editor_layout: end
cannot connect to daemon at tcp:5037: Connection refused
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
WALK lift rise=22.40 y=23.56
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
WALK lift rise=22.40 y=23.56
WALK ok: игрок поднялся вместе с кабиной
WALK ok: двери на 9-м этаже открыты
WALK exit_cabin in_cabin=false y=23.56 pos=(-684.1, 23.56083, -764.1202) cols= [/root/Game/City/House_9_1/Tower_-7/model/TowerCollision n=(0.0, 1.0, 0.0) p=(-684.1, 23.6, -764.12)]
WALK ok: игрок вышел из кабины
WALK ok: игрок стоит на площадке 9-го этажа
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
WALK failures=0
WALK done
WARNING: ObjectDB instances leaked at exit (run with --verbose for details).
     at: cleanup (core/object/object.cpp:2378)
ERROR: 8 resources still in use at exit (run with --verbose for details).
   at: clear (core/io/resource.cpp:614)
## capture.log (хвост)
```
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org
WARNING: Could not set V-Sync mode, as changing V-Sync mode is not supported by the graphics driver.
     at: set_use_vsync (platform/linuxbsd/x11/gl_manager_x11.cpp:360)
OpenGL API 4.5 (Core Profile) Mesa 26.0.8-1ubuntu0.3 - Compatibility - Using Device: Mesa - llvmpipe (LLVM 21.1.8, 256 bits)
libpulse.so.0: cannot open shared object file: No such file or directory
libpulse.so.0: cannot open shared object file: No such file or directory
ALSA lib confmisc.c:855:(parse_card) [error.core] cannot find card '0'
ALSA lib conf.c:5211:(_snd_config_evaluate) [error.core] function snd_func_card_inum returned error: No such file or directory
ALSA lib confmisc.c:422:(snd_func_concat) [error.core] error evaluating strings
ALSA lib conf.c:5211:(_snd_config_evaluate) [error.core] function snd_func_concat returned error: No such file or directory
ALSA lib confmisc.c:1342:(snd_func_refer) [error.core] error evaluating name
ALSA lib conf.c:5211:(_snd_config_evaluate) [error.core] function snd_func_refer returned error: No such file or directory
ALSA lib conf.c:5734:(snd_config_expand) [error.core] Evaluate error: No such file or directory
ALSA lib pcm.c:2722:(snd_pcm_open_noupdate) [error.pcm] Unknown PCM default
ERROR: Condition "status < 0" is true. Returning: ERR_CANT_OPEN
   at: init_output_device (drivers/alsa/audio_driver_alsa.cpp:90)
WARNING: All audio drivers failed, falling back to the dummy driver.
     at: initialize (servers/audio_server.cpp:246)

CITY door_cut_triangles=400
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1
CAPTURE dir=/home/runner/work/_temp/captures
CAPTURE /home/runner/work/_temp/captures/01_street.png err=0
CAPTURE /home/runner/work/_temp/captures/02_entrance.png err=0
CAPTURE /home/runner/work/_temp/captures/03_lobby.png err=0
CAPTURE /home/runner/work/_temp/captures/04_lift_landing.png err=0
CAPTURE /home/runner/work/_temp/captures/05_cabin.png err=0
CAPTURE /home/runner/work/_temp/captures/06_stairs.png err=0
CAPTURE /home/runner/work/_temp/captures/07_top_hatch.png err=0
CAPTURE /home/runner/work/_temp/captures/08_tech_floor.png err=0
CAPTURE /home/runner/work/_temp/captures/09_roof_house.png err=0
CAPTURE /home/runner/work/_temp/captures/10_roof.png err=0
CAPTURE /home/runner/work/_temp/captures/11_roof_air.png err=0
CAPTURE /home/runner/work/_temp/captures/12_building.png err=0
CAPTURE /home/runner/work/_temp/captures/13_district.png err=0
CAPTURE done
```
## captures
```
total 14468
drwxr-xr-x 2 runner runner    4096 Nov 28 22:04 .
drwxr-xr-x 6 runner runner    4096 Nov 28 22:04 ..
-rw-r--r-- 1 runner runner  697287 Nov 28 22:00 01_street.png
-rw-r--r-- 1 runner runner  589753 Nov 28 22:00 02_entrance.png
-rw-r--r-- 1 runner runner 1477521 Nov 28 22:00 03_lobby.png
-rw-r--r-- 1 runner runner 1687534 Nov 28 22:00 04_lift_landing.png
-rw-r--r-- 1 runner runner 1947210 Nov 28 22:01 05_cabin.png
-rw-r--r-- 1 runner runner 1051513 Nov 28 22:01 06_stairs.png
-rw-r--r-- 1 runner runner 1099020 Nov 28 22:02 07_top_hatch.png
-rw-r--r-- 1 runner runner 1252050 Nov 28 22:02 08_tech_floor.png
-rw-r--r-- 1 runner runner 1366260 Nov 28 22:02 09_roof_house.png
-rw-r--r-- 1 runner runner 1177762 Nov 28 22:02 10_roof.png
-rw-r--r-- 1 runner runner  880377 Nov 28 22:03 11_roof_air.png
-rw-r--r-- 1 runner runner  858658 Nov 28 22:03 12_building.png
-rw-r--r-- 1 runner runner  700905 Nov 28 22:04 13_district.png
```
## build
```
total 127056
drwxr-xr-x  2 runner runner      4096 Nov 28 22:04 .
drwxr-xr-x 12 runner runner      4096 Nov 28 22:04 ..
-rw-r--r--  1 runner runner 129068422 Nov 28 22:04 rooftest-debug.apk
-rw-r--r--  1 runner runner   1025459 Nov 28 22:04 rooftest-debug.apk.idsig
```
