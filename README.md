# Virus.ExE

A fictional 2007-era Windows XP desktop mystery and survival-horror game, built with **Godot 4**. You inherit a second-hand PC and investigate a week of strange emails, suspicious websites, unexplained outages and clues left by the previous owner.

## Windows game

This is a native Godot desktop project intended to export as a Windows executable.

### Run from source

1. Install Godot 4.4.1 or newer from https://godotengine.org/download/windows/.
2. Clone or download this repository.
3. Open Godot Project Manager → Import → select `project.godot`.
4. Press F6/F5 to run the game in the editor.

### Download a Windows build

Open the [GitHub Actions builds](https://github.com/domm1402/Virus.ExE-the-game/actions), choose the latest successful **Export Virus.ExE for Windows** run, and download the `Virus.ExE-Windows` artifact. GitHub may ask you to sign in to download workflow artifacts.

## Features

- XP-inspired desktop with Bliss-style hills, desktop icon grid, Start menu and taskbar.
- Multi-window desktop: drag, minimize, restore, maximize, focus and close application windows.
- Internet Explorer-style browser with fictional search results, bookmarks, forums, retro sites and a pretend download center.
- Outlook Express-style inbox with ordinary mail, phishing examples, suspicious attachments and story messages.
- My Computer, fictional folders and files, Downloads, Recycle Bin and Security Center.
- Notepad, calculator, Event Viewer, Help and Support, Control Panel themes, Case Journal and a visual-only media player.
- Fictional downloads and simulated security incidents; no actual malware or outside downloads.
- Threat meter, Wi-Fi and antivirus state, random events, scanning and System Restore.
- Mystery clues that reveal more about the previous owner and what happened to the computer.
- Endless objective sets: complete a set to unlock three more generated missions.
- Local save/load using Godot's private `user://` save folder.

## Controls

Mouse and keyboard. Click desktop icons or use Start to launch apps. Drag application title bars to move windows. Use the taskbar buttons to minimize or restore apps. The browser searches the fictional in-game web only.

## Safety and scope

All malware, files, browser pages, downloads, outages and security actions are **fictional game mechanics**. The game does not access, modify, encrypt, delete, scan or transmit real documents; it does not change Windows settings or connect to suspicious websites. Save data is stored only in the game's own private save-data folder.

## Project layout

- `project.godot` — Godot project configuration
- `main.tscn` — main scene
- `scripts/main.gd` — desktop UI, applications and gameplay
- `.github/workflows/build-windows.yml` — automated Windows export
