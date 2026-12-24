extends Node


var achievements: Dictionary = {
	"ARE_YOU_OKAY": false,
	"MURDERER": false,
	"DEAR_DIARY": false,
	"HEADS_UP": false,
	"CRACK_OPEN_WINDOW": false,
	"SECOND_THOUGHTS": false,
	"BUILT_DIFFERENT": false,
	"WANT_FRIES_WITH_THAT": false,
	"UNTOUCHABLE": false,
	"GROOVY": false,
	"MAYBE_THIS_TIME": false,
	"DIABETES": false,
	"GAMBLING_IS_BAD": false,
	"ALL_ON_BLACK": false,
	"FIDGET_SPINNER": false,
	"88_MPH": false,
	"UPGRADES": false,
	"MORNING_ROUTINE": false,
	"HEADCLICKER": false,
	"WINDOW_CLEANER": false,
	"ENGLAND_MODE": false,
	"SIX_PACK": false
}
var statistics: Dictionary = {"WINDOW_KILLS": 0, "HEADSHOTS": 0}
var _steam: Object = null


const SETTINGS_PATH: String = "user://cruelty.cfg"
const PROFILES := ["default", "legit", "rage", "visuals"]
const DEFAULT_PROFILE: String = "default"

var active_profile: String = DEFAULT_PROFILE

var enabled: bool = true
var enemies: bool = true
var ghosts: bool = true
var pickups: bool = true
var boxes: bool = true
var box_style: int = 0
var tracers: bool = false
var health: bool = true
var names: bool = true
var distance: bool = true
var type_colors: bool = true
var color_theme: int = 0
var max_range: float = 70.0
var smooth: float = 55.0
var opacity: float = 95.0

var aimbot: bool = false
var auto_fire: bool = true
var aim_visible: bool = true
var aim_ghosts: bool = true
var aim_hold_only: bool = false
var aim_hitbox: int = 0
var aim_priority: int = 0
var aim_curve: int = 0
var aim_fov: float = 25.0
var aim_smooth: float = 35.0
var aim_range: float = 60.0
var aim_fire_angle: float = 2.0
var aim_predict: bool = true
var hit_chance_min: float = 40.0
var hit_chance_max: float = 85.0
var trigger_delay_min: float = 20.0
var trigger_delay_max: float = 90.0
var aim_fov_circle: bool = true
var fov_color_idx: int = 0

var god_mode: bool = false
var infinite_ammo: bool = false
var rapid_fire: bool = false

var instant_reload: bool = false
var freeze_enemies: bool = false
var unlock_weapons: bool = false
var infinite_cans: bool = false
var super_jump: bool = false
var move_speed: float = 1.0
var damage_mult: float = 1.0

var show_keybinds: bool = true
var show_dock: bool = true
var show_watermark: bool = true
var ui_animations: bool = true
var ui_header_fx: bool = true
var ui_dim: float = 72.0
var ui_scale: float = 100.0
var accent_idx: int = 0

var bind_menu: int = KEY_INSERT
var bind_esp: int = KEY_F2
var bind_aim: int = KEY_F3

var _tab_index: int = 0
var _sub_tabs: Array[int] = [0, 0, 0, 0, 0]


const COL_BG := Color("090b10")
const COL_CARD := Color("121316")
const COL_CARD_TOP := Color("16181c")
const COL_BORDER := Color(1.0, 1.0, 1.0, 0.068)
const COL_BORDER_STRONG := Color(1.0, 1.0, 1.0, 0.14)
const COL_INPUT := Color("181a1f")
const COL_INPUT_HOVER := Color("1f2228")
const COL_INPUT_BORDER := Color(1.0, 1.0, 1.0, 0.08)
const COL_WHITE := Color("f4f5f8")
const COL_TEXT := Color("e6e8ee")
const COL_TEXT_SUB := Color("b4b8c2")
const COL_MUTED := Color("7e828c")
const COL_DIM := Color("565a64")
const COL_TRACK := Color("24262c")
const COL_SW_OFF := Color("1f2127")
const COL_SW_OFF_KNOB := Color("585c66")
const COL_GHOST := Color("6ee7f9")
const COL_PICKUP := Color("ffd166")
const COL_HP_GOOD := Color("63e6a0")
const COL_HP_MID := Color("ffd166")
const COL_HP_LOW := Color("ff5c6c")

const ACCENT_PALETTE := [
	{"name": "White", "color": Color("f4f5f8"), "ink": Color("111216")},
	{"name": "Ice", "color": Color("b9dcff"), "ink": Color("0d121a")},
	{"name": "Cyan", "color": Color("6ee7f9"), "ink": Color("09161b")},
	{"name": "Emerald", "color": Color("6ee7b7"), "ink": Color("091a14")},
	{"name": "Amber", "color": Color("fcd34d"), "ink": Color("1a1408")},
	{"name": "Rose", "color": Color("fda4af"), "ink": Color("1a0b0e")}
]

const FOV_COLORS := [
	Color(0.95, 0.96, 0.98, 0.52),
	Color(0.68, 0.86, 1.0, 0.55),
	Color(0.43, 0.91, 0.98, 0.55),
	Color(0.43, 0.91, 0.72, 0.55),
	Color(0.99, 0.83, 0.30, 0.55),
	Color(0.99, 0.64, 0.69, 0.55)
]

const HITBOX_OPTIONS := ["Head", "Neck", "Chest", "Legs"]
const HITBOX_FRACS := [0.78, 0.66, 0.52, 0.25]
const PRIORITY_OPTIONS := ["Crosshair", "Distance", "Lowest HP"]
const CURVE_OPTIONS := ["Ease out", "Linear", "Ease in", "Snap"]
const BOX_STYLE_OPTIONS := ["Full", "Corners"]
const THEME_OPTIONS := ["Type colors", "Monochrome", "Ice", "Crimson"]

const TYPE_NAMES = [
	"CULTIST", "WOLF", "SHIELD", "SCREAMER", "BOMBER",
	"SKULL", "GRENADIER", "GOBLIN", "CLEAVER", "BULK",
	"FLY", "SPIDER", "RAT", "SKELETON", "NUN"
]

const TYPE_COLORS = [
	Color("ff9e64"), Color("c099ff"), Color("5ca8ff"), Color("ff7ab6"), Color("ffc857"),
	Color("e6edf7"), Color("8bd450"), Color("4fd6be"), Color("ff6b6b"), Color("ff3b5c"),
	Color("b8e986"), Color("a78bfa"), Color("d9a066"), Color("b9c7e8"), Color("f48fb1")
]

const TYPE_MAX_HEALTH = [
	22.0, 10.0, 22.0, 16.0, 16.0, 16.0, 16.0, 16.0,
	16.0, 100.0, 4.0, 14.0, 4.0, 22.0, 30.0
]

const ENEMY_SCENES = {
	"enemy-cultist-pistol": {"name": "CULTIST", "max": 22.0},
	"enemy-cultist-shotgunner": {"name": "SHOTGUNNER", "max": 22.0},
	"enemy-pig": {"name": "PIG", "max": 24.0},
	"enemy-cleaver": {"name": "CLEAVER", "max": 16.0},
	"enemy-shield": {"name": "SHIELD", "max": 22.0},
	"enemy-bulk": {"name": "BULK", "max": 100.0},
	"enemy-fly": {"name": "FLY", "max": 4.0},
	"enemy-spider": {"name": "SPIDER", "max": 14.0},
	"enemy-skeleton": {"name": "SKELETON", "max": 22.0},
	"enemy-nun": {"name": "NUN", "max": 30.0},
	"wolf-enemy": {"name": "WOLF", "max": 10.0}
}

const PICKUP_NAMES = [
	"FOOD", "REVOLVER AMMO", "SHOTGUN AMMO", "SMG AMMO",
	"REVOLVER", "SHOTGUN", "SMG", "CHAINSAW", "AXE", "PIPE",
	"BAT", "BATON", "WRENCH", "MACHETE", "HAMMER", "BRICK",
	"BOTTLE", "SHOVEL", "KATANA", "KNIFE",
	"CULTIST HEAD", "CLEAVUS HEAD", "NUN HEAD", "SHOTGUNNER HEAD", "PIG HEAD",
	"RIFLE", "BULK HEAD", "MANIAC HEAD"
]

const ACHIEVEMENT_LABELS := {
	"ARE_YOU_OKAY": "Are You Okay",
	"MURDERER": "Murderer",
	"DEAR_DIARY": "Dear Diary",
	"HEADS_UP": "Heads Up",
	"CRACK_OPEN_WINDOW": "Crack Open Window",
	"SECOND_THOUGHTS": "Second Thoughts",
	"BUILT_DIFFERENT": "Built Different",
	"WANT_FRIES_WITH_THAT": "Want Fries With That",
	"UNTOUCHABLE": "Untouchable",
	"GROOVY": "Groovy",
	"MAYBE_THIS_TIME": "Maybe This Time",
	"DIABETES": "Diabetes",
	"GAMBLING_IS_BAD": "Gambling Is Bad",
	"ALL_ON_BLACK": "All On Black",
	"FIDGET_SPINNER": "Fidget Spinner",
	"88_MPH": "88 MPH",
	"UPGRADES": "Upgrades",
	"MORNING_ROUTINE": "Morning Routine",
	"HEADCLICKER": "Headclicker",
	"WINDOW_CLEANER": "Window Cleaner",
	"ENGLAND_MODE": "England Mode",
	"SIX_PACK": "Six Pack"
}

const KIND_NONE: int = 0
const KIND_ENEMY: int = 1
const KIND_GHOST: int = 2
const KIND_PICKUP: int = 3


const DESIGN_W: float = 1280.0
const DESIGN_H: float = 720.0

const TAB_COUNT: int = 5
const TAB_AIMBOT: int = 0
const TAB_VISUALS: int = 1
const TAB_MISC: int = 2
const TAB_CONFIGS: int = 3
const TAB_SETTINGS: int = 4

const TAB_LABELS := ["Aimbot", "Visuals", "Misc", "Configs", "Settings"]
const TAB_ICONS := ["crosshair", "eye", "bolt", "folder", "gear"]
const SUB_TAB_LABELS := [
	["General", "Triggerbot"],
	["Entities", "World"],
	["Assists", "Exploits"],
	["Profiles", "Achievements"],
	["Menu", "Keybinds"]
]

const NAV_CENTER_Y: float = 122.0
const NAV_PILL_RECT := Rect2(414.0, 100.0, 452.0, 44.0)
const NAV_HOME_CENTER := Vector2(382.0, 122.0)
const NAV_GEAR_CENTER := Vector2(898.0, 122.0)
const NAV_CIRCLE_R: float = 20.0
const SUBTAB_RECT := Rect2(548.0, 158.0, 184.0, 28.0)

const COL_LEFT_X: float = 327.0
const COL_RIGHT_X: float = 649.0
const COL_W: float = 304.0
const GRID_TOP_Y: float = 200.0
const CARD_GAP: float = 16.0
const CARD_PAD_X: float = 18.0
const CARD_PAD_TOP: float = 14.0
const CARD_PAD_BOT: float = 14.0

const TOAST_MS: int = 4200
const MAX_STATS_VALUE: int = 9999
const SUPER_JUMP_MULT: float = 1.8

const SLIDER_DEFS := {
	"max_range": {"label": "Max range", "min": 10.0, "max": 120.0, "step": 5.0, "suffix": " m", "decimals": 0},
	"smooth": {"label": "Smoothing", "min": 0.0, "max": 100.0, "step": 5.0, "suffix": "%", "decimals": 0},
	"opacity": {"label": "Opacity", "min": 30.0, "max": 100.0, "step": 5.0, "suffix": "%", "decimals": 0},
	"aim_fov": {"label": "Radius", "min": 5.0, "max": 90.0, "step": 1.0, "suffix": "°", "decimals": 0},
	"aim_smooth": {"label": "Smoothness", "min": 0.0, "max": 100.0, "step": 5.0, "suffix": "%", "decimals": 0},
	"aim_range": {"label": "Max distance", "min": 10.0, "max": 120.0, "step": 5.0, "suffix": " m", "decimals": 0},
	"aim_fire_angle": {"label": "Fire angle", "min": 0.5, "max": 8.0, "step": 0.5, "suffix": "°", "decimals": 1},
	"move_speed": {"label": "Move speed", "min": 1.0, "max": 3.0, "step": 0.5, "suffix": "x", "decimals": 1},
	"damage_mult": {"label": "Damage", "min": 1.0, "max": 10.0, "step": 1.0, "suffix": "x", "decimals": 0},
	"ui_dim": {"label": "Backdrop dim", "min": 20.0, "max": 90.0, "step": 5.0, "suffix": "%", "decimals": 0},
	"ui_scale": {"label": "Menu scale", "min": 85.0, "max": 115.0, "step": 5.0, "suffix": "%", "decimals": 0}
}

const RANGE_DEFS := {
	"hit_chance": {"label": "Hit chance", "low": "hit_chance_min", "high": "hit_chance_max", "min": 0.0, "max": 100.0, "step": 5.0, "suffix": "%"},
	"trigger_delay": {"label": "Fire delay", "low": "trigger_delay_min", "high": "trigger_delay_max", "min": 0.0, "max": 250.0, "step": 10.0, "suffix": " ms"}
}

const DROPDOWN_DEFS := {
	"aim_hitbox": {"label": "Hitbox", "options": HITBOX_OPTIONS},
	"aim_priority": {"label": "Priority", "options": PRIORITY_OPTIONS},
	"aim_curve": {"label": "Curve", "options": CURVE_OPTIONS},
	"box_style": {"label": "Box style", "options": BOX_STYLE_OPTIONS},
	"color_theme": {"label": "Color theme", "options": THEME_OPTIONS},
	"accent_idx": {"label": "Accent", "options": ["White", "Ice", "Cyan", "Emerald", "Amber", "Rose"]}
}


const SHADER_BACKDROP := """
shader_type canvas_item;
uniform float alpha_mult : hint_range(0.0, 1.0) = 1.0;
uniform float dim_strength : hint_range(0.0, 1.0) = 0.72;
uniform float u_time = 0.0;

void fragment() {
	vec2 uv = UV;
	vec2 p = uv - vec2(0.5, 0.44);
	float dist = length(p * vec2(1.0, 1.18));
	vec3 top_col = vec3(0.095, 0.112, 0.155);
	vec3 mid_col = vec3(0.115, 0.125, 0.165);
	vec3 bot_col = vec3(0.055, 0.060, 0.082);
	vec3 col = mix(top_col, bot_col, smoothstep(0.0, 1.0, uv.y));
	float glow = exp(-dist * dist * 2.6);
	col = mix(col, mid_col * 1.18, glow * 0.65);
	float drift = sin(uv.x * 3.1 + u_time * 0.18) * cos(uv.y * 2.4 - u_time * 0.12) * 0.012;
	col += vec3(drift * 0.5, drift * 0.55, drift * 0.7);
	float vignette = smoothstep(0.28, 1.12, dist);
	col *= mix(1.0, 0.72, vignette);
	float a = clamp(dim_strength * alpha_mult, 0.0, 0.96);
	COLOR = vec4(col, a);
}
"""

const SHADER_MARBLE_PILL := """
shader_type canvas_item;
uniform float u_time = 0.0;
uniform float alpha_mult : hint_range(0.0, 1.0) = 1.0;
uniform float fx_enabled : hint_range(0.0, 1.0) = 1.0;
uniform vec2 rect_size = vec2(452.0, 44.0);

float hash(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
	float v = 0.0;
	float a = 0.5;
	mat2 m = mat2(vec2(0.80, 0.60), vec2(-0.60, 0.80));
	for (int i = 0; i < 4; i++) {
		v += a * noise(p);
		p = m * p * 2.03 + vec2(17.1, 31.7);
		a *= 0.5;
	}
	return v;
}

float sd_round_box(vec2 p, vec2 b, float r) {
	vec2 q = abs(p) - b + vec2(r);
	return min(max(q.x, q.y), 0.0) + length(max(q, vec2(0.0))) - r;
}

void fragment() {
	vec2 px = UV * rect_size;
	vec2 half_b = rect_size * 0.5;
	float r = half_b.y;
	float d = sd_round_box(px - half_b, half_b, r);
	float mask = 1.0 - smoothstep(-1.0, 0.8, d);
	if (mask <= 0.002) {
		discard;
	}

	float t = u_time * fx_enabled;
	vec2 p = vec2(UV.x * 4.4, UV.y * 1.45);
	vec2 q = vec2(
		fbm(p + vec2(t * 0.075, -t * 0.032)),
		fbm(p + vec2(4.2 - t * 0.048, 1.8 + t * 0.04))
	);
	float swirl = fbm(p * 1.15 + q * 2.4 + vec2(-t * 0.06, t * 0.02));
	float ridge = 1.0 - abs(sin((p.x * 1.8 + swirl * 5.2 + q.y * 2.2) - t * 0.14));
	ridge = pow(clamp(ridge, 0.0, 1.0), 3.0);
	float silk = pow(clamp(swirl, 0.0, 1.0), 1.55);
	float lum = 0.05 + silk * 0.115 + ridge * 0.27;

	float wave_env = 0.45 + 0.55 * sin(UV.x * 3.14159);
	float vignette = 1.0 - smoothstep(0.1, 0.98, abs(UV.y - 0.5) * 2.0);
	lum *= mix(0.65, 1.08, wave_env) * mix(0.75, 1.0, vignette);
	lum = mix(0.085, lum, fx_enabled);

	vec3 col = vec3(lum * 0.97, lum * 0.98, lum * 1.02);
	float top_sheen = exp(-px.y * 0.35) * 0.09;
	col += vec3(top_sheen);
	float border = smoothstep(-1.6, -0.4, d) * (1.0 - smoothstep(-0.2, 0.9, d));
	col = mix(col, vec3(0.42, 0.44, 0.48), border * 0.65);

	COLOR = vec4(col, 0.94 * mask * alpha_mult);
}
"""


var _layer: CanvasLayer = null
var _esp_view: Control = null
var _bg_rect: ColorRect = null
var _bg_mat: ShaderMaterial = null
var _nav_fx_rect: ColorRect = null
var _nav_fx_mat: ShaderMaterial = null
var _menu_view: Control = null

var _font_reg: Font = null
var _font_med: Font = null
var _font_bold: Font = null
var _esp_font: Font = null

var _style_card: StyleBoxFlat = null
var _style_card_edge: StyleBoxFlat = null
var _style_sub_bg: StyleBoxFlat = null
var _style_sub_pill: StyleBoxFlat = null
var _style_nav_glass: StyleBoxFlat = null
var _style_circle: StyleBoxFlat = null
var _style_circle_hover: StyleBoxFlat = null
var _style_dock: StyleBoxFlat = null
var _style_dock_pill_on: StyleBoxFlat = null
var _style_dock_pill_hover: StyleBoxFlat = null
var _style_chip: StyleBoxFlat = null
var _style_chip_listen: StyleBoxFlat = null
var _style_input: StyleBoxFlat = null
var _style_input_hover: StyleBoxFlat = null
var _style_popup: StyleBoxFlat = null
var _style_btn: StyleBoxFlat = null
var _style_btn_hover: StyleBoxFlat = null
var _style_toast: StyleBoxFlat = null
var _style_keybinds: StyleBoxFlat = null
var _style_check_off: StyleBoxFlat = null

var _menu_open: bool = false
var _welcome_toast_shown: bool = false
var _prev_mouse_mode: int = Input.MOUSE_MODE_CAPTURED
var _prev_paused: bool = false
var _saved_scale_mode: int = -1
var _saved_scale_size: Vector2i = Vector2i(640, 360)

var _ui_time: float = 0.0
var _open_anim: float = 0.0
var _nav_pill_x: float = 0.0
var _nav_pill_w: float = 84.0
var _nav_pill_init: bool = false
var _sub_pill_x: float = 0.0
var _sub_pill_init: bool = false
var _tab_anim: float = 1.0
var _hover_key: String = ""
var _hover_blend: Dictionary = {}
var _toggle_anim: Dictionary = {}
var _check_anim: Dictionary = {}
var _slider_anim: Dictionary = {}
var _drop_anim: float = 0.0
var _open_dropdown: String = ""
var _open_dropdown_rect: Rect2 = Rect2()
var _listening_bind: String = ""

var _drag_key: String = ""
var _drag_thumb: String = ""
var _ui_offset: Vector2 = Vector2.ZERO
var _ui_factor: float = 0.5

var _hit_rects: Array = []
var _slider_geom: Dictionary = {}
var _tab_rects: Array[Rect2] = []
var _subtab_rects: Array[Rect2] = []

var _toast_title: String = ""
var _toast_sub: String = ""
var _toast_start_ms: int = 0
var _toast_until_ms: int = 0
var _toast_anim: float = 0.0

var _tracks: Dictionary = {}
var _entries: Dictionary = {}
var _skin_mesh_cache: Dictionary = {}
var _alpha_rect_cache: Dictionary = {}
var _time: float = 0.0
var _aim_target_id: int = 0
var _aim_prev_pos: Dictionary = {}
var _aim_prev_time: Dictionary = {}
var _next_fire_ms: int = 0
var _weapon_damage_base: Dictionary = {}
var _speed_base: Dictionary = {}
var _jump_base: Dictionary = {}
var _frozen_modes: Dictionary = {}
var _unlock_weapons_applied: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_steam = _find_steam()
	if _steam != null and _steam.has_signal("user_stats_received"):
		var callback := Callable(self, "_on_steam_stats_ready")
		if not _steam.is_connected("user_stats_received", callback):
			_steam.connect("user_stats_received", callback)
	_load_config()
	_init_overlay()
	get_tree().node_added.connect(_on_node_added)
	_scan_tree(get_tree().root)

