# Virus.ExE — Unreal Engine reboot

This folder starts the Unreal Engine 5 C++ reboot. The original Godot prototype remains in the repository as a reference; it is not the new target game.

## Creative direction

A first-person psychological horror game built around a fictional retro desktop. Programs install themselves as in-game events. Opening a program triggers a cinematic transition into a distinct horror scenario. Each scenario is data-driven and can use different objective types: escape, investigate, restore systems, survive, or contain an anomaly.

## Source foundation added

- Unreal 5.4 C++ project descriptor, game/editor targets and module.
- First-person character with WASD, mouse look and E interaction.
- A game mode that spawns a player start and a retro terminal.
- In-world terminal actor with fictional program installation state.
- Camera fade transition when opening an installed program.
- Data-asset mission definitions and typed objectives.
- Procedural corridor greybox generation as an early level blockout.

## Honest development status

This is an **early source-code foundation**, not a finished playable game or Steam demo. It has not yet been compiled in Unreal Engine. The repository does not yet contain finished art, sound, animation, enemy AI, polished UI, authored maps, save progression, accessibility options, mission Data Assets, or a packaged Unreal build. The terminal's Programs array must be populated with mission Data Assets in the Unreal editor before the program-launch loop can be played through.

## Setup

1. Install Unreal Engine 5.4 and a compatible C++ toolchain.
2. Open Unreal/VirusEXE.uproject and allow IDE project files to be generated.
3. Compile the VirusEXE editor target.
4. Create VirusMissionData Data Assets and assign them to the DesktopTerminal's Programs array in a test level.
5. Replace the greybox with authored environments, lighting, audio, interactions, mission-specific objectives and enemy behaviour.

All malware, installation events, infected programs and system activity are fictional in-game simulation. No real computer files or operating-system settings are touched.
