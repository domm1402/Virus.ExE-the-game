extends Control

# Virus.ExE — all malware, files, network events and system failures are fictional UI simulations.
const BG = Color("#62a9e8")
const PANEL = Color("#ece9d8")
const BLUE = Color("#245edb")
const DARK = Color("#17233b")
const GREEN = Color("#1b7b42")
const RED = Color("#b52a2a")

var day := 1
var hour := 8
var minute := 0
var infection := 7
var suspicion := 0
var money := 42
var wifi := true
var antivirus := true
var running := true
var current_app := "desktop"
var event_count := 0
var selected_file := ""
var log_lines: Array[String] = ["08:00 — Welcome to your new PC.", "08:01 — Windows XP is ready."]
var tasks: Array[String] = ["Read the welcome email", "Check the strange attachment", "Run a full antivirus scan", "Spot the phishing email", "Restore antivirus protection", "Reconnect the Wi-Fi", "Find the previous owner’s note", "Read the service provider notice"]
var completed: Array[String] = []
var desktop: Control
var app_layer: PanelContainer
var status_label: Label
var clock_label: Label
var infection_bar: ProgressBar
var log_box: RichTextLabel
var task_box: RichTextLabel
var desktop_icons: GridContainer
var timer: Timer
var popup_layer: CanvasLayer
var scan_running := false
var dragging_window := false
var drag_offset := Vector2.ZERO
var notes_text := "My notes from the old computer...\n\nRemember: never trust urgent pop-ups."
var calculator_display := "0"
var open_windows: Array[Control] = []
var window_buttons: Dictionary = {}
var taskbar_apps: HBoxContainer
var story_flags: Dictionary = {}
var browser_url := "http://home.local"
var objective_set := 0
var lifetime_objectives := 8
var clues: Array[String] = []
var media_playing := false
var selected_track := "Dial-up Dreams — Main Menu Theme"
var fake_downloads: Array[String] = []
var deleted_downloads: Array[String] = []
var media_audio_player: AudioStreamPlayer
var media_sample_index := 0
var simulated_processes := {"Explorer.exe": true, "IExplore.exe": true, "Outlook Express": true, "Security Center": true, "Notepad": true, "Calculator": true, "Virus.ExE Event Monitor": true}
var search_history: Array[String] = []
var objective_sites := ["retro-games.local", "wallpaper-world.local", "free-music.local", "pc-help.local", "totallynotavirus.com", "mybank.local", "chatroom.local", "fan-club.local", "drivers-now.local", "video-zone.local", "download-hub.local", "old-forum.local"]

func _ready() -> void:
    get_window().title = "Virus.ExE"
    var xp_theme := Theme.new()
    var xp_font := SystemFont.new()
    xp_font.font_names = PackedStringArray(["Tahoma", "Arial"])
    xp_theme.default_font = xp_font
    xp_theme.default_font_size = 14
    theme = xp_theme
    _build_desktop()
    _setup_media_audio()
    _build_popup_layer()
    _refresh_hud()
    _show_desktop()
    timer = Timer.new()
    timer.wait_time = 8.0
    timer.timeout.connect(_tick)
    add_child(timer)
    timer.start()
    _log("The date is Tuesday, 17 April 2007. Keep this computer alive.")

func _style_box(color: Color, border: Color = Color("#536987")) -> StyleBoxFlat:
    var s := StyleBoxFlat.new()
    s.bg_color = color
    s.border_color = border
    s.set_border_width_all(2)
    s.content_margin_left = 8
    s.content_margin_right = 8
    s.content_margin_top = 6
    s.content_margin_bottom = 6
    return s

func _label(text: String, size := 15, color := DARK) -> Label:
    var l := Label.new()
    l.text = text
    l.add_theme_font_size_override("font_size", size)
    l.add_theme_color_override("font_color", color)
    return l

func _button(text: String, action: Callable, width := 150) -> Button:
    var b := Button.new()
    b.text = text
    b.custom_minimum_size = Vector2(width, 34)
    b.pressed.connect(action)
    b.add_theme_font_size_override("font_size", 14)
    return b

func _build_desktop() -> void:
    desktop = Control.new()
    desktop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(desktop)
    var wallpaper := ColorRect.new()
    wallpaper.color = BG
    wallpaper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    desktop.add_child(wallpaper)
    var glow := ColorRect.new()
    glow.color = Color("#78baf0")
    glow.position = Vector2(0, 0)
    glow.size = Vector2(1280, 560)
    glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
    desktop.add_child(glow)
    # Approximate the iconic green rolling-hill Windows XP Bliss wallpaper.
    var far_hill := Polygon2D.new()
    far_hill.color = Color("#78b84b")
    far_hill.polygon = PackedVector2Array([Vector2(0, 470), Vector2(180, 405), Vector2(360, 420), Vector2(560, 365), Vector2(760, 395), Vector2(960, 350), Vector2(1280, 390), Vector2(1280, 760), Vector2(0, 760)])
    desktop.add_child(far_hill)
    var near_hill := Polygon2D.new()
    near_hill.color = Color("#4b9638")
    near_hill.polygon = PackedVector2Array([Vector2(0, 590), Vector2(180, 525), Vector2(380, 540), Vector2(600, 500), Vector2(820, 535), Vector2(1040, 480), Vector2(1280, 520), Vector2(1280, 760), Vector2(0, 760)])
    desktop.add_child(near_hill)
    var title := _label("Windows XP  |  Home Edition", 17, Color.WHITE)
    title.position = Vector2(28, 16)
    desktop.add_child(title)
    desktop_icons = GridContainer.new()
    desktop_icons.columns = 2
    desktop_icons.position = Vector2(24, 72)
    desktop_icons.add_theme_constant_override("h_separation", 18)
    desktop_icons.add_theme_constant_override("v_separation", 10)
    desktop.add_child(desktop_icons)
    _icon("🖥", "My Computer", _open_computer)
    _icon("🌐", "Internet", _open_browser)
    _icon("✉", "Outlook Express", _open_mail)
    _icon("🛡", "Security Center", _open_security)
    _icon("🗑", "Recycle Bin", _open_recycle)
    _icon("📋", "To-do list", _open_tasks)
    _icon("📦", "Downloads", _open_downloads)
    _icon("📝", "Notepad", _open_notepad)
    _icon("📊", "Event Viewer", _open_event_viewer)
    _icon("📔", "Case Journal", _open_case_journal)
    _icon("🎵", "Media Player", _open_media_player)
    _icon("🧰", "Task Manager", _open_task_manager)
    var hud := PanelContainer.new()
    hud.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    hud.offset_top = -48
    hud.add_theme_stylebox_override("panel", _style_box(Color("#174caa"), Color("#6c9de5")))
    desktop.add_child(hud)
    var bar := HBoxContainer.new()
    bar.add_theme_constant_override("separation", 10)
    hud.add_child(bar)
    var start := Button.new()
    start.text = "🪟 Start"
    start.custom_minimum_size = Vector2(112, 38)
    start.pressed.connect(_open_start)
    bar.add_child(start)
    taskbar_apps = HBoxContainer.new()
    taskbar_apps.add_theme_constant_override("separation", 4)
    bar.add_child(taskbar_apps)
    status_label = _label("System OK", 14, Color.WHITE)
    bar.add_child(status_label)
    var spacer := Control.new()
    spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    bar.add_child(spacer)
    clock_label = _label("08:00 AM", 14, Color.WHITE)
    bar.add_child(clock_label)
    var app_panel := PanelContainer.new()
    app_panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    app_panel.position = Vector2(-330, 18)
    app_panel.size = Vector2(300, 170)
    app_panel.add_theme_stylebox_override("panel", _style_box(Color("#f3f0e5")))
    desktop.add_child(app_panel)
    var stats := VBoxContainer.new()
    app_panel.add_child(stats)
    stats.add_child(_label("PC HEALTH MONITOR", 15))
    infection_bar = ProgressBar.new()
    infection_bar.max_value = 100
    infection_bar.custom_minimum_size = Vector2(260, 20)
    stats.add_child(_label("Suspicious activity", 12))
    stats.add_child(infection_bar)
    task_box = RichTextLabel.new()
    task_box.custom_minimum_size = Vector2(260, 76)
    task_box.fit_content = false
    task_box.add_theme_font_size_override("normal_font_size", 12)
    stats.add_child(task_box)