func _input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return
	var key_event := event as InputEventKey
	if not key_event.pressed or key_event.echo:
		return
	var code: int = key_event.keycode
	if code == 0:
		code = key_event.physical_keycode
	var physical: int = key_event.physical_keycode

	if _listening_bind != "":
		if code == KEY_ESCAPE or physical == KEY_ESCAPE:
			_listening_bind = ""
			_toast("Cancelled", "Keybind unchanged")
		else:
			var new_code: int = code if code != 0 else physical
			set(_listening_bind, new_code)
			_save_config()
			_toast("Keybind updated", "Bound to %s" % _key_name(new_code))
			_listening_bind = ""
		get_viewport().set_input_as_handled()
		if _menu_view != null:
			_menu_view.queue_redraw()
		return

	if code == bind_menu or physical == bind_menu:
		_set_menu_open(not _menu_open)
		get_viewport().set_input_as_handled()
		return

	if _menu_open:
		if code == KEY_ESCAPE and _open_dropdown != "":
			_open_dropdown = ""
			get_viewport().set_input_as_handled()
			_menu_view.queue_redraw()
			return
		if code == KEY_TAB or physical == KEY_TAB:
			_set_tab((_tab_index + 1) % TAB_COUNT)
			get_viewport().set_input_as_handled()
			return
		var num: int = _digit_key(code)
		if num < 0:
			num = _digit_key(physical)
		if num >= 0 and num < TAB_COUNT:
			_set_tab(num)
			get_viewport().set_input_as_handled()
			return

	if code == bind_esp or physical == bind_esp:
		_set_enabled(not enabled)
		_toast("ESP %s" % ("enabled" if enabled else "disabled"), "Press %s to toggle" % _key_name(bind_esp))
		get_viewport().set_input_as_handled()
	elif code == bind_aim or physical == bind_aim:
		_toggle_setting("aimbot")
		_toast("Aimbot %s" % ("enabled" if aimbot else "disabled"), "Press %s to toggle" % _key_name(bind_aim))
		get_viewport().set_input_as_handled()

func _digit_key(code: int) -> int:
	match code:
		KEY_1:
			return 0
		KEY_2:
			return 1
		KEY_3:
			return 2
		KEY_4:
			return 3
		KEY_5:
			return 4
	return -1

func _key_name(code: int) -> String:
	if code <= 0:
		return "None"
	var s: String = OS.get_keycode_string(code)
	if s == "":
		return "Key %d" % code
	match s:
		"Insert":
			return "Insert"
		"Escape":
			return "Esc"
		"Space":
			return "Space"
		"Tab":
			return "Tab"
		_:
			return s

func _process(delta: float) -> void:
	_sync_view_size()
	var dt: float = clampf(delta, 0.0001, 0.05)
	_ui_time += dt

	if not get_tree().paused and not _menu_open:
		_time += delta
		_refresh_due_sources()
		_run_assist(delta)

	if enabled:
		_update_esp(delta)
		if _esp_view != null:
			_esp_view.queue_redraw()

	_step_ui_animations(dt)

func _step_ui_animations(dt: float) -> void:
	var anim_speed: float = 1.0 if ui_animations else 100.0
	var target_open: float = 1.0 if _menu_open else 0.0
	_open_anim = lerpf(_open_anim, target_open, 1.0 - exp(-14.0 * anim_speed * dt))
	if not _menu_open and _open_anim < 0.004:
		_open_anim = 0.0

	var target_tab: float = 1.0
	_tab_anim = lerpf(_tab_anim, target_tab, 1.0 - exp(-13.0 * anim_speed * dt))

	var target_drop: float = 1.0 if _open_dropdown != "" else 0.0
	_drop_anim = lerpf(_drop_anim, target_drop, 1.0 - exp(-20.0 * anim_speed * dt))
	if _open_dropdown == "" and _drop_anim < 0.01:
		_drop_anim = 0.0

	var toast_on: bool = _toast_active()
	var target_toast: float = 1.0 if toast_on else 0.0
	_toast_anim = lerpf(_toast_anim, target_toast, 1.0 - exp(-13.0 * anim_speed * dt))
	if not toast_on and _toast_anim < 0.006:
		_toast_anim = 0.0

	for k in _hover_blend.keys():
		var want: float = 1.0 if String(k) == _hover_key else 0.0
		var cur: float = float(_hover_blend[k])
		var nxt: float = lerpf(cur, want, 1.0 - exp(-18.0 * anim_speed * dt))
		if absf(nxt - want) < 0.005:
			nxt = want
		if nxt == 0.0 and want == 0.0:
			_hover_blend.erase(k)
		else:
			_hover_blend[k] = nxt
	if _hover_key != "" and not _hover_blend.has(_hover_key):
		_hover_blend[_hover_key] = 0.08 if ui_animations else 1.0

	if _tab_rects.size() == TAB_COUNT:
		var tr: Rect2 = _tab_rects[_tab_index]
		if not _nav_pill_init or not ui_animations:
			_nav_pill_x = tr.position.x
			_nav_pill_w = tr.size.x
			_nav_pill_init = true
		else:
			var k: float = 1.0 - exp(-16.0 * dt)
			_nav_pill_x = lerpf(_nav_pill_x, tr.position.x, k)
			_nav_pill_w = lerpf(_nav_pill_w, tr.size.x, k)

	if _subtab_rects.size() >= 2:
		var si: int = clampi(_sub_tabs[_tab_index], 0, 1)
		var sr: Rect2 = _subtab_rects[si]
		if not _sub_pill_init or not ui_animations:
			_sub_pill_x = sr.position.x
			_sub_pill_init = true
		else:
			_sub_pill_x = lerpf(_sub_pill_x, sr.position.x, 1.0 - exp(-18.0 * dt))

	var visible_menu: bool = _menu_open or _open_anim > 0.004 or _toast_anim > 0.006
	if _bg_rect != null:
		_bg_rect.visible = _open_anim > 0.004
		if _bg_mat != null:
			_bg_mat.set_shader_parameter("alpha_mult", _ease_out(_open_anim))
			_bg_mat.set_shader_parameter("dim_strength", clampf(ui_dim / 100.0, 0.2, 0.92))
			_bg_mat.set_shader_parameter("u_time", _ui_time if ui_animations else 0.0)

	if _nav_fx_rect != null:
		_nav_fx_rect.visible = _open_anim > 0.004
		if _nav_fx_rect.visible:
			_place_nav_fx_rect()
		if _nav_fx_mat != null:
			_nav_fx_mat.set_shader_parameter("alpha_mult", _ease_out(_open_anim))
			_nav_fx_mat.set_shader_parameter("u_time", _ui_time)
			_nav_fx_mat.set_shader_parameter("fx_enabled", 1.0 if ui_header_fx else 0.0)

	if _menu_view != null:
		_menu_view.visible = visible_menu
		if visible_menu:
			_menu_view.queue_redraw()

func _exit_tree() -> void:
	_release_frozen()
	if _menu_open:
		_menu_open = false
		_restore_scale_mode()
		Input.set_mouse_mode(_prev_mouse_mode)
		if get_tree() != null:
			get_tree().paused = _prev_paused
	_save_config()


func _find_steam() -> Object:
	if Engine.has_singleton("Steam"):
		var singleton := Engine.get_singleton("Steam")
		if singleton != null:
			return singleton
	var node := get_node_or_null("/root/Steam")
	if node != null:
		return node
	return null

func setup(steam_id) -> void:
	if _steam == null:
		_steam = _find_steam()
	if _steam != null and _steam.has_method("requestUserStats"):
		_steam.call("requestUserStats", steam_id)

func _on_steam_stats_ready(_this_game: int, _this_result: int, _this_user: int) -> void:
	load_steam_stats()
	load_steam_achievements()
	check_save_file_with_achievements()

func load_steam_stats() -> void:
	if _steam == null or not _steam.has_method("getStatInt"):
		return
	for this_stat in statistics.keys():
		var stat_name: String = String(this_stat)
		var steam_stat: int = int(_steam.call("getStatInt", stat_name))
		var local_value: int = int(statistics[this_stat])
		if local_value > steam_stat:
			print("Stat mismatch; local value is higher (%s), replacing Steam value (%s)" % [local_value, steam_stat])
			set_statistic(stat_name, local_value)
		elif local_value < steam_stat:
			set_statistic(stat_name, steam_stat)
		else:
			print("Steam stat matches local file: %s" % stat_name)
	print("Steam statistics loaded")

func check_save_file_with_achievements() -> void:
	var save_file := get_node_or_null("/root/SaveFile")
	if save_file == null:
		return
	if save_file.has_method("getSavedAmount"):
		var saved = save_file.call("getSavedAmount")
		if (saved is int or saved is float) and int(saved) > 0:
			set_achievement("SECOND_THOUGHTS")
	if save_file.has_method("getDeadNames"):
		var dnames = save_file.call("getDeadNames")
		if dnames is Array:
			if dnames.size() > 0:
				set_achievement("MURDERER")
			if dnames.size() >= 7:
				set_achievement("DEAR_DIARY")
			for dname in dnames:
				if String(dname) == "MYSELF":
					set_achievement("ARE_YOU_OKAY")

func load_steam_achievements() -> void:
	if _steam == null or not _steam.has_method("getAchievement"):
		return
	for this_achievement in achievements.keys():
		var achievement_name: String = String(this_achievement)
		var steam_achievement = _steam.call("getAchievement", achievement_name)
		if not (steam_achievement is Dictionary):
			continue
		var info: Dictionary = steam_achievement
		if not bool(info.get("ret", false)):
			continue
		if bool(achievements[achievement_name]) == bool(info.get("achieved", false)):
			continue
		set_achievement(achievement_name)
	print("Steam achievements loaded")

func set_achievement(this_achievement: String) -> void:
	if not achievements.has(this_achievement):
		return
	if bool(achievements[this_achievement]):
		return
	achievements[this_achievement] = true
	if _steam == null or not _steam.has_method("setAchievement"):
		return
	if not bool(_steam.call("setAchievement", this_achievement)):
		return
	if not _steam.has_method("storeStats") or not bool(_steam.call("storeStats")):
		return

func add_statistic(stat: String, new_value: int = 0) -> void:
	if not statistics.has(stat):
		return
	set_statistic(stat, int(statistics[stat]) + new_value)

func set_statistic(this_stat: String, new_value: int = 0) -> void:
	if not statistics.has(this_stat):
		return
	statistics[this_stat] = new_value
	if _steam == null or not _steam.has_method("setStatInt"):
		return
	if not bool(_steam.call("setStatInt", this_stat, new_value)):
		return
	if not _steam.has_method("storeStats") or not bool(_steam.call("storeStats")):
		return

func _steam_can_store() -> bool:
	return _steam != null and _steam.has_method("storeStats")

func unlock_all_achievements() -> int:
	var unlocked: int = 0
	var steam_ok: bool = _steam != null and _steam.has_method("setAchievement")
	for key in achievements.keys():
		var achievement_name: String = String(key)
		if not bool(achievements[achievement_name]):
			achievements[achievement_name] = true
			unlocked += 1
		if steam_ok:
			_steam.call("setAchievement", achievement_name)
	if steam_ok and _steam_can_store():
		_steam.call("storeStats")
	return unlocked

func unlocked_achievement_count() -> int:
	var count: int = 0
	for key in achievements.keys():
		if bool(achievements[key]):
			count += 1
	return count

func max_all_stats() -> void:
	for key in statistics.keys():
		set_statistic(String(key), MAX_STATS_VALUE)


func _profile_path(profile_name: String) -> String:
	if profile_name == "" or profile_name == DEFAULT_PROFILE:
		return SETTINGS_PATH
	return "user://cruelty_%s.cfg" % profile_name

func _load_config(profile_name: String = "") -> void:
	var target: String = profile_name if profile_name != "" else active_profile
	var config := ConfigFile.new()
	if config.load(_profile_path(target)) != OK:
		return
	enabled = bool(config.get_value("esp", "enabled", enabled))
	enemies = bool(config.get_value("esp", "enemies", enemies))
	ghosts = bool(config.get_value("esp", "ghosts", ghosts))
	pickups = bool(config.get_value("esp", "pickups", pickups))
	boxes = bool(config.get_value("esp", "boxes", boxes))
	box_style = clampi(int(config.get_value("esp", "box_style", box_style)), 0, 1)
	tracers = bool(config.get_value("esp", "tracers", tracers))
	health = bool(config.get_value("esp", "health", health))
	names = bool(config.get_value("esp", "names", names))
	distance = bool(config.get_value("esp", "distance", distance))
	type_colors = bool(config.get_value("esp", "type_colors", type_colors))
	color_theme = clampi(int(config.get_value("esp", "color_theme", color_theme)), 0, THEME_OPTIONS.size() - 1)
	max_range = clampf(float(config.get_value("esp", "max_range", max_range)), 10.0, 120.0)
	smooth = clampf(float(config.get_value("esp", "smooth", smooth)), 0.0, 100.0)
	opacity = clampf(float(config.get_value("esp", "opacity", opacity)), 30.0, 100.0)

	aimbot = bool(config.get_value("aimbot", "aimbot", aimbot))
	auto_fire = bool(config.get_value("aimbot", "auto_fire", auto_fire))
	aim_visible = bool(config.get_value("aimbot", "visible_only", aim_visible))
	aim_ghosts = bool(config.get_value("aimbot", "aim_ghosts", aim_ghosts))
	aim_hold_only = bool(config.get_value("aimbot", "hold_only", aim_hold_only))
	aim_hitbox = clampi(int(config.get_value("aimbot", "hitbox", aim_hitbox)), 0, HITBOX_OPTIONS.size() - 1)
	aim_priority = clampi(int(config.get_value("aimbot", "priority", aim_priority)), 0, PRIORITY_OPTIONS.size() - 1)
	aim_curve = clampi(int(config.get_value("aimbot", "curve", aim_curve)), 0, CURVE_OPTIONS.size() - 1)
	aim_fov = clampf(float(config.get_value("aimbot", "fov", aim_fov)), 5.0, 90.0)
	aim_smooth = clampf(float(config.get_value("aimbot", "smooth", aim_smooth)), 0.0, 100.0)
	aim_range = clampf(float(config.get_value("aimbot", "range", aim_range)), 10.0, 120.0)
	aim_fire_angle = clampf(float(config.get_value("aimbot", "fire_angle", aim_fire_angle)), 0.5, 8.0)
	aim_predict = bool(config.get_value("aimbot", "predict", aim_predict))
	hit_chance_min = clampf(float(config.get_value("aimbot", "hit_chance_min", hit_chance_min)), 0.0, 100.0)
	hit_chance_max = clampf(float(config.get_value("aimbot", "hit_chance_max", hit_chance_max)), hit_chance_min, 100.0)
	trigger_delay_min = clampf(float(config.get_value("aimbot", "trigger_delay_min", trigger_delay_min)), 0.0, 250.0)
	trigger_delay_max = clampf(float(config.get_value("aimbot", "trigger_delay_max", trigger_delay_max)), trigger_delay_min, 250.0)
	aim_fov_circle = bool(config.get_value("aimbot", "fov_circle", aim_fov_circle))
	fov_color_idx = clampi(int(config.get_value("aimbot", "fov_color_idx", fov_color_idx)), 0, FOV_COLORS.size() - 1)

	god_mode = bool(config.get_value("assist", "god_mode", god_mode))
	infinite_ammo = bool(config.get_value("assist", "infinite_ammo", infinite_ammo))
	rapid_fire = bool(config.get_value("assist", "rapid_fire", rapid_fire))

	instant_reload = bool(config.get_value("exploits", "instant_reload", instant_reload))
	freeze_enemies = bool(config.get_value("exploits", "freeze_enemies", freeze_enemies))
	unlock_weapons = bool(config.get_value("exploits", "unlock_weapons", unlock_weapons))
	infinite_cans = bool(config.get_value("exploits", "infinite_cans", infinite_cans))
	super_jump = bool(config.get_value("exploits", "super_jump", super_jump))
	move_speed = clampf(float(config.get_value("exploits", "move_speed", move_speed)), 1.0, 3.0)
	damage_mult = clampf(float(config.get_value("exploits", "damage_mult", damage_mult)), 1.0, 10.0)

	show_keybinds = bool(config.get_value("ui", "show_keybinds", show_keybinds))
	show_dock = bool(config.get_value("ui", "show_dock", show_dock))
	show_watermark = bool(config.get_value("ui", "show_watermark", show_watermark))
	ui_animations = bool(config.get_value("ui", "ui_animations", ui_animations))
	ui_header_fx = bool(config.get_value("ui", "ui_header_fx", ui_header_fx))
	ui_dim = clampf(float(config.get_value("ui", "ui_dim", ui_dim)), 20.0, 90.0)
	ui_scale = clampf(float(config.get_value("ui", "ui_scale", ui_scale)), 85.0, 115.0)
	accent_idx = clampi(int(config.get_value("ui", "accent_idx", accent_idx)), 0, ACCENT_PALETTE.size() - 1)
	bind_menu = int(config.get_value("ui", "bind_menu", bind_menu))
	bind_esp = int(config.get_value("ui", "bind_esp", bind_esp))
	bind_aim = int(config.get_value("ui", "bind_aim", bind_aim))
	_tab_index = clampi(int(config.get_value("ui", "tab", _tab_index)), 0, TAB_COUNT - 1)
	active_profile = String(config.get_value("ui", "profile", active_profile))

func _save_config(profile_name: String = "") -> void:
	var target: String = profile_name if profile_name != "" else active_profile
	var config := ConfigFile.new()
	config.set_value("esp", "enabled", enabled)
	config.set_value("esp", "enemies", enemies)
	config.set_value("esp", "ghosts", ghosts)
	config.set_value("esp", "pickups", pickups)
	config.set_value("esp", "boxes", boxes)
	config.set_value("esp", "box_style", box_style)
	config.set_value("esp", "tracers", tracers)
	config.set_value("esp", "health", health)
	config.set_value("esp", "names", names)
	config.set_value("esp", "distance", distance)
	config.set_value("esp", "type_colors", type_colors)
	config.set_value("esp", "color_theme", color_theme)
	config.set_value("esp", "max_range", max_range)
	config.set_value("esp", "smooth", smooth)
	config.set_value("esp", "opacity", opacity)

	config.set_value("aimbot", "aimbot", aimbot)
	config.set_value("aimbot", "auto_fire", auto_fire)
	config.set_value("aimbot", "visible_only", aim_visible)
	config.set_value("aimbot", "aim_ghosts", aim_ghosts)
	config.set_value("aimbot", "hold_only", aim_hold_only)
	config.set_value("aimbot", "hitbox", aim_hitbox)
	config.set_value("aimbot", "priority", aim_priority)
	config.set_value("aimbot", "curve", aim_curve)
	config.set_value("aimbot", "fov", aim_fov)
	config.set_value("aimbot", "smooth", aim_smooth)
	config.set_value("aimbot", "range", aim_range)
	config.set_value("aimbot", "fire_angle", aim_fire_angle)
	config.set_value("aimbot", "predict", aim_predict)
	config.set_value("aimbot", "hit_chance_min", hit_chance_min)
	config.set_value("aimbot", "hit_chance_max", hit_chance_max)
	config.set_value("aimbot", "trigger_delay_min", trigger_delay_min)
	config.set_value("aimbot", "trigger_delay_max", trigger_delay_max)
	config.set_value("aimbot", "fov_circle", aim_fov_circle)
	config.set_value("aimbot", "fov_color_idx", fov_color_idx)

	config.set_value("assist", "god_mode", god_mode)
	config.set_value("assist", "infinite_ammo", infinite_ammo)
	config.set_value("assist", "rapid_fire", rapid_fire)

	config.set_value("exploits", "instant_reload", instant_reload)
	config.set_value("exploits", "freeze_enemies", freeze_enemies)
	config.set_value("exploits", "unlock_weapons", unlock_weapons)
	config.set_value("exploits", "infinite_cans", infinite_cans)
	config.set_value("exploits", "super_jump", super_jump)
	config.set_value("exploits", "move_speed", move_speed)
	config.set_value("exploits", "damage_mult", damage_mult)

	config.set_value("ui", "show_keybinds", show_keybinds)
	config.set_value("ui", "show_dock", show_dock)
	config.set_value("ui", "show_watermark", show_watermark)
	config.set_value("ui", "ui_animations", ui_animations)
	config.set_value("ui", "ui_header_fx", ui_header_fx)
	config.set_value("ui", "ui_dim", ui_dim)
	config.set_value("ui", "ui_scale", ui_scale)
	config.set_value("ui", "accent_idx", accent_idx)
	config.set_value("ui", "bind_menu", bind_menu)
	config.set_value("ui", "bind_esp", bind_esp)
	config.set_value("ui", "bind_aim", bind_aim)
	config.set_value("ui", "tab", _tab_index)
	config.set_value("ui", "profile", active_profile)
	config.save(_profile_path(target))

