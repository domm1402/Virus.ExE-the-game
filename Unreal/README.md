# Virus.ExE — Unreal Engine project

This folder is a native Unreal Engine C++ project. The original Godot project remains on the `main` branch.

## Open it

1. Download the **Unreal project ZIP** from the `unreal-reboot` branch, or clone this repository and switch to that branch.
2. In the downloaded folder, open `Unreal/VirusEXE.uproject` with **Unreal Engine 5.4**.
3. If Unreal asks to rebuild the `VirusEXE` C++ modules, choose **Yes**. On Windows, install Visual Studio 2022 with the **Game development with C++** workload if Unreal reports that no compiler is available.
4. Wait for the editor to finish compiling, then press **Play**. The project is configured to use Unreal's built-in Entry map and the Virus.ExE game mode; you do not need to create a level first.
5. To make a Windows executable, use **Platforms → Windows → Package Project** (or **File → Package Project → Windows**, depending on editor layout) and choose an output folder.

## Current prototype features

- First-person controller with WASD movement, mouse look and E interaction.
- Runtime-created computer-room greybox and in-game terminal.
- Main menu with Start, New Game, Load Game, Settings and Quit.
- Graphics preset and difficulty selection; difficulty changes objective interaction counts.
- Fictional programs install on the in-game terminal and launch into generated test missions.
- Two sample missions with investigate, restore, contain and escape-style objectives.
- Local save slot for the selected difficulty.

## Important status

This is a **source project**, not a precompiled Windows executable. It has not yet been compiled or run in Unreal Engine in this environment, so I cannot guarantee a clean build until Unreal performs the first compile on your machine. If Unreal reports a C++ error, send the exact error text and I can patch the source.

The current rooms and interactions are an early greybox prototype, not finished Steam-quality content. It does not yet include finished character/monster art, authored environments, sound design, a full cinematic pull-in, campaign progression saves, key rebinding, or working master-volume control. The volume slider is currently a preview only.

All computer activity, program installation and virus events are fictional in-game simulations. The project does not inspect, download, modify or execute files on the real computer.

## Project layout

- `VirusEXE.uproject` — Unreal project descriptor
- `Config/` — startup map, game mode and input configuration
- `Source/VirusEXE/` — C++ gameplay module