func _icon(symbol: String, caption: String, action: Callable) -> void:
    var b := Button.new()
    b.text = symbol + "\n" + caption
    b.custom_minimum_size = Vector2(110, 66)
    b.add_theme_font_size_override("font_size", 14)
    b.add_theme_color_override("font_color", Color.WHITE)
    b.add_theme_color_override("font_hover_color", Color("#ffe9a8"))
    b.pressed.connect(action)
    desktop_icons.add_child(b)

func _build_popup_layer() -> void:
    popup_layer = CanvasLayer.new()
    add_child(popup_layer)

func _show_window(title: String, size := Vector2(720, 500)) -> VBoxContainer:
    var panel := PanelContainer.new()
    app_layer = panel
    panel.position = (get_viewport_rect().size - size) / 2.0 + Vector2(randf_range(-34, 34), randf_range(-24, 24))
    panel.size = size
    panel.custom_minimum_size = Vector2(340, 220)
    panel.add_theme_stylebox_override("panel", _style_box(PANEL, Color("#5278a8")))
    popup_layer.add_child(panel)
    open_windows.append(panel)
    panel.z_index = open_windows.size()
    panel.gui_input.connect(_on_panel_input.bind(panel))
    var outer := VBoxContainer.new()
    outer.add_theme_constant_override("separation", 8)
    panel.add_child(outer)
    var title_bar := PanelContainer.new()
    title_bar.add_theme_stylebox_override("panel", _style_box(Color("#1765c1"), Color("#6ea7e8")))
    title_bar.mouse_filter = Control.MOUSE_FILTER_STOP
    title_bar.gui_input.connect(_on_titlebar_input.bind(panel))
    var top := HBoxContainer.new()
    var name := _label("🪟 " + title, 18, Color.WHITE)
    name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    top.add_child(name)
    top.add_child(_button("—", func(): _minimize_window(panel), 34))
    top.add_child(_button("□", func(): _maximize_window(panel), 34))
    var close_button := _button("✕", func(): _close_window(panel), 38)
    close_button.add_theme_color_override("font_color", Color("#7d1010"))
    top.add_child(close_button)
    title_bar.add_child(top)
    outer.add_child(title_bar)
    outer.add_child(HSeparator.new())
    var body := VBoxContainer.new()
    body.size_flags_vertical = Control.SIZE_EXPAND_FILL
    body.add_theme_constant_override("separation", 9)
    outer.add_child(body)
    var tab := _button(title, func(): _toggle_window(panel), 118)
    tab.custom_minimum_size.y = 30
    taskbar_apps.add_child(tab)
    window_buttons[panel.get_instance_id()] = tab
    _focus_window(panel)
    return body

func _on_panel_input(event: InputEvent, panel: Control) -> void:
    if event is InputEventMouseButton and event.pressed:
        _focus_window(panel)

func _focus_window(panel: Control) -> void:
    if not is_instance_valid(panel):
        return
    panel.visible = true
    panel.z_index = 100
    for other in open_windows:
        if is_instance_valid(other) and other != panel:
            other.z_index = maxi(0, other.z_index - 1)
    app_layer = panel

func _toggle_window(panel: Control) -> void:
    if not is_instance_valid(panel):
        return
    if panel.visible:
        panel.visible = false
    else:
        _focus_window(panel)

func _minimize_window(panel: Control) -> void:
    if is_instance_valid(panel):
        panel.hide()

func _maximize_window(panel: Control) -> void:
    if not is_instance_valid(panel):
        return
    if panel.get_meta("maximized", false):
        panel.position = panel.get_meta("restore_position", Vector2(180, 100))
        panel.size = panel.get_meta("restore_size", Vector2(720, 500))
        panel.set_meta("maximized", false)
    else:
        panel.set_meta("restore_position", panel.position)
        panel.set_meta("restore_size", panel.size)
        panel.position = Vector2(12, 12)
        panel.size = get_viewport_rect().size - Vector2(24, 72)
        panel.set_meta("maximized", true)
    _focus_window(panel)

func _close_window(panel: Control) -> void:
    if not is_instance_valid(panel):
        return
    var key := panel.get_instance_id()
    if window_buttons.has(key):
        window_buttons[key].queue_free()
        window_buttons.erase(key)
    open_windows.erase(panel)
    panel.queue_free()
    app_layer = null
    for candidate in open_windows:
        if is_instance_valid(candidate):
            _focus_window(candidate)
            break

func _show_desktop() -> void:
    current_app = "desktop"
    for panel in open_windows:
        if is_instance_valid(panel):
            panel.hide()
    _refresh_hud()