func _reset_defaults() -> void:
	enabled = true
	enemies = true
	ghosts = true
	pickups = true
	boxes = true
	box_style = 0
	tracers = false
	health = true
	names = true
	distance = true
	type_colors = true
	color_theme = 0
	max_range = 70.0
	smooth = 55.0
	opacity = 95.0
	aimbot = false
	auto_fire = true
	aim_visible = true
	aim_ghosts = true
	aim_hold_only = false
	aim_hitbox = 0
	aim_priority = 0
	aim_curve = 0
	aim_fov = 25.0
	aim_smooth = 35.0
	aim_range = 60.0
	aim_fire_angle = 2.0
	aim_predict = true
	hit_chance_min = 40.0
	hit_chance_max = 85.0
	trigger_delay_min = 20.0
	trigger_delay_max = 90.0
	aim_fov_circle = true
	fov_color_idx = 0
	god_mode = false
	infinite_ammo = false
	rapid_fire = false
	instant_reload = false
	freeze_enemies = false
	_release_frozen()
	unlock_weapons = false
	infinite_cans = false
	super_jump = false
	move_speed = 1.0
	damage_mult = 1.0
	accent_idx = 0
	ui_dim = 72.0
	ui_scale = 100.0
	_save_config()


func _make_sys_font(weight: int) -> Font:
	var sf := SystemFont.new()
	sf.font_names = PackedStringArray(["Inter", "Segoe UI", "SF Pro Display", "Helvetica Neue", "Arial"])
	sf.font_weight = weight
	sf.antialiasing = TextServer.FONT_ANTIALIASING_GRAY
	sf.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_AUTO
	sf.multichannel_signed_distance_field = false
	sf.hinting = TextServer.HINTING_NORMAL
	return sf

func _load_esp_font() -> Font:
	var path := "res://fonts/Not Jam UI 12.ttf"
	if ResourceLoader.exists(path):
		var res = load(path)
		if res is Font:
			return res as Font
	return _font_med

func _init_overlay() -> void:
	_font_reg = _make_sys_font(400)
	_font_med = _make_sys_font(500)
	_font_bold = _make_sys_font(650)
	_esp_font = _load_esp_font()
	_build_styles()

	_layer = CanvasLayer.new()
	_layer.name = "CRUELTY_Layer"
	_layer.layer = 1500
	add_child(_layer)

	_esp_view = Control.new()
	_esp_view.name = "CRUELTY_Overlay"
	_esp_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(_esp_view)
	_esp_view.draw.connect(_draw_esp)

	_bg_rect = ColorRect.new()
	_bg_rect.name = "MenuBackdrop"
	_bg_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bg_rect.visible = false
	var bg_shader := Shader.new()
	bg_shader.code = SHADER_BACKDROP
	_bg_mat = ShaderMaterial.new()
	_bg_mat.shader = bg_shader
	_bg_rect.material = _bg_mat
	_layer.add_child(_bg_rect)

	_nav_fx_rect = ColorRect.new()
	_nav_fx_rect.name = "NavMarbleFX"
	_nav_fx_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_nav_fx_rect.visible = false
	var nav_shader := Shader.new()
	nav_shader.code = SHADER_MARBLE_PILL
	_nav_fx_mat = ShaderMaterial.new()
	_nav_fx_mat.shader = nav_shader
	_nav_fx_mat.set_shader_parameter("rect_size", NAV_PILL_RECT.size)
	_nav_fx_rect.material = _nav_fx_mat
	_layer.add_child(_nav_fx_rect)

	_menu_view = Control.new()
	_menu_view.name = "CRUELTY_Menu"
	_menu_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_menu_view.focus_mode = Control.FOCUS_NONE
	_menu_view.visible = false
	_layer.add_child(_menu_view)
	_menu_view.draw.connect(_draw_menu)
	_menu_view.gui_input.connect(_on_menu_gui_input)
	_menu_view.mouse_exited.connect(_on_menu_mouse_exited)

	_sync_view_size()

func _make_style(bg: Color, radius: int, border: Color = Color(0, 0, 0, 0), border_width: int = 0) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.set_corner_radius_all(radius)
	s.corner_detail = 12
	s.anti_aliasing = true
	s.anti_aliasing_size = 1.0
	if border_width > 0:
		s.border_color = border
		s.set_border_width_all(border_width)
	return s

func _build_styles() -> void:
	_style_card = _make_style(Color(COL_CARD.r, COL_CARD.g, COL_CARD.b, 0.96), 12, COL_BORDER, 1)
	_style_card.shadow_color = Color(0.0, 0.0, 0.0, 0.44)
	_style_card.shadow_size = 16
	_style_card.shadow_offset = Vector2(0.0, 6.0)

	_style_card_edge = _make_style(Color(1.0, 1.0, 1.0, 0.025), 11, Color(1.0, 1.0, 1.0, 0.045), 1)
	_style_card_edge.border_width_left = 0
	_style_card_edge.border_width_right = 0
	_style_card_edge.border_width_bottom = 0

	_style_sub_bg = _make_style(Color(0.068, 0.072, 0.088, 0.96), 14, Color(1.0, 1.0, 1.0, 0.07), 1)
	_style_sub_bg.shadow_color = Color(0.0, 0.0, 0.0, 0.36)
	_style_sub_bg.shadow_size = 10
	_style_sub_bg.shadow_offset = Vector2(0.0, 4.0)

	_style_sub_pill = _make_style(COL_WHITE, 11)
	_style_sub_pill.shadow_color = Color(0.0, 0.0, 0.0, 0.25)
	_style_sub_pill.shadow_size = 6
	_style_sub_pill.shadow_offset = Vector2(0.0, 1.0)

	_style_nav_glass = _make_style(Color(1.0, 1.0, 1.0, 0.16), 18, Color(1.0, 1.0, 1.0, 0.40), 1)
	_style_nav_glass.shadow_color = Color(1.0, 1.0, 1.0, 0.06)
	_style_nav_glass.shadow_size = 6

	_style_circle = _make_style(Color(0.075, 0.078, 0.095, 0.96), 20, Color(1.0, 1.0, 1.0, 0.085), 1)
	_style_circle.shadow_color = Color(0.0, 0.0, 0.0, 0.38)
	_style_circle.shadow_size = 12
	_style_circle.shadow_offset = Vector2(0.0, 4.0)

	_style_circle_hover = _make_style(Color(0.13, 0.14, 0.17, 0.98), 20, Color(1.0, 1.0, 1.0, 0.22), 1)
	_style_circle_hover.shadow_color = Color(0.0, 0.0, 0.0, 0.42)
	_style_circle_hover.shadow_size = 14
	_style_circle_hover.shadow_offset = Vector2(0.0, 4.0)

	_style_dock = _make_style(Color(0.070, 0.074, 0.090, 0.95), 17, Color(1.0, 1.0, 1.0, 0.08), 1)
	_style_dock.shadow_color = Color(0.0, 0.0, 0.0, 0.46)
	_style_dock.shadow_size = 14
	_style_dock.shadow_offset = Vector2(0.0, 5.0)

	_style_dock_pill_on = _make_style(Color(1.0, 1.0, 1.0, 0.085), 11, Color(1.0, 1.0, 1.0, 0.22), 1)
	_style_dock_pill_hover = _make_style(Color(1.0, 1.0, 1.0, 0.055), 11)

	_style_chip = _make_style(Color(1.0, 1.0, 1.0, 0.045), 5, Color(1.0, 1.0, 1.0, 0.10), 1)
	_style_chip_listen = _make_style(Color(1.0, 1.0, 1.0, 0.16), 5, Color(1.0, 1.0, 1.0, 0.55), 1)

	_style_input = _make_style(COL_INPUT, 6, COL_INPUT_BORDER, 1)
	_style_input_hover = _make_style(COL_INPUT_HOVER, 6, Color(1.0, 1.0, 1.0, 0.18), 1)

	_style_popup = _make_style(Color(0.090, 0.096, 0.116, 0.99), 7, Color(1.0, 1.0, 1.0, 0.14), 1)
	_style_popup.shadow_color = Color(0.0, 0.0, 0.0, 0.55)
	_style_popup.shadow_size = 14
	_style_popup.shadow_offset = Vector2(0.0, 6.0)

	_style_btn = _make_style(Color(1.0, 1.0, 1.0, 0.055), 7, Color(1.0, 1.0, 1.0, 0.11), 1)
	_style_btn_hover = _make_style(Color(1.0, 1.0, 1.0, 0.12), 7, Color(1.0, 1.0, 1.0, 0.28), 1)

	_style_toast = _make_style(Color(0.078, 0.082, 0.098, 0.97), 8, Color(1.0, 1.0, 1.0, 0.085), 1)
	_style_toast.shadow_color = Color(0.0, 0.0, 0.0, 0.45)
	_style_toast.shadow_size = 14
	_style_toast.shadow_offset = Vector2(0.0, 5.0)

	_style_keybinds = _make_style(Color(0.072, 0.076, 0.092, 0.95), 9, Color(1.0, 1.0, 1.0, 0.075), 1)
	_style_keybinds.shadow_color = Color(0.0, 0.0, 0.0, 0.42)
	_style_keybinds.shadow_size = 14
	_style_keybinds.shadow_offset = Vector2(0.0, 5.0)

	_style_check_off = _make_style(Color(0.10, 0.11, 0.13, 1.0), 4, Color(1.0, 1.0, 1.0, 0.11), 1)

func _accent() -> Color:
	return ACCENT_PALETTE[clampi(accent_idx, 0, ACCENT_PALETTE.size() - 1)]["color"]

func _accent_ink() -> Color:
	return ACCENT_PALETTE[clampi(accent_idx, 0, ACCENT_PALETTE.size() - 1)]["ink"]

func _ease_out(t: float) -> float:
	var c: float = clampf(t, 0.0, 1.0)
	var inv: float = 1.0 - c
	return 1.0 - inv * inv * inv

func _sync_view_size() -> void:
	if _esp_view == null or _menu_view == null:
		return
	var view_size: Vector2 = get_viewport().get_visible_rect().size
	if _esp_view.size != view_size:
		_esp_view.position = Vector2.ZERO
		_esp_view.size = view_size
		_menu_view.position = Vector2.ZERO
		_menu_view.size = view_size
		_bg_rect.position = Vector2.ZERO
		_bg_rect.size = view_size
	var scale_mult: float = clampf(ui_scale / 100.0, 0.85, 1.15)
	_ui_factor = minf(view_size.x / DESIGN_W, view_size.y / DESIGN_H) * scale_mult
	_ui_offset = (view_size - Vector2(DESIGN_W, DESIGN_H) * _ui_factor) * 0.5

func _place_nav_fx_rect() -> void:
	if _nav_fx_rect == null:
		return
	var e: float = _ease_out(_open_anim)
	var slide_y: float = (1.0 - e) * -10.0
	var s: float = lerpf(0.97, 1.0, e)
	var base_pos: Vector2 = NAV_PILL_RECT.position + Vector2(0.0, slide_y)
	var center := Vector2(DESIGN_W * 0.5, DESIGN_H * 0.5)
	var p0: Vector2 = center + (base_pos - center) * s
	var sz: Vector2 = NAV_PILL_RECT.size * s
	_nav_fx_rect.position = _ui_offset + p0 * _ui_factor
	_nav_fx_rect.size = sz * _ui_factor
	if _nav_fx_mat != null:
		_nav_fx_mat.set_shader_parameter("rect_size", sz * _ui_factor)

func _to_design(view_pos: Vector2) -> Vector2:
	var inv: float = 1.0 / maxf(_ui_factor, 0.001)
	var p: Vector2 = (view_pos - _ui_offset) * inv
	return p

func _upgrade_scale_mode() -> void:
	var root := get_tree().root
	if root == null or _saved_scale_mode >= 0:
		return
	_saved_scale_mode = root.content_scale_mode
	_saved_scale_size = root.content_scale_size
	if root.content_scale_mode == Window.CONTENT_SCALE_MODE_VIEWPORT:
		root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS

func _restore_scale_mode() -> void:
	var root := get_tree().root
	if root == null or _saved_scale_mode < 0:
		return
	root.content_scale_mode = _saved_scale_mode as Window.ContentScaleMode
	root.content_scale_size = _saved_scale_size
	_saved_scale_mode = -1

func _set_enabled(value: bool) -> void:
	if enabled == value:
		return
	enabled = value
	_save_config()
	if not enabled:
		_entries.clear()
		if _esp_view != null:
			_esp_view.queue_redraw()
	if _menu_view != null:
		_menu_view.queue_redraw()

func _set_menu_open(open: bool) -> void:
	if _menu_open == open:
		return
	_menu_open = open
	if open:
		_prev_mouse_mode = Input.get_mouse_mode()
		_prev_paused = get_tree().paused
		_upgrade_scale_mode()
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		get_tree().paused = true
		_menu_view.mouse_filter = Control.MOUSE_FILTER_STOP
		_hover_key = ""
		_drag_key = ""
		_drag_thumb = ""
		_open_dropdown = ""
		_listening_bind = ""
		_tab_anim = 0.0
		_sync_view_size()
		if not ui_animations:
			_open_anim = 1.0
			_tab_anim = 1.0
		if not _welcome_toast_shown:
			_welcome_toast_shown = true
			_toast("CRUELTY ready", "Press %s to toggle the menu" % _key_name(bind_menu))
		_menu_view.visible = true
		_menu_view.queue_redraw()
	else:
		if _drag_key != "":
			_drag_key = ""
			_drag_thumb = ""
			_save_config()
		_open_dropdown = ""
		_listening_bind = ""
		_hover_key = ""
		_menu_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_menu_view.mouse_default_cursor_shape = Control.CURSOR_ARROW
		if not ui_animations:
			_open_anim = 0.0
		_restore_scale_mode()
		get_tree().paused = _prev_paused
		Input.set_mouse_mode(_prev_mouse_mode)

func _toast(title: String, subtitle: String = "") -> void:
	_toast_title = title
	_toast_sub = subtitle
	_toast_start_ms = Time.get_ticks_msec()
	_toast_until_ms = _toast_start_ms + TOAST_MS
	if _menu_view != null:
		_menu_view.visible = true
		_menu_view.queue_redraw()

func _toast_active() -> bool:
	return _toast_title != "" and Time.get_ticks_msec() < _toast_until_ms

func _toast_progress() -> float:
	var total: float = maxf(1.0, float(_toast_until_ms - _toast_start_ms))
	var rem: float = clampf(float(_toast_until_ms - Time.get_ticks_msec()) / total, 0.0, 1.0)
	return rem


func _on_menu_mouse_exited() -> void:
	if _hover_key != "":
		_hover_key = ""
		if _menu_view != null:
			_menu_view.mouse_default_cursor_shape = Control.CURSOR_ARROW
			_menu_view.queue_redraw()

func _add_hit(key: String, rect: Rect2, kind: String, data = null) -> void:
	_hit_rects.append({"key": key, "rect": rect, "kind": kind, "data": data})

func _find_hit(design_pos: Vector2) -> Dictionary:
	for i in range(_hit_rects.size() - 1, -1, -1):
		var item: Dictionary = _hit_rects[i]
		if (item["rect"] as Rect2).has_point(design_pos):
			return item
	return {}

func _update_hover(design_pos: Vector2) -> void:
	var hit: Dictionary = _find_hit(design_pos)
	var key: String = String(hit.get("key", ""))
	if key == _hover_key:
		return
	_hover_key = key
	_menu_view.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if key != "" else Control.CURSOR_ARROW
	_menu_view.queue_redraw()

func _on_menu_gui_input(event: InputEvent) -> void:
	if not _menu_open:
		return
	if event is InputEventMouseMotion:
		var motion := event as InputEventMouseMotion
		var dp: Vector2 = _to_design(motion.position)
		_update_hover(dp)
		if _drag_key != "":
			if RANGE_DEFS.has(_drag_key):
				_apply_range_slider(_drag_key, dp.x)
			else:
				_apply_slider(_drag_key, dp.x)
		_menu_view.accept_event()
		return
	if event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		if button.button_index == MOUSE_BUTTON_LEFT:
			var dp: Vector2 = _to_design(button.position)
			if button.pressed:
				_click_menu(dp)
			elif _drag_key != "":
				_drag_key = ""
				_drag_thumb = ""
				_save_config()
				_update_hover(dp)
		_menu_view.accept_event()

func _click_menu(dp: Vector2) -> void:
	var hit: Dictionary = _find_hit(dp)
	if hit.is_empty():
		if _open_dropdown != "":
			_open_dropdown = ""
			_menu_view.queue_redraw()
		return
	var kind: String = String(hit["kind"])
	var key: String = String(hit["key"])
	var data = hit["data"]

	if _open_dropdown != "" and kind != "drop_opt" and key != "drop:" + _open_dropdown:
		_open_dropdown = ""

	match kind:
		"tab":
			_set_tab(int(data))
		"subtab":
			_set_subtab(int(data))
		"home":
			_set_tab(TAB_AIMBOT)
			_set_subtab(0)
		"gear":
			_set_tab(TAB_SETTINGS)
			_set_subtab(0)
		"toggle":
			_toggle_setting(String(data))
		"slider":
			_drag_key = String(data)
			_apply_slider(_drag_key, dp.x)
		"range":
			_drag_key = String(data)
			_pick_range_thumb(_drag_key, dp.x)
			_apply_range_slider(_drag_key, dp.x)
		"dropdown":
			var dkey: String = String(data)
			if _open_dropdown == dkey:
				_open_dropdown = ""
			else:
				_open_dropdown = dkey
				_open_dropdown_rect = hit["rect"] as Rect2
		"drop_opt":
			var pair: Dictionary = data
			set(String(pair["key"]), int(pair["idx"]))
			_open_dropdown = ""
			_save_config()
		"fov_swatch":
			fov_color_idx = (fov_color_idx + 1) % FOV_COLORS.size()
			_save_config()
			_toast("FOV color updated", "Preset %d / %d" % [fov_color_idx + 1, FOV_COLORS.size()])
		"bind":
			var bkey: String = String(data)
			_listening_bind = bkey if _listening_bind != bkey else ""
			if _listening_bind != "":
				_toast("Press any key...", "Esc to cancel rebind")
		"profile":
			var pname: String = String(data)
			active_profile = pname
			_load_config(pname)
			_save_config(DEFAULT_PROFILE)
			_toast("Profile loaded", "Active config: %s" % pname)
		"dock_save":
			_save_config(active_profile)
			_toast("Config saved", "Saved to %s" % active_profile)
		"dock_hide":
			_set_menu_open(false)
		"dock_configs":
			_set_tab(TAB_CONFIGS)
			_set_subtab(0)
		"action":
			_run_action(String(data))
	_update_hover(dp)
	if _menu_view != null:
		_menu_view.queue_redraw()

func _set_tab(idx: int) -> void:
	var t: int = clampi(idx, 0, TAB_COUNT - 1)
	if t == _tab_index:
		return
	_tab_index = t
	_tab_anim = 0.0 if ui_animations else 1.0
	_open_dropdown = ""
	_sub_pill_init = false
	_hover_key = ""
	_drag_key = ""
	_save_config()
	if _menu_view != null:
		_menu_view.queue_redraw()

func _set_subtab(idx: int) -> void:
	var s: int = clampi(idx, 0, 1)
	if _sub_tabs[_tab_index] == s:
		return
	_sub_tabs[_tab_index] = s
	_tab_anim = 0.0 if ui_animations else 1.0
	_open_dropdown = ""
	_save_config()
	if _menu_view != null:
		_menu_view.queue_redraw()

func _toggle_setting(key: String) -> void:
	var value: bool = not bool(get(key))
	set(key, value)
	_save_config()
	if key == "freeze_enemies":
		if value:
			_run_freeze_enemies()
		else:
			_release_frozen()
	elif key == "enabled" and not value:
		_entries.clear()
		if _esp_view != null:
			_esp_view.queue_redraw()

func _run_action(action: String) -> void:
	match action:
		"unlock_all_achievements":
			var unlocked: int = unlock_all_achievements()
			if unlocked > 0:
				_toast("Unlocked %d achievements" % unlocked, "Synced with Steam")
			else:
				_toast("All unlocked", "All %d achievements complete" % achievements.size())
		"max_stats":
			max_all_stats()
			_toast("Stats maxed", "All counters set to %d" % MAX_STATS_VALUE)
		"skip_level":
			_action_skip_level()
		"save_profile":
			_save_config(active_profile)
			_toast("Config saved", "Profile '%s' written" % active_profile)
		"load_profile":
			_load_config(active_profile)
			_toast("Config reloaded", "Loaded '%s'" % active_profile)
		"reset_defaults":
			_reset_defaults()
			_toast("Defaults restored", "Profile '%s' reset" % active_profile)
		"show_welcome":
			_toast("CRUELTY ready", "Press %s to toggle the menu" % _key_name(bind_menu))
		"pred_info":
			aim_predict = true
			_save_config()
			_toast("Movement prediction", "Lead velocity tracking active")

func _action_skip_level() -> void:
	var tree := get_tree()
	if tree == null or tree.current_scene == null:
		_toast("Skip unavailable", "No DevCheats in current scene")
		return
	var cheats: Node = tree.current_scene.get_node_or_null("DevCheats")
	if cheats == null or not cheats.has_method("levelSkip"):
		_toast("Skip unavailable", "No DevCheats in current scene")
		return
	if cheats.get("player") == null:
		var logic: Node = tree.root.get_node_or_null("GlobalLogic")
		if logic != null:
			cheats.set("player", logic.get("player"))
	_set_menu_open(false)
	cheats.call("levelSkip")

func _format_slider_value(key: String, value: float) -> String:
	var def: Dictionary = SLIDER_DEFS.get(key, {})
	if def.is_empty():
		return str(value)
	var dec: int = int(def.get("decimals", 0))
	if dec <= 0:
		return "%d%s" % [int(round(value)), String(def["suffix"])]
	return ("%." + str(dec) + "f%s") % [value, String(def["suffix"])]

