# Virus.ExE — Unreal Engine reboot

This is the Unreal Engine 5.4 reboot branch. The original Godot prototype remains on `main`; this branch is the new C++ direction.

## Prototype loop added

- First-person character: WASD movement, mouse look and E interaction.
- Procedural starter room with a floor, back wall and point light.
- Runtime-built main menu: Start / New Game, Load Game, Settings, Discord placeholder and Quit.
- Settings: mouse sensitivity, graphics quality presets and Easy / Medium / Hard / Nightmare difficulty selection.
- Difficulty scales the number of interactions required for objectives.
- Fictional programs install themselves on the in-game terminal.
- Two built-in test programs are generated at runtime; no manual Data Asset setup is needed for the first test.
- Opening a program fades to a generated corridor mission.
- Mission objective markers can be activated with E. The first test mission has investigate, restore-relays and escape steps; the second has investigate and contain steps.
- Completing a mission returns the player to the desktop. Interacting with the terminal then installs the next program.
- A local save slot is created and the selected difficulty is restored by Load Game.

## Important limitations

This is still an **uncompiled prototype**, not a verified playable build or Steam-ready game. I cannot run Unreal Engine 5.4 in this environment, so the C++ has not been compiled or tested in-editor. The current mission spaces are greybox corridors with cube markers, not finished horror levels. There is no enemy AI, authored art, sound design, proper cinematic pull-in animation, full campaign save-state, key rebinding, or working master-volume control yet. The volume slider is currently a UI preview only. The Discord button is intentionally disabled until a real invite URL is supplied.

The menu and game mode are code-driven. To test in Unreal:
1. Install Unreal Engine 5.4 and a compatible C++ compiler (Visual Studio with the Game development with C++ workload on Windows).
2. Open `Unreal/VirusEXE.uproject` and let Unreal generate project files.
3. Create a new empty level in the editor and set its World Settings GameMode Override to `VirusEXEGameMode` (or set it as the project's default game mode).
4. Press Play. The main menu should appear; choose Start / New Game, walk toward the terminal and press E, then follow the objective markers and press E on each.
5. Report any compiler or Output Log errors so they can be fixed against the exact Unreal version and toolchain.

All program installation, virus activity and system events are fictional game simulations. The game does not inspect, alter, download or execute anything on the real computer.