func _open_start() -> void:
    var body := _show_window("Start Menu", Vector2(380, 520))
    body.add_child(_label("Welcome back.", 22))
    body.add_child(_label("Choose an application:"))
    var scroll := ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    body.add_child(scroll)
    var menu := VBoxContainer.new()
    menu.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.add_child(menu)
    menu.add_child(_button("My Computer", _open_computer))
    menu.add_child(_button("Internet Explorer", _open_browser))
    menu.add_child(_button("Outlook Express", _open_mail))
    menu.add_child(_button("Security Center", _open_security))
    menu.add_child(_button("To-do list", _open_tasks))
    menu.add_child(_button("Downloads", _open_downloads))
    menu.add_child(_button("Notepad", _open_notepad))
    menu.add_child(_button("Calculator", _open_calculator))
    menu.add_child(_button("Event Viewer", _open_event_viewer))
    menu.add_child(_button("Help and Safety Guide", _open_help))
    menu.add_child(_button("Save Game", _save_game))
    menu.add_child(_button("Load Game", _load_game))
    menu.add_child(_button("Control Panel", _open_control_panel))
    menu.add_child(_button("Case Journal", _open_case_journal))
    menu.add_child(_button("Media Player", _open_media_player))
    menu.add_child(_button("Task Manager", _open_task_manager))
    menu.add_child(_button("Recycle Bin", _open_recycle))
    menu.add_child(_button("Shut down", _shutdown))

func _open_computer() -> void:
    current_app = "computer"
    var body := _show_window("My Computer", Vector2(720, 500))
    body.add_child(_label("Local Disk (C:)   |   18.4 GB free of 40.0 GB", 16))
    body.add_child(_label("Folders", 18))
    for item in ["Documents", "Pictures", "Music", "Program Files", "Windows", "IMPORTANT_NOTES.txt", "holiday_photo.jpg", "read_this_first!!.txt"]:
        var row := HBoxContainer.new()
        row.add_child(_label("📁  " + item, 15))
        row.add_spacer(false)
        row.add_child(_button("Open", func(): _open_file(item), 90))
        body.add_child(row)
    body.add_child(_label("Note: these are fictional game files. Nothing on your real PC is accessed.", 11, Color("#555555")))

func _open_file(name: String) -> void:
    selected_file = name
    var body := _show_window(name, Vector2(580, 380))
    var contents := "This file looks normal."
    if name.contains("read_this") or name.contains("IMPORTANT"):
        contents = "You found a note tucked away in Documents.\n\nIf a website asks you to install a 'codec' to view a video, close it. If an email seems urgent, verify who sent it.\n\n— Previous owner"
    elif name.contains("holiday"):
        contents = "holiday_photo.jpg\nA tiny preview icon. The image file is safe."
    elif infection > 45 and name == "Documents":
        contents = "Some filenames look unfamiliar. Your desktop may be compromised."
    body.add_child(_label(contents, 16))
    body.add_child(_button("Back to My Computer", _open_computer))

func _open_browser() -> void:
    current_app = "browser"
    var body := _show_window("Internet Explorer", Vector2(820, 540))
    body.add_child(_label("Address:"))
    var address := LineEdit.new()
    address.text = browser_url
    address.placeholder_text = "Enter a website address"
    body.add_child(address)
    var result := RichTextLabel.new()
    result.size_flags_vertical = Control.SIZE_EXPAND_FILL
    result.bbcode_enabled = true
    result.add_theme_font_size_override("normal_font_size", 15)
    var search_row := HBoxContainer.new()
    var search_input := LineEdit.new()
    search_input.placeholder_text = "Search the web..."
    search_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    search_row.add_child(search_input)
    search_row.add_child(_button("Google Search", func():
        address.text = "http://search.local/?q=" + search_input.text.uri_encode().replace("%20", "+")
        _visit_site(address.text, result), 150))
    body.add_child(search_row)
    body.add_child(result)
    var go := _button("Go", func(): _visit_site(address.text, result))
    body.add_child(go)
    body.add_child(_label("Bookmarks:"))
    var links := HBoxContainer.new()
    body.add_child(links)
    links.add_child(_button("Search", func(): address.text = "http://search.local"; _visit_site(address.text, result), 110))
    links.add_child(_button("TotallyNotAVirus", func(): address.text = "http://totallynotavirus.com"; _visit_site(address.text, result), 170))
    links.add_child(_button("Bank", func(): address.text = "http://mybank.local"; _visit_site(address.text, result), 110))
    links.add_child(_button("Downloads", func(): address.text = "http://downloads.local"; _visit_site(address.text, result), 120))
    body.add_child(_label("More favorites:"))
    var more_links := HBoxContainer.new()
    body.add_child(more_links)
    more_links.add_child(_button("Retro Games", func(): address.text = "http://retro-games.local"; _visit_site(address.text, result), 125))
    more_links.add_child(_button("Old Forum", func(): address.text = "http://old-forum.local"; _visit_site(address.text, result), 125))
    more_links.add_child(_button("Wallpaper", func(): address.text = "http://wallpaper-world.local"; _visit_site(address.text, result), 125))
    _visit_site(browser_url, result)