func _apply_slider(key: String, mouse_x: float) -> void:
	var def: Dictionary = SLIDER_DEFS.get(key, {})
	var geom: Dictionary = _slider_geom.get(key, {})
	if def.is_empty() or geom.is_empty():
		return
	var mn: float = float(def["min"])
	var mx: float = float(def["max"])
	var st: float = float(def["step"])
	var ratio: float = clampf((mouse_x - float(geom["x"])) / maxf(1.0, float(geom["w"])), 0.0, 1.0)
	var val: float = clampf(mn + round((lerpf(mn, mx, ratio) - mn) / st) * st, mn, mx)
	if not is_equal_approx(float(get(key)), val):
		set(key, val)
		if key == "ui_scale":
			_sync_view_size()
		_menu_view.queue_redraw()

func _pick_range_thumb(key: String, mouse_x: float) -> void:
	var def: Dictionary = RANGE_DEFS.get(key, {})
	var geom: Dictionary = _slider_geom.get(key, {})
	if def.is_empty() or geom.is_empty():
		_drag_thumb = "high"
		return
	var mn: float = float(def["min"])
	var mx: float = float(def["max"])
	var tx: float = float(geom["x"])
	var tw: float = maxf(1.0, float(geom["w"]))
	var lo_x: float = tx + clampf((float(get(String(def["low"]))) - mn) / (mx - mn), 0.0, 1.0) * tw
	var hi_x: float = tx + clampf((float(get(String(def["high"]))) - mn) / (mx - mn), 0.0, 1.0) * tw
	_drag_thumb = "low" if absf(mouse_x - lo_x) <= absf(mouse_x - hi_x) else "high"

func _apply_range_slider(key: String, mouse_x: float) -> void:
	var def: Dictionary = RANGE_DEFS.get(key, {})
	var geom: Dictionary = _slider_geom.get(key, {})
	if def.is_empty() or geom.is_empty():
		return
	var mn: float = float(def["min"])
	var mx: float = float(def["max"])
	var st: float = float(def["step"])
	var ratio: float = clampf((mouse_x - float(geom["x"])) / maxf(1.0, float(geom["w"])), 0.0, 1.0)
	var val: float = clampf(mn + round((lerpf(mn, mx, ratio) - mn) / st) * st, mn, mx)
	var lo_key: String = String(def["low"])
	var hi_key: String = String(def["high"])
	var lo_val: float = float(get(lo_key))
	var hi_val: float = float(get(hi_key))
	if _drag_thumb == "low":
		set(lo_key, minf(val, hi_val))
	else:
		set(hi_key, maxf(val, lo_val))
	_menu_view.queue_redraw()


func _vbase(font: Font, sz: int, cy: float) -> float:
	return cy + (font.get_ascent(sz) - font.get_descent(sz)) * 0.5

func _hblend(key: String) -> float:
	return float(_hover_blend.get(key, 0.0))

func _anim_bool(dict: Dictionary, key: String, val: bool, speed: float = 16.0) -> float:
	var target: float = 1.0 if val else 0.0
	if not dict.has(key) or not ui_animations:
		dict[key] = target
		return target
	var dt: float = 1.0 / 60.0
	var cur: float = float(dict[key])
	var nxt: float = lerpf(cur, target, 1.0 - exp(-speed * dt))
	if absf(nxt - target) < 0.006:
		nxt = target
	dict[key] = nxt
	return nxt

func _anim_float(dict: Dictionary, key: String, val: float, speed: float = 20.0) -> float:
	if not dict.has(key) or not ui_animations:
		dict[key] = val
		return val
	var dt: float = 1.0 / 60.0
	var cur: float = float(dict[key])
	var nxt: float = lerpf(cur, val, 1.0 - exp(-speed * dt))
	if absf(nxt - val) < 0.002:
		nxt = val
	dict[key] = nxt
	return nxt

func _draw_menu() -> void:
	_hit_rects.clear()
	_slider_geom.clear()
	if _menu_view == null:
		return
	var canvas := _menu_view
	var e: float = _ease_out(_open_anim)

	var center := Vector2(DESIGN_W * 0.5, DESIGN_H * 0.5)
	var menu_scale: float = lerpf(0.97, 1.0, e)
	var slide_y: float = (1.0 - e) * 14.0
	var t_pos: Vector2 = _ui_offset + (center * (1.0 - menu_scale) + Vector2(0.0, slide_y)) * _ui_factor
	var t_scl: float = _ui_factor * menu_scale
	canvas.draw_set_transform(t_pos, 0.0, Vector2(t_scl, t_scl))

	if e > 0.01:
		canvas.modulate = Color(1.0, 1.0, 1.0, 1.0)
		var ui_alpha: float = e
		if show_watermark:
			_draw_watermark(canvas, ui_alpha)
		_draw_top_nav(canvas, ui_alpha)
		_draw_subtabs(canvas, ui_alpha)
		_draw_grid(canvas, ui_alpha)
		if show_keybinds:
			_draw_keybinds_panel(canvas, ui_alpha)
		if show_dock:
			_draw_bottom_dock(canvas, ui_alpha)
		if _open_dropdown != "" and _drop_anim > 0.02:
			_draw_dropdown_popup(canvas, ui_alpha)

	canvas.draw_set_transform(_ui_offset, 0.0, Vector2(_ui_factor, _ui_factor))
	if _toast_anim > 0.01:
		_draw_toast(canvas)


func _draw_watermark(canvas: CanvasItem, alpha: float) -> void:
	var fps_str: String = "%d fps" % maxi(1, Engine.get_frames_per_second())
	var clock_str: String = Time.get_time_string_from_system().substr(0, 5)
	var fw: float = _font_med.get_string_size(fps_str, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
	var cw: float = _font_reg.get_string_size(clock_str, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
	var pad_x: float = 9.0
	var div_gap: float = 8.0
	var total_w: float = pad_x * 2.0 + fw + div_gap * 2.0 + cw
	var rect := Rect2(DESIGN_W - 14.0 - total_w, 12.0, total_w, 22.0)
	var st := _make_style(Color(0.068, 0.072, 0.088, 0.88 * alpha), 4, Color(1.0, 1.0, 1.0, 0.08 * alpha), 1)
	canvas.draw_style_box(st, rect)
	var cy: float = rect.position.y + rect.size.y * 0.5
	canvas.draw_string(_font_med, Vector2(rect.position.x + pad_x, _vbase(_font_med, 10, cy)), fps_str, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, alpha))
	var dx: float = rect.position.x + pad_x + fw + div_gap
	canvas.draw_line(Vector2(dx, cy - 5.5), Vector2(dx, cy + 5.5), Color(1.0, 1.0, 1.0, 0.14 * alpha), 1.0)
	canvas.draw_string(_font_reg, Vector2(dx + div_gap, _vbase(_font_reg, 10, cy)), clock_str, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, alpha))


