# BudgieGTA — Godot 4

An original third-person open-world city prototype for Windows PC, made with Godot 4. It is a fan-made independent project and is not the official Grand Theft Auto VI or affiliated with Rockstar Games.

## Current prototype
- Third-person character controller
- Mouse-look camera
- Walk, sprint and jump
- Procedural downtown blockout with roads and buildings
- Large ground plane configured for a roughly 300 km² target footprint
- Windows desktop export preset
- GitHub Actions workflow to build a Windows executable

**Scope note:** The 300 km² figure is the planned world footprint, not 300 km² of finished authored content. This starter project is a small playable blockout. It does not yet contain cars, missions, traffic, pedestrians, interiors, save systems or a finished streaming terrain system.

## Run in Godot
1. Install Godot 4.4.1 or a compatible Godot 4 release.
2. Clone or download this repository.
3. Import `project.godot` in Godot.
4. Press F6/F5 (or click Run Project).

## Build the Windows .exe
The repository includes `.github/workflows/build-windows.yml`. On GitHub, open **Actions → Build BudgieGTA for Windows → Run workflow**. When it finishes, download the `BudgieGTA-Windows` artifact. It contains `BudgieGTA.exe` and the exported game data.

You can also install the matching Godot export templates and use **Project → Export → Windows Desktop** locally.

## Controls
- WASD: move
- Shift: sprint
- Space: jump
- Mouse: look around
- Escape: release mouse

Use original game assets or assets you have permission to use.