func _visit_site(url: String, result: RichTextLabel) -> void:
    browser_url = url.strip_edges().to_lower()
    result.clear()
    if browser_url.contains("totallynotavirus.com"):
        result.append_text("[center][color=#b22222][font_size=24]TOTALLY NOT A VIRUS!!![/font_size][/color]\n[/center]")
        result.append_text("Congratulations, visitor! Your PC is probably fine. Download our FREE video codec to continue!\n\n[bgcolor=#ffe4a8]ALERT: This fictional site is suspicious. Do not download unknown files.[/bgcolor]\n\n")
        result.append_text("The page has 17 flashing banners and a countdown that keeps resetting.\n")
        if not completed.has("Investigate the fake download site"):
            body_task("Investigate the fake download site")
        result.append_text("\n")
        var b := _button("Download FREE_CODEC.exe", func(): _download_trap())
        result.add_child(b)
        _log("Browser warning: totallynotavirus.com is using pressure tactics.")
    elif browser_url.contains("mybank"):
        result.append_text("[color=#245edb][font_size=22]First National Bank[/font_size][/color]\n\n")
        result.append_text("Your account needs urgent verification. Click the button to restore access.\n\n")
        var b := _button("Verify account", func(): _phishing_trap())
        result.add_child(b)
        result.append_text("[color=#777777]Check the address carefully. This is a simulated phishing exercise.[/color]")
    elif browser_url.contains("search"):
        var query := "the internet"
        if browser_url.contains("?q="):
            query = browser_url.get_slice("?q=", 1).replace("+", " ").uri_decode()
        search_history.append(query)
        result.append_text("[center][color=#245edb][font_size=28]GooGle[/font_size][/color]\n")
        result.append_text("[color=#555555]The web, circa 2007[/color][/center]\n\n")
        result.append_text("Search results for: [b]" + query + "[/b]\n\n")
        result.append_text("[color=#245edb]1. Retro PC Help — Fix common Windows problems[/color]\n")
        result.append_text("Friendly guides, old drivers and troubleshooting tips.\n\n")
        result.append_text("[color=#245edb]2. Old Web Archive — Games, music and forums[/color]\n")
        result.append_text("A fan-made directory of classic internet pages.\n\n")
        result.append_text("[color=#b36b00]3. Sponsored: FREE PC SPEED BOOSTER!!![/color]\n")
        result.append_text("Your computer may have 438 errors. Install our mystery cleaner now!\n\n")
        result.append_text("[color=#245edb]4. TotallyNotAVirus — Free downloads[/color]\n")
        result.append_text("A suspiciously enthusiastic download site.\n")
        result.add_child(_button("Open sponsored PC cleaner", func(): _visit_site("http://downloads.local", result), 220))
        _complete_action("search")
    elif browser_url.contains("downloads.local"):
        result.append_text("[font_size=22]Download Center[/font_size]\n\n")
        result.append_text("Choose a fictional download to add to your in-game Downloads folder.\n\n")
        for pack in ["FREE_CODEC.exe", "PC_SPEED_BOOSTER.exe", "FUNNY_SCREENSAVER.scr", "GAME_PATCH_2007.exe", "FLASH_PLAYER_UPDATE.exe", "WALLPAPER_PACK.scr", "CHAT_EMOTICONS.exe", "DRIVER_FIX_TOOL.exe"]:
            result.append_text("• " + pack + " — Unknown publisher\n")
            result.add_child(_button("Download " + pack, func(): _add_fake_download(pack), 250))
        result.append_text("\n[color=#777777]Downloads are pretend game items, not real files.[/color]")
        _complete_action("download_page")
    elif browser_url.contains("retro-games") or browser_url.contains("wallpaper") or browser_url.contains("pc-help") or browser_url.contains("forum") or browser_url.contains("chatroom") or browser_url.contains("free-music") or browser_url.contains("video-zone") or browser_url.contains("drivers-now") or browser_url.contains("fan-club") or browser_url.contains("download-hub") or browser_url.contains("old-forum"):
        result.append_text("[font_size=22]Welcome to " + browser_url.trim_prefix("http://") + "[/font_size]\n\n")
        result.append_text("A very 2007-looking community page. Guestbook, forum posts, downloads and tiny GIF buttons.\n\n")
        result.append_text("[color=#245edb]Latest post: Has anyone else seen weird pop-ups today?[/color]\n")
        result.append_text("User 'dialup_dreamer' says their desktop icons keep changing.\n")
        _complete_action("inspect_site")
    else:
        result.append_text("[font_size=22]Welcome to the Internet[/font_size]\n\n")
        result.append_text("A quiet corner of the web. You can explore the suspicious links from your email.\n")
    _refresh_hud()

func _add_fake_download(pack: String) -> void:
    if not fake_downloads.has(pack):
        fake_downloads.append(pack)
    _log("Downloaded " + pack + " to the fictional Downloads folder.")
    _complete_action("download")
    _alert("Download complete", pack + " was added to your in-game Downloads folder. Open Downloads to decide what to do next.")
    _refresh_hud()

func _open_downloads() -> void:
    var body := _show_window("Downloads", Vector2(600, 420))
    body.add_child(_label("Internet Explorer — Download history", 18))
    if fake_downloads.is_empty():
        body.add_child(_label("No downloads yet.", 15))
    for pack in fake_downloads:
        body.add_child(_label("📦  " + pack + "  |  Unknown publisher", 14))
        body.add_child(_button("Run " + pack, func(): _run_fake_download(pack), 240))
        body.add_child(_button("Delete " + pack, func(): _delete_fake_download(pack), 240))
    body.add_child(_label("These are simulated game objects. Nothing is saved to your real Downloads folder.", 11))

func _run_fake_download(pack: String) -> void:
    _log("You ran " + pack + " inside the simulation.")
    _download_trap()

func _download_trap() -> void:
    infection = mini(100, infection + 24)
    suspicion += 18
    _log("You ran the suspicious download. The fictional infection meter increased.")
    _alert("Unexpected installer", "A fake codec installer opened. Your PC feels slower. Check Security Center.")
    _refresh_hud()

func _phishing_trap() -> void:
    infection = mini(100, infection + 18)
    suspicion += 15
    _log("You entered the fake bank page. A warning appears in your browser.")
    _alert("Account warning", "That address was not your bank. Close the page and run a scan.")
    _refresh_hud()

func _open_mail() -> void:
    current_app = "mail"
    var body := _show_window("Outlook Express — Inbox (5)", Vector2(760, 520))
    body.add_child(_label("Inbox     |     From                  Subject", 14))
    body.add_child(_button("📩  Mom — Photos from Sunday", func(): _read_mail("family")))
    body.add_child(_button("📩  IT Support — Password expires TODAY!!!", func(): _read_mail("phish")))
    body.add_child(_button("📩  Unknown Sender — Invoice_0417.zip", func(): _read_mail("attachment")))
    body.add_child(_button("📩  Previous Owner — Please read this first", func(): _read_mail("owner")))
    body.add_child(_button("📩  Local ISP — Scheduled maintenance", func(): _read_mail("isp")))
    body.add_child(_label("Tip: urgency, unexpected attachments and unfamiliar senders are warning signs.", 12))

func _read_mail(kind: String) -> void:
    var body := _show_window("Message", Vector2(620, 420))
    if kind == "family":
        body.add_child(_label("From: family@example.local\nSubject: Photos from Sunday", 15))
        body.add_child(_label("Hi! Here are the pictures from the weekend. See you soon.", 17))
        body.add_child(_button("Mark as read", func(): _complete("Read the welcome email"); _open_mail()))
    elif kind == "phish":
        body.add_child(_label("From: support@windows-security-check.example\nSubject: PASSWORD EXPIRES TODAY!!!", 15, RED))
        body.add_child(_label("Your account will be deleted in 10 minutes. Reply with your password to stop this.", 17))
        body.add_child(_label("Red flags: panic, threat of account loss, and a request for your password.", 13))
        body.add_child(_button("Report phishing", func(): _complete("Spot the phishing email"); _log("You reported the suspicious email."); _open_mail()))
        body.add_child(_button("Reply with password (bad idea)", func(): _phishing_trap()))
    elif kind == "owner":
        body.add_child(_label("From: alex.previous@inbox.example\nSubject: Please read this first", 15))
        body.add_child(_label("I donated this computer after it began showing strange pop-ups. I saved a note in Documents. The first warning appeared after a fake video codec download. I never found out who made it.", 16))
        body.add_child(_button("Add this clue to the journal", func(): _add_clue("Previous owner: fake codec download preceded the strange pop-ups."); _complete("Find the previous owner’s note")))
    elif kind == "isp":
        body.add_child(_label("From: support@dialup-provider.example\nSubject: Scheduled maintenance", 15))
        body.add_child(_label("Our network is stable. If this computer reports a connection failure, check its local settings before blaming the provider.", 16))
        body.add_child(_button("Save ISP notice", func(): _add_clue("ISP notice: the connection is stable; the outage may be local."); _complete("Read the service provider notice")))
    else:
        body.add_child(_label("From: unknown.sender@random-mail.example\nSubject: Invoice_0417.zip", 15, RED))
        body.add_child(_label("I need you to open this invoice immediately. Don't tell anyone.", 17))
        body.add_child(_label("Unexpected archive + pressure + unknown sender. Best to leave it unopened.", 13))
        body.add_child(_button("Delete attachment", func(): _complete("Check the strange attachment"); _log("Suspicious attachment safely discarded."); _open_mail()))
        body.add_child(_button("Open attachment (bad idea)", func(): _download_trap()))

