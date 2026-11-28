# Последний прогон CI

- run: 46197622966 / arena/0697b059-rooftest
- commit: b8adaa71c7a2848a612f4559f54fbdea011ef2d9

## import.log (хвост)
```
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
	reimport: step 13: painted_old_steel_basecolor.png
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
BOOT done ms=2786 towers_built=1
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
ADDING: assets/dexopt/baseline.prof
ADDING: assets/dexopt/baseline.profm
ADDING: classes.dex
ADDING: lib/arm64-v8a/libc++_shared.so
ADDING: lib/arm64-v8a/libgodot_android.so
ADDING: lib/armeabi-v7a/libc++_shared.so
ADDING: lib/armeabi-v7a/libgodot_android.so
ADDING: DebugProbesKt.bin
ADDING: kotlin-tooling-metadata.json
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
	export: step 104: Signing release APK...
Signing binary using: 
/home/runner/android-sdk/build-tools/34.0.0/apksigner sign --verbose --ks <REDACTED> --ks-pass pass:<REDACTED> --ks-key-alias <REDACTED> /home/runner/work/RoofTest/RoofTest/build/rooftest.apk
Signed

	export: step 105: Verifying APK...
export: end
loading_editor_layout: begin: Loading editor steps: 5
	loading_editor_layout: step 0: Loading editor layout...
loading_editor_layout: end
cannot connect to daemon at tcp:5037: Connection refused
== build/rooftest.apk
Signer #1 certificate DN: CN=Rooftest, O=Rooftest, C=PL
Signer #1 certificate SHA-256 digest: ad7b4b1f3941f6e86721deab18f3ac9f6771207203cd23eed74942313ed1caad
Signer #1 certificate SHA-1 digest: c94fc080874987c83c38ebcd3ab1a90d85bf296b
Signer #1 certificate MD5 digest: e7139956d32319956650db4f5c3e76c0
```
## walktest.log
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1 colliders=40
BOOT done ms=2766 towers_built=1
WALK start
WALK street target=@StaticBody3D@76 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@73 @ (-683.0, 1.9, -763.455)
WALK door pre-use ui_mode=false target=/root/Game/City/House_9_1/EntranceDoor_L_-7/@StaticBody3D@76
WALK door dbg is_open=true busy=true anim=0.85 leaf_ry=0.276 in_tree=true processing=false
WALK door dbg is_open=true busy=false anim=0.85 leaf_ry=1.658 in_tree=true processing=false
WALK door ray after=none
WALK ok: дверь до открытия перекрывала проём
WALK ok: после открытия проём свободен
WALK ok: створка открылась по действию игрока
WALK ok: кнопка вызова лифта найдена
WALK button prompt=Вызвать лифт (1 эт.) — Лифт на 1 этаже
WALK ok: лифт на 1-м этаже открыл двери
WALK ok: игрок внутри кабины
WALK ok: панель этажей найдена
...
Godot Engine v4.4.1.stable.official.49a5bc7b6 - https://godotengine.org

CITY door_cut_triangles=400
CITY hatch_cut_triangles=12
CITY solid_box_colliders_skipped=1 colliders=40
BOOT done ms=2766 towers_built=1
WALK start
WALK street target=@StaticBody3D@76 prompt=Открыть дверь подъезда
WALK ok: наведение на дверь подъезда
WALK door ray before=/root/Game/City/House_9_1/EntranceDoor_L_-7/leaf/@StaticBody3D@73 @ (-683.0, 1.9, -763.455)
WALK door pre-use ui_mode=false target=/root/Game/City/House_9_1/EntranceDoor_L_-7/@StaticBody3D@76
WALK door dbg is_open=true busy=true anim=0.85 leaf_ry=0.276 in_tree=true processing=false
WALK door dbg is_open=true busy=false anim=0.85 leaf_ry=1.658 in_tree=true processing=false
WALK door ray after=none
WALK ok: дверь до открытия перекрывала проём
WALK ok: после открытия проём свободен
WALK ok: створка открылась по действию игрока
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
WALK failures=0
WALK done
WARNING: ObjectDB instances leaked at exit (run with --verbose for details).
     at: cleanup (core/object/object.cpp:2378)
ERROR: 7 resources still in use at exit (run with --verbose for details).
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
CITY solid_box_colliders_skipped=1 colliders=40
BOOT done ms=9376 towers_built=1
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
WARNING: ObjectDB instances leaked at exit (run with --verbose for details).
     at: cleanup (core/object/object.cpp:2378)
```
## captures
```
total 14508
drwxr-xr-x 2 runner runner    4096 Nov 28 22:40 .
drwxr-xr-x 6 runner runner    4096 Nov 28 22:40 ..
-rw-r--r-- 1 runner runner  637698 Nov 28 22:39 01_street.png
-rw-r--r-- 1 runner runner  597203 Nov 28 22:39 02_entrance.png
-rw-r--r-- 1 runner runner 1478764 Nov 28 22:39 03_lobby.png
-rw-r--r-- 1 runner runner 1654481 Nov 28 22:39 04_lift_landing.png
-rw-r--r-- 1 runner runner 1958259 Nov 28 22:39 05_cabin.png
-rw-r--r-- 1 runner runner 1265600 Nov 28 22:39 06_stairs.png
-rw-r--r-- 1 runner runner 1105115 Nov 28 22:39 07_top_hatch.png
-rw-r--r-- 1 runner runner 1293515 Nov 28 22:39 08_tech_floor.png
-rw-r--r-- 1 runner runner 1383636 Nov 28 22:39 09_roof_house.png
-rw-r--r-- 1 runner runner 1198777 Nov 28 22:39 10_roof.png
-rw-r--r-- 1 runner runner  828633 Nov 28 22:39 11_roof_air.png
-rw-r--r-- 1 runner runner  784287 Nov 28 22:40 12_building.png
-rw-r--r-- 1 runner runner  639918 Nov 28 22:40 13_district.png
```
## build
```
total 114884
drwxr-xr-x  2 runner runner      4096 Nov 28 22:40 .
drwxr-xr-x 12 runner runner      4096 Nov 28 22:40 ..
-rw-r--r--  1 runner runner      2636 Nov 28 22:40 release.keystore
-rw-r--r--  1 runner runner 116691785 Nov 28 22:40 rooftest.apk
-rw-r--r--  1 runner runner    927146 Nov 28 22:40 rooftest.apk.idsig
-rw-r--r--  1 runner runner       303 Nov 28 22:40 sign.log
```
