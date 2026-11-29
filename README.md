# Virus.ExE

A fictional 2007-era Windows XP desktop survival-horror game, built with **Godot 4**. You play through one strange week on a second-hand PC: investigate emails, browse suspicious websites, spot scams, scan fictional files, and keep the desktop alive as the threat escalates.

## Windows game

This is a native Godot project intended to export as a **Windows 10/11 desktop executable**. It is not a browser game.

### Build the Windows .exe

1. Install **Godot 4.3 or newer** from https://godotengine.org/download/windows/.
2. Download or clone this repository.
3. Open Godot Project Manager → **Import** → select this folder's `project.godot`.
4. Press **F6/F5** to run the game in the editor.
5. For a Windows build, open **Project → Export**, add a **Windows Desktop** preset, install the export templates when prompted, then click **Export Project**.
6. Save as `Virus.ExE.exe`.

The repository contains source project files; a compiled Windows executable is not included yet.

## Gameplay

- XP-inspired desktop, taskbar, Start menu, browser, inbox and Security Center.
- Fictional suspicious websites including `totallynotavirus.com`.
- Phishing emails, suspicious attachments and deceptive download prompts.
- A threat meter that rises as the week progresses.
- Simulated Wi-Fi and antivirus outages, odd pop-ups and changing desktop behaviour.
- Scan, restore protection, reconnect Wi-Fi and complete objectives.
- Seven-day survival run with an end-of-week report.

## Controls

Mouse only. Open desktop icons or use **Start** to launch applications. Use the browser's bookmarks to explore. Check email, and use Security Center to scan and restore protection.

## Safety / scope

All malware, file changes, outages, browser pages and security actions are **fictional game mechanics**. The game does not access, modify, encrypt, delete, scan or transmit real files; it does not change Windows settings or connect to suspicious websites. The fake domain is displayed only as text inside the in-game browser.

## Project layout

- `project.godot` — project configuration
- `main.tscn` — main scene
- `scripts/main.gd` — game UI and gameplay loop