func _open_security() -> void:
    current_app = "security"
    var body := _show_window("Windows Security Center", Vector2(650, 470))
    body.add_child(_label("SECURITY STATUS", 22))
    body.add_child(_label("Firewall: " + ("ON" if antivirus else "WARNING — protection disabled"), 15, GREEN if antivirus else RED))
    body.add_child(_label("Antivirus: " + ("Running" if antivirus else "Not responding"), 15, GREEN if antivirus else RED))
    body.add_child(_label("Network: " + ("Connected" if wifi else "Disconnected"), 15, GREEN if wifi else RED))
    body.add_child(_label("Threat level: " + str(infection) + "%", 16))
    var bar := ProgressBar.new()
    bar.max_value = 100
    bar.value = infection
    body.add_child(bar)
    body.add_child(_button("Run full system scan", _run_scan, 220))
    body.add_child(_button("Restore antivirus service", _restore_antivirus, 220))
    body.add_child(_button("Reconnect Wi-Fi", _restore_wifi, 220))
    body.add_child(_button("Use System Restore", _system_restore, 220))
    body.add_child(_label("All security actions are simulated inside this game. No real settings are changed.", 11))

func _run_scan() -> void:
    if scan_running:
        return
    scan_running = true
    var body := _show_window("Antivirus — Scanning", Vector2(520, 300))
    body.add_child(_label("Scanning fictional game files...", 18))
    var bar := ProgressBar.new()
    bar.max_value = 100
    body.add_child(bar)
    var info := _label("Preparing scan", 13)
    body.add_child(info)
    for i in range(1, 11):
        await get_tree().create_timer(0.22).timeout
        if not is_instance_valid(bar):
            scan_running = false
            return
        bar.value = i * 10
        info.text = "Checking simulated files... " + str(i * 10) + "%"
    infection = maxi(0, infection - 32)
    if infection > 25:
        infection = maxi(0, infection - 12)
    scan_running = false
    _complete("Run a full antivirus scan")
    _complete_action("scan")
    _log("Antivirus scan complete. Removed simulated threats.")
    _alert("Scan complete", "The scan removed suspicious game events. Keep watching for new warnings.")
    _refresh_hud()

func _restore_antivirus() -> void:
    antivirus = true
    _log("Antivirus protection restored in the simulation.")
    _complete("Restore antivirus protection")
    _open_security()
    _refresh_hud()

func _restore_wifi() -> void:
    wifi = true
    _log("Wi-Fi connection restored.")
    _complete("Reconnect the Wi-Fi")
    _open_security()
    _refresh_hud()

func _system_restore() -> void:
    infection = maxi(0, infection - 18)
    suspicion = maxi(0, suspicion - 10)
    antivirus = true
    wifi = true
    _log("System Restore rolled the fictional PC back to yesterday's checkpoint.")
    _complete("Restore the computer using System Restore")
    _alert("System Restore", "The game PC has been restored to a previous safe state. Your real computer is unchanged.")
    _open_security()
    _refresh_hud()

func _open_recycle() -> void:
    var body := _show_window("Recycle Bin", Vector2(560, 420))
    body.add_child(_label("Deleted game downloads", 18))
    if deleted_downloads.is_empty():
        body.add_child(_label("The Recycle Bin is empty.", 15))
    for item in deleted_downloads:
        var row := HBoxContainer.new()
        row.add_child(_label("🗑  " + item, 14))
        row.add_spacer(false)
        row.add_child(_button("Restore", func(): _restore_fake_download(item), 100))
        body.add_child(row)
    if not deleted_downloads.is_empty():
        body.add_child(_button("Empty Recycle Bin", _empty_recycle_bin, 190))
    body.add_child(_label("Only fictional items can appear here. Real files are never touched.", 11, Color("#666666")))

func _delete_fake_download(item: String) -> void:
    fake_downloads.erase(item)
    if not deleted_downloads.has(item):
        deleted_downloads.append(item)
    _log(item + " moved to the in-game Recycle Bin.")
    _open_downloads()

func _restore_fake_download(item: String) -> void:
    deleted_downloads.erase(item)
    if not fake_downloads.has(item):
        fake_downloads.append(item)
    _log(item + " restored from the in-game Recycle Bin.")
    _open_recycle()

func _empty_recycle_bin() -> void:
    var removed_count := deleted_downloads.size()
    deleted_downloads.clear()
    _log("In-game Recycle Bin emptied (" + str(removed_count) + " fictional items).")
    _open_recycle()

func _open_tasks() -> void:
    var body := _show_window("Mission Checklist", Vector2(620, 500))
    body.add_child(_label("SURVIVE THE WEEK", 22))
    body.add_child(_label("Complete objectives, identify scams and keep the PC stable.", 13))
    body.add_child(_label("Objective sets completed: " + str(objective_set) + "  |  Total generated: " + str(lifetime_objectives), 13, GREEN))
    var scroll := ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    body.add_child(scroll)
    var list := VBoxContainer.new()
    list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.add_child(list)
    for t in tasks:
        var mark := "✓" if completed.has(t) else "□"
        list.add_child(_label(mark + "  " + t, 15, GREEN if completed.has(t) else DARK))
    body.add_child(_label("Days survived: " + str(day - 1) + " / 7", 16))
    body.add_child(_button("Back to desktop", _show_desktop))

func _complete(task: String) -> void:
    if not completed.has(task):
        completed.append(task)
        _log("Objective complete: " + task)
        _check_objective_set()
    _refresh_hud()

