# Virus.ExE — Unreal Engine 5.8 project

This folder is a native Unreal Engine C++ project. It targets **Unreal Engine 5.8**, the latest generally released UE5 version. Unreal Engine 5.9 is currently a Preview release, so this project does not target that pre-release build. The original Godot project remains on the `main` branch.

## Open and package

1. Download this branch as a ZIP and extract it.
2. Open `Unreal/VirusEXE.uproject` with Unreal Engine **5.8**.
3. If Unreal asks to rebuild the C++ modules, choose **Yes**. On Windows, install Visual Studio 2022 with the **Game development with C++** workload if Unreal reports that no compiler is available.
4. Wait for the editor to finish compiling, then press **Play**. The project uses Unreal's built-in Entry map and the Virus.ExE game mode; no level creation is required for the prototype.
5. To make a Windows executable, use **Platforms → Windows → Package Project** and choose an output folder.

## Prototype features

- First-person controller with WASD movement, mouse look and E interaction.
- Runtime-created computer-room greybox and in-game terminal.
- Main menu with Start, New Game, Load Game, Settings and Quit.
- Graphics preset and difficulty selection; difficulty changes objective interaction counts.
- Fictional programs install on the in-game terminal and launch into generated test missions.
- Two sample missions with investigate, restore, contain and escape-style objectives.
- Local save slot for the selected difficulty.

## Build status and limitations

This is a **source project**, not a precompiled Windows executable. It has not yet been compiled or run in Unreal Engine in this environment. I found and corrected a malformed line in the save-game C++ header that would have caused a compiler failure, and updated the project and build targets to UE 5.8. A successful local build still needs to be confirmed by the Unreal Editor.

The current rooms and interactions are an early greybox prototype, not finished Steam-quality content. It does not yet include finished character/monster art, authored environments, sound design, a full cinematic pull-in, campaign progression saves, key rebinding, or working master-volume control. The volume slider is currently a preview only.

All computer activity, program installation and virus events are fictional in-game simulations. The project does not inspect, download, modify or execute files on the real computer.