func _draw_top_nav(canvas: CanvasItem, alpha: float) -> void:
	var home_rect := Rect2(NAV_HOME_CENTER - Vector2(NAV_CIRCLE_R, NAV_CIRCLE_R), Vector2(NAV_CIRCLE_R * 2.0, NAV_CIRCLE_R * 2.0))
	var home_h: float = _hblend("home")
	canvas.draw_style_box(_style_circle_hover if home_h > 0.25 else _style_circle, home_rect)
	var home_col := Color(lerpf(0.75, 1.0, home_h), lerpf(0.77, 1.0, home_h), lerpf(0.82, 1.0, home_h), alpha)
	_draw_icon(canvas, "home", NAV_HOME_CENTER, 7.2, home_col)
	_add_hit("home", home_rect, "home", 0)

	var gear_rect := Rect2(NAV_GEAR_CENTER - Vector2(NAV_CIRCLE_R, NAV_CIRCLE_R), Vector2(NAV_CIRCLE_R * 2.0, NAV_CIRCLE_R * 2.0))
	var gear_h: float = _hblend("gear")
	var gear_on: bool = _tab_index == TAB_SETTINGS
	canvas.draw_style_box(_style_circle_hover if (gear_h > 0.25 or gear_on) else _style_circle, gear_rect)
	var gear_col := Color(1.0, 1.0, 1.0, alpha) if gear_on else Color(lerpf(0.72, 1.0, gear_h), lerpf(0.74, 1.0, gear_h), lerpf(0.79, 1.0, gear_h), alpha)
	_draw_icon(canvas, "gear", NAV_GEAR_CENTER, 7.4, gear_col)
	_add_hit("gear", gear_rect, "gear", 0)

	if not ui_header_fx:
		var fb := _make_style(Color(0.075, 0.078, 0.095, 0.96 * alpha), 22, Color(1.0, 1.0, 1.0, 0.12 * alpha), 1)
		canvas.draw_style_box(fb, NAV_PILL_RECT)

	var rim := _make_style(Color(0, 0, 0, 0), 22, Color(1.0, 1.0, 1.0, 0.13 * alpha), 1)
	canvas.draw_style_box(rim, NAV_PILL_RECT)

	var inner_pad: float = 5.0
	var inner_x: float = NAV_PILL_RECT.position.x + inner_pad
	var inner_w: float = NAV_PILL_RECT.size.x - inner_pad * 2.0
	var tab_w: float = inner_w / float(TAB_COUNT)
	var tab_h: float = NAV_PILL_RECT.size.y - 8.0
	var tab_y: float = NAV_PILL_RECT.position.y + 4.0
	_tab_rects.clear()
	for i in TAB_COUNT:
		_tab_rects.append(Rect2(inner_x + float(i) * tab_w, tab_y, tab_w, tab_h))

	if not _nav_pill_init:
		_nav_pill_x = _tab_rects[_tab_index].position.x
		_nav_pill_w = _tab_rects[_tab_index].size.x
		_nav_pill_init = true
	var pill_rect := Rect2(_nav_pill_x, tab_y, _nav_pill_w, tab_h)
	var glass := _make_style(Color(1.0, 1.0, 1.0, 0.17 * alpha), 18, Color(1.0, 1.0, 1.0, 0.42 * alpha), 1)
	canvas.draw_style_box(glass, pill_rect)

	var cy: float = NAV_PILL_RECT.position.y + NAV_PILL_RECT.size.y * 0.5
	for i in TAB_COUNT:
		var tr: Rect2 = _tab_rects[i]
		var active: bool = i == _tab_index
		var hb: float = _hblend("tab_%d" % i)
		if not active and hb > 0.02:
			var hbg := _make_style(Color(1.0, 1.0, 1.0, 0.06 * hb * alpha), 18)
			canvas.draw_style_box(hbg, tr)
		var label: String = String(TAB_LABELS[i])
		var font: Font = _font_med if active else _font_reg
		var lw: float = font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
		var icon_sz: float = 5.6
		var content_w: float = icon_sz * 2.0 + 6.0 + lw
		var sx: float = tr.position.x + (tr.size.x - content_w) * 0.5
		var fg: Color = Color(1.0, 1.0, 1.0, alpha) if active else Color(lerpf(0.70, 0.94, hb), lerpf(0.72, 0.95, hb), lerpf(0.77, 0.98, hb), alpha)
		canvas.draw_string(_font_med if active else _font_reg, Vector2(sx + icon_sz * 2.0 + 6.0, _vbase(font, 11, cy) + 0.75), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.0, 0.0, 0.0, 0.55 * alpha))
		_draw_icon(canvas, String(TAB_ICONS[i]), Vector2(sx + icon_sz, cy), icon_sz, fg)
		canvas.draw_string(font, Vector2(sx + icon_sz * 2.0 + 6.0, _vbase(font, 11, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, fg)
		_add_hit("tab_%d" % i, tr, "tab", i)


func _draw_subtabs(canvas: CanvasItem, alpha: float) -> void:
	canvas.draw_style_box(_style_sub_bg, SUBTAB_RECT)
	var labels: Array = SUB_TAB_LABELS[_tab_index]
	var pad: float = 3.0
	var inner_w: float = SUBTAB_RECT.size.x - pad * 2.0
	var sw: float = inner_w * 0.5
	var sh: float = SUBTAB_RECT.size.y - pad * 2.0
	var sy: float = SUBTAB_RECT.position.y + pad
	_subtab_rects.clear()
	for i in 2:
		_subtab_rects.append(Rect2(SUBTAB_RECT.position.x + pad + float(i) * sw, sy, sw, sh))

	var cur_sub: int = clampi(_sub_tabs[_tab_index], 0, 1)
	if not _sub_pill_init:
		_sub_pill_x = _subtab_rects[cur_sub].position.x
		_sub_pill_init = true
	var pill_rect := Rect2(_sub_pill_x, sy, sw, sh)
	var acc: Color = _accent()
	var pill_st := _make_style(Color(acc.r, acc.g, acc.b, alpha), 11)
	canvas.draw_style_box(pill_st, pill_rect)

	var cy: float = SUBTAB_RECT.position.y + SUBTAB_RECT.size.y * 0.5
	var ink: Color = _accent_ink()
	for i in 2:
		var sr: Rect2 = _subtab_rects[i]
		var active: bool = i == cur_sub
		var hb: float = _hblend("sub_%d" % i)
		var label: String = String(labels[i])
		var font: Font = _font_med if active else _font_reg
		var lw: float = font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
		var fg: Color = Color(ink.r, ink.g, ink.b, alpha) if active else Color(lerpf(0.50, 0.85, hb), lerpf(0.52, 0.87, hb), lerpf(0.57, 0.90, hb), alpha)
		canvas.draw_string(font, Vector2(sr.position.x + (sr.size.x - lw) * 0.5, _vbase(font, 10, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, fg)
		_add_hit("sub_%d" % i, sr, "subtab", i)


func _draw_grid(canvas: CanvasItem, alpha: float) -> void:
	var te: float = _ease_out(_tab_anim)
	var sub_y_off: float = (1.0 - te) * 8.0
	var content_alpha: float = alpha * lerpf(0.2, 1.0, te)
	var lx: float = COL_LEFT_X
	var rx: float = COL_RIGHT_X
	var ly: float = GRID_TOP_Y + sub_y_off
	var ry: float = GRID_TOP_Y + sub_y_off
	var sub: int = clampi(_sub_tabs[_tab_index], 0, 1)

	match _tab_index:
		TAB_AIMBOT:
			if sub == 0:
				_draw_card_aimbot_main(canvas, lx, ly, content_alpha)
				_draw_card_fov(canvas, lx, ly + 236.0 + CARD_GAP, content_alpha)
				_draw_card_smoothing(canvas, rx, ry, content_alpha)
				_draw_card_prediction(canvas, rx, ry + 194.0 + CARD_GAP, content_alpha)
			else:
				_draw_card_trigger_main(canvas, lx, ly, content_alpha)
				_draw_card_trigger_timing(canvas, rx, ry, content_alpha)
		TAB_VISUALS:
			if sub == 0:
				_draw_card_visuals_targets(canvas, lx, ly, content_alpha)
				_draw_card_visuals_draw(canvas, rx, ry, content_alpha)
			else:
				_draw_card_visuals_filter(canvas, lx, ly, content_alpha)
				_draw_card_visuals_style(canvas, rx, ry, content_alpha)
		TAB_MISC:
			if sub == 0:
				_draw_card_assists_player(canvas, lx, ly, content_alpha)
				_draw_card_assists_move(canvas, rx, ry, content_alpha)
			else:
				_draw_card_exploits_world(canvas, lx, ly, content_alpha)
				_draw_card_exploits_actions(canvas, rx, ry, content_alpha)
		TAB_CONFIGS:
			if sub == 0:
				_draw_card_profiles(canvas, lx, ly, content_alpha)
				_draw_card_profile_status(canvas, rx, ry, content_alpha)
			else:
				_draw_card_achievements_grid(canvas, lx, ly, content_alpha)
		_:
			if sub == 0:
				_draw_card_settings_ui(canvas, lx, ly, content_alpha)
				_draw_card_settings_fx(canvas, rx, ry, content_alpha)
			else:
				_draw_card_settings_binds(canvas, lx, ly, content_alpha)
				_draw_card_settings_info(canvas, rx, ry, content_alpha)


func _draw_card(canvas: CanvasItem, rect: Rect2, title: String, alpha: float) -> float:
	var st := _style_card.duplicate() as StyleBoxFlat
	st.bg_color = Color(COL_CARD.r, COL_CARD.g, COL_CARD.b, 0.96 * alpha)
	st.border_color = Color(1.0, 1.0, 1.0, 0.068 * alpha)
	st.shadow_color = Color(0.0, 0.0, 0.0, 0.44 * alpha)
	canvas.draw_style_box(st, rect)
	var x0: float = rect.position.x + CARD_PAD_X
	var ty: float = rect.position.y + CARD_PAD_TOP + 8.0
	canvas.draw_string(_font_bold, Vector2(x0, _vbase(_font_bold, 12, ty)), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, alpha))
	return rect.position.y + 42.0


func _draw_card_aimbot_main(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 236.0)
	var cy: float = _draw_card(canvas, rect, "Aimbot", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch_with_bind(canvas, x0, x1, cy, "Enabled", "aimbot", "bind_aim", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Hold key only", "aim_hold_only", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Visible only", "aim_visible", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Include ghosts", "aim_ghosts", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Auto fire", "auto_fire", a)
	cy += 6.0
	cy = _row_dropdown(canvas, x0, x1, cy, "aim_hitbox", a)
	_row_dropdown(canvas, x0, x1, cy, "aim_priority", a)

func _draw_card_fov(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 120.0)
	var cy: float = _draw_card(canvas, rect, "Field of view", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_slider(canvas, x0, x1, cy, "aim_fov", a)
	cy += 2.0
	_row_switch_with_swatch(canvas, x0, x1, cy, "Draw circle", "aim_fov_circle", FOV_COLORS[fov_color_idx], "fov_swatch", a)

func _draw_card_smoothing(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 194.0)
	var cy: float = _draw_card(canvas, rect, "Smoothing", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_slider(canvas, x0, x1, cy, "aim_smooth", a)
	cy = _row_dropdown(canvas, x0, x1, cy, "aim_curve", a)
	cy += 2.0
	cy = _row_range_slider(canvas, x0, x1, cy, "hit_chance", a)
	_row_slider(canvas, x0, x1, cy, "aim_range", a)

func _draw_card_prediction(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 78.0)
	var cy: float = _draw_card(canvas, rect, "Prediction", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	_row_switch_with_gear(canvas, x0, x1, cy, "Predict movement", "aim_predict", "pred_info", a)

func _draw_card_trigger_main(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 198.0)
	var cy: float = _draw_card(canvas, rect, "Triggerbot", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch_with_bind(canvas, x0, x1, cy, "Auto fire", "auto_fire", "bind_aim", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Line of sight", "aim_visible", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Include ghosts", "aim_ghosts", a)
	cy += 4.0
	cy = _row_slider(canvas, x0, x1, cy, "aim_fire_angle", a)
	_row_dropdown(canvas, x0, x1, cy, "aim_hitbox", a)

func _draw_card_trigger_timing(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 162.0)
	var cy: float = _draw_card(canvas, rect, "Timing", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_range_slider(canvas, x0, x1, cy, "trigger_delay", a)
	cy = _row_slider(canvas, x0, x1, cy, "aim_range", a)
	cy += 2.0
	_row_switch_with_swatch(canvas, x0, x1, cy, "Draw circle", "aim_fov_circle", FOV_COLORS[fov_color_idx], "fov_swatch", a)


func _draw_card_visuals_targets(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 174.0)
	var cy: float = _draw_card(canvas, rect, "Targets", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch_with_bind(canvas, x0, x1, cy, "Master ESP", "enabled", "bind_esp", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Enemies", "enemies", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Ghosts", "ghosts", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Pickups", "pickups", a)
	_row_checkbox(canvas, x0, x1, cy, "Type colors", "type_colors", a)

func _draw_card_visuals_draw(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 174.0)
	var cy: float = _draw_card(canvas, rect, "Elements", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_checkbox(canvas, x0, x1, cy, "Bounding boxes", "boxes", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Health bars", "health", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Name labels", "names", a)
	cy = _row_checkbox(canvas, x0, x1, cy, "Distance", "distance", a)
	_row_checkbox(canvas, x0, x1, cy, "Tracer lines", "tracers", a)

func _draw_card_visuals_filter(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 168.0)
	var cy: float = _draw_card(canvas, rect, "Filtering", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_slider(canvas, x0, x1, cy, "max_range", a)
	cy = _row_slider(canvas, x0, x1, cy, "smooth", a)
	_row_slider(canvas, x0, x1, cy, "opacity", a)

func _draw_card_visuals_style(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 168.0)
	var cy: float = _draw_card(canvas, rect, "Style", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_dropdown(canvas, x0, x1, cy, "box_style", a)
	cy = _row_dropdown(canvas, x0, x1, cy, "color_theme", a)
	cy += 6.0
	_row_switch_with_swatch(canvas, x0, x1, cy, "FOV circle", "aim_fov_circle", FOV_COLORS[fov_color_idx], "fov_swatch", a)


func _draw_card_assists_player(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 160.0)
	var cy: float = _draw_card(canvas, rect, "Player", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch(canvas, x0, x1, cy, "God mode", "god_mode", a)
	cy = _row_switch(canvas, x0, x1, cy, "Infinite ammo", "infinite_ammo", a)
	cy = _row_switch(canvas, x0, x1, cy, "Rapid fire", "rapid_fire", a)
	_row_switch(canvas, x0, x1, cy, "Instant reload", "instant_reload", a)

func _draw_card_assists_move(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 160.0)
	var cy: float = _draw_card(canvas, rect, "Movement & Weapons", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch(canvas, x0, x1, cy, "Super jump", "super_jump", a)
	cy += 2.0
	cy = _row_slider(canvas, x0, x1, cy, "move_speed", a)
	_row_slider(canvas, x0, x1, cy, "damage_mult", a)

func _draw_card_exploits_world(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 146.0)
	var cy: float = _draw_card(canvas, rect, "World", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch(canvas, x0, x1, cy, "Freeze enemies", "freeze_enemies", a)
	cy = _row_switch(canvas, x0, x1, cy, "Unlock all weapons", "unlock_weapons", a)
	_row_switch(canvas, x0, x1, cy, "Infinite cans", "infinite_cans", a)

func _draw_card_exploits_actions(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 158.0)
	var cy: float = _draw_card(canvas, rect, "Actions", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_button(canvas, x0, x1, cy, "Unlock all achievements", "unlock_all_achievements", a)
	cy = _row_button(canvas, x0, x1, cy + 6.0, "Max stats (9999)", "max_stats", a)
	_row_button(canvas, x0, x1, cy + 6.0, "Skip level", "skip_level", a)


func _draw_card_profiles(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 232.0)
	var cy: float = _draw_card(canvas, rect, "Profiles", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	for pname in PROFILES:
		var pr := Rect2(x0, cy, x1 - x0, 26.0)
		var is_act: bool = active_profile == String(pname)
		var hb: float = _hblend("prof_%s" % String(pname))
		var pst := _make_style(Color(1.0, 1.0, 1.0, (0.09 if is_act else 0.045 * hb) * a), 6, Color(1.0, 1.0, 1.0, (0.24 if is_act else 0.06) * a), 1)
		canvas.draw_style_box(pst, pr)
		var dot_col: Color = _accent() if is_act else Color(0.35, 0.37, 0.42, a)
		canvas.draw_circle(Vector2(pr.position.x + 12.0, pr.position.y + 13.0), 3.0, Color(dot_col.r, dot_col.g, dot_col.b, a))
		canvas.draw_string(_font_med if is_act else _font_reg, Vector2(pr.position.x + 22.0, _vbase(_font_med, 11, pr.position.y + 13.0)), String(pname), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (1.0 if is_act else 0.72) * a))
		if is_act:
			var tag := "active"
			var tw: float = _font_reg.get_string_size(tag, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
			canvas.draw_string(_font_reg, Vector2(pr.end.x - 10.0 - tw, _vbase(_font_reg, 9, pr.position.y + 13.0)), tag, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_MUTED.r, COL_MUTED.g, COL_MUTED.b, a))
		_add_hit("prof_%s" % String(pname), pr, "profile", String(pname))
		cy += 30.0
	cy += 6.0
	var bw: float = (x1 - x0 - 8.0) * 0.5
	_row_button(canvas, x0, x0 + bw, cy, "Save", "save_profile", a)
	_row_button(canvas, x0 + bw + 8.0, x1, cy, "Reload", "load_profile", a)
	cy += 34.0
	_row_button(canvas, x0, x1, cy, "Reset defaults", "reset_defaults", a)

func _draw_card_profile_status(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 180.0)
	var cy: float = _draw_card(canvas, rect, "Overview", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_info(canvas, x0, x1, cy, "Active config", active_profile, a)
	cy = _row_info(canvas, x0, x1, cy, "ESP overlay", "Active" if enabled else "Hidden", a)
	cy = _row_info(canvas, x0, x1, cy, "Aimbot", "Active" if aimbot else "Idle", a)
	cy = _row_info(canvas, x0, x1, cy, "Achievements", "%d / %d" % [unlocked_achievement_count(), achievements.size()], a)
	_row_info(canvas, x0, x1, cy, "Storage", "user://cruelty.cfg", a)

func _draw_card_achievements_grid(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var full_w: float = (COL_RIGHT_X + COL_W) - COL_LEFT_X
	var rect := Rect2(x, y, full_w, 344.0)
	var cy: float = _draw_card(canvas, rect, "Achievements  (%d / %d)" % [unlocked_achievement_count(), achievements.size()], a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	var keys: Array = ACHIEVEMENT_LABELS.keys()
	var rows: int = 11
	var col_gap: float = 20.0
	var cw: float = (x1 - x0 - col_gap) * 0.5
	for i in keys.size():
		var k: String = String(keys[i])
		var col: int = i / rows
		var row: int = i % rows
		var rx: float = x0 + float(col) * (cw + col_gap)
		var ry: float = cy + float(row) * 22.0
		var is_on: bool = bool(achievements.get(k, false))
		_draw_checkbox_glyph(canvas, Vector2(rx, ry + 4.0), 13.0, 1.0 if is_on else 0.0, a)
		canvas.draw_string(_font_reg, Vector2(rx + 21.0, _vbase(_font_reg, 10, ry + 10.5)), String(ACHIEVEMENT_LABELS[k]), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (1.0 if is_on else 0.52) * a))
	var by: float = rect.end.y - 42.0
	var bw: float = (x1 - x0 - 12.0) * 0.5
	_row_button(canvas, x0, x0 + bw, by, "Unlock all achievements", "unlock_all_achievements", a)
	_row_button(canvas, x0 + bw + 12.0, x1, by, "Max stats (9999)", "max_stats", a)


func _draw_card_settings_ui(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 198.0)
	var cy: float = _draw_card(canvas, rect, "Interface", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch(canvas, x0, x1, cy, "Keybinds panel", "show_keybinds", a)
	cy = _row_switch(canvas, x0, x1, cy, "Bottom dock", "show_dock", a)
	cy = _row_switch(canvas, x0, x1, cy, "Watermark pill", "show_watermark", a)
	cy = _row_switch(canvas, x0, x1, cy, "Animations", "ui_animations", a)
	cy += 4.0
	_row_dropdown(canvas, x0, x1, cy, "accent_idx", a)

func _draw_card_settings_fx(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 168.0)
	var cy: float = _draw_card(canvas, rect, "Atmosphere", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_switch(canvas, x0, x1, cy, "Animated header", "ui_header_fx", a)
	cy += 2.0
	cy = _row_slider(canvas, x0, x1, cy, "ui_dim", a)
	_row_slider(canvas, x0, x1, cy, "ui_scale", a)

func _draw_card_settings_binds(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 138.0)
	var cy: float = _draw_card(canvas, rect, "Keybinds", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_bind_only(canvas, x0, x1, cy, "Menu toggle", "bind_menu", a)
	cy = _row_bind_only(canvas, x0, x1, cy, "Overlay toggle", "bind_esp", a)
	_row_bind_only(canvas, x0, x1, cy, "Aimbot toggle", "bind_aim", a)

func _draw_card_settings_info(canvas: CanvasItem, x: float, y: float, a: float) -> void:
	var rect := Rect2(x, y, COL_W, 138.0)
	var cy: float = _draw_card(canvas, rect, "Controls", a)
	var x0: float = x + CARD_PAD_X
	var x1: float = rect.end.x - CARD_PAD_X
	cy = _row_info(canvas, x0, x1, cy, "Cycle tabs", "TAB", a)
	cy = _row_info(canvas, x0, x1, cy, "Jump tab", "1 - 5", a)
	cy += 6.0
	_row_button(canvas, x0, x1, cy, "Preview toast notification", "show_welcome", a)


func _row_switch(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, key: String, a: float) -> float:
	var rh: float = 26.0
	var cy: float = y + rh * 0.5
	var val: bool = bool(get(key))
	var hb: float = _hblend("tg_%s" % key)
	var row := Rect2(x0 - 6.0, y, x1 - x0 + 12.0, rh)
	if hb > 0.02:
		canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, 0.03 * hb * a), 5), row)
	var lcol := Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, lerpf(0.84, 1.0, maxf(hb, 1.0 if val else 0.0)) * a)
	canvas.draw_string(_font_med if val else _font_reg, Vector2(x0, _vbase(_font_med, 11, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, lcol)
	var sw_rect := Rect2(x1 - 30.0, cy - 8.0, 30.0, 16.0)
	var anim: float = _anim_bool(_toggle_anim, key, val, 18.0)
	_draw_switch_glyph(canvas, sw_rect, anim, a)
	_add_hit("tg_%s" % key, row, "toggle", key)
	return y + rh

func _row_switch_with_bind(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, key: String, bind_key: String, a: float) -> float:
	var rh: float = 26.0
	var cy: float = y + rh * 0.5
	var val: bool = bool(get(key))
	var hb: float = _hblend("tg_%s" % key)
	canvas.draw_string(_font_med if val else _font_reg, Vector2(x0, _vbase(_font_med, 11, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	var sw_rect := Rect2(x1 - 30.0, cy - 8.0, 30.0, 16.0)
	var anim: float = _anim_bool(_toggle_anim, key, val, 18.0)
	_draw_switch_glyph(canvas, sw_rect, anim, a)
	_add_hit("tg_%s" % key, Rect2(x0 - 4.0, y, (sw_rect.end.x - x0) + 4.0, rh), "toggle", key)

	var listening: bool = _listening_bind == bind_key
	var btext: String = "..." if listening else _key_name(int(get(bind_key)))
	var bw: float = maxf(26.0, _font_med.get_string_size(btext, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x + 12.0)
	var chip := Rect2(sw_rect.position.x - 8.0 - bw, cy - 9.0, bw, 18.0)
	canvas.draw_style_box(_style_chip_listen if listening else _style_chip, chip)
	var bt_w: float = _font_med.get_string_size(btext, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
	canvas.draw_string(_font_med, Vector2(chip.position.x + (chip.size.x - bt_w) * 0.5, _vbase(_font_med, 9, cy)), btext, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (1.0 if listening else 0.78) * a))
	_add_hit("bk_%s" % bind_key, chip, "bind", bind_key)
	if hb > 0.0:
		pass
	return y + rh

func _row_switch_with_swatch(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, key: String, swatch_col: Color, swatch_kind: String, a: float) -> float:
	var rh: float = 26.0
	var cy: float = y + rh * 0.5
	var val: bool = bool(get(key))
	canvas.draw_string(_font_med if val else _font_reg, Vector2(x0, _vbase(_font_med, 11, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	var sw_rect := Rect2(x1 - 30.0, cy - 8.0, 30.0, 16.0)
	var anim: float = _anim_bool(_toggle_anim, key, val, 18.0)
	_draw_switch_glyph(canvas, sw_rect, anim, a)
	_add_hit("tg_%s" % key, Rect2(x0 - 4.0, y, (sw_rect.end.x - x0) + 4.0, rh), "toggle", key)

	var box := Rect2(sw_rect.position.x - 28.0, cy - 6.5, 20.0, 13.0)
	_draw_checker_swatch(canvas, box, swatch_col, a)
	_add_hit("sw_%s" % key, box, swatch_kind, key)
	return y + rh

func _row_switch_with_gear(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, key: String, action_key: String, a: float) -> float:
	var rh: float = 26.0
	var cy: float = y + rh * 0.5
	var val: bool = bool(get(key))
	canvas.draw_string(_font_reg, Vector2(x0, _vbase(_font_reg, 11, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, a))
	var sw_rect := Rect2(x1 - 30.0, cy - 8.0, 30.0, 16.0)
	var anim: float = _anim_bool(_toggle_anim, key, val, 18.0)
	_draw_switch_glyph(canvas, sw_rect, anim, a)
	_add_hit("tg_%s" % key, Rect2(x0 - 4.0, y, (sw_rect.end.x - x0) + 4.0, rh), "toggle", key)
	var gc := Vector2(sw_rect.position.x - 14.0, cy)
	var gh: float = _hblend("gear_%s" % action_key)
	_draw_icon(canvas, "gear", gc, 5.2, Color(COL_MUTED.r, COL_MUTED.g, COL_MUTED.b, lerpf(0.65, 1.0, gh) * a))
	_add_hit("gear_%s" % action_key, Rect2(gc.x - 9.0, gc.y - 9.0, 18.0, 18.0), "action", action_key)
	return y + rh

func _row_bind_only(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, bind_key: String, a: float) -> float:
	var rh: float = 26.0
	var cy: float = y + rh * 0.5
	canvas.draw_string(_font_reg, Vector2(x0, _vbase(_font_reg, 11, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, a))
	var listening: bool = _listening_bind == bind_key
	var btext: String = "Press key..." if listening else _key_name(int(get(bind_key)))
	var bw: float = maxf(46.0, _font_med.get_string_size(btext, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x + 16.0)
	var chip := Rect2(x1 - bw, cy - 9.5, bw, 19.0)
	canvas.draw_style_box(_style_chip_listen if listening else _style_chip, chip)
	var tw: float = _font_med.get_string_size(btext, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
	canvas.draw_string(_font_med, Vector2(chip.position.x + (chip.size.x - tw) * 0.5, _vbase(_font_med, 9, cy)), btext, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	_add_hit("bk_%s" % bind_key, chip, "bind", bind_key)
	return y + rh

func _row_checkbox(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, key: String, a: float) -> float:
	var rh: float = 24.0
	var cy: float = y + rh * 0.5
	var val: bool = bool(get(key))
	var hb: float = _hblend("cb_%s" % key)
	var row := Rect2(x0 - 6.0, y, x1 - x0 + 12.0, rh)
	if hb > 0.02:
		canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, 0.03 * hb * a), 5), row)
	var anim: float = _anim_bool(_check_anim, key, val, 20.0)
	_draw_checkbox_glyph(canvas, Vector2(x0, cy - 7.0), 14.0, anim, a)
	var lc: Color = Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, lerpf(0.62, 1.0, maxf(anim, hb * 0.7)) * a)
	canvas.draw_string(_font_med if val else _font_reg, Vector2(x0 + 23.0, _vbase(_font_med, 10, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, lc)
	_add_hit("cb_%s" % key, row, "toggle", key)
	return y + rh

func _row_slider(canvas: CanvasItem, x0: float, x1: float, y: float, key: String, a: float) -> float:
	var def: Dictionary = SLIDER_DEFS.get(key, {})
	if def.is_empty():
		return y
	var rh: float = 38.0
	var val: float = float(get(key))
	var mn: float = float(def["min"])
	var mx: float = float(def["max"])
	var raw_ratio: float = clampf((val - mn) / maxf(0.001, mx - mn), 0.0, 1.0)
	var ratio: float = _anim_float(_slider_anim, key, raw_ratio, 26.0)
	var hb: float = _hblend("sl_%s" % key)
	var active: bool = _drag_key == key or hb > 0.1

	canvas.draw_string(_font_reg, Vector2(x0, _vbase(_font_reg, 10, y + 9.0)), String(def["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, lerpf(0.88, 1.0, hb) * a))
	var vtxt: String = _format_slider_value(key, val)
	var vw: float = _font_med.get_string_size(vtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
	canvas.draw_string(_font_med, Vector2(x1 - vw, _vbase(_font_med, 10, y + 9.0)), vtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, lerpf(0.82, 1.0, 1.0 if active else 0.0) * a))

	var ty: float = y + 25.0
	var sx: float = x0 + 3.0
	var tw: float = (x1 - x0) - 6.0
	_slider_geom[key] = {"x": sx, "w": tw}
	var acc: Color = _accent()
	canvas.draw_style_box(_make_style(Color(COL_TRACK.r, COL_TRACK.g, COL_TRACK.b, a), 2), Rect2(sx, ty - 2.0, tw, 4.0))
	var fw: float = tw * ratio
	if fw > 1.0:
		canvas.draw_style_box(_make_style(Color(acc.r, acc.g, acc.b, a), 2), Rect2(sx, ty - 2.0, fw, 4.0))
	var kp := Vector2(sx + fw, ty)
	if active:
		canvas.draw_circle(kp, 8.5, Color(acc.r, acc.g, acc.b, 0.18 * a))
	canvas.draw_circle(kp, 5.4 if active else 4.9, Color(acc.r, acc.g, acc.b, a))
	canvas.draw_circle(kp, 2.2, Color(COL_CARD.r, COL_CARD.g, COL_CARD.b, a))
	_add_hit("sl_%s" % key, Rect2(sx - 6.0, y, tw + 12.0, rh), "slider", key)
	return y + rh

func _row_range_slider(canvas: CanvasItem, x0: float, x1: float, y: float, key: String, a: float) -> float:
	var def: Dictionary = RANGE_DEFS.get(key, {})
	if def.is_empty():
		return y
	var rh: float = 38.0
	var mn: float = float(def["min"])
	var mx: float = float(def["max"])
	var lo_val: float = float(get(String(def["low"])))
	var hi_val: float = float(get(String(def["high"])))
	var r0: float = _anim_float(_slider_anim, key + "_lo", clampf((lo_val - mn) / maxf(0.001, mx - mn), 0.0, 1.0), 26.0)
	var r1: float = _anim_float(_slider_anim, key + "_hi", clampf((hi_val - mn) / maxf(0.001, mx - mn), 0.0, 1.0), 26.0)
	var hb: float = _hblend("rg_%s" % key)
	var active: bool = _drag_key == key or hb > 0.1

	canvas.draw_string(_font_reg, Vector2(x0, _vbase(_font_reg, 10, y + 9.0)), String(def["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, a))
	var vtxt: String = "%d%s - %d%s" % [int(round(lo_val)), String(def["suffix"]), int(round(hi_val)), String(def["suffix"])]
	var vw: float = _font_med.get_string_size(vtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
	canvas.draw_string(_font_med, Vector2(x1 - vw, _vbase(_font_med, 10, y + 9.0)), vtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, lerpf(0.80, 1.0, 1.0 if active else 0.0) * a))

	var ty: float = y + 25.0
	var sx: float = x0 + 3.0
	var tw: float = (x1 - x0) - 6.0
	_slider_geom[key] = {"x": sx, "w": tw}
	var acc: Color = _accent()
	canvas.draw_style_box(_make_style(Color(COL_TRACK.r, COL_TRACK.g, COL_TRACK.b, a), 2), Rect2(sx, ty - 2.0, tw, 4.0))
	var fx0: float = sx + tw * r0
	var fx1: float = sx + tw * r1
	if fx1 - fx0 > 1.0:
		canvas.draw_style_box(_make_style(Color(acc.r, acc.g, acc.b, a), 2), Rect2(fx0, ty - 2.0, fx1 - fx0, 4.0))
	for kp in [Vector2(fx0, ty), Vector2(fx1, ty)]:
		if active:
			canvas.draw_circle(kp, 8.0, Color(acc.r, acc.g, acc.b, 0.16 * a))
		canvas.draw_circle(kp, 5.2 if active else 4.7, Color(acc.r, acc.g, acc.b, a))
		canvas.draw_circle(kp, 2.1, Color(COL_CARD.r, COL_CARD.g, COL_CARD.b, a))
	_add_hit("rg_%s" % key, Rect2(sx - 6.0, y, tw + 12.0, rh), "range", key)
	return y + rh

func _row_dropdown(canvas: CanvasItem, x0: float, x1: float, y: float, key: String, a: float) -> float:
	var def: Dictionary = DROPDOWN_DEFS.get(key, {})
	if def.is_empty():
		return y
	var rh: float = 29.0
	var cy: float = y + rh * 0.5
	canvas.draw_string(_font_reg, Vector2(x0, _vbase(_font_reg, 10, cy)), String(def["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, a))
	var opts: Array = def["options"]
	var cur_idx: int = clampi(int(get(key)), 0, opts.size() - 1)
	var cur_txt: String = String(opts[cur_idx])
	var box_w: float = 112.0
	var box := Rect2(x1 - box_w, cy - 11.0, box_w, 22.0)
	var hb: float = _hblend("drop:%s" % key)
	var is_open: bool = _open_dropdown == key
	canvas.draw_style_box(_style_input_hover if (hb > 0.2 or is_open) else _style_input, box)
	canvas.draw_string(_font_med, Vector2(box.position.x + 10.0, _vbase(_font_med, 10, cy)), cur_txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	var chev := Vector2(box.end.x - 12.0, cy)
	var flip: float = -1.0 if is_open else 1.0
	canvas.draw_polyline(PackedVector2Array([chev + Vector2(-3.5, -1.6 * flip), chev + Vector2(0.0, 2.0 * flip), chev + Vector2(3.5, -1.6 * flip)]), Color(COL_MUTED.r, COL_MUTED.g, COL_MUTED.b, a), 1.3, true)
	_add_hit("drop:%s" % key, box, "dropdown", key)
	return y + rh

func _row_button(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, action: String, a: float) -> float:
	var h: float = 28.0
	var rect := Rect2(x0, y, x1 - x0, h)
	var hb: float = _hblend("btn_%s" % action)
	var st := _make_style(Color(1.0, 1.0, 1.0, lerpf(0.055, 0.13, hb) * a), 7, Color(1.0, 1.0, 1.0, lerpf(0.11, 0.28, hb) * a), 1)
	canvas.draw_style_box(st, rect)
	var cy: float = y + h * 0.5
	canvas.draw_string(_font_med, Vector2(x0 + 11.0, _vbase(_font_med, 10, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, lerpf(0.9, 1.0, hb) * a))
	var c := Vector2(x1 - 12.0, cy)
	canvas.draw_polyline(PackedVector2Array([c + Vector2(-2.2, -3.5), c + Vector2(1.8, 0.0), c + Vector2(-2.2, 3.5)]), Color(COL_MUTED.r, COL_MUTED.g, COL_MUTED.b, lerpf(0.8, 1.0, hb) * a), 1.4, true)
	_add_hit("btn_%s" % action, rect, "action", action)
	return y + h

func _row_info(canvas: CanvasItem, x0: float, x1: float, y: float, label: String, val: String, a: float) -> float:
	var rh: float = 23.0
	var cy: float = y + rh * 0.5
	canvas.draw_string(_font_reg, Vector2(x0, _vbase(_font_reg, 10, cy)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_MUTED.r, COL_MUTED.g, COL_MUTED.b, a))
	var vw: float = _font_med.get_string_size(val, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x
	canvas.draw_string(_font_med, Vector2(x1 - vw, _vbase(_font_med, 10, cy)), val, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	return y + rh

func _draw_dropdown_popup(canvas: CanvasItem, alpha: float) -> void:
	var def: Dictionary = DROPDOWN_DEFS.get(_open_dropdown, {})
	if def.is_empty():
		return
	var opts: Array = def["options"]
	var item_h: float = 24.0
	var pad: float = 4.0
	var de: float = _ease_out(_drop_anim)
	var full_h: float = pad * 2.0 + float(opts.size()) * item_h
	var pr := Rect2(_open_dropdown_rect.position.x, _open_dropdown_rect.end.y + 4.0, _open_dropdown_rect.size.x, full_h * de)
	var pst := _style_popup.duplicate() as StyleBoxFlat
	pst.bg_color = Color(0.09, 0.096, 0.116, 0.99 * alpha * de)
	pst.border_color = Color(1.0, 1.0, 1.0, 0.15 * alpha * de)
	canvas.draw_style_box(pst, pr)
	if de < 0.35:
		return
	var cur_idx: int = clampi(int(get(_open_dropdown)), 0, opts.size() - 1)
	for i in opts.size():
		var ir := Rect2(pr.position.x + pad, pr.position.y + pad + float(i) * item_h, pr.size.x - pad * 2.0, item_h)
		var sel: bool = i == cur_idx
		var hb: float = _hblend("dopt_%d" % i)
		if sel or hb > 0.05:
			canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, (0.11 if sel else 0.07 * hb) * alpha * de), 4), ir)
		var cy: float = ir.position.y + item_h * 0.5
		canvas.draw_string(_font_med if sel else _font_reg, Vector2(ir.position.x + 8.0, _vbase(_font_med, 10, cy)), String(opts[i]), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (1.0 if sel else 0.78) * alpha * de))
		_add_hit("dopt_%d" % i, ir, "drop_opt", {"key": _open_dropdown, "idx": i})


func _draw_switch_glyph(canvas: CanvasItem, rect: Rect2, anim: float, a: float) -> void:
	var acc: Color = _accent()
	var ink: Color = _accent_ink()
	var bg := COL_SW_OFF.lerp(acc, anim)
	bg.a = a
	var border_col := Color(1.0, 1.0, 1.0, lerpf(0.08, 0.0, anim) * a)
	canvas.draw_style_box(_make_style(bg, 8, border_col, 1 if anim < 0.9 else 0), rect)
	var kx: float = lerpf(rect.position.x + 8.0, rect.end.x - 8.0, anim)
	var ky: float = rect.position.y + rect.size.y * 0.5
	var kcol := COL_SW_OFF_KNOB.lerp(ink, anim)
	kcol.a = a
	canvas.draw_circle(Vector2(kx, ky), 5.6, kcol)

func _draw_checkbox_glyph(canvas: CanvasItem, pos: Vector2, sz: float, anim: float, a: float) -> void:
	var rect := Rect2(pos, Vector2(sz, sz))
	var acc: Color = _accent()
	var ink: Color = _accent_ink()
	if anim <= 0.02:
		var off_st := _style_check_off.duplicate() as StyleBoxFlat
		off_st.bg_color.a = a
		off_st.border_color.a = 0.11 * a
		canvas.draw_style_box(off_st, rect)
		return
	var bg := Color(0.10, 0.11, 0.13, 1.0).lerp(acc, anim)
	bg.a = a
	canvas.draw_style_box(_make_style(bg, 4), rect)
	var c := pos + Vector2(sz * 0.5, sz * 0.5)
	var s: float = lerpf(0.45, 1.0, anim)
	var pts := PackedVector2Array([
		c + Vector2(-sz * 0.25 * s, sz * 0.01 * s),
		c + Vector2(-sz * 0.06 * s, sz * 0.22 * s),
		c + Vector2(sz * 0.27 * s, -sz * 0.20 * s)
	])
	canvas.draw_polyline(pts, Color(ink.r, ink.g, ink.b, anim * a), 1.85, true)

func _draw_checker_swatch(canvas: CanvasItem, rect: Rect2, col: Color, a: float) -> void:
	canvas.draw_style_box(_make_style(Color(0.28, 0.29, 0.32, a), 3, Color(1.0, 1.0, 1.0, 0.14 * a), 1), rect)
	var cell: float = 4.0
	var cols: int = int(floor(rect.size.x / cell))
	var rows: int = int(floor(rect.size.y / cell))
	for r in rows:
		for c in cols:
			if (r + c) % 2 == 0:
				var cr := Rect2(rect.position.x + 1.0 + float(c) * cell, rect.position.y + 1.0 + float(r) * cell, minf(cell, rect.end.x - 1.0 - (rect.position.x + 1.0 + float(c) * cell)), minf(cell, rect.end.y - 1.0 - (rect.position.y + 1.0 + float(r) * cell)))
				if cr.size.x > 0.0 and cr.size.y > 0.0:
					canvas.draw_rect(cr, Color(0.55, 0.57, 0.62, a))
	canvas.draw_rect(rect.grow(-1.0), Color(col.r, col.g, col.b, col.a * a))


func _draw_keybinds_panel(canvas: CanvasItem, a: float) -> void:
	var rows: Array = [
		{"name": "Aimbot", "mode": "hold" if aim_hold_only else "toggle", "bind": _key_name(bind_aim), "on": aimbot},
		{"name": "Overlay", "mode": "toggle", "bind": _key_name(bind_esp), "on": enabled},
		{"name": "Triggerbot", "mode": "auto", "bind": "ON" if auto_fire else "OFF", "on": auto_fire}
	]
	var w: float = 162.0
	var h: float = 40.0 + float(rows.size()) * 19.0
	var rect := Rect2(14.0, (DESIGN_H - h) * 0.5 - 32.0, w, h)
	var st := _style_keybinds.duplicate() as StyleBoxFlat
	st.bg_color.a = 0.94 * a
	st.border_color.a = 0.075 * a
	canvas.draw_style_box(st, rect)
	_draw_icon(canvas, "keyboard", Vector2(rect.position.x + 18.0, rect.position.y + 16.0), 5.6, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, a))
	canvas.draw_string(_font_med, Vector2(rect.position.x + 29.0, _vbase(_font_med, 10, rect.position.y + 16.0)), "Keybinds", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	canvas.draw_line(Vector2(rect.position.x + 10.0, rect.position.y + 29.0), Vector2(rect.end.x - 10.0, rect.position.y + 29.0), Color(1.0, 1.0, 1.0, 0.06 * a), 1.0)
	var ry: float = rect.position.y + 39.0
	for r in rows:
		var is_on: bool = bool(r["on"])
		var btxt: String = String(r["bind"])
		var mtxt: String = String(r["mode"])
		var bw: float = _font_med.get_string_size(btxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
		var mw: float = _font_reg.get_string_size(mtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 8).x
		canvas.draw_string(_font_reg, Vector2(rect.position.x + 12.0, _vbase(_font_reg, 9, ry)), String(r["name"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (0.95 if is_on else 0.56) * a))
		canvas.draw_string(_font_med, Vector2(rect.end.x - 12.0 - bw, _vbase(_font_med, 9, ry)), btxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (0.92 if is_on else 0.48) * a))
		canvas.draw_string(_font_reg, Vector2(rect.end.x - 12.0 - bw - 7.0 - mw, _vbase(_font_reg, 8, ry)), mtxt, HORIZONTAL_ALIGNMENT_LEFT, -1, 8, Color(COL_DIM.r, COL_DIM.g, COL_DIM.b, a))
		ry += 19.0


func _draw_bottom_dock(canvas: CanvasItem, a: float) -> void:
	var h: float = 34.0
	var toggles := [
		{"key": "aimbot", "label": "Aimbot", "on": aimbot},
		{"key": "auto_fire", "label": "Trigger", "on": auto_fire},
		{"key": "enabled", "label": "ESP", "on": enabled}
	]
	var pill_widths: Array[float] = []
	var toggles_w: float = 0.0
	for t in toggles:
		var pw_calc: float = 24.0 + _font_med.get_string_size(String(t["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
		pill_widths.append(pw_calc)
		toggles_w += pw_calc + 4.0
	var prof_w: float = 16.0 + _font_med.get_string_size(active_profile, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x + 6.0
	var ins_txt: String = _key_name(bind_menu)
	var iw: float = _font_med.get_string_size(ins_txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x + 12.0
	var hide_w: float = _font_reg.get_string_size("hide", HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
	var dock_w: float = 7.0 + toggles_w + 10.0 + prof_w + 4.0 + 24.0 + 9.0 + iw + 6.0 + hide_w + 10.0
	var rect := Rect2((DESIGN_W - dock_w) * 0.5, 602.0, dock_w, h)
	var st := _style_dock.duplicate() as StyleBoxFlat
	st.bg_color.a = 0.95 * a
	st.border_color.a = 0.08 * a
	canvas.draw_style_box(st, rect)
	var cy: float = rect.position.y + h * 0.5
	var acc: Color = _accent()

	var x: float = rect.position.x + 7.0
	for ti in toggles.size():
		var t: Dictionary = toggles[ti]
		var lbl: String = String(t["label"])
		var is_on: bool = bool(t["on"])
		var pw: float = pill_widths[ti]
		var pr := Rect2(x, cy - 11.0, pw, 22.0)
		var hb: float = _hblend("dk_%s" % String(t["key"]))
		if is_on:
			canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, 0.085 * a), 11, Color(1.0, 1.0, 1.0, 0.22 * a), 1), pr)
		elif hb > 0.05:
			canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, 0.055 * hb * a), 11), pr)
		var dot_col: Color = Color(acc.r, acc.g, acc.b, a) if is_on else Color(0.35, 0.37, 0.42, a)
		canvas.draw_circle(Vector2(pr.position.x + 9.0, cy), 2.3, dot_col)
		canvas.draw_string(_font_med if is_on else _font_reg, Vector2(pr.position.x + 15.0, _vbase(_font_med, 9, cy)), lbl, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, (1.0 if is_on else 0.56) * a))
		_add_hit("dk_%s" % String(t["key"]), pr, "toggle", String(t["key"]))
		x += pw + 4.0

	canvas.draw_line(Vector2(x + 2.0, cy - 8.0), Vector2(x + 2.0, cy + 8.0), Color(1.0, 1.0, 1.0, 0.09 * a), 1.0)
	x += 10.0

	var prof_r := Rect2(x, cy - 11.0, prof_w, 22.0)
	_draw_icon(canvas, "folder", Vector2(x + 7.0, cy), 4.8, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, a))
	canvas.draw_string(_font_med, Vector2(x + 16.0, _vbase(_font_med, 9, cy)), active_profile, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	_add_hit("dk_cfg", prof_r, "dock_configs", 0)
	x += prof_w + 4.0

	var save_r := Rect2(x, cy - 11.0, 20.0, 22.0)
	var shb: float = _hblend("dk_save")
	_draw_icon(canvas, "save", Vector2(save_r.position.x + 10.0, cy), 5.0, Color(COL_TEXT_SUB.r, COL_TEXT_SUB.g, COL_TEXT_SUB.b, lerpf(0.75, 1.0, shb) * a))
	_add_hit("dk_save", save_r, "dock_save", 0)
	x += 24.0

	canvas.draw_line(Vector2(x + 2.0, cy - 8.0), Vector2(x + 2.0, cy + 8.0), Color(1.0, 1.0, 1.0, 0.09 * a), 1.0)
	x += 9.0

	var chip := Rect2(x, cy - 9.0, iw, 18.0)
	canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, 0.06 * a), 5, Color(1.0, 1.0, 1.0, 0.11 * a), 1), chip)
	canvas.draw_string(_font_med, Vector2(chip.position.x + 6.0, _vbase(_font_med, 9, cy)), ins_txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, a))
	canvas.draw_string(_font_reg, Vector2(chip.end.x + 6.0, _vbase(_font_reg, 9, cy)), "hide", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_DIM.r, COL_DIM.g, COL_DIM.b, a))
	_add_hit("dk_hide", Rect2(chip.position.x, cy - 11.0, iw + 6.0 + hide_w, 22.0), "dock_hide", 0)


func _draw_toast(canvas: CanvasItem) -> void:
	var te: float = _ease_out(_toast_anim)
	var tw: float = 228.0
	var th: float = 54.0
	var y_off: float = (1.0 - te) * 18.0
	var rect := Rect2(DESIGN_W - 14.0 - tw, DESIGN_H - 14.0 - th + y_off, tw, th)
	var st := _style_toast.duplicate() as StyleBoxFlat
	st.bg_color.a = 0.96 * te
	st.border_color.a = 0.085 * te
	st.shadow_color.a = 0.45 * te
	canvas.draw_style_box(st, rect)

	var ic := Vector2(rect.position.x + 20.0, rect.position.y + 25.0)
	canvas.draw_arc(ic, 7.2, 0.0, TAU, 24, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, 0.85 * te), 1.3, true)
	canvas.draw_polyline(PackedVector2Array([ic + Vector2(-3.0, 0.2), ic + Vector2(-0.6, 2.6), ic + Vector2(3.2, -2.2)]), Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, te), 1.4, true)

	canvas.draw_string(_font_med, Vector2(rect.position.x + 36.0, _vbase(_font_med, 10, rect.position.y + 18.0)), _toast_title, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(COL_TEXT.r, COL_TEXT.g, COL_TEXT.b, te))
	if _toast_sub != "":
		canvas.draw_string(_font_reg, Vector2(rect.position.x + 36.0, _vbase(_font_reg, 9, rect.position.y + 33.0)), _toast_sub, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color(COL_MUTED.r, COL_MUTED.g, COL_MUTED.b, te))

	var prog: float = _toast_progress()
	var bar_x: float = rect.position.x + 8.0
	var bar_w: float = rect.size.x - 16.0
	var bar_y: float = rect.end.y - 5.0
	canvas.draw_style_box(_make_style(Color(1.0, 1.0, 1.0, 0.08 * te), 1), Rect2(bar_x, bar_y, bar_w, 2.0))
	if prog > 0.01:
		var acc: Color = _accent()
		canvas.draw_style_box(_make_style(Color(acc.r, acc.g, acc.b, 0.92 * te), 1), Rect2(bar_x, bar_y, bar_w * prog, 2.0))


func _draw_icon(canvas: CanvasItem, kind: String, c: Vector2, r: float, col: Color) -> void:
	match kind:
		"home":
			var roof := PackedVector2Array([c + Vector2(-r * 0.95, -r * 0.05), c + Vector2(0.0, -r * 0.88), c + Vector2(r * 0.95, -r * 0.05)])
			canvas.draw_polyline(roof, col, 1.35, true)
			var body := PackedVector2Array([c + Vector2(-r * 0.66, -r * 0.12), c + Vector2(-r * 0.66, r * 0.82), c + Vector2(r * 0.66, r * 0.82), c + Vector2(r * 0.66, -r * 0.12)])
			canvas.draw_polyline(body, col, 1.35, true)
			var door := PackedVector2Array([c + Vector2(-r * 0.22, r * 0.82), c + Vector2(-r * 0.22, r * 0.22), c + Vector2(r * 0.22, r * 0.22), c + Vector2(r * 0.22, r * 0.82)])
			canvas.draw_polyline(door, col, 1.2, true)
		"crosshair":
			canvas.draw_arc(c, r * 0.64, 0.0, TAU, 24, col, 1.15, true)
			for d in [Vector2(1, 0), Vector2(-1, 0), Vector2(0, 1), Vector2(0, -1)]:
				canvas.draw_line(c + d * r * 0.44, c + d * r * 0.98, col, 1.15, true)
			canvas.draw_circle(c, maxf(0.9, r * 0.14), col)
		"eye":
			var pts := PackedVector2Array()
			for i in 13:
				var t: float = PI * float(i) / 12.0
				pts.append(c + Vector2(cos(t), -sin(t) * 0.62) * r)
			for i in range(1, 13):
				var t2: float = PI * float(i) / 12.0
				pts.append(c + Vector2(-cos(t2), sin(t2) * 0.62) * r)
			canvas.draw_polyline(pts, col, 1.3, true)
			canvas.draw_circle(c, maxf(1.2, r * 0.30), col)
		"bolt":
			var shape := PackedVector2Array([
				Vector2(0.28, -0.95), Vector2(-0.55, 0.10), Vector2(-0.02, 0.10),
				Vector2(-0.28, 0.95), Vector2(0.55, -0.12), Vector2(0.02, -0.12)
			])
			var pts := PackedVector2Array()
			for p in shape:
				pts.append(c + p * r)
			canvas.draw_polyline(pts + PackedVector2Array([pts[0]]), col, 1.25, true)
		"folder":
			var pts := PackedVector2Array([
				c + Vector2(-r * 0.90, -r * 0.58), c + Vector2(-r * 0.25, -r * 0.58),
				c + Vector2(-r * 0.04, -r * 0.32), c + Vector2(r * 0.90, -r * 0.32),
				c + Vector2(r * 0.90, r * 0.66), c + Vector2(-r * 0.90, r * 0.66),
				c + Vector2(-r * 0.90, -r * 0.58)
			])
			canvas.draw_polyline(pts, col, 1.25, true)
		"gear":
			canvas.draw_arc(c, r * 0.58, 0.0, TAU, 16, col, 1.3, true)
			canvas.draw_arc(c, r * 0.26, 0.0, TAU, 12, col, 1.2, true)
			for i in 6:
				var ang: float = TAU * float(i) / 6.0
				var dir := Vector2(cos(ang), sin(ang))
				canvas.draw_line(c + dir * r * 0.62, c + dir * r * 0.96, col, 1.7, true)
		"keyboard":
			canvas.draw_rect(Rect2(c - Vector2(r * 0.95, r * 0.62), Vector2(r * 1.9, r * 1.24)), col, false, 1.2)
			for kx in [-0.45, 0.0, 0.45]:
				canvas.draw_circle(c + Vector2(kx * r, -r * 0.16), 0.9, col)
			canvas.draw_line(c + Vector2(-r * 0.45, r * 0.25), c + Vector2(r * 0.45, r * 0.25), col, 1.1)
		"save":
			canvas.draw_rect(Rect2(c - Vector2(r * 0.80, r * 0.80), Vector2(r * 1.60, r * 1.60)), col, false, 1.2)
			canvas.draw_rect(Rect2(c + Vector2(-r * 0.42, -r * 0.80), Vector2(r * 0.84, r * 0.52)), col, false, 1.1)
			canvas.draw_rect(Rect2(c + Vector2(-r * 0.36, r * 0.18), Vector2(r * 0.72, r * 0.62)), col, false, 1.1)


func _scan_tree(node: Node) -> void:
	if node == null:
		return
	_try_track(node)
	for i in node.get_child_count():
		_scan_tree(node.get_child(i))

func _on_node_added(node: Node) -> void:
	if node == null or not (node is Node3D):
		return
	if _kind_of(node) == KIND_NONE:
		return
	_try_track.call_deferred(node)

func _kind_of(node: Node) -> int:
	var script = node.get_script()
	if script == null or not (script is Script):
		return KIND_NONE
	var path: String = (script as Script).resource_path
	if path == "":
		return KIND_NONE
	match path.get_file().get_basename():
		"Enemy":
			return KIND_ENEMY
		"Ghost":
			return KIND_GHOST
		"Pickup":
			return KIND_PICKUP
	return KIND_NONE

func _as_node3d(value) -> Node3D:
	return value as Node3D if value is Node3D else null

func _try_track(node: Node) -> void:
	if not is_instance_valid(node) or not (node is Node3D) or not (node as Node).is_inside_tree():
		return
	var kind: int = _kind_of(node)
	if kind == KIND_NONE:
		return
	var id: int = node.get_instance_id()
	if _tracks.has(id):
		return
	var n3 := node as Node3D
	var anchor: Node3D = null
	if kind == KIND_ENEMY:
		anchor = _as_node3d(n3.get("characterMesh"))
	elif kind == KIND_GHOST:
		var tough := _as_node3d(n3.get("tough_ghost_body"))
		var normal := _as_node3d(n3.get("normal_ghost_body"))
		if bool(_v(n3.get("is_super"), false)) and tough != null:
			anchor = tough
		elif normal != null:
			anchor = normal
		else:
			anchor = tough
	elif kind == KIND_PICKUP:
		anchor = _as_node3d(n3.get("graphics"))
	var track := {
		"node": n3,
		"kind": kind,
		"sources": _collect_sources(n3, anchor),
		"name": "",
		"max_hp": 0.0
	}
	if kind == KIND_ENEMY:
		var scene_key: String = String(n3.scene_file_path).get_file().get_basename()
		if ENEMY_SCENES.has(scene_key):
			var info: Dictionary = ENEMY_SCENES[scene_key]
			track["name"] = String(info["name"])
			track["max_hp"] = float(info["max"])
	_tracks[id] = track
	n3.tree_exiting.connect(_on_track_exiting.bind(id))

func _on_track_exiting(id: int) -> void:
	_tracks.erase(id)
	_frozen_modes.erase(id)
	_aim_prev_pos.erase(id)
	_aim_prev_time.erase(id)
	if _aim_target_id == id:
		_aim_target_id = 0


const SRC_SKINNED: int = 0
const SRC_STATIC: int = 1
const SRC_BILLBOARD: int = 2
const SKINNED_REFRESH: float = 0.09
const ALPHA_CUTOFF: float = 0.35
const FALLBACK_BOX := AABB(Vector3(-0.4, 0.0, -0.4), Vector3(0.8, 1.9, 0.8))

func _collect_sources(root: Node3D, anchor: Node3D) -> Array:
	var out: Array = []
	var start: Node = anchor if anchor != null else root
	var stack: Array[Node] = [start]
	while not stack.is_empty():
		var current: Node = stack.pop_back()
		if current is MeshInstance3D:
			var made: Dictionary = _make_mesh_source(current as MeshInstance3D, root)
			if not made.is_empty():
				out.append(made)
		for i in current.get_child_count():
			stack.append(current.get_child(i))
	return out

func _make_mesh_source(mi: MeshInstance3D, root: Node3D) -> Dictionary:
	if mi.mesh == null:
		return {}
	if mi.skin != null:
		var skel := mi.get_node_or_null(mi.skeleton) as Skeleton3D
		if skel != null:
			var to_root: Transform3D = root.global_transform.affine_inverse() * skel.global_transform
			var box: AABB = _skinned_local_box(mi, skel, to_root)
			return {
				"type": SRC_SKINNED,
				"mi": mi,
				"box": box,
				"valid": box.size.x > 0.0 or box.size.y > 0.0 or box.size.z > 0.0,
				"next_refresh": _time + randf_range(0.0, SKINNED_REFRESH)
			}
	var local_box: AABB = mi.get_aabb()
	var billboard: bool = _is_billboard_material(_material_of(mi))
	if mi.mesh is QuadMesh:
		var trimmed: AABB = _quad_alpha_box(mi)
		if trimmed.size.x > 0.0 and trimmed.size.y > 0.0:
			local_box = trimmed
	if local_box.size.x <= 0.0 and local_box.size.y <= 0.0 and local_box.size.z <= 0.0:
		return {}
	return {"type": SRC_BILLBOARD if billboard else SRC_STATIC, "node": mi, "box": local_box}

func _material_of(mi: MeshInstance3D) -> Material:
	var m: Material = mi.material_override
	if m != null:
		return m
	m = mi.get_surface_override_material(0)
	if m != null:
		return m
	if mi.mesh != null and mi.mesh.get_surface_count() > 0:
		return mi.mesh.surface_get_material(0)
	return null

func _is_billboard_material(m: Material) -> bool:
	if not (m is ShaderMaterial):
		return false
	var sh: Shader = (m as ShaderMaterial).shader
	if sh == null:
		return false
	var file: String = String(sh.resource_path).get_file()
	if file == "Ghost.gdshader" or file == "Ghost-Tough.gdshader":
		return true
	return sh.code.find("MODELVIEW_MATRIX = VIEW_MATRIX") != -1

func _texture_of(m: Material) -> Texture2D:
	if m is StandardMaterial3D:
		return (m as StandardMaterial3D).albedo_texture
	if m is ShaderMaterial:
		var sm := m as ShaderMaterial
		for pname in ["albedo", "tex", "texture"]:
			var v = sm.get_shader_parameter(pname)
			if v is Texture2D:
				return v as Texture2D
	return null

func _quad_alpha_box(mi: MeshInstance3D) -> AABB:
	var quad := mi.mesh as QuadMesh
	if quad == null:
		return AABB()
	var tex: Texture2D = _texture_of(_material_of(mi))
	if tex == null:
		return AABB()
	var rect: Rect2i = _alpha_rect(tex)
	if rect.size.x <= 0 or rect.size.y <= 0:
		return AABB()
	var tw: float = float(maxi(1, tex.get_width()))
	var th: float = float(maxi(1, tex.get_height()))
	var u0: float = float(rect.position.x) / tw
	var u1: float = float(rect.position.x + rect.size.x) / tw
	var v0: float = float(rect.position.y) / th
	var v1: float = float(rect.position.y + rect.size.y) / th
	var s: Vector2 = quad.size
	var lx0: float = (u0 - 0.5) * s.x
	var lx1: float = (u1 - 0.5) * s.x
	var ly0: float = (0.5 - v1) * s.y
	var ly1: float = (0.5 - v0) * s.y
	return AABB(Vector3(lx0, ly0, -0.02) + quad.center_offset, Vector3(lx1 - lx0, ly1 - ly0, 0.04))

func _alpha_rect(tex: Texture2D) -> Rect2i:
	var key: int = tex.get_instance_id()
	if _alpha_rect_cache.has(key):
		return _alpha_rect_cache[key]
	var img: Image = tex.get_image()
	if img == null:
		_alpha_rect_cache[key] = Rect2i()
		return Rect2i()
	if img.is_compressed():
		img.decompress()
	var w: int = img.get_width()
	var h: int = img.get_height()
	var x0: int = w
	var y0: int = h
	var x1: int = -1
	var y1: int = -1
	for y in h:
		for x in w:
			if img.get_pixel(x, y).a > ALPHA_CUTOFF:
				x0 = mini(x0, x)
				x1 = maxi(x1, x)
				y0 = mini(y0, y)
				y1 = maxi(y1, y)
	var res := Rect2i(x0, y0, x1 - x0 + 1, y1 - y0 + 1) if x1 >= x0 else Rect2i()
	_alpha_rect_cache[key] = res
	return res

func _skin_mesh_data(mesh: Mesh) -> Array:
	var key: int = mesh.get_instance_id()
	if _skin_mesh_cache.has(key):
		return _skin_mesh_cache[key]
	var surfaces: Array = []
	for s in mesh.get_surface_count():
		var arrays: Array = mesh.surface_get_arrays(s)
		if arrays.size() <= Mesh.ARRAY_WEIGHTS:
			continue
		var verts = arrays[Mesh.ARRAY_VERTEX]
		var bones = arrays[Mesh.ARRAY_BONES]
		var weights = arrays[Mesh.ARRAY_WEIGHTS]
		if not (verts is PackedVector3Array) or bones == null or weights == null:
			continue
		var v_arr: PackedVector3Array = verts
		if v_arr.is_empty():
			continue
		var infl: int = int(bones.size() / v_arr.size())
		if infl <= 0:
			continue
		var b_arr := PackedInt32Array()
		b_arr.resize(bones.size())
		for i in bones.size():
			b_arr[i] = int(bones[i])
		var w_arr := PackedFloat32Array()
		w_arr.resize(weights.size())
		for i in weights.size():
			w_arr[i] = float(weights[i])
		surfaces.append({"verts": v_arr, "bind_idx": b_arr, "weights": w_arr, "infl": infl})
	_skin_mesh_cache[key] = surfaces
	return surfaces

func _skinned_local_box(mi: MeshInstance3D, skel: Skeleton3D, to_root: Transform3D) -> AABB:
	var skin: Skin = mi.skin
	if skin == null or mi.mesh == null:
		return AABB()
	var bind_count: int = skin.get_bind_count()
	var mats: Array[Transform3D] = []
	mats.resize(bind_count)
	for bi in bind_count:
		var bone_idx: int = skin.get_bind_bone(bi)
		if bone_idx < 0:
			bone_idx = skel.find_bone(skin.get_bind_name(bi))
		if bone_idx >= 0 and bone_idx < skel.get_bone_count():
			mats[bi] = to_root * (skel.get_bone_global_pose(bone_idx) * skin.get_bind_pose(bi))
		else:
			mats[bi] = Transform3D()
	var surfaces: Array = _skin_mesh_data(mi.mesh)
	var mn := Vector3(INF, INF, INF)
	var mx := Vector3(-INF, -INF, -INF)
	var found: bool = false
	for surf in surfaces:
		var verts: PackedVector3Array = surf["verts"]
		var bind_idx: PackedInt32Array = surf["bind_idx"]
		var weights: PackedFloat32Array = surf["weights"]
		var infl: int = int(surf["infl"])
		for vi in verts.size():
			var v: Vector3 = verts[vi]
			var acc := Vector3.ZERO
			var base: int = vi * infl
			for k in infl:
				var w: float = weights[base + k]
				if w == 0.0:
					continue
				var bi: int = bind_idx[base + k]
				if bi >= 0 and bi < bind_count:
					acc += (mats[bi] * v) * w
			mn = mn.min(acc)
			mx = mx.max(acc)
			found = true
	return AABB(mn, mx - mn) if found else AABB()

func _should_refresh_track(kind: int) -> bool:
	if enabled and _track_enabled(kind):
		return true
	if aimbot and (kind == KIND_ENEMY or (kind == KIND_GHOST and aim_ghosts)):
		return true
	return false

func _refresh_due_sources() -> void:
	for id in _tracks.keys():
		var track: Dictionary = _tracks[id]
		var n3 = track["node"]
		if not is_instance_valid(n3) or not (n3 as Node).is_inside_tree():
			continue
		var kind: int = int(track["kind"])
		if not _should_refresh_track(kind) or not _is_alive(n3, kind) or not n3.is_visible_in_tree():
			continue
		for src in track["sources"]:
			if int(src["type"]) != SRC_SKINNED:
				continue
			if _time < float(src.get("next_refresh", 0.0)):
				continue
			src["next_refresh"] = _time + SKINNED_REFRESH + randf() * 0.02
			var mi = src.get("mi")
			if not is_instance_valid(mi) or not (mi as Node).is_inside_tree():
				src["valid"] = false
				continue
			var mi3 := mi as MeshInstance3D
			if not mi3.is_visible_in_tree():
				continue
			var skel := mi3.get_node_or_null(mi3.skeleton) as Skeleton3D
			if skel == null:
				continue
			var to_root: Transform3D = n3.global_transform.affine_inverse() * skel.global_transform
			var box: AABB = _skinned_local_box(mi3, skel, to_root)
			src["box"] = box
			src["valid"] = box.size.x > 0.0 or box.size.y > 0.0 or box.size.z > 0.0

func _billboard_xf(node: Node3D, camera: Camera3D) -> Transform3D:
	var back: Vector3 = camera.global_transform.basis.z
	var flat := Vector3(back.x, 0.0, back.z)
	if flat.length_squared() < 0.000001:
		flat = Vector3(0.0, 0.0, 1.0)
	flat = flat.normalized()
	return Transform3D(Basis(Vector3(flat.z, 0.0, -flat.x), Vector3.UP, flat), node.global_position)

func _source_xf_and_box(src: Dictionary, root: Node3D, camera: Camera3D) -> Dictionary:
	var st: int = int(src["type"])
	if st == SRC_SKINNED:
		if not bool(src.get("valid", false)):
			return {}
		var mi = src.get("mi")
		if not is_instance_valid(mi) or not (mi as Node3D).is_visible_in_tree():
			return {}
		return {"xf": root.global_transform, "box": src["box"]}
	var node = src.get("node")
	if not is_instance_valid(node) or not (node as Node3D).is_visible_in_tree():
		return {}
	if st == SRC_BILLBOARD:
		return {"xf": _billboard_xf(node as Node3D, camera), "box": src["box"]}
	return {"xf": (node as Node3D).global_transform, "box": src["box"]}

func _primary_source(track: Dictionary, root: Node3D, camera: Camera3D) -> Dictionary:
	var best: Dictionary = {}
	var best_volume: float = -1.0
	for src in track["sources"]:
		var resolved: Dictionary = _source_xf_and_box(src, root, camera)
		if resolved.is_empty():
			continue
		var xf: Transform3D = resolved["xf"]
		var box: AABB = resolved["box"]
		var vol: float = absf(xf.basis.determinant()) * box.size.x * box.size.y * box.size.z
		if vol > best_volume:
			best_volume = vol
			best = {"xf": xf, "box": box}
	return best

func _source_point(primary: Dictionary, frac: float) -> Vector3:
	var box: AABB = primary["box"]
	var c: Vector3 = box.get_center()
	return (primary["xf"] as Transform3D) * Vector3(c.x, box.position.y + box.size.y * frac, c.z)

func _project_track(track: Dictionary, root: Node3D, camera: Camera3D) -> Dictionary:
	var mn := Vector2(INF, INF)
	var mx := Vector2(-INF, -INF)
	var any: bool = false
	for src in track["sources"]:
		var resolved: Dictionary = _source_xf_and_box(src, root, camera)
		if resolved.is_empty():
			continue
		var xf: Transform3D = resolved["xf"]
		var box: AABB = resolved["box"]
		if box.size.x <= 0.0 and box.size.y <= 0.0 and box.size.z <= 0.0:
			continue
		var bp: Vector3 = box.position
		var bs: Vector3 = box.size
		var smn := Vector2(INF, INF)
		var smx := Vector2(-INF, -INF)
		var ok: bool = true
		for ci in 8:
			var world: Vector3 = xf * Vector3(bp.x + (bs.x if (ci & 1) != 0 else 0.0), bp.y + (bs.y if (ci & 2) != 0 else 0.0), bp.z + (bs.z if (ci & 4) != 0 else 0.0))
			if camera.is_position_behind(world):
				ok = false
				break
			var sp: Vector2 = camera.unproject_position(world)
			smn = smn.min(sp)
			smx = smx.max(sp)
		if ok:
			mn = mn.min(smn)
			mx = mx.max(smx)
			any = true
	if not any:
		var fx: Transform3D = root.global_transform
		var fp: Vector3 = FALLBACK_BOX.position
		var fs: Vector3 = FALLBACK_BOX.size
		var fmn := Vector2(INF, INF)
		var fmx := Vector2(-INF, -INF)
		for ci in 8:
			var world2: Vector3 = fx * Vector3(fp.x + (fs.x if (ci & 1) != 0 else 0.0), fp.y + (fs.y if (ci & 2) != 0 else 0.0), fp.z + (fs.z if (ci & 4) != 0 else 0.0))
			if camera.is_position_behind(world2):
				return {"ok": false}
			var sp2: Vector2 = camera.unproject_position(world2)
			fmn = fmn.min(sp2)
			fmx = fmx.max(sp2)
		mn = fmn
		mx = fmx
	var w: float = maxf(mx.x - mn.x, 7.0)
	var h: float = maxf(mx.y - mn.y, 7.0)
	return {"ok": true, "rect": Rect2((mn.x + mx.x - w) * 0.5, (mn.y + mx.y - h) * 0.5, w, h)}

func _v(value, fallback):
	return fallback if value == null else value

func _track_enabled(kind: int) -> bool:
	if not enabled:
		return false
	match kind:
		KIND_ENEMY:
			return enemies
		KIND_GHOST:
			return ghosts
		KIND_PICKUP:
			return pickups
	return false

func _is_alive(node: Object, kind: int) -> bool:
	match kind:
		KIND_ENEMY, KIND_GHOST:
			var dead = node.get("isDead")
			return dead == null or not bool(dead)
		KIND_PICKUP:
			var consumed = node.get("isConsumed")
			return consumed == null or not bool(consumed)
	return false

func _themed_color(base: Color) -> Color:
	match color_theme:
		1:
			return Color("f2f4f8")
		2:
			return Color("8fd3ff")
		3:
			return Color("ff5c6c")
		_:
			return base

func _describe(track: Dictionary, n3: Node3D, kind: int) -> Dictionary:
	var out := {"label": "", "color": COL_TEXT, "hp": -1.0, "shield": -1.0}
	match kind:
		KIND_ENEMY:
			var type_index: int = clampi(int(_v(n3.get("enemyType"), 0)), 0, TYPE_NAMES.size() - 1)
			var display: String = String(track["name"])
			if display == "":
				display = String(TYPE_NAMES[type_index])
			var max_hp: float = float(track["max_hp"])
			if max_hp <= 0.0:
				max_hp = float(TYPE_MAX_HEALTH[type_index])
			var hp_value: float = float(_v(n3.get("health"), max_hp))
			var shield_frac: float = -1.0
			if bool(_v(n3.get("isShield"), false)) and bool(_v(n3.get("isShieldAlive"), false)):
				shield_frac = clampf(float(_v(n3.get("sheildHealth"), 0.0)) / 30.0, 0.0, 1.0)
			out["label"] = display
			out["color"] = _themed_color(TYPE_COLORS[type_index] if type_colors else COL_TEXT)
			out["hp"] = clampf(hp_value / max_hp, 0.0, 1.0)
			out["shield"] = shield_frac
		KIND_GHOST:
			var is_super: bool = bool(_v(n3.get("is_super"), false))
			var max_ghost: float = 2.0 if is_super else 1.0
			var hp_value: float = float(_v(n3.get("health"), max_ghost))
			out["label"] = "TOUGH GHOST" if is_super else "GHOST"
			out["color"] = _themed_color(COL_GHOST)
			out["hp"] = clampf(hp_value / max_ghost, 0.0, 1.0)
		KIND_PICKUP:
			var type_index: int = clampi(int(_v(n3.get("type"), 0)), 0, PICKUP_NAMES.size() - 1)
			out["label"] = String(PICKUP_NAMES[type_index])
			out["color"] = _themed_color(COL_PICKUP)
	return out


const ESP_LABEL_SIZE: int = 8

func _decay_entry(id: int, delta: float) -> void:
	if not _entries.has(id):
		return
	var entry: Dictionary = _entries[id]
	var alpha: float = float(entry.get("alpha", 0.0)) - delta * 4.0
	if alpha <= 0.015:
		_entries.erase(id)
	else:
		entry["alpha"] = alpha

func _update_esp(delta: float) -> void:
	if _esp_view == null:
		return
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null or not is_instance_valid(camera):
		for id in _entries.keys():
			_decay_entry(id, delta)
		return
	for id in _tracks.keys():
		var tracked = _tracks[id]["node"]
		if not is_instance_valid(tracked) or not (tracked as Node).is_inside_tree():
			_tracks.erase(id)
	var cam_pos: Vector3 = camera.global_position
	var smooth_k: float = clampf(smooth / 100.0, 0.0, 1.0)
	var blend: float = 1.0 - exp(-delta * (2.0 + 40.0 * smooth_k * smooth_k))
	var view_w: float = _esp_view.size.x
	var view_h: float = _esp_view.size.y

	for id in _tracks.keys():
		var track: Dictionary = _tracks[id]
		var kind: int = int(track["kind"])
		var n3: Node3D = track["node"]
		if not _track_enabled(kind) or not _is_alive(n3, kind) or not n3.is_visible_in_tree():
			_decay_entry(id, delta)
			continue
		var primary: Dictionary = _primary_source(track, n3, camera)
		var center_world: Vector3 = _source_point(primary, 0.5) if not primary.is_empty() else n3.global_position
		var dist: float = cam_pos.distance_to(center_world)
		if dist > max_range or camera.is_position_behind(center_world):
			_decay_entry(id, delta)
			continue
		var projected: Dictionary = _project_track(track, n3, camera)
		if not bool(projected.get("ok", false)):
			_decay_entry(id, delta)
			continue
		var target: Rect2 = projected["rect"]
		if target.position.x > view_w + 24.0 or target.end.x < -24.0 or target.position.y > view_h + 24.0 or target.end.y < -24.0:
			_decay_entry(id, delta)
			continue
		var entry: Dictionary = _entries.get(id, {})
		if entry.is_empty():
			entry = {"kind": kind, "alpha": 0.0, "dist": dist}
			_entries[id] = entry
		entry["kind"] = kind
		entry["dist"] = dist
		if entry.has("rect"):
			var cur: Rect2 = entry["rect"]
			if cur.position.distance_to(target.position) + absf(cur.size.y - target.size.y) > 150.0:
				entry["rect"] = target
			else:
				entry["rect"] = Rect2(cur.position.lerp(target.position, blend), cur.size.lerp(target.size, blend))
		else:
			entry["rect"] = target
		entry["alpha"] = minf(1.0, float(entry.get("alpha", 0.0)) + delta * 5.0)
		var info: Dictionary = _describe(track, n3, kind)
		entry["label"] = String(info["label"])
		entry["color"] = info["color"]
		entry["hp"] = float(info["hp"])
		entry["shield"] = float(info["shield"])

	for id in _entries.keys():
		if not _tracks.has(id) or not _track_enabled(int(_entries[id]["kind"])):
			_decay_entry(id, delta)

func _fov_circle_radius(cam_fov_deg: float, view_h: float, aim_fov_deg: float) -> float:
	var cam_half: float = deg_to_rad(clampf(cam_fov_deg, 1.0, 170.0)) * 0.5
	var aim_half: float = deg_to_rad(clampf(aim_fov_deg, 0.5, 179.0)) * 0.5
	var denom: float = tan(cam_half)
	return 0.0 if denom <= 0.0001 else clampf(tan(aim_half) / denom, 0.0, 4.0) * view_h * 0.5

func _draw_corner_box(canvas: CanvasItem, rect: Rect2, col: Color, width: float) -> void:
	var cw: float = minf(rect.size.x * 0.28, 12.0)
	var ch: float = minf(rect.size.y * 0.22, 12.0)
	var x0: float = rect.position.x
	var y0: float = rect.position.y
	var x1: float = rect.end.x
	var y1: float = rect.end.y
	canvas.draw_line(Vector2(x0, y0), Vector2(x0 + cw, y0), col, width)
	canvas.draw_line(Vector2(x0, y0), Vector2(x0, y0 + ch), col, width)
	canvas.draw_line(Vector2(x1, y0), Vector2(x1 - cw, y0), col, width)
	canvas.draw_line(Vector2(x1, y0), Vector2(x1, y0 + ch), col, width)
	canvas.draw_line(Vector2(x0, y1), Vector2(x0 + cw, y1), col, width)
	canvas.draw_line(Vector2(x0, y1), Vector2(x0, y1 - ch), col, width)
	canvas.draw_line(Vector2(x1, y1), Vector2(x1 - cw, y1), col, width)
	canvas.draw_line(Vector2(x1, y1), Vector2(x1, y1 - ch), col, width)

func _draw_esp() -> void:
	if _esp_view == null or not enabled:
		return
	var view_size: Vector2 = _esp_view.size
	if view_size.x <= 1.0 or view_size.y <= 1.0:
		return
	var canvas := _esp_view
	var font: Font = _esp_font
	var master: float = clampf(opacity / 100.0, 0.0, 1.0)
	var tracer_origin := Vector2(view_size.x * 0.5, view_size.y)

	if aim_fov_circle and not _menu_open:
		var camera: Camera3D = get_viewport().get_camera_3d()
		if camera != null and is_instance_valid(camera):
			var ring_r: float = _fov_circle_radius(camera.fov, view_size.y, aim_fov)
			if ring_r > 2.0:
				var ring_c: Vector2 = view_size * 0.5
				var fc: Color = FOV_COLORS[clampi(fov_color_idx, 0, FOV_COLORS.size() - 1)]
				canvas.draw_circle(ring_c, ring_r, Color(fc.r, fc.g, fc.b, 0.035))
				canvas.draw_arc(ring_c, ring_r, 0.0, TAU, 96, Color(fc.r, fc.g, fc.b, fc.a * master), 1.15, true)

	var draw_list: Array = []
	for id in _entries.keys():
		if not _tracks.has(id):
			continue
		var entry: Dictionary = _entries[id]
		if not entry.has("rect") or not _track_enabled(int(entry["kind"])):
			continue
		if float(entry.get("alpha", 0.0)) * master <= 0.02:
			continue
		draw_list.append(entry)
	draw_list.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return float(a["dist"]) > float(b["dist"]))
	var labels: Array = _layout_labels(draw_list, font, view_size)

	for idx in draw_list.size():
		var entry: Dictionary = draw_list[idx]
		var rect: Rect2 = entry["rect"]
		var color: Color = entry["color"]
		var alpha: float = clampf(float(entry.get("alpha", 0.0)) * master, 0.0, 1.0)
		var x: float = rect.position.x
		var y: float = rect.position.y
		var w: float = rect.size.x
		var h: float = rect.size.y
		var cx: float = x + w * 0.5
		var shade := Color(0.015, 0.02, 0.03, alpha * 0.72)

		if tracers:
			canvas.draw_line(tracer_origin, Vector2(cx, y + h), Color(color.r, color.g, color.b, alpha * 0.34), 1.0, true)
		if boxes:
			if box_style == 1:
				_draw_corner_box(canvas, rect.grow(1.0), Color(0.015, 0.02, 0.03, alpha * 0.5), 1.6)
				_draw_corner_box(canvas, rect, Color(color.r, color.g, color.b, alpha), 1.0)
			else:
				canvas.draw_rect(Rect2(x - 1.0, y - 1.0, w + 2.0, h + 2.0), Color(0.015, 0.02, 0.03, alpha * 0.5), false, 1.0)
				canvas.draw_rect(rect, Color(color.r, color.g, color.b, alpha), false, 1.0)
		if health and float(entry["hp"]) >= 0.0:
			var hp: float = clampf(float(entry["hp"]), 0.0, 1.0)
			var bar_w: float = clampf(w, 10.0, 56.0)
			var bar_x: float = cx - bar_w * 0.5
			var bar_y: float = y + h + 4.0
			canvas.draw_rect(Rect2(bar_x - 1.0, bar_y - 1.0, bar_w + 2.0, 4.0), shade)
			if hp > 0.0:
				var hp_col: Color = COL_HP_GOOD if hp > 0.5 else (COL_HP_MID if hp > 0.25 else COL_HP_LOW)
				canvas.draw_rect(Rect2(bar_x, bar_y, bar_w * hp, 2.0), Color(hp_col.r, hp_col.g, hp_col.b, alpha))
			if float(entry["shield"]) >= 0.0:
				var shield: float = clampf(float(entry["shield"]), 0.0, 1.0)
				var sh_y: float = bar_y + 4.0
				canvas.draw_rect(Rect2(bar_x - 1.0, sh_y - 1.0, bar_w + 2.0, 3.5), shade)
				if shield > 0.0:
					canvas.draw_rect(Rect2(bar_x, sh_y, bar_w * shield, 1.5), Color(0.42, 0.68, 1.0, alpha))
		var lab = labels[idx]
		if lab != null:
			var text: String = String(lab["text"])
			var text_pos: Vector2 = lab["pos"]
			canvas.draw_string_outline(font, text_pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, ESP_LABEL_SIZE, 2, Color(0.015, 0.02, 0.03, alpha * 0.85))
			canvas.draw_string(font, text_pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, ESP_LABEL_SIZE, Color(color.r, color.g, color.b, alpha))

func _entry_label(entry: Dictionary) -> String:
	var parts := PackedStringArray()
	if names and String(entry.get("label", "")) != "":
		parts.append(String(entry["label"]))
	if distance:
		parts.append("%dm" % int(round(float(entry["dist"]))))
	return "" if parts.is_empty() else "  ".join(parts)

func _hits_any(rect: Rect2, placed: Array[Rect2]) -> bool:
	for other in placed:
		if rect.intersects(other):
			return true
	return false

func _layout_labels(draw_list: Array, font: Font, view_size: Vector2) -> Array:
	var count: int = draw_list.size()
	var labels: Array = []
	labels.resize(count)
	var placed: Array[Rect2] = []
	var ascent: float = font.get_ascent(ESP_LABEL_SIZE)
	var line_h: float = ascent + font.get_descent(ESP_LABEL_SIZE)
	for idx in range(count - 1, -1, -1):
		var entry: Dictionary = draw_list[idx]
		var text: String = _entry_label(entry)
		if text == "":
			continue
		var rect: Rect2 = entry["rect"]
		var tw: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, ESP_LABEL_SIZE).x
		var tx: float = clampf(rect.position.x + rect.size.x * 0.5 - tw * 0.5, 2.0, maxf(2.0, view_size.x - tw - 2.0))
		var base_y: float = maxf(rect.position.y - 5.0, ascent + 2.0)
		var chosen_y: float = base_y
		var chosen_rect := Rect2(tx - 1.0, base_y - ascent - 1.0, tw + 2.0, line_h + 2.0)
		for step in 6:
			var cand_y: float = base_y - float(step) * (line_h + 2.0)
			if step > 0 and cand_y - ascent - 1.0 < 1.0:
				break
			var cand_rect := Rect2(tx - 1.0, cand_y - ascent - 1.0, tw + 2.0, line_h + 2.0)
			if not _hits_any(cand_rect, placed):
				chosen_y = cand_y
				chosen_rect = cand_rect
				break
		placed.append(chosen_rect)
		labels[idx] = {"text": text, "pos": Vector2(tx, chosen_y)}
	return labels


const AIM_MIN_RATE: float = 2.5
const AIM_MAX_RATE: float = 40.0

func _player_node():
	var tree := get_tree()
	if tree == null or tree.root == null:
		return null
	var logic: Node = tree.root.get_node_or_null("GlobalLogic")
	if logic == null:
		return null
	var player = logic.get("player")
	if player == null or not is_instance_valid(player):
		return null
	return player if (player is Node and (player as Node).is_inside_tree()) else null

func _run_assist(delta: float) -> void:
	_run_global_exploits()
	_run_freeze_enemies()
	var player = _player_node()
	if player == null or bool(_v(player.get("isDead"), false)):
		return
	if god_mode:
		var inv = player.get("invulnerabilityTimer")
		if inv != null:
			player.set("invulnerabilityTimer", maxf(float(inv), 1.5))
	_run_movement_exploits(player)
	var wc = player.get("weaponContainer")
	if wc != null and is_instance_valid(wc):
		_run_weapon_exploits(wc)
	if aimbot:
		_run_aimbot(player, delta)

func _run_global_exploits() -> void:
	var tree := get_tree()
	if tree == null or tree.root == null:
		return
	var logic: Node = tree.root.get_node_or_null("GlobalLogic")
	if logic == null:
		return
	if unlock_weapons:
		if not bool(_v(logic.get("isShotgunUnlocked"), false)):
			logic.set("isShotgunUnlocked", true)
		if not bool(_v(logic.get("isSmgUnlocked"), false)):
			logic.set("isSmgUnlocked", true)
		if not bool(_v(logic.get("is_rifle_unlocked"), false)):
			logic.set("is_rifle_unlocked", true)
		if not _unlock_weapons_applied:
			_unlock_weapons_applied = true
			var resources: Node = tree.root.get_node_or_null("GlobalResources")
			if resources != null and resources.has_method("updateDeck"):
				resources.call("updateDeck")
	elif _unlock_weapons_applied:
		_unlock_weapons_applied = false
	if infinite_cans:
		var limit: int = 3
		if logic.has_method("getDrinkLimit"):
			limit = int(logic.call("getDrinkLimit"))
		if int(_v(logic.get("drinks"), 0)) < limit:
			logic.set("drinks", limit)
			var stats: Node = tree.root.get_node_or_null("PlayerStats")
			if stats != null and stats.has_method("updateCan") and stats.get("canUI") != null:
				stats.call("updateCan")

func _run_freeze_enemies() -> void:
	if not freeze_enemies:
		if not _frozen_modes.is_empty():
			_release_frozen()
		return
	for id in _tracks.keys():
		if _frozen_modes.has(id):
			continue
		var track: Dictionary = _tracks[id]
		var kind: int = int(track["kind"])
		if kind != KIND_ENEMY and kind != KIND_GHOST:
			continue
		var node = track["node"]
		if not is_instance_valid(node) or not (node is Node) or not _is_alive(node, kind):
			continue
		var target := node as Node
		_frozen_modes[id] = target.process_mode
		target.process_mode = Node.PROCESS_MODE_DISABLED

func _release_frozen() -> void:
	for id in _frozen_modes.keys():
		var node = instance_from_id(int(id))
		if node != null and is_instance_valid(node) and node is Node:
			(node as Node).process_mode = int(_frozen_modes[id])
	_frozen_modes.clear()

func _run_movement_exploits(player) -> void:
	var jump = player.get("jump_ability")
	if jump != null and is_instance_valid(jump):
		var jid: int = jump.get_instance_id()
		if super_jump:
			if not _jump_base.has(jid):
				var base_height = jump.get("height")
				if base_height != null:
					_jump_base[jid] = float(base_height)
			if _jump_base.has(jid):
				jump.set("height", float(_jump_base[jid]) * SUPER_JUMP_MULT)
		elif _jump_base.has(jid):
			jump.set("height", float(_jump_base[jid]))
			_jump_base.erase(jid)
	var mult: float = clampf(move_speed, 1.0, 3.0)
	var pid: int = player.get_instance_id()
	if mult > 1.0:
		if not _speed_base.has(pid):
			var base_speed = player.get("_normal_speed")
			if base_speed != null:
				_speed_base[pid] = float(base_speed)
		if _speed_base.has(pid):
			player.set("_normal_speed", float(_speed_base[pid]) * mult)
	elif _speed_base.has(pid):
		player.set("_normal_speed", float(_speed_base[pid]))
		_speed_base.erase(pid)

func _container_weapons(wc: Object) -> Array:
	var out: Array = []
	for prop in ["revolver", "shotgun", "uzi", "rifle"]:
		var weapon = wc.get(prop)
		if weapon != null and is_instance_valid(weapon) and not out.has(weapon):
			out.append(weapon)
	return out

func _run_weapon_exploits(wc: Object) -> void:
	var selected = wc.call("getSelectedWeapon") if wc.has_method("getSelectedWeapon") else null
	var weapons: Array = _container_weapons(wc)
	if selected != null and is_instance_valid(selected) and not weapons.has(selected):
		weapons.append(selected)
	var mult: float = clampf(damage_mult, 1.0, 10.0)
	for weapon in weapons:
		if weapon == null or not is_instance_valid(weapon):
			continue
		var wid: int = weapon.get_instance_id()
		if mult > 1.0:
			if not _weapon_damage_base.has(wid):
				var base_damage = weapon.get("damage")
				if base_damage != null:
					_weapon_damage_base[wid] = float(base_damage)
			if _weapon_damage_base.has(wid):
				weapon.set("damage", float(_weapon_damage_base[wid]) * mult)
		elif _weapon_damage_base.has(wid):
			weapon.set("damage", float(_weapon_damage_base[wid]))
			_weapon_damage_base.erase(wid)
		var is_sel: bool = selected != null and weapon == selected
		if is_sel and infinite_ammo:
			_apply_infinite_ammo(weapon)
		if is_sel and rapid_fire:
			weapon.set("nextFireTime", 0.0)
		if instant_reload:
			_apply_instant_reload(weapon)

func _apply_instant_reload(weapon: Object) -> void:
	if bool(_v(weapon.get("isReloading"), false)):
		weapon.set("reloadTimer", 0.0)
	var backpack = weapon.get("backPackReloadTimer")
	if backpack != null and float(backpack) > 0.0:
		weapon.set("backPackReloadTimer", 0.0)

func _apply_infinite_ammo(weapon: Object) -> void:
	if bool(_v(weapon.get("isReloading"), false)):
		return
	var mag_size = weapon.get("magSize")
	var current_mag = weapon.get("currentMag")
	if mag_size == null or current_mag == null:
		return
	var full: int = int(mag_size)
	if int(current_mag) >= full:
		return
	weapon.set("currentMag", full)
	var ui = weapon.get("ammoUI")
	if ui != null and is_instance_valid(ui) and ui.has_method("updateAmmoCount"):
		ui.call("updateAmmoCount", full)

func _aim_forward(yaw: float, pitch: float) -> Vector3:
	return Vector3(-sin(yaw) * cos(pitch), sin(pitch), -cos(yaw) * cos(pitch))

func _aim_ease_alpha(base_t: float) -> float:
	match aim_curve:
		1:
			return base_t
		2:
			return base_t * base_t
		3:
			return 1.0
		_:
			var inv: float = 1.0 - base_t
			return 1.0 - inv * inv

func _run_aimbot(player, delta: float) -> void:
	if Input.get_mouse_mode() != Input.MOUSE_MODE_CAPTURED:
		_aim_target_id = 0
		return
	if aim_hold_only and not Input.is_key_pressed(bind_aim):
		_aim_target_id = 0
		return
	var logic: Node = get_tree().root.get_node_or_null("GlobalLogic") if get_tree() != null else null
	if logic != null:
		var mode_value = logic.get("mode")
		if mode_value != null and int(mode_value) == 3:
			return
	var head = player.get("head")
	if head == null or not is_instance_valid(head) or not (head is Node3D):
		head = (player as Node).get_node_or_null("Head")
	var camera = player.get("camera")
	if camera == null or not is_instance_valid(camera) or not (camera is Camera3D):
		var wc_node = player.get("weaponContainer")
		if wc_node != null and is_instance_valid(wc_node):
			camera = wc_node.get("camera")
	if head == null or not is_instance_valid(head) or not (head is Node3D) or camera == null or not is_instance_valid(camera) or not (camera is Camera3D):
		return
	var p3: Node3D = player as Node3D
	var head3: Node3D = head as Node3D
	var cam3: Camera3D = camera as Camera3D
	var cam_pos: Vector3 = cam3.global_position
	var cam_fwd: Vector3 = -cam3.global_transform.basis.z
	if cam_fwd.length_squared() < 0.000001:
		return
	cam_fwd = cam_fwd.normalized()

	var target: Dictionary = _aim_find_target(player, cam3, cam_pos, cam_fwd)
	if target.is_empty():
		_aim_target_id = 0
		return
	var tid: int = int(target["id"])
	_aim_target_id = tid
	var aim_point: Vector3 = target["point"]

	if aim_predict:
		if _aim_prev_pos.has(tid) and _aim_prev_time.has(tid):
			var dt_s: float = _time - float(_aim_prev_time[tid])
			if dt_s > 0.002 and dt_s < 0.25:
				var vel: Vector3 = (aim_point - (_aim_prev_pos[tid] as Vector3)) / dt_s
				if vel.length() < 35.0:
					aim_point += vel * 0.045
		_aim_prev_pos[tid] = target["point"]
		_aim_prev_time[tid] = _time

	var to_target: Vector3 = aim_point - cam_pos
	if to_target.length_squared() < 0.01:
		return
	var dir: Vector3 = to_target.normalized()
	var want_yaw: float = atan2(-dir.x, -dir.z)
	var limit_raw = head3.get("vertical_angle_limit")
	var pitch_limit: float = float(limit_raw) if limit_raw != null else deg_to_rad(89.0)
	if pitch_limit <= 0.0:
		pitch_limit = deg_to_rad(89.0)
	var pitch_cap: float = maxf(0.001, pitch_limit - 0.01)
	var want_pitch: float = clampf(asin(clampf(dir.y, -1.0, 1.0)), -pitch_cap, pitch_cap)

	var cur_yaw: float = p3.rotation.y
	var cur_pitch: float = head3.rotation.x
	var k: float = clampf(aim_smooth / 100.0, 0.0, 1.0)
	var raw_alpha: float = 1.0 if k <= 0.001 else 1.0 - exp(-lerpf(AIM_MAX_RATE, AIM_MIN_RATE, k) * maxf(delta, 0.0001))
	var alpha: float = _aim_ease_alpha(raw_alpha)
	var new_yaw: float = lerp_angle(cur_yaw, want_yaw, alpha)
	var new_pitch: float = lerpf(cur_pitch, want_pitch, alpha)

	var actual = head3.get("actual_rotation")
	if actual != null and actual is Vector3:
		var ar: Vector3 = actual
		ar.y = new_yaw
		ar.x = new_pitch
		head3.set("actual_rotation", ar)
	p3.rotation.y = new_yaw
	head3.rotation.x = new_pitch

	if not auto_fire:
		return
	var new_fwd: Vector3 = _aim_forward(new_yaw, new_pitch)
	var err_deg: float = rad_to_deg(acos(clampf(new_fwd.dot(dir), -1.0, 1.0)))
	if err_deg > aim_fire_angle:
		return
	var now_ms: int = Time.get_ticks_msec()
	if now_ms < _next_fire_ms:
		return
	var wc = player.get("weaponContainer")
	if wc == null or not is_instance_valid(wc):
		return
	var weapon = wc.call("getSelectedWeapon")
	if weapon == null or not is_instance_valid(weapon):
		return
	if _weapon_can_fire(weapon, wc):
		wc.call("fireWeapon")
		var dmin: float = minf(trigger_delay_min, trigger_delay_max)
		var dmax: float = maxf(trigger_delay_min, trigger_delay_max)
		_next_fire_ms = now_ms + int(randf_range(dmin, dmax))

func _weapon_can_fire(weapon: Object, wc: Object) -> bool:
	if bool(_v(weapon.get("isEmote"), false)) or bool(_v(weapon.get("isReloading"), false)):
		return false
	if not bool(_v(weapon.get("isActive"), false)):
		return false
	var next_fire = weapon.get("nextFireTime")
	if next_fire != null and float(next_fire) > 0.0:
		return false
	var melee = wc.get("meleeContainer")
	if melee != null and is_instance_valid(melee) and bool(_v(melee.get("isMeleeing"), false)):
		return false
	var mag = weapon.get("currentMag")
	return mag != null and int(mag) > 0

func _aim_find_target(player, camera: Camera3D, cam_pos: Vector3, cam_fwd: Vector3) -> Dictionary:
	var fov_deg: float = clampf(aim_fov, 5.0, 90.0)
	var fov_cos: float = cos(deg_to_rad(fov_deg))
	var range_sq: float = maxf(1.0, aim_range) * maxf(1.0, aim_range)
	var bone_frac: float = float(HITBOX_FRACS[clampi(aim_hitbox, 0, HITBOX_FRACS.size() - 1)])
	var best: Dictionary = {}
	var best_score: float = INF
	for id in _tracks.keys():
		var track: Dictionary = _tracks[id]
		var kind: int = int(track["kind"])
		if kind != KIND_ENEMY and not (kind == KIND_GHOST and aim_ghosts):
			continue
		var n3: Node3D = track["node"]
		if not is_instance_valid(n3) or not n3.is_inside_tree() or not n3.is_visible_in_tree():
			continue
		if not _is_alive(n3, kind):
			continue
		var primary: Dictionary = _primary_source(track, n3, camera)
		if primary.is_empty():
			continue
		var point: Vector3 = _source_point(primary, bone_frac)
		var to_point: Vector3 = point - cam_pos
		var d2: float = to_point.length_squared()
		if d2 < 1.0 or d2 > range_sq:
			continue
		var dir: Vector3 = to_point / sqrt(d2)
		var dot: float = cam_fwd.dot(dir)
		if dot < fov_cos:
			continue
		var score: float = 0.0
		match aim_priority:
			1:
				score = sqrt(d2)
			2:
				score = float(_v(n3.get("health"), 999.0))
			_:
				score = acos(clampf(dot, -1.0, 1.0))
		if id == _aim_target_id:
			score *= 0.85
		if score >= best_score:
			continue
		if aim_visible and not _has_line_of_sight(cam_pos, point, n3, player):
			continue
		best_score = score
		best = {"id": id, "point": point}
	return best

func _has_line_of_sight(from: Vector3, to: Vector3, target: Node3D, player) -> bool:
	var world: World3D = target.get_world_3d()
	if world == null:
		return true
	var space: PhysicsDirectSpaceState3D = world.direct_space_state
	if space == null:
		return true
	var exclude: Array[RID] = []
	if player is CollisionObject3D:
		exclude.append((player as CollisionObject3D).get_rid())
	var query := PhysicsRayQueryParameters3D.create(from, to, 0xFFFFFFFF, exclude)
	query.collide_with_areas = false
	query.hit_from_inside = false
	var hit: Dictionary = space.intersect_ray(query)
	if hit.is_empty():
		return true
	var collider = hit.get("collider")
	if collider == null or collider == target:
		return true
	return collider is Node and target.is_ancestor_of(collider as Node)