func _complete_action(action: String) -> void:
    for task in tasks:
        if completed.has(task):
            continue
        if action == "search" and task.begins_with("Search the web for"):
            _complete(task)
            return
        if action == "inspect_site" and (task.begins_with("Inspect the website") or task.begins_with("Read the forum thread about")):
            _complete(task)
            return
        if action == "download_page" and task.begins_with("Review the download page"):
            _complete(task)
            return
        if action == "download" and task.begins_with("Download a file from"):
            _complete(task)
            return
        if action == "scan" and task.begins_with("Run a scan after"):
            _complete(task)
            return

func _check_objective_set() -> void:
    for task in tasks:
        if not completed.has(task):
            return
    _generate_next_objective_set()

func _generate_next_objective_set() -> void:
    objective_set += 1
    var templates := ["Search the web for", "Inspect the website", "Review the download page", "Download a file from", "Run a scan after", "Read the forum thread about"]
    var first: String = objective_sites[(objective_set * 7 + 2) % objective_sites.size()]
    var second: String = objective_sites[(objective_set * 5 + 3) % objective_sites.size()]
    var third: String = objective_sites[(objective_set * 9 + 1) % objective_sites.size()]
    var batch := [
        templates[objective_set % templates.size()] + " " + first + " #" + str(objective_set),
        templates[(objective_set + 2) % templates.size()] + " " + second + " #" + str(objective_set),
        templates[(objective_set + 4) % templates.size()] + " " + third + " #" + str(objective_set)
    ]
    for task in batch:
        tasks.append(task)
        lifetime_objectives += 1
    _log("NEW OBJECTIVE SET " + str(objective_set) + " unlocked — 3 fresh missions.")
    if objective_set % 5 == 0:
        _log("MILESTONE: " + str(lifetime_objectives) + " objectives generated so far.")

func body_task(task: String) -> void:
    if not tasks.has(task):
        tasks.append(task)

func _tick() -> void:
    if not running:
        return
    minute += 10
    if minute >= 60:
        minute = 0
        hour += 1
    if hour >= 24:
        hour = 0
        day += 1
        _log("A new day begins. Day " + str(day) + " of 7.")
    _save_game()
    event_count += 1
    if infection >= 25 and randi_range(1, 4) == 1:
        infection = mini(100, infection + randi_range(1, 4))
    if event_count % 4 == 0:
        _random_event()
    if infection >= 90:
        _alert("Critical system instability", "The desktop is barely holding together. Run a scan from Security Center.")
    if day > 7:
        _ending()
    _refresh_hud()

func _random_event() -> void:
    var events := [
        "A pop-up claims you won a free laptop. The close button looks suspicious.",
        "Your cursor briefly freezes. The desktop returns a moment later.",
        "A strange shortcut appeared on the desktop. It vanishes when you look again.",
        "An unknown program requests administrator permission. You decline it.",
        "The system clock flickers for a second.",
        "A browser tab opens with a fake security warning."
    ]
    var pick := randi_range(0, events.size() - 1)
    _log(events[pick])
    if infection > 35 and randi_range(0, 2) == 0:
        if wifi and randi_range(0, 1) == 0:
            wifi = false
            _log("SYSTEM EVENT: Network connection lost.")
            _alert("Network disconnected", "Wi-Fi dropped unexpectedly. Reconnect from Security Center.")
        elif antivirus:
            antivirus = false
            _log("SYSTEM EVENT: Antivirus service stopped responding.")
            _alert("Protection disabled", "Your antivirus stopped responding. Restore it in Security Center.")
        else:
            _log("A few desktop icons have changed names. The game will restore them after cleanup.")
            infection = mini(100, infection + 5)

func _alert(title: String, message: String) -> void:
    var dialog := AcceptDialog.new()
    dialog.title = title
    dialog.dialog_text = message
    popup_layer.add_child(dialog)
    dialog.confirmed.connect(func(): dialog.queue_free())
    dialog.canceled.connect(func(): dialog.queue_free())
    dialog.popup_centered()

func _log(message: String) -> void:
    log_lines.append("%02d:%02d — %s" % [hour, minute, message])
    if log_lines.size() > 40:
        log_lines.pop_front()

func _refresh_hud() -> void:
    if is_instance_valid(clock_label):
        clock_label.text = "%02d:%02d  |  Day %d" % [hour, minute, day]
    if is_instance_valid(status_label):
        status_label.text = "Wi-Fi " + ("●" if wifi else "○") + "   AV " + ("●" if antivirus else "○")
    if is_instance_valid(infection_bar):
        infection_bar.value = infection
        infection_bar.modulate = Color("#35a85a") if infection < 35 else (Color("#e5a22c") if infection < 70 else Color("#c93232"))
    if is_instance_valid(task_box):
        task_box.clear()
        task_box.append_text("[b]Objectives[/b]\n")
        var shown := 0
        for t in tasks:
            if completed.has(t):
                continue
            task_box.append_text("□ " + t + "\n")
            shown += 1
            if shown >= 3:
                break
        task_box.append_text("\n[b]Generated: %d objectives[/b]" % lifetime_objectives)
        task_box.append_text("\n[b]Threat: %d%%[/b]" % infection)

func _on_titlebar_input(event: InputEvent, panel: Control) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
        dragging_window = event.pressed
        if dragging_window:
            drag_offset = get_global_mouse_position() - panel.position
    elif event is InputEventMouseMotion and dragging_window:
        panel.position = get_global_mouse_position() - drag_offset

func _open_notepad() -> void:
    var body := _show_window("Notepad", Vector2(620, 440))
    body.add_child(_label("Untitled — Notepad", 16))
    var editor := TextEdit.new()
    editor.text = notes_text
    editor.size_flags_vertical = Control.SIZE_EXPAND_FILL
    editor.placeholder_text = "Type your notes here..."
    body.add_child(editor)
    body.add_child(_button("Save notes", func():
        notes_text = editor.text
        _log("Your notes were saved in this game session.")
        _alert("Notepad", "Notes saved in the current game session only.")
    ))
    body.add_child(_label("Notes are stored only while this game is running.", 11, Color("#666666")))

