# Последний прогон CI

- run: 46181569893 / arena/0697b059-rooftest
- commit: 29960f79c0fec89826908b0146a396e34e404c53

## import.log (хвост)
```
	_update_scan_actions: step 4: soviet_entrance.glb
	_update_scan_actions: step 5: aged_concrete_basecolor.png
	_update_scan_actions: step 6: aged_concrete_normal.png
	_update_scan_actions: step 7: old_green_door_paint_basecolor.png
	_update_scan_actions: step 8: old_green_door_paint_normal.png
	_update_scan_actions: step 9: painted_old_steel_basecolor.png
	_update_scan_actions: step 10: painted_old_steel_normal.png
	_update_scan_actions: step 11: roof_membrane_basecolor.png
	_update_scan_actions: step 12: roof_membrane_normal.png
	_update_scan_actions: step 13: 01_street.png
	_update_scan_actions: step 14: 02_entrance.png
	_update_scan_actions: step 15: 03_lobby.png
	_update_scan_actions: step 16: 04_cabin.png
	_update_scan_actions: step 17: 05_floor5.png
	_update_scan_actions: step 18: 06_roof.png
	_update_scan_actions: step 19: 07_roof_wide.png
	_update_scan_actions: step 20: 08_district.png
	_update_scan_actions: step 21: icon.svg
_update_scan_actions: end
reimport: begin: (Re)Importing Assets steps: 22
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
	reimport: step 0: Executing pre-reimport operations...
	reimport: step 0: icon.svg
	reimport: step 1: 08_district.png
	reimport: step 2: 07_roof_wide.png
	reimport: step 3: 06_roof.png
	reimport: step 4: 05_floor5.png
	reimport: step 5: 04_cabin.png
	reimport: step 6: 03_lobby.png
	reimport: step 7: 02_entrance.png
	reimport: step 8: 01_street.png
	reimport: step 9: roof_membrane_normal.png
	reimport: step 10: roof_membrane_basecolor.png
	reimport: step 11: painted_old_steel_normal.png
	reimport: step 12: painted_old_steel_basecolor.png
	reimport: step 13: old_green_door_paint_normal.png
	reimport: step 14: old_green_door_paint_basecolor.png
	reimport: step 15: aged_concrete_normal.png
	reimport: step 16: aged_concrete_basecolor.png
	reimport: step 17: soviet_entrance.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 18: soviet_16_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 19: soviet_12_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 20: soviet_9_floor.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 21: city_map.glb
import: begin: Import Scene steps: 104
	import: step 0: Importing Scene...
	import: step 2: Running Custom Script...
	import: step 104: Saving...
ERROR: Parameter "t" is null.
   at: texture_2d_get (servers/rendering/dummy/storage/texture_storage.h:107)
import: end
	reimport: step 22: Finalizing Asset Import...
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
reimport: begin: (Re)Importing Assets steps: 22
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

CAPTURE dir=/home/runner/work/_temp/captures
CAPTURE /home/runner/work/_temp/captures/01_street.png err=0
CAPTURE /home/runner/work/_temp/captures/02_entrance.png err=0
CAPTURE /home/runner/work/_temp/captures/03_lobby.png err=0
CAPTURE /home/runner/work/_temp/captures/04_lift_landing.png err=0
CAPTURE /home/runner/work/_temp/captures/05_cabin.png err=0
CAPTURE /home/runner/work/_temp/captures/06_stairs.png err=0
CAPTURE /home/runner/work/_temp/captures/07_top_hatch.png err=0
CAPTURE /home/runner/work/_temp/captures/08_tech_floor.png err=0
CAPTURE /home/runner/work/_temp/captures/09_roof.png err=0
CAPTURE /home/runner/work/_temp/captures/10_roof_air.png err=0
CAPTURE /home/runner/work/_temp/captures/11_building.png err=0
CAPTURE /home/runner/work/_temp/captures/12_district.png err=0
CAPTURE done
```
## captures
```
total 13412
drwxr-xr-x 2 runner runner    4096 Nov 28 19:34 .
drwxr-xr-x 6 runner runner    4096 Nov 28 19:35 ..
-rw-r--r-- 1 runner runner  675515 Nov 28 19:32 01_street.png
-rw-r--r-- 1 runner runner  611760 Nov 28 19:32 02_entrance.png
-rw-r--r-- 1 runner runner 1497604 Nov 28 19:32 03_lobby.png
-rw-r--r-- 1 runner runner 1876544 Nov 28 19:32 04_lift_landing.png
-rw-r--r-- 1 runner runner 2087887 Nov 28 19:33 05_cabin.png
-rw-r--r-- 1 runner runner 1133380 Nov 28 19:33 06_stairs.png
-rw-r--r-- 1 runner runner 1234857 Nov 28 19:33 07_top_hatch.png
-rw-r--r-- 1 runner runner 1187001 Nov 28 19:33 08_tech_floor.png
-rw-r--r-- 1 runner runner 1014598 Nov 28 19:34 09_roof.png
-rw-r--r-- 1 runner runner  753018 Nov 28 19:34 10_roof_air.png
-rw-r--r-- 1 runner runner  842316 Nov 28 19:34 11_building.png
-rw-r--r-- 1 runner runner  790961 Nov 28 19:34 12_district.png
```
## build
```
total 122640
drwxr-xr-x  2 runner runner      4096 Nov 28 19:35 .
drwxr-xr-x 11 runner runner      4096 Nov 28 19:34 ..
-rw-r--r--  1 runner runner 124583931 Nov 28 19:35 rooftest-debug.apk
-rw-r--r--  1 runner runner    988594 Nov 28 19:35 rooftest-debug.apk.idsig
```
