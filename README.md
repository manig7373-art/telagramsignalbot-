# YAANAI

YAANAI is a Godot 4.x 3D open-world jungle survival and elephant combat project. It uses procedural primitive meshes and generated systems only, so no paid or copyrighted third-party assets are required.

## Requirements
- Godot 4.2 or newer.
- Windows 11, Linux, or macOS for editing; Windows export templates for Windows builds.

## Installation and run
1. Open Godot 4.x.
2. Import this folder with `project.godot`.
3. Press Play. The main scene is `scenes/MainMenu.tscn`.

## Controls
- W/S: forward/reverse
- A/D: turn
- Shift: run
- Space: charge sprint
- Left Mouse: tusk attack
- Right Mouse: trunk attack
- E: eat/drink/interact near food or water
- R: stomp
- F: rest/sleep and restore stamina
- C: camera mode hook for future modes
- Esc: pause
- Mouse: rotate third-person camera
- Mouse wheel: zoom

## Project structure
- `scenes/`: main menu, jungle world, player elephant scenes.
- `scripts/elephant/`: movement, needs, combat.
- `scripts/animals/`: base animal AI, predator AI, herd defense AI.
- `scripts/world/`: procedural jungle, day/night, weather.
- `scripts/ui/`: HUD, pause menu, camera, main menu.
- `scripts/systems/`: game manager, missions, save system.
- `scripts/audio/`: audio manager stub and volume control point.
- `assets/procedural/`: reserved for generated/open assets.
- `data/`: reserved for future data-driven animals/missions.
- `save/`: repository placeholder; runtime saves use `user://yaanai_save.json`.

## Gameplay systems
Explore the jungle, manage hunger/thirst/stamina/health, eat plants/leaves, drink from the river/pond/waterfall, avoid or fight predators, find the herd, complete objective missions, rest through night danger, and save/load progress.

## Add animals
Duplicate the `make_animal` call in `scripts/world/WorldManager.gd`, choose a species name, predator flag, spawn position, speed, health, and food preferences. For unique predator logic, extend `scripts/animals/PredatorAI.gd`.

## Add missions
Add a dictionary with `id`, `text`, and `done` to `missions` in `scripts/systems/MissionSystem.gd`, then call `MissionSystem.notify("your_id")` from the relevant gameplay system.

## Add food
Add any `Node3D` to group `food` and optionally set `nutrition`. The player elephant consumes nearby food with E.

## Add water locations
Add any `Node3D` to group `water`. The player elephant drinks nearby water with E.

## Export Windows build
Install Godot export templates, open Project > Export, add Windows Desktop preset, choose an output folder, and export.

## Export Android build
Install Android SDK/JDK and Godot Android export templates, configure Editor Settings > Export > Android, add an Android preset, enable touch controls in future UI polish, and export APK/AAB.

## Known limitations
The game is complete and playable as a coherent prototype using procedural primitives instead of downloaded art/audio. Animations are represented by gameplay states and procedural actions; production-quality rigged elephant and animal animations can be added later without changing the systems.