func _open_calculator() -> void:
    var body := _show_window("Calculator", Vector2(380, 360))
    body.add_child(_label("Simple desktop calculator", 16))
    var display := LineEdit.new()
    display.text = calculator_display
    display.placeholder_text = "Example: 12 + 7"
    body.add_child(display)
    var output := _label("Enter a simple sum using +, -, * or /.", 13)
    body.add_child(output)
    body.add_child(_button("Calculate", func():
        var expression := display.text.strip_edges()
        var operator := ""
        for candidate in ["+", "-", "*", "/"]:
            if expression.contains(candidate):
                operator = candidate
                break
        if operator == "":
            output.text = "Use two numbers and one operator."
            return
        var parts := expression.split(operator)
        if parts.size() != 2 or not parts[0].strip_edges().is_valid_float() or not parts[1].strip_edges().is_valid_float():
            output.text = "Please enter a valid simple calculation."
            return
        var a := parts[0].strip_edges().to_float()
        var b := parts[1].strip_edges().to_float()
        if operator == "/" and b == 0:
            output.text = "Cannot divide by zero."
            return
        var answer := a + b if operator == "+" else (a - b if operator == "-" else (a * b if operator == "*" else a / b))
        output.text = "Result: " + str(answer)
        calculator_display = str(answer)
    ))
    body.add_child(_button("Clear", func(): display.text = ""; output.text = "Ready."))

func _open_event_viewer() -> void:
    var body := _show_window("Event Viewer", Vector2(760, 500))
    body.add_child(_label("System events — Application and Security", 18))
    var viewer := RichTextLabel.new()
    viewer.size_flags_vertical = Control.SIZE_EXPAND_FILL
    viewer.bbcode_enabled = true
    for line in log_lines:
        viewer.append_text("[color=#245edb]" + line + "[/color]\n")
    body.add_child(viewer)
    body.add_child(_button("Refresh events", _open_event_viewer))
    body.add_child(_label("All events are fictional entries generated by the game.", 11, Color("#666666")))

func _open_task_manager() -> void:
    var body := _show_window("Windows Task Manager", Vector2(700, 520))
    body.add_child(_label("Applications and simulated processes", 20))
    body.add_child(_label("End or restart a fictional game application below.", 13))
    var scroll := ScrollContainer.new()
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    body.add_child(scroll)
    var rows := VBoxContainer.new()
    rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.add_child(rows)
    for process_key in simulated_processes.keys():
        var process_id: String = str(process_key)
        var row := HBoxContainer.new()
        var process_label := _label(process_id, 14)
        process_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        row.add_child(process_label)
        var active := bool(simulated_processes[process_id])
        row.add_child(_label("Running" if active else "Stopped", 13, GREEN if active else RED))
        if active:
            row.add_child(_button("End task", func(): _end_simulated_process(process_id), 100))
        else:
            row.add_child(_button("Restart", func(): _restart_simulated_process(process_id), 100))
        rows.add_child(row)
    body.add_child(_label("Performance — fictional game metrics", 15))
    var cpu := ProgressBar.new()
    cpu.max_value = 100
    cpu.value = clampi(12 + infection / 2 + randi_range(0, 12), 0, 100)
    body.add_child(_label("CPU activity", 12))
    body.add_child(cpu)
    var memory := ProgressBar.new()
    memory.max_value = 100
    memory.value = clampi(24 + infection / 2, 0, 100)
    body.add_child(_label("Memory activity", 12))
    body.add_child(memory)
    body.add_child(_label("This only changes simulated app statuses. It cannot inspect or stop real computer processes.", 11, Color("#666666")))

func _end_simulated_process(process_id: String) -> void:
    if process_id == "Explorer.exe":
        _alert("Access denied", "The desktop shell is protected in this simulation.")
        return
    simulated_processes[process_id] = false
    if process_id == "Virus.ExE Event Monitor":
        suspicion = mini(100, suspicion + 4)
        _log("The fictional event monitor was stopped. Suspicion increased slightly.")
    else:
        _log(process_id + " ended in the simulated Task Manager.")
    _open_task_manager()
    _refresh_hud()

func _restart_simulated_process(process_id: String) -> void:
    simulated_processes[process_id] = true
    _log(process_id + " restarted in the simulated Task Manager.")
    _open_task_manager()

func _open_help() -> void:
    var body := _show_window("Windows Help and Support", Vector2(660, 460))
    body.add_child(_label("Keep your computer safe", 22))
    body.add_child(_label("A few hints from the previous owner:", 14))
    for hint in [
        "• Check the sender before opening unexpected email attachments.",
        "• Look carefully at website addresses before entering account details.",
        "• Unknown publishers and urgent download prompts are warning signs.",
        "• Use Security Center to scan and restore protection.",
        "• If the network or antivirus stops, repair it from Security Center.",
        "• The threat meter and all infection effects are only part of this game."
    ]:
        body.add_child(_label(hint, 14))
    body.add_child(_button("Open Security Center", _open_security))
    body.add_child(_button("View current objectives", _open_tasks))

func _add_clue(clue: String) -> void:
    if not clues.has(clue):
        clues.append(clue)
        _log("New clue added to the case journal.")
    _open_case_journal()

func _open_case_journal() -> void:
    var body := _show_window("Case Journal", Vector2(620, 430))
    body.add_child(_label("THE STRANGE COMPUTER — CASE NOTES", 19))
    body.add_child(_label("Collect clues from emails, files and suspicious websites to piece together the story.", 13))
    if clues.is_empty():
        body.add_child(_label("No clues collected yet. Check the old owner's email.", 15))
    else:
        for clue in clues:
            body.add_child(_label("• " + clue, 15, Color("#285a31")))
    body.add_child(_label("Clues found: %d / 2" % clues.size(), 14))
    body.add_child(_button("Open My Computer", _open_computer))
    body.add_child(_button("Return to Inbox", _open_mail))

func _setup_media_audio() -> void:
    var stream := AudioStreamGenerator.new()
    stream.mix_rate = 22050.0
    stream.buffer_length = 0.5
    media_audio_player = AudioStreamPlayer.new()
    media_audio_player.stream = stream
    media_audio_player.volume_db = -12.0
    add_child(media_audio_player)

func _process(_delta: float) -> void:
    if not media_playing or not is_instance_valid(media_audio_player):
        return
    if not media_audio_player.playing:
        media_audio_player.play()
        media_sample_index = 0
    var playback := media_audio_player.get_stream_playback() as AudioStreamGeneratorPlayback
    if playback == null:
        return
    var sample_rate := 22050.0
    var melody := [392.0, 440.0, 523.25, 659.25, 523.25, 440.0, 349.23, 392.0]
    if selected_track == "Midnight on the Desktop":
        melody = [261.63, 329.63, 392.0, 329.63, 293.66, 349.23, 440.0, 349.23]
    elif selected_track == "The Last Login":
        melody = [329.63, 392.0, 493.88, 392.0, 293.66, 349.23, 440.0, 523.25]
    var frames_to_fill := playback.get_frames_available()
    for frame in range(frames_to_fill):
        var note_index := int(float(media_sample_index) / (sample_rate * 0.22)) % melody.size()
        var frequency: float = melody[note_index]
        var phase := TAU * frequency * float(media_sample_index) / sample_rate
        var sample := sin(phase) * 0.10
        playback.push_frame(Vector2(sample, sample))
        media_sample_index += 1

func _open_media_player() -> void:
    var body := _show_window("Windows Media Player", Vector2(560, 420))
    body.add_child(_label("Now playing — original generated chiptune", 19))
    var track_label := _label(selected_track, 15, BLUE)
    body.add_child(track_label)
    var state_label := _label("Status: " + ("Playing" if media_playing else "Stopped"), 14)
    body.add_child(state_label)
    for track in ["Dial-up Dreams — Main Menu Theme", "Midnight on the Desktop", "The Last Login"]:
        body.add_child(_button("Select: " + track, func():
            selected_track = track
            track_label.text = selected_track
            media_sample_index = 0
            state_label.text = "Status: " + ("Playing" if media_playing else "Stopped")
        , 340))
    body.add_child(_button("Play / Pause", func():
        media_playing = not media_playing
        if media_playing:
            media_audio_player.play()
            media_sample_index = 0
            state_label.text = "Status: Playing"
        else:
            media_audio_player.stop()
            state_label.text = "Status: Paused"
        _log("Media player: " + ("playing original generated music." if media_playing else "paused."))
    , 180))
    body.add_child(_label("Three original synthesized melodies are generated locally by the game. No music is downloaded or streamed.", 11))

func _save_game() -> void:
    var save_data := {
        "day": day,
        "hour": hour,
        "minute": minute,
        "infection": infection,
        "suspicion": suspicion,
        "money": money,
        "wifi": wifi,
        "antivirus": antivirus,
        "objective_set": objective_set,
        "lifetime_objectives": lifetime_objectives,
        "tasks": tasks,
        "completed": completed,
        "fake_downloads": fake_downloads,
        "search_history": search_history,
        "log_lines": log_lines,
        "notes_text": notes_text,
        "clues": clues,
        "deleted_downloads": deleted_downloads,
        "selected_track": selected_track,
        "simulated_processes": simulated_processes
    }
    var file := FileAccess.open("user://virus_exe_save.json", FileAccess.WRITE)
    if file == null:
        _alert("Save failed", "The game could not write its save data.")
        return
    file.store_string(JSON.stringify(save_data, "\t"))
    file.close()
    _log("Game saved to its private save-data folder.")
    _alert("Game saved", "Your progress is saved locally for this game.")

func _load_game() -> void:
    if not FileAccess.file_exists("user://virus_exe_save.json"):
        _alert("No save found", "Save a game first, then you can load it here.")
        return
    var file := FileAccess.open("user://virus_exe_save.json", FileAccess.READ)
    if file == null:
        _alert("Load failed", "The game could not read its save data.")
        return
    var parsed = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY:
        _alert("Load failed", "The save file is not valid.")
        return
    day = int(parsed.get("day", 1))
    hour = int(parsed.get("hour", 8))
    minute = int(parsed.get("minute", 0))
    infection = int(parsed.get("infection", 7))
    suspicion = int(parsed.get("suspicion", 0))
    money = int(parsed.get("money", 42))
    wifi = bool(parsed.get("wifi", true))
    antivirus = bool(parsed.get("antivirus", true))
    objective_set = int(parsed.get("objective_set", 0))
    lifetime_objectives = int(parsed.get("lifetime_objectives", 6))
    tasks.assign(parsed.get("tasks", []))
    completed.assign(parsed.get("completed", []))
    fake_downloads.assign(parsed.get("fake_downloads", []))
    deleted_downloads.assign(parsed.get("deleted_downloads", []))
    selected_track = str(parsed.get("selected_track", selected_track))
    simulated_processes = parsed.get("simulated_processes", simulated_processes)
    search_history.assign(parsed.get("search_history", []))
    log_lines.assign(parsed.get("log_lines", []))
    notes_text = str(parsed.get("notes_text", ""))
    clues.assign(parsed.get("clues", []))
    _log("Saved game restored.")
    _refresh_hud()
    _alert("Game loaded", "Your saved progress has been restored.")

func _open_control_panel() -> void:
    var body := _show_window("Control Panel", Vector2(620, 460))
    body.add_child(_label("Pick a desktop setting", 21))
    body.add_child(_button("Blue XP wallpaper", func(): _set_wallpaper(Color("#62a9e8"), Color("#78b84b"), Color("#4b9638"))))
    body.add_child(_button("Classic green hills", func(): _set_wallpaper(Color("#62a9e8"), Color("#78b84b"), Color("#4b9638"))))
    body.add_child(_button("Night mode", func(): _set_wallpaper(Color("#18243d"), Color("#263c59"), Color("#111827"))))
    body.add_child(_button("Restore default theme", func(): _set_wallpaper(Color("#62a9e8"), Color("#78b84b"), Color("#4b9638"))))
    body.add_child(_label("Theme changes affect only the game desktop.", 12))

func _set_wallpaper(sky: Color, far: Color, near: Color) -> void:
    if desktop.get_child_count() >= 3:
        var sky_rect = desktop.get_child(0)
        if sky_rect is ColorRect:
            sky_rect.color = sky
        var far_hill = desktop.get_child(2)
        if far_hill is Polygon2D:
            far_hill.color = far
        var near_hill = desktop.get_child(3)
        if near_hill is Polygon2D:
            near_hill.color = near
    _log("Desktop appearance changed.")

func _shutdown() -> void:
    running = false
    var body := _show_window("Shut Down Windows", Vector2(400, 220))
    body.add_child(_label("Are you sure you want to shut down the computer?", 16))
    body.add_child(_button("Cancel", func(): running = true; _show_desktop()))
    body.add_child(_button("Shut down anyway", _ending))

func _ending() -> void:
    running = false
    var body := _show_window("System Report", Vector2(600, 420))
    body.add_child(_label("WEEK COMPLETE", 26, GREEN if infection < 45 else RED))
    var result := "You kept the PC stable. Nice work."
    if infection >= 70:
        result = "The fictional infection overwhelmed the desktop. The PC needs a clean reinstall."
    elif infection >= 35:
        result = "You survived, but the machine is still unstable. A cleaner scan would have helped."
    body.add_child(_label(result, 17))
    body.add_child(_label("Final threat level: " + str(infection) + "%\nObjectives completed: " + str(completed.size()) + "\nClues discovered: " + str(clues.size()) + "\nDays survived: 7", 15))
    body.add_child(_button("Play again", _restart))

func _restart() -> void:
    get_tree().reload_current_scene()
