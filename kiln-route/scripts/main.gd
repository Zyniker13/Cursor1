extends Node2D

const Rules = preload("res://scripts/foundry.gd")
const World = preload("res://scripts/world.gd")
const Rooms = preload("res://scripts/rooms.gd")
const Planner = preload("res://scripts/planner.gd")
const KEY_F36 := 4194367
const KEY_F37 := 4194368
const KEY_F38 := 4194369
const KEY_F39 := 4194370
const KEY_F40 := 4194371
const KEY_F41 := 4194372
const KEY_F42 := 4194373
const KEY_F43 := 4194374
const KEY_F44 := 4194375
const KEY_F45 := 4194376
const KEY_F46 := 4194377
const KEY_F47 := 4194378
const KEY_F48 := 4194379
const KEY_F49 := 4194380
const KEY_F50 := 4194381
const KEY_F51 := 4194382
const KEY_F52 := 4194383
const KEY_F53 := 4194384
const KEY_F54 := 4194385
const KEY_F55 := 4194386
const KEY_F56 := 4194387
const KEY_F57 := 4194388
const KEY_F58 := 4194389
const KEY_F59 := 4194390
const KEY_F60 := 4194391
const KEY_F61 := 4194392
const KEY_F62 := 4194393
const KEY_F63 := 4194394
const KEY_F64 := 4194395
const KEY_F65 := 4194396
const KEY_F66 := 4194397
const KEY_F67 := 4194398
const KEY_F68 := 4194399
const KEY_F69 := 4194400
const KEY_F70 := 4194401
const KEY_F71 := 4194402
const KEY_F72 := 4194403
const KEY_F73 := 4194404
const KEY_F74 := 4194405
const KEY_F75 := 4194406
const KEY_F76 := 4194407
const KEY_F77 := 4194408
const KEY_F78 := 4194409
const KEY_F79 := 4194410
const KEY_F80 := 4194411
const KEY_F81 := 4194412
const KEY_F82 := 4194413
const KEY_F83 := 4194414
const KEY_F84 := 4194415
const KEY_F85 := 4194416
const KEY_F86 := 4194417
const KEY_F87 := 4194418
const KEY_F88 := 4194419
const KEY_F89 := 4194420
const KEY_F90 := 4194421
const KEY_F91 := 4194422
const KEY_F92 := 4194423
const KEY_F93 := 4194424
const KEY_F94 := 4194425
const KEY_F95 := 4194426
const KEY_F96 := 4194427
const KEY_F97 := 4194428
const KEY_F98 := 4194429
const KEY_F99 := 4194430
const KEY_F100 := 4194431
const KEY_F101 := 4194432
# 4194433 through 4194447 are the keypad multiply, divide, subtract, period, add, and digit keys.
const KEY_F102 := 4194448
const KEY_F103 := 4194449
const KEY_F104 := 4194450
const KEY_F105 := 4194451
const KEY_F106 := 4194452
const KEY_F107 := 4194453
const KEY_F108 := 4194454
const KEY_F109 := 4194455
const KEY_F110 := 4194456
const KEY_F111 := 4194457
const KEY_F112 := 4194458
const KEY_F113 := 4194459
const KEY_F114 := 4194460
const KEY_F115 := 4194461
const KEY_F116 := 4194462
const KEY_F117 := 4194463

const SAVE_PATH := "user://kiln_route.cfg"
const TICK_SEC := 0.05

const COL_BG := Color("12100e")
const COL_PANEL := Color("1e1914")
const COL_EDGE := Color("3c332b")
const COL_TILE := Color("3a322a")
const COL_TEXT := Color("f6f0e6")
const COL_DIM := Color("b5a89a")
const COL_ACCENT := Color("e8883a")
const COL_OK := Color("9cbe78")
const COL_BAD := Color("d35b45")
const COL_LOCK := Color("6d6258")
const COL_SOURCE := Color("a85a32")
const COL_SINK := Color("3e7d68")
const COL_CHUTE := Color("1a1418")
const COL_WALL := Color("14110f")

enum Mode { EDIT, RUN, DONE }

var rooms: Array = []
var planners: Array = []
var room_index := 0
var cleared := {}
var save_enabled := true
var selected_kind := 0
var selected_dir := 0
var hover := Vector2i(-1, -1)
var mode := Mode.EDIT
var world = null
var acc := 0.0
var last_result := {}
var font: Font


func _ready() -> void:
	boot()


func boot() -> void:
	if not rooms.is_empty():
		return
	font = ThemeDB.fallback_font
	if font == null:
		font = SystemFont.new()
	rooms = Rooms.all()
	save_enabled = not _launched_by_tests()
	if save_enabled:
		_load_progress()
	for room in rooms:
		planners.append(Planner.new(room))
	selected_dir = Rules.Dir.EAST
	selected_kind = _default_kind()
	queue_redraw()


func _process(delta: float) -> void:
	if rooms.is_empty():
		return
	var cell := _cell_at(get_local_mouse_position())
	if cell != hover:
		hover = cell
		queue_redraw()
	if mode != Mode.RUN or world == null:
		return
	acc += delta
	var steps := 0
	while acc >= TICK_SEC and mode == Mode.RUN and steps < 8:
		acc -= TICK_SEC
		_advance_tick()
		steps += 1
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if rooms.is_empty():
		return
	if event is InputEventMouseMotion:
		var cell := _cell_at(event.position)
		if cell != hover:
			hover = cell
			queue_redraw()
		return
	if event is InputEventMouseButton and event.pressed:
		_on_click(event.button_index, event.position)
		get_viewport().set_input_as_handled()
		return
	if event is InputEventKey and event.pressed:
		if event.echo and event.keycode != KEY_R and event.keycode != KEY_Q and event.keycode != KEY_E:
			return
		if _on_key(event.keycode):
			get_viewport().set_input_as_handled()


func _on_click(button: int, pos: Vector2) -> void:
	var lay := _layout()
	for index in lay.tabs.size():
		if lay.tabs[index].has_point(pos):
			if is_unlocked(rooms[index].id):
				_select_room(index)
			return
	if lay.run_btn.has_point(pos):
		_on_run_pressed()
		return
	if lay.restart_btn.has_point(pos):
		_restart_room()
		return
	for slot in lay.tray:
		if slot.rect.has_point(pos):
			_select_kind(int(slot.kind))
			return
	var cell := _cell_at(pos)
	if cell.x < 0:
		return
	if button == MOUSE_BUTTON_RIGHT:
		if _planner().at(cell.x, cell.y) != null:
			_try_rotate_at(cell.x, cell.y, true)
		else:
			selected_dir = Rules.right(selected_dir)
			queue_redraw()
		return
	if button != MOUSE_BUTTON_LEFT:
		return
	if _planner().at(cell.x, cell.y) != null:
		_try_pickup(cell.x, cell.y)
		queue_redraw()
		return
	if mode == Mode.RUN:
		return
	_try_place(selected_kind, cell.x, cell.y, selected_dir)
	queue_redraw()


func _on_key(code: int) -> bool:
	var kind := _kind_for_key(code)
	if kind >= 0:
		_select_kind(kind)
		return true
	if code == KEY_R or code == KEY_E:
		_rotate_selection(true)
		return true
	if code == KEY_Q:
		_rotate_selection(false)
		return true
	if code == KEY_SPACE or code == KEY_ENTER or code == KEY_KP_ENTER:
		_on_run_pressed()
		return true
	if code == KEY_F:
		if mode == Mode.RUN:
			_on_run_pressed()
		return true
	if code == KEY_BACKSPACE:
		_restart_room()
		return true
	if code == KEY_BRACKETRIGHT:
		_step_room(1)
		return true
	if code == KEY_BRACKETLEFT:
		_step_room(-1)
		return true
	return false


func _kind_for_key(code: int) -> int:
	var map := {
		KEY_1: Rules.Kind.BELT,
		KEY_KP_1: Rules.Kind.BELT,
		KEY_2: Rules.Kind.KILN,
		KEY_KP_2: Rules.Kind.KILN,
		KEY_3: Rules.Kind.PRESS,
		KEY_KP_3: Rules.Kind.PRESS,
		KEY_4: Rules.Kind.FILTER,
		KEY_KP_4: Rules.Kind.FILTER,
		KEY_5: Rules.Kind.SPLITTER,
		KEY_KP_5: Rules.Kind.SPLITTER,
		KEY_6: Rules.Kind.ROLLER,
		KEY_KP_6: Rules.Kind.ROLLER,
		KEY_7: Rules.Kind.WEIR,
		KEY_KP_7: Rules.Kind.WEIR,
		KEY_8: Rules.Kind.BRIDGE,
		KEY_KP_8: Rules.Kind.BRIDGE,
		KEY_9: Rules.Kind.GRATE,
		KEY_KP_9: Rules.Kind.GRATE,
		KEY_0: Rules.Kind.HOOK,
		KEY_KP_0: Rules.Kind.HOOK,
		KEY_MINUS: Rules.Kind.ARM,
		KEY_KP_SUBTRACT: Rules.Kind.ARM,
		KEY_EQUAL: Rules.Kind.DROP,
		KEY_KP_ADD: Rules.Kind.DROP,
		KEY_BACKSLASH: Rules.Kind.LIFT,
		KEY_KP_MULTIPLY: Rules.Kind.LIFT,
		KEY_SEMICOLON: Rules.Kind.DWELL,
		KEY_KP_PERIOD: Rules.Kind.DWELL,
		KEY_COMMA: Rules.Kind.TWIN,
		KEY_APOSTROPHE: Rules.Kind.PASS,
		KEY_KP_DIVIDE: Rules.Kind.PASS,
		KEY_PERIOD: Rules.Kind.SLIP,
		KEY_SLASH: Rules.Kind.SHED,
		KEY_QUOTELEFT: Rules.Kind.RAKE,
		KEY_Y: Rules.Kind.HOE,
		KEY_U: Rules.Kind.HARROW,
		KEY_I: Rules.Kind.FORK,
		KEY_O: Rules.Kind.PRONG,
		KEY_P: Rules.Kind.SHARE,
		KEY_T: Rules.Kind.COULTER,
		KEY_G: Rules.Kind.MOLDBOARD,
		KEY_H: Rules.Kind.LANDSIDE,
		KEY_J: Rules.Kind.SLADE,
		KEY_K: Rules.Kind.HEEL,
		KEY_L: Rules.Kind.STILT,
		KEY_M: Rules.Kind.CLEVIS,
		KEY_N: Rules.Kind.BEAM,
		KEY_B: Rules.Kind.HAKE,
		KEY_V: Rules.Kind.SOLE,
		KEY_C: Rules.Kind.FROG,
		KEY_X: Rules.Kind.SHIN,
		KEY_Z: Rules.Kind.POINT,
		KEY_D: Rules.Kind.THROAT,
		KEY_A: Rules.Kind.WREST,
		KEY_S: Rules.Kind.JOINTER,
		KEY_W: Rules.Kind.BRIDLE,
		KEY_TAB: Rules.Kind.TRASHBOARD,
		KEY_HOME: Rules.Kind.GAUGE,
		KEY_END: Rules.Kind.BREAST,
		KEY_INSERT: Rules.Kind.HARDIE,
		KEY_DELETE: Rules.Kind.FULLER,
		KEY_PAGEDOWN: Rules.Kind.SWAGE,
		KEY_PAGEUP: Rules.Kind.FLATTER,
		KEY_F1: Rules.Kind.DRIFT,
		KEY_F2: Rules.Kind.PUNCH,
		KEY_F3: Rules.Kind.SETT,
		KEY_F4: Rules.Kind.BOLSTER,
		KEY_F5: Rules.Kind.SNAP,
		KEY_F6: Rules.Kind.ANVIL,
		KEY_F7: Rules.Kind.SLEDGE,
		KEY_F8: Rules.Kind.BICK,
		KEY_F9: Rules.Kind.PRITCHEL,
		KEY_F10: Rules.Kind.MANDREL,
		KEY_F11: Rules.Kind.STAKE,
		KEY_F12: Rules.Kind.CREASER,
		KEY_F13: Rules.Kind.ROUNDER,
		KEY_F14: Rules.Kind.HEADER,
		KEY_F15: Rules.Kind.CROSSPEEN,
		KEY_F16: Rules.Kind.SETHAMMER,
		KEY_F17: Rules.Kind.BALLPEEN,
		KEY_F18: Rules.Kind.STRAIGHTPEEN,
		KEY_F19: Rules.Kind.RAISING,
		KEY_F20: Rules.Kind.PLANISHING,
		KEY_F21: Rules.Kind.EMBOSSING,
		KEY_F22: Rules.Kind.FLUTING,
		KEY_F23: Rules.Kind.CHASING,
		KEY_F24: Rules.Kind.SINKING,
		KEY_F25: Rules.Kind.UPSETTING,
		KEY_F26: Rules.Kind.DRAWING,
		KEY_F27: Rules.Kind.SCARFING,
		KEY_F28: Rules.Kind.SHOULDERING,
		KEY_F29: Rules.Kind.RIVETING,
		KEY_F30: Rules.Kind.WELDING,
		KEY_F31: Rules.Kind.BRAZING,
		KEY_F32: Rules.Kind.SOLDERING,
		KEY_F33: Rules.Kind.TEMPERING,
		KEY_F34: Rules.Kind.ANNEALING,
		KEY_F35: Rules.Kind.NORMALIZING,
		KEY_F36: Rules.Kind.QUENCHING,
		KEY_F37: Rules.Kind.CARBURIZING,
		KEY_F38: Rules.Kind.NITRIDING,
		KEY_F39: Rules.Kind.SPHEROIDIZING,
		KEY_F40: Rules.Kind.AUSTEMPERING,
		KEY_F41: Rules.Kind.MARTEMPERING,
		KEY_F42: Rules.Kind.CYANIDING,
		KEY_F43: Rules.Kind.CARBONITRIDING,
		KEY_F44: Rules.Kind.BORIDING,
		KEY_F45: Rules.Kind.SHERARDIZING,
		KEY_F46: Rules.Kind.CALORIZING,
		KEY_F47: Rules.Kind.CHROMIZING,
		KEY_F48: Rules.Kind.ALUMINIZING,
		KEY_F49: Rules.Kind.SILICONIZING,
		KEY_F50: Rules.Kind.VANADIZING,
		KEY_F51: Rules.Kind.TITANIZING,
		KEY_F52: Rules.Kind.NIOBIZING,
		KEY_F53: Rules.Kind.STANNIZING,
		KEY_F54: Rules.Kind.ZIRCONIZING,
		KEY_F55: Rules.Kind.MANGANIZING,
		KEY_F56: Rules.Kind.MOLYBDENIZING,
		KEY_F57: Rules.Kind.PHOSPHATIZING,
		KEY_F58: Rules.Kind.PLATINIZING,
		KEY_F59: Rules.Kind.PALLADIZING,
		KEY_F60: Rules.Kind.COBALTIZING,
		KEY_F61: Rules.Kind.BORONIZING,
		KEY_F62: Rules.Kind.TANTALIZING,
		KEY_F63: Rules.Kind.BERYLLIZING,
		KEY_F64: Rules.Kind.BERYLIZING,
		KEY_F65: Rules.Kind.IRIDIZING,
		KEY_F66: Rules.Kind.PARKERIZING,
		KEY_F67: Rules.Kind.GALVANIZING,
		KEY_F68: Rules.Kind.SULPHIDIZING,
		KEY_F69: Rules.Kind.RUTHENIZING,
		KEY_F70: Rules.Kind.ANODIZING,
		KEY_F71: Rules.Kind.OXIDIZING,
		KEY_F72: Rules.Kind.GRAPHITIZING,
		KEY_F73: Rules.Kind.AUSTENITIZING,
		KEY_F74: Rules.Kind.HOMOGENIZING,
		KEY_F75: Rules.Kind.CADMIZING,
		KEY_F76: Rules.Kind.SELENIZING,
		KEY_F77: Rules.Kind.TELLURIZING,
		KEY_F78: Rules.Kind.ARGENTIZING,
		KEY_F79: Rules.Kind.AURIZING,
		KEY_F80: Rules.Kind.NICKELIZING,
	KEY_F81: Rules.Kind.COLUMBIZING,
	KEY_F82: Rules.Kind.HAFNIZING,
	KEY_F83: Rules.Kind.RHENIZING,
	KEY_F84: Rules.Kind.INDIUMIZING,
	KEY_F85: Rules.Kind.ANTIMONIZING,
	KEY_F86: Rules.Kind.BISMUTHIZING,
	KEY_F87: Rules.Kind.WOLFRAMIZING,
	KEY_F88: Rules.Kind.TUNGSTENIZING,
	KEY_F89: Rules.Kind.GERMANIZING,
	KEY_F90: Rules.Kind.RHODIZING,
	KEY_F91: Rules.Kind.OSMIZING,
	KEY_F92: Rules.Kind.THALLIZING,
	KEY_F93: Rules.Kind.YTTRIZING,
	KEY_F94: Rules.Kind.SCANDIZING,
	KEY_F95: Rules.Kind.TECHNETIZING,
	KEY_F96: Rules.Kind.PROMETHIZING,
	KEY_F97: Rules.Kind.LANTHANIZING,
	KEY_F98: Rules.Kind.CERIZING,
	KEY_F99: Rules.Kind.PRASEODYMIZING,
	KEY_F100: Rules.Kind.NEODYMIZING,
	KEY_F101: Rules.Kind.SAMARIZING,
	KEY_F102: Rules.Kind.EUROPIZING,
	KEY_F103: Rules.Kind.GADOLINIZING,
	KEY_F104: Rules.Kind.TERBIZING,
	KEY_F105: Rules.Kind.DYSPROSIZING,
	KEY_F106: Rules.Kind.HOLMIZING,
	KEY_F107: Rules.Kind.ERBIZING,
	KEY_F108: Rules.Kind.THULIZING,
	KEY_F109: Rules.Kind.YTTERBIZING,
	KEY_F110: Rules.Kind.LUTETIZING,
	KEY_F111: Rules.Kind.MERCURIZING,
	KEY_F112: Rules.Kind.LEADIZING,
	KEY_F113: Rules.Kind.POLONIZING,
	KEY_F114: Rules.Kind.ASTATINIZING,
	KEY_F115: Rules.Kind.RADONIZING,
	KEY_F116: Rules.Kind.FRANCIZING,
	KEY_F117: Rules.Kind.RADIZING,
	}
	if not map.has(code):
		return -1
	return int(map[code])


func _rotate_selection(clockwise: bool) -> void:
	if hover.x >= 0 and _planner().at(hover.x, hover.y) != null:
		_try_rotate_at(hover.x, hover.y, clockwise)
		return
	selected_dir = Rules.right(selected_dir) if clockwise else Rules.left(selected_dir)
	queue_redraw()


func _select_kind(kind: int) -> void:
	if int(_room().budget.get(kind, 0)) <= 0:
		return
	selected_kind = kind
	queue_redraw()


func _select_room(index: int) -> void:
	if index < 0 or index >= rooms.size():
		return
	if not is_unlocked(rooms[index].id):
		return
	_back_to_edit()
	room_index = index
	selected_kind = _default_kind()
	queue_redraw()


func _step_room(delta: int) -> void:
	if rooms.is_empty():
		return
	var index := room_index
	for _hop in rooms.size():
		index = posmod(index + delta, rooms.size())
		if is_unlocked(rooms[index].id):
			_select_room(index)
			return


func _on_run_pressed() -> void:
	if mode == Mode.RUN:
		var guard := Rules.SIM_TICKS + 5
		while mode == Mode.RUN and guard > 0:
			_advance_tick()
			guard -= 1
		queue_redraw()
		return
	_start_run()


func _restart_room() -> void:
	_back_to_edit()
	_planner().reset()
	selected_kind = _default_kind()
	queue_redraw()


func _start_run() -> void:
	var built = World.new()
	built.setup(_room(), _planner().placements)
	world = built
	mode = Mode.RUN
	acc = 0.0
	last_result = {}
	if built.error != "":
		_finish_run()
	queue_redraw()


func _advance_tick() -> void:
	if mode != Mode.RUN or world == null:
		return
	if world.error != "" or world.tick >= Rules.SIM_TICKS:
		_finish_run()
		return
	world.step()
	if world.tick >= Rules.SIM_TICKS or world.error != "":
		_finish_run()


func _finish_run() -> void:
	last_result = world.summarize(_planner().placements) if world != null else {}
	mode = Mode.DONE
	if not last_result.is_empty() and last_result.success:
		cleared[int(_room().id)] = true
		_save_progress()
	queue_redraw()


func _back_to_edit() -> void:
	mode = Mode.EDIT
	world = null
	acc = 0.0
	last_result = {}


func _try_place(kind: int, x: int, y: int, dir: int) -> bool:
	if mode == Mode.RUN:
		return false
	if mode == Mode.DONE:
		_back_to_edit()
	return _planner().place(kind, x, y, dir)


func _try_pickup(x: int, y: int) -> bool:
	if _planner().at(x, y) == null:
		return false
	if mode != Mode.EDIT:
		_back_to_edit()
	return _planner().pickup(x, y)


func _try_rotate_at(x: int, y: int, clockwise: bool) -> bool:
	if _planner().at(x, y) == null:
		return false
	if mode != Mode.EDIT:
		_back_to_edit()
	var ok: bool = _planner().rotate_at(x, y, clockwise)
	queue_redraw()
	return ok


func is_unlocked(room_id: int) -> bool:
	if room_id <= 1:
		return true
	if rooms.is_empty() or room_id > rooms.size():
		return false
	return cleared.has(room_id - 1) or cleared.has(room_id)


func _room() -> Dictionary:
	return rooms[room_index]


func _planner():
	return planners[room_index]


func _kind_order() -> Array:
	return [
		Rules.Kind.BELT,
		Rules.Kind.KILN,
		Rules.Kind.PRESS,
		Rules.Kind.FILTER,
		Rules.Kind.SPLITTER,
		Rules.Kind.ROLLER,
		Rules.Kind.WEIR,
		Rules.Kind.BRIDGE,
		Rules.Kind.GRATE,
		Rules.Kind.HOOK,
		Rules.Kind.ARM,
		Rules.Kind.DROP,
		Rules.Kind.LIFT,
		Rules.Kind.DWELL,
		Rules.Kind.TWIN,
		Rules.Kind.PASS,
		Rules.Kind.SLIP,
		Rules.Kind.SHED,
		Rules.Kind.RAKE,
		Rules.Kind.HOE,
		Rules.Kind.HARROW,
		Rules.Kind.FORK,
		Rules.Kind.PRONG,
		Rules.Kind.SHARE,
		Rules.Kind.COULTER,
		Rules.Kind.MOLDBOARD,
		Rules.Kind.LANDSIDE,
		Rules.Kind.SLADE,
		Rules.Kind.HEEL,
		Rules.Kind.STILT,
		Rules.Kind.CLEVIS,
		Rules.Kind.BEAM,
		Rules.Kind.HAKE,
		Rules.Kind.SOLE,
		Rules.Kind.FROG,
		Rules.Kind.SHIN,
		Rules.Kind.POINT,
		Rules.Kind.THROAT,
		Rules.Kind.WREST,
		Rules.Kind.JOINTER,
		Rules.Kind.BRIDLE,
		Rules.Kind.TRASHBOARD,
		Rules.Kind.GAUGE,
		Rules.Kind.BREAST,
		Rules.Kind.HARDIE,
		Rules.Kind.FULLER,
		Rules.Kind.SWAGE,
		Rules.Kind.FLATTER,
		Rules.Kind.DRIFT,
		Rules.Kind.PUNCH,
		Rules.Kind.SETT,
		Rules.Kind.BOLSTER,
		Rules.Kind.SNAP,
		Rules.Kind.ANVIL,
		Rules.Kind.SLEDGE,
		Rules.Kind.BICK,
		Rules.Kind.PRITCHEL,
		Rules.Kind.MANDREL,
		Rules.Kind.STAKE,
		Rules.Kind.CREASER,
		Rules.Kind.ROUNDER,
		Rules.Kind.HEADER,
		Rules.Kind.CROSSPEEN,
		Rules.Kind.SETHAMMER,
		Rules.Kind.BALLPEEN,
		Rules.Kind.STRAIGHTPEEN,
		Rules.Kind.RAISING,
		Rules.Kind.PLANISHING,
		Rules.Kind.EMBOSSING,
		Rules.Kind.FLUTING,
		Rules.Kind.CHASING,
		Rules.Kind.SINKING,
		Rules.Kind.UPSETTING,
		Rules.Kind.DRAWING,
		Rules.Kind.SCARFING,
		Rules.Kind.SHOULDERING,
		Rules.Kind.RIVETING,
		Rules.Kind.WELDING,
		Rules.Kind.BRAZING,
		Rules.Kind.SOLDERING,
		Rules.Kind.TEMPERING,
		Rules.Kind.ANNEALING,
		Rules.Kind.NORMALIZING,
		Rules.Kind.QUENCHING,
		Rules.Kind.CARBURIZING,
		Rules.Kind.NITRIDING,
		Rules.Kind.SPHEROIDIZING,
		Rules.Kind.AUSTEMPERING,
		Rules.Kind.MARTEMPERING,
		Rules.Kind.CYANIDING,
		Rules.Kind.CARBONITRIDING,
		Rules.Kind.BORIDING,
		Rules.Kind.SHERARDIZING,
		Rules.Kind.CALORIZING,
		Rules.Kind.CHROMIZING,
		Rules.Kind.ALUMINIZING,
		Rules.Kind.SILICONIZING,
		Rules.Kind.VANADIZING,
		Rules.Kind.TITANIZING,
		Rules.Kind.NIOBIZING,
		Rules.Kind.STANNIZING,
		Rules.Kind.ZIRCONIZING,
		Rules.Kind.MANGANIZING,
		Rules.Kind.MOLYBDENIZING,
		Rules.Kind.PHOSPHATIZING,
		Rules.Kind.PLATINIZING,
		Rules.Kind.PALLADIZING,
		Rules.Kind.COBALTIZING,
		Rules.Kind.BORONIZING,
		Rules.Kind.TANTALIZING,
		Rules.Kind.BERYLLIZING,
		Rules.Kind.BERYLIZING,
		Rules.Kind.IRIDIZING,
		Rules.Kind.PARKERIZING,
		Rules.Kind.GALVANIZING,
		Rules.Kind.SULPHIDIZING,
		Rules.Kind.RUTHENIZING,
		Rules.Kind.ANODIZING,
		Rules.Kind.OXIDIZING,
		Rules.Kind.GRAPHITIZING,
		Rules.Kind.AUSTENITIZING,
		Rules.Kind.HOMOGENIZING,
		Rules.Kind.CADMIZING,
		Rules.Kind.SELENIZING,
		Rules.Kind.TELLURIZING,
		Rules.Kind.ARGENTIZING,
		Rules.Kind.AURIZING,
		Rules.Kind.NICKELIZING,
		Rules.Kind.COLUMBIZING,
		Rules.Kind.HAFNIZING,
		Rules.Kind.RHENIZING,
		Rules.Kind.INDIUMIZING,
		Rules.Kind.ANTIMONIZING,
		Rules.Kind.BISMUTHIZING,
		Rules.Kind.WOLFRAMIZING,
		Rules.Kind.TUNGSTENIZING,
		Rules.Kind.GERMANIZING,
		Rules.Kind.RHODIZING,
		Rules.Kind.OSMIZING,
		Rules.Kind.THALLIZING,
		Rules.Kind.YTTRIZING,
		Rules.Kind.SCANDIZING,
		Rules.Kind.TECHNETIZING,
		Rules.Kind.PROMETHIZING,
		Rules.Kind.LANTHANIZING,
		Rules.Kind.CERIZING,
		Rules.Kind.PRASEODYMIZING,
		Rules.Kind.NEODYMIZING,
		Rules.Kind.SAMARIZING,
		Rules.Kind.EUROPIZING,
		Rules.Kind.GADOLINIZING,
		Rules.Kind.TERBIZING,
		Rules.Kind.DYSPROSIZING,
		Rules.Kind.HOLMIZING,
		Rules.Kind.ERBIZING,
		Rules.Kind.THULIZING,
		Rules.Kind.YTTERBIZING,
		Rules.Kind.LUTETIZING,
		Rules.Kind.MERCURIZING,
		Rules.Kind.LEADIZING,
		Rules.Kind.POLONIZING,
		Rules.Kind.ASTATINIZING,
		Rules.Kind.RADONIZING,
		Rules.Kind.FRANCIZING,
		Rules.Kind.RADIZING,
	]


func _default_kind() -> int:
	var budget: Dictionary = _room().budget
	for kind in _kind_order():
		if int(budget.get(kind, 0)) > 0:
			return kind
	return Rules.Kind.BELT


func _tray_kinds() -> Array:
	var kinds: Array = []
	var budget: Dictionary = _room().budget
	for kind in _kind_order():
		if int(budget.get(kind, 0)) > 0:
			kinds.append(kind)
	return kinds


func _counts_now() -> Dictionary:
	if world != null:
		return world.counts
	return {Rules.Mat.ORE: 0, Rules.Mat.INGOT: 0, Rules.Mat.PLATE: 0}


func _layout() -> Dictionary:
	var size := Vector2(4142, 720)
	if is_inside_tree():
		var view := get_viewport_rect().size
		if view.x >= 100.0 and view.y >= 100.0:
			size = view
	# Past 32 rooms, rows of ten keep each name readable.
	# The sixth wing adds a fifth row. The seventh adds a sixth.
	# The eighth adds a seventh. The ninth adds an eighth. The tenth fills that row.
	# The twenty-fourth wing adds a twentieth row. One pixel shorter keeps a six-row board drawable.
	# The twenty-fifth wing fills that row. Tab width stays 116 unless a label is wider.
	# The twenty-sixth wing adds a twenty-first row. One pixel shorter keeps a six-row board drawable.
	# The twenty-seventh wing adds a twenty-second row. Fourteen pixels still leaves a six-row board drawable.
	# The twenty-eighth wing adds a twenty-third row. One pixel shorter keeps a six-row board drawable.
	# The twenty-ninth wing adds a twenty-fourth row. One pixel shorter keeps a six-row board drawable.
	# The thirtieth wing fills that row. Twelve pixels still leaves a six-row board drawable.
	# The thirty-first wing adds a twenty-fifth row. Twelve pixels still leaves a six-row board drawable.
	# The thirty-second wing adds a twenty-sixth row. Eleven pixels still leaves a six-row board drawable.
	# The thirty-third wing adds a twenty-seventh row. Eleven pixels still leaves a six-row board drawable.
	# The thirty-fourth wing adds a twenty-eighth row. Ten pixels still leaves a six-row board drawable.
	# The thirty-fifth wing fills that row. Ten pixels still leaves a six-row board drawable.
	# The thirty-sixth wing adds a twenty-ninth row. Ten pixels still leaves a six-row board drawable.
	# The thirty-seventh wing adds a thirtieth row. Ten pixels still leaves a six-row board drawable.
	# The thirty-eighth wing adds a thirty-first row. Nine pixels still leaves a six-row board drawable.
	# The thirty-ninth wing adds a thirty-second row. Nine pixels still leaves a six-row board drawable.
	# The fortieth wing fills that row. Nine pixels still leaves a six-row board drawable.
	# The forty-first wing adds a thirty-third row. Nine pixels still leaves a six-row board drawable.
	# The forty-second wing adds a thirty-fourth row. Eight pixels still leaves a six-row board drawable.
	# The forty-third wing adds a thirty-fifth row. Eight pixels still leaves a six-row board drawable.
	# The forty-fourth wing adds a thirty-sixth row. Eight pixels still leaves a six-row board drawable.
	# The forty-fifth wing fills that row. Eight pixels still leaves a six-row board drawable.
	# The forty-sixth wing adds a thirty-seventh row. Eight pixels would leave a six-row board under 24 px, so the tabs drop to seven.
	# The forty-seventh wing adds a thirty-eighth row. Seven pixels still leaves a six-row board at 28.5 px.
	# The forty-eighth wing adds a thirty-ninth row. Seven pixels still leaves a six-row board at 27.17 px.
	# The forty-ninth wing adds a fortieth row. Seven pixels still leaves a six-row board at 25.83 px.
	# The fiftieth wing fills that row. Seven pixels still leaves a six-row board at 25.83 px.
	# The fifty-first wing adds a forty-first row. Seven pixels still leaves a six-row board at 24.5 px.
	# F8 makes the footer 1249 px, so the window is 1297 wide and each tab is 117.7 px.
	# The fifty-second wing adds a forty-second row. Seven pixels leaves a six-row board at 23.17 px.
	# F9 makes the footer 1267 px, so the window is 1315 wide and each tab is 119.5 px.
	# The fifty-third wing adds a forty-third row. Seven pixels leaves a six-row board at 21.83 px.
	# F10 makes the footer 1292 px, so the window is 1340 wide and each tab is 122 px.
	# The fifty-fourth wing adds a forty-fourth row. Seven pixels leaves a six-row board at 20.5 px.
	# F11 makes the footer 1317 px, so the window is 1365 wide and each tab is 124.5 px.
	# The fifty-fifth wing fills the forty-fourth row. Seven pixels still leaves a six-row board at 20.5 px.
	# F12 makes the footer 1342 px, so the window is 1390 wide and each tab is 127 px.
	# The fifty-sixth wing adds a forty-fifth row. Seven pixels leaves a six-row board at 19.17 px.
	# F13 makes the footer 1368 px, so the window is 1416 wide and each tab is 129.6 px.
	# The fifty-seventh wing adds a forty-sixth row. Seven pixels leaves a six-row board at 17.83 px.
	# F14 makes the footer 1393 px, so the window is 1441 wide and each tab is 132.1 px.
	# The fifty-eighth wing adds a forty-seventh row. Seven pixels leaves a six-row board at 16.5 px.
	# F15 makes the footer 1418 px, so the window is 1466 wide and each tab is 134.6 px.
	# The fifty-ninth wing adds a forty-eighth row. Seven pixels leaves a six-row board at 15.17 px.
	# F16 makes the footer 1443 px, so the window is 1491 wide and each tab is 137.1 px.
	# The sixtieth wing fills the forty-eighth row, so the strip stays 48 rows.
	# F17 makes the footer 1468 px, so the window is 1516 wide and each tab is 139.6 px.
	# The sixty-first wing adds a forty-ninth row. The layout reserve drops to 149 so a six-row board stays at 15 px.
	# F18 makes the footer 1494 px, so the window is 1542 wide and each tab is 142.2 px.
	# The sixty-second wing adds a fiftieth row. The layout reserve drops to 141 so a six-row board stays at 15 px.
	# F19 makes the footer 1519 px, so the window is 1567 wide and each tab is 144.7 px.
	# The sixty-third wing adds a fifty-first row. The layout reserve drops to 133 so a six-row board stays at 15 px.
	# F20 makes the footer 1544 px, so the window is 1592 wide and each tab is 147.2 px.
	# The sixty-fourth wing adds a fifty-second row. The layout reserve drops to 125 so a six-row board stays at 15 px.
	# F21 makes the footer 1569 px, so the window is 1617 wide and each tab is 149.7 px.
	# The sixty-fifth wing fills the fifty-second row. 520 rooms pack into 52 rows of ten.
	# F22 makes the footer 1594 px, so the window is 1642 wide and each tab is 152.2 px.
	# The sixty-sixth wing adds a fifty-third row. The gap under the strip drops to 37
	# and the layout reserve drops to 122 so a six-row board stays at 15 px and the tray
	# still meets the board. F23 makes the footer 1619 px, so the window is 1667 wide
	# and each tab is 154.7 px.
	# The sixty-seventh wing fills the two open seats on row 53 and adds a fifty-fourth row.
	# The gap under the strip drops to 29 and the instruction line is 24 px tall, so a
	# six-row board stays at 15 px and the tray still meets the board. F24 makes the footer
	# 1645 px, so the window is 1693 wide and each tab is 157.3 px.
	# The sixty-eighth wing fills the four open seats on row 54 and adds a fifty-fifth row.
	# The gap under the strip drops to 21. The instruction line is drawn over the panel
	# margin so a six-row board stays at 15 px and the tray still meets the board.
	# F25 makes the footer 1670 px, so the window is 1718 wide and each tab is 159.8 px.
	# The sixty-ninth wing fills the six open seats on row 55 and adds a fifty-sixth row.
	# The gap under the strip drops to 13. The instruction line is 12 px tall over the panel
	# margin so a six-row board stays at 15 px and the tray still meets the board.
	# F26 makes the footer 1695 px, so the window is 1743 wide and each tab is 162.3 px.
	# The seventieth wing fills the eight open seats on row 56, so the strip stays 56 rows.
	# F27 makes the footer 1720 px, so the window is 1768 wide and each tab is 164.8 px.
	# The seventy-first wing opens a fifty-seventh row. The strip starts at 45 and the gap under it
	# drops to 8. The instruction line is 8 px in size 6 over the panel margin so a six-row board
	# stays at 15 px and the tray still meets the board. F28 makes the footer 1745 px, so the window
	# is 1793 wide and each tab is 167.3 px.
	# The seventy-second wing fills the two open seats on row 57 and adds a fifty-eighth row.
	# The strip starts at 37, one pixel under the title baseline, and the gap under the strip
	# stays 8. The instruction line stays 8 px in size 6 over the panel margin so a six-row
	# board stays at 15 px and the tray still meets the board. F29 makes the footer 1770 px,
	# so the window is 1818 wide and each tab is 169.8 px.
	# The seventy-third wing fills the four open seats on row 58 and adds a fifty-ninth row.
	# The strip starts at 29, one pixel under the title baseline, and the gap under the strip
	# stays 8. The title is 26 px so its body stays above the strip. The instruction line stays
	# 8 px in size 6 over the panel margin so a six-row board stays at 15 px and the tray still
	# meets the board. F30 makes the footer 1796 px, so the window is 1844 wide and each tab
	# is 172.4 px.
	# The seventy-fourth wing fills the six open seats on row 59 and adds a sixtieth row.
	# The strip starts at 21, one pixel under the title baseline, and the gap under the strip
	# stays 8. The title is 18 px so its body stays above the strip. The instruction line stays
	# 8 px in size 6 over the panel margin so a six-row board stays at 15 px and the tray still
	# meets the board. F31 makes the footer 1821 px, so the window is 1869 wide and each tab
	# is 174.9 px.
	# The seventy-fifth wing fills the eight open seats on row 60 and does not add a row.
	# The strip stays at 21, the title stays 18 px, and the instruction line stays 8 px
	# in size 6, so a six-row board stays at 15 px and the tray still meets the board.
	# F32 is the soldering key. The footer stays the F31 line at 1821 px, so the window
	# stays 1869 wide and each tab stays 174.9 px.
	# The seventy-sixth wing opens row 61. The strip starts at 13, two pixels under the
	# 10 px title baseline, and the gap under the strip stays 8. The instruction line stays
	# 8 px in size 6 over the panel margin so a six-row board stays at 15 px and the tray
	# still meets the board. F33 makes the footer 1846 px, so the window is 1894 wide and
	# each tab is 177.4 px.
	# The seventy-seventh wing fills the two open seats on row 61 and adds a sixty-second row.
	# The strip starts at 5, two pixels under the 2 px title baseline, and the gap under the strip
	# stays 8. The title is 2 px so its body stays above the strip. The instruction line stays
	# 8 px in size 6 over the panel margin so a six-row board stays at 15 px and the tray still
	# meets the board. F34 makes the footer 1871 px, so the window is 1919 wide and each tab
	# is 179.9 px.
	# The seventy-eighth wing fills the four open seats on row 62 and adds a sixty-third row.
	# The strip stays at 5, two pixels under the 2 px title baseline. The row gap tightens from
	# 1 px to 54/62 px so the added row does not move the board. The gap under the strip stays 8.
	# The instruction line stays 8 px in size 6 over the panel margin so a six-row board stays at
	# 15 px and the tray still meets the board. F35 makes the footer 1896 px, so the window is
	# 1944 wide and each tab is 182.4 px.
	# The seventy-ninth wing fills the six open seats on row 63 and adds a sixty-fourth row.
	# The strip stays at 5, two pixels under the 2 px title baseline. The row gap tightens from
	# 54/62 px to 47/63 px so the added row does not move the board. The gap under the strip stays 8.
	# The instruction line stays 8 px in size 6 over the panel margin so a six-row board stays at
	# 15 px and the tray still meets the board. F36 makes the footer 1921 px, so the window is
	# 1969 wide and each tab is 184.9 px.
	# The eightieth wing fills the eight open seats on row 64. The strip stays 64 rows.
	# The row gap stays 47/63 px, so the full row does not move the board. The gap under the strip stays 8.
	# The instruction line stays 8 px in size 6 over the panel margin so a six-row board stays at
	# 15 px and the tray still meets the board. F37 makes the footer 1947 px, so the window is
	# 1995 wide and each tab is 187.5 px. Digit 7 is one pixel wider than digit 6.
	# The eighty-first wing opens row 65 and leaves two seats. The row gap tightens from
	# 47/63 px to 40/64 px so the added row does not move the board. The gap under the strip stays 8.
	# The instruction line stays 8 px in size 6 over the panel margin so a six-row board stays at
	# 15 px and the tray still meets the board. F38 makes the footer 1972 px, so the window is
	# 2020 wide and each tab is 190 px. Digit 8 is the same width as digit 7.
	# The eighty-second wing opens row 66 and leaves four seats. Rooms 649 and 650 fill the two
	# seats left on row 65. The row gap tightens from 40/64 px to 33/65 px so the added row does
	# not move the board. The gap under the strip stays 8. The instruction line stays 8 px in size
	# 6 over the panel margin so a six-row board stays at 15 px and the tray still meets the board.
	# F39 makes the footer 1997 px, so the window is 2045 wide and each tab is 192.5 px. Digit 9 is
	# the same width as digit 8. The new row does not change the tab width; the wider window does.
	# The eighty-third wing opens row 67 and leaves six seats. Rooms 657-660 fill the four seats
	# left on row 66. The row gap tightens from 33/65 px to 26/66 px so the added row does not
	# move the board. The gap under the strip stays 8. The instruction line stays 8 px in size 6
	# over the panel margin so a six-row board stays at 15 px and the tray still meets the board.
	# F40 makes the footer 2022 px, so the window is 2070 wide and each tab is 195 px. Digit 4 and
	# digit 0 are the same width as digit 9. The new row does not change the tab width; the wider
	# window does.
	# The eighty-fourth wing opens row 68 and leaves eight seats. Rooms 665-670 fill the six seats
	# left on row 67. The row gap tightens from 26/66 px to 19/67 px so the added row does not
	# move the board. The gap under the strip stays 8. The instruction line stays 8 px in size 6
	# over the panel margin so a six-row board stays at 15 px and the tray still meets the board.
	# F41 makes the footer 2047 px, so the window is 2095 wide and each tab is 197.5 px. Every
	# digit in 665-672 is the same width as digit 9. The new row does not change the tab width;
	# the wider window does. The widest label is 670 Martempering Scrap at 122 px.
	# The eighty-fifth wing fills the eight seats left on row 68 and leaves zero seats.
	# No row is added, so the row gap stays 19/67 px and a six-row board stays at 15 px.
	# F42 makes the footer 2072 px, so the window is 2120 wide and each tab is 200 px. Every
	# digit in 673-680 is the same width as digit 9.
	# The eighty-sixth wing opens row 69 and leaves two seats. Rooms 681-688 fill eight seats on that row.
	# The row gap tightens from 19/67 px to 12/68 px so the added row does not move the board.
	# The gap under the strip stays 8. A six-row board stays at 15 px.
	# F43 makes the footer 2098 px, so the window is 2146 wide and each tab is 202.6 px. Every
	# digit in 681-688 is the same width as digit 9. 686 Carbonitriding Scrap is 122 px, tied with
	# 670 Martempering Scrap, which stays the first label at that width.
	# The eighty-seventh wing fills the two seats left on row 69 and opens row 70 with six seats
	# taken and four left. The row gap tightens from 12/68 px to 5/69 px so the added row does not
	# move the board. A six-row board stays at 15 px.
	# F44 makes the footer 2123 px, so the window is 2171 wide and each tab is 205.1 px. Every
	# digit in 689-696 is the same width as digit 9.
# The eighty-eighth wing fills the four seats left on row 70 and opens row 71 with four seats
# taken and six left. The row gap is 0 and the tab strip starts at y=3. A six-row board stays at 15 px.
# F45 makes the footer 2148 px, so the window is 2196 wide and each tab is 207.6 px.
# The eighty-ninth wing fills the six seats left on row 71 and opens row 72 with two seats
# taken and eight left. The row gap tightens from 0 to -7/71 px so the added row does not move
# the board. The tab strip stays at y=3. A six-row board stays at 15 px.
# F46 makes the footer 2173 px, so the window is 2221 wide and each tab is 210.1 px. Every
# digit in 705-712 is the same width as digit 9.
# The ninetieth wing fills the eight seats left on row 72. Row 72 is full and row 73 stays closed.
# The row gap stays -7/71 and the tab strip stays at y=3. A six-row board stays at 15 px.
# F47 makes the footer 2198 px, so the window is 2246 wide and each tab is 212.6 px. Every
# digit in 713-720 is the same width as digit 9.
# The ninety-first wing opens row 73 and leaves two seats. Row 72 stays full.
# The row gap tightens from -7/71 px to -14/72 px so the added row does not move
# the board. The tab strip stays at y=3. A six-row board stays at 15 px.
# F48 makes the footer 2223 px, so the window is 2271 wide and each tab is 215.1 px.
# The ninety-second wing fills the two seats left on row 73 and opens row 74 with six
# seats taken and four left. Row 73 stays full and row 75 stays closed.
# The row gap tightens from -14/72 px to -21/73 px so the added row does not move
# the board. The tab strip stays at y=3. A six-row board stays at 15 px.
# F49 makes the footer 2249 px, so the window is 2297 wide and each tab is 217.7 px.
# The ninety-third wing fills the four seats left on row 74 and opens row 75 with four
# seats taken and six left. Row 74 stays full and row 76 stays closed.
# The row gap tightens from -21/73 px to -28/74 px so the added row does not move
# the board. The tab strip stays at y=3. A six-row board stays at 15 px.
# F50 makes the footer 2274 px, so the window is 2322 wide and each tab is 220.2 px.
# The ninety-fourth wing fills the six seats left on row 75 and opens row 76 with two
# seats taken and eight left. Row 75 stays full and row 77 stays closed.
# The row gap tightens from -28/74 px to -35/75 px so the added row does not move
# the board. The tab strip stays at y=3. A six-row board stays at 15 px.
# F51 makes the footer 2299 px, so the window is 2347 wide and each tab is 222.7 px.
# The ninety-fifth wing fills the eight seats left on row 76. Row 76 stays full and
# row 77 stays closed, so the strip stays 76 rows and the row gap stays -35/75.
# The tab strip stays at y=3. A six-row board stays at 15 px.
# F52 makes the footer 2324 px, so the window is 2372 wide and each tab is 225.2 px.
# The ninety-sixth wing opens row 77 and takes eight seats. Two seats stay open.
# Row 76 stays full and row 78 stays closed. The previous gap of -35/75 would drop
# a six-row cell under 15 px, so the measured gap tightens to -42/76 and the board
# stays put. The tab strip stays at y=3. A six-row board stays at 15 px.
# F53 makes the footer 2349 px, so the window is 2397 wide and each tab is 227.7 px.
# The ninety-seventh wing fills the two seats left on row 77 and opens row 78 with six
# seats taken and four left. Row 77 stays full and row 79 stays closed. The previous gap
# of -42/76 would drop a six-row cell under 15 px, so the measured gap tightens to -49/77
# and the board stays put. The tab strip stays at y=3. A six-row board stays at 15 px.
# F54 makes the footer 2375 px, so the window is 2423 wide and each tab is 230.3 px.
# The ninety-eighth wing fills the four seats left on row 78 and opens row 79 with four
# seats taken and six left. Row 78 stays full and row 80 stays closed. The previous gap
# of -49/77 would drop a six-row cell under 15 px, so the measured gap tightens to -56/78
# and the board stays put. The tab strip stays at y=3. A six-row board stays at 15 px.
# F55 makes the footer 2400 px, so the window is 2448 wide and each tab is 232.8 px.
# The ninety-ninth wing fills the six seats left on row 79 and opens row 80 with two
# seats taken and eight left. Row 79 stays full and row 81 stays closed. The previous gap
# of -56/78 would drop a six-row cell under 15 px, so the measured gap tightens to -63/79
# and the board stays put. The tab strip stays at y=3. A six-row board stays at 15 px.
# F56 makes the footer 2425 px, so the window is 2473 wide and each tab is 235.3 px.
# The hundredth wing fills the eight seats left on row 80. Row 80 stays full and
# row 81 stays closed, so the strip stays 80 rows and the row gap stays -63/79.
# The tab strip stays at y=3. A six-row board stays at 15 px.
# F57 makes the footer 2450 px, so the window is 2498 wide and each tab is 237.8 px.
# The hundred-and-first wing opens row 81 with eight seats taken and two left.
# Row 80 stays full and row 82 stays closed. The previous gap of -63/79 would
# drop a six-row cell under 15 px, so the measured gap tightens to -70/80
# and the board stays put. The tab strip stays at y=3. A six-row board stays at 15 px.
# F58 makes the footer 2475 px, so the window is 2523 wide and each tab is 240.3 px.
# The hundred-and-second wing fills the two seats left on row 81 and opens row 82
# with six seats taken and four left. Row 81 stays full and row 83 stays closed.
# The previous gap of -70/80 would drop a six-row cell under 15 px, so the measured
# gap tightens to -77/81 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px.
# F59 makes the footer 2500 px, so the window is 2548 wide and each tab is 242.8 px.
# The hundred-and-third wing fills the four seats left on row 82 and opens row 83
# with four seats taken and six left. Row 82 stays full and row 84 stays closed.
# The previous gap of -77/81 would drop a six-row cell under 15 px, so the measured
# gap tightens to -84/82 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px.
# F60 makes the footer 2526 px, so the window is 2574 wide and each tab is 245.4 px.
# The hundred-and-fourth wing fills the six seats left on row 83 and opens row 84
# with two seats taken and eight left. Row 83 stays full and row 85 stays closed.
# The previous gap of -84/82 would drop a six-row cell under 15 px, so the measured
# gap tightens to -91/83 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px.
# F61 makes the footer 2551 px, so the window is 2599 wide and each tab is 247.9 px.
# The hundred-and-fifth wing fills the eight seats left on row 84.
# Row 84 ends full and row 85 stays closed. Rows stay at 84, so the gap
# stays -91/83. A six-row cell stays at 15 px and the last tab stays at 500.
# F62 makes the footer 2576 px, so the window is 2624 wide and each tab is 250.4 px.
# The hundred-and-sixth wing opens row 85.
# Row 85 takes eight seats and leaves two. Row 86 stays closed.
# The previous gap of -91/83 would drop a six-row cell under 15 px, so the measured
# gap tightens to -98/84 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px and the last tab stays at 500.
# F63 makes the footer 2601 px, so the window is 2649 wide and each tab is 252.9 px.
# The hundred-and-seventh wing fills the two seats left on row 85 and opens row 86.
# Row 86 takes six seats and leaves four. Row 87 stays closed.
# The previous gap of -98/84 would drop a six-row cell under 15 px, so the measured
# gap tightens to -105/85 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px and the last tab stays at 500.
# F64 makes the footer 2626 px, so the window is 2674 wide and each tab is 255.4 px.
# The hundred-and-eighth wing fills the four seats left on row 86 and opens row 87.
# Row 87 takes four seats and leaves six. Row 88 stays closed.
# The previous gap of -105/85 would drop a six-row cell under 15 px, so the measured
# gap tightens to -112/86 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px and the last tab stays at 500.
# F65 makes the footer 2651 px, so the window is 2699 wide and each tab is 257.9 px.
# The hundred-and-ninth wing fills the six seats left on row 87 and opens row 88.
# Row 88 takes two seats and leaves eight. Row 89 stays closed.
# The previous gap of -112/86 would drop a six-row cell under 15 px, so the measured
# gap tightens to -119/87 and the board stays put. The tab strip stays at y=3.
# A six-row board stays at 15 px and the last tab stays at 500.
# F66 makes the footer 2677 px, so the window is 2725 wide and each tab is 260.5 px.
# The hundred-and-tenth wing fills the eight seats left on row 88. Row 88 ends full.
# Row 89 stays closed. The measured gap stays -119/87. A six-row cell stays 15 px and the last tab stays at 500.
# F67 makes the footer 2702 px, so the window is 2750 wide and each tab is 263 px.
# The hundred-and-eleventh wing opens row 89. Row 89 takes eight seats and leaves two.
# Row 90 stays closed. Rows 80 through 88 stay full.
# The previous gap of -119/87 would drop a six-row cell under 15 px (measured 14.061, last tab 505.63),
# so the gap tightens to -126/88. A six-row cell stays 15 px and the last tab stays at 500.
# F68 makes the footer 2727 px, so the window is 2775 wide and each tab is 265.5 px.
# At 90 rows the previous gap of -126/88 puts the last tab at 505.568 and a six-row cell at 14.072 px.
# The gap tightens to -133/89, so the last tab stays at 500 and a six-row cell stays 15 px.
# F69 makes the footer 2752 px, so the window is 2800 wide and each tab is 268 px.
# At 91 rows the previous gap of -133/89 puts the last tab at 505.506 and a six-row cell at 14.082 px.
# The gap tightens to -140/90, so the last tab stays at 500 and a six-row cell stays 15 px.
# F70 makes the footer 2777 px, so the window is 2825 wide and each tab is 270.5 px.
# The hundred-and-fourteenth wing fills row 91 and opens row 92. Row 92 takes two seats and leaves eight.
# Row 93 stays closed. Rows 80 through 90 stay full.
# At 92 rows the previous gap of -140/90 puts the last tab at 505.444 and a six-row cell at 14.093 px.
# The gap tightens to -147/91, so the last tab stays at 500 and a six-row cell stays 15 px.
# F71 makes the footer 2802 px, so the window is 2850 wide and each tab is 273 px.
# The hundred-and-fifteenth wing fills row 92. Row 92 ends full and row 93 stays closed.
# The row gap stays -147/91. A six-row cell stays 15 px and the last tab stays at 500.
# F72 makes the footer 2828 px, so the window is 2876 wide and each tab is 275.6 px.
# The hundred-and-sixteenth wing opens row 93. Row 93 takes eight seats and leaves two. Row 94 stays closed.
# At 93 rows the previous gap of -147/91 would put the last tab at 505.385 and a six-row cell at 14.103 px, so the gap tightens to -154/92.
# A six-row cell stays 15 px and the last tab stays at 500.
# F73 makes the footer 2853 px, so the window is 2901 wide and each tab is 278.1 px.
# The hundred-and-seventeenth wing fills row 93 and opens row 94. Row 94 takes six seats and leaves four. Row 95 stays closed.
# At 94 rows the previous gap of -154/92 would put the last tab at 505.326 and a six-row cell at 14.112 px, so the gap tightens to -161/93.
# A six-row cell stays 15 px and the last tab stays at 500.
# F74 makes the footer 2878 px, so the window is 2926 wide and each tab is 280.6 px.
# The hundred-and-eighteenth wing fills row 94 and opens row 95. Row 95 takes four seats and leaves six. Row 96 stays closed.
# At 95 rows the previous gap of -161/93 would put the last tab at 505.269 and a six-row cell at 14.122 px, so the gap tightens to -168/94.
# A six-row cell stays 15 px and the last tab stays at 500.
# F75 makes the footer 2903 px, so the window is 2951 wide and each tab is 283.1 px.
# The hundred-and-nineteenth wing fills row 95 and opens row 96. Row 96 takes two seats and leaves eight. Row 97 stays closed.
# At 96 rows the previous gap of -168/94 would put the last tab at 505.213 and a six-row cell at 14.131 px, so the gap tightens to -175/95.
# A six-row cell stays 15 px and the last tab stays at 500.
# F76 makes the footer 2928 px, so the window is 2976 wide and each tab is 285.6 px.
# The hundred-and-twentieth wing fills row 96. Row 97 stays closed, so the row count stays 96.
# The gap stays -175/95. A six-row cell stays 15 px and the last tab stays at 500.
# F77 makes the footer 2953 px, so the window is 3001 wide and each tab is 288.1 px.
# The hundred-and-twenty-first wing fills row 96 and opens row 97. Row 97 takes eight seats and leaves two. Row 98 stays closed.
# At 97 rows the previous gap of -175/95 puts the last tab at 505.158 and a six-row cell at 14.140 px, so the gap tightens to -182/96.
# A six-row cell stays 15 px and the last tab stays at 500.
# F78 makes the footer 2979 px, so the window is 3027 wide and each tab is 290.7 px.
# The hundred-and-twenty-second wing fills the two seats left in row 97 and opens row 98. Row 98 takes six seats and leaves four. Row 99 stays closed.
# At 98 rows the previous gap of -182/96 puts the last tab at 505.104 and a six-row cell at 14.149 px, so the gap tightens to -189/97.
# A six-row cell stays 15 px and the last tab stays at 500.
# F79 makes the footer 3004 px, so the window is 3052 wide and each tab is 293.2 px.
# The hundred-and-twenty-third wing fills the four seats left in row 98 and opens row 99. Row 99 takes four seats and leaves six. Row 100 stays closed.
# At 99 rows the previous gap of -189/97 puts the last tab at 505.052 and a six-row cell at 14.158 px, so the gap tightens to -196/98.
# A six-row cell stays 15 px and the last tab stays at 500.
# F80 makes the footer 3029 px, so the window is 3077 wide and each tab is 295.7 px.
# F81 makes the footer 3054 px, so the window is 3102 wide and each tab is 298.2 px.
# The hundred-and-twenty-fourth wing fills the six seats left in row 99 and opens row 100. Row 100 takes two seats and leaves eight. Row 101 stays closed.
# At 100 rows the previous gap of -196/98 puts the last tab at 505 and a six-row cell at 14.167 px, so the gap tightens to -203/99.
# A six-row cell stays 15 px and the last tab stays at 500.
# F82 makes the footer 3079 px, so the window is 3127 wide and each tab is 300.7 px.
# The hundred-and-twenty-fifth wing fills the eight seats left in row 100. Row 100 ends full. Row 101 stays closed.
# At 100 rows the gap of -203/99 keeps the last tab at 500 and a six-row cell at 15 px, so the gap stays -203/99.
# F83 makes the footer 3105 px, so the window is 3153 wide and each tab is 303.3 px.
# The hundred-and-twenty-sixth wing opens row 101. Row 101 takes eight seats and leaves two. Row 102 stays closed.
# At 101 rows the previous gap of -203/99 puts the last tab at 504.949 and a six-row cell at 14.175 px, so the gap tightens to -210/100.
# A six-row cell stays 15 px and the last tab stays at 500.
# F84 makes the footer 3130 px, so the window is 3178 wide and each tab is 305.8 px.
# The hundred-and-twenty-seventh wing fills the two seats left in row 101 and opens row 102. Row 102 takes six seats and leaves four. Row 103 stays closed.
# At 102 rows the previous gap of -210/100 puts the last tab at 504.900 and a six-row cell at 14.183 px, so the gap tightens to -217/101.
# F85 makes the footer 3155 px, so the window is 3203 wide and each tab is 308.3 px.
# The hundred-and-twenty-eighth wing fills the four seats left in row 102 and opens row 103. Row 103 takes four seats and leaves six. Row 104 stays closed.
# At 103 rows the previous gap of -217/101 puts the last tab at 504.851 and a six-row cell at 14.191 px, so the gap tightens to -224/102.
# F86 makes the footer 3180 px, so the window is 3228 wide and each tab is 310.8 px.
# The hundred-and-twenty-ninth wing fills the six seats left in row 103 and opens row 104. Row 104 takes two seats and leaves eight. Row 105 stays closed.
# At 104 rows the previous gap of -224/102 puts the last tab at 504.804 and a six-row cell at 14.199 px, so the gap tightens to -231/103.
# F87 makes the footer 3205 px, so the window is 3253 wide and each tab is 313.3 px.
# The hundred-and-thirtieth wing fills the eight seats left in row 104. Row 104 is full. Row 105 stays closed.
# The row count stays 104, so the gap stays -231/103. The cell stays 15 px and the last tab stays at 500.
# F88 makes the footer 3230 px, so the window is 3278 wide and each tab is 315.8 px.
# The hundred-and-thirty-first wing opens row 105. Row 105 takes eight seats and leaves two. Row 106 stays closed.
# The row count is 105, so the gap moves to -238/104. The cell stays 15 px and the last tab stays at 500.
# F89 makes the footer 3256 px, so the window is 3304 wide and each tab is 318.4 px.
# The hundred-and-thirty-second wing fills row 105 and opens row 106. Row 105 ends full. Row 106 takes six seats and leaves four. Row 107 stays closed.
# The row count is 106, so the gap moves to -245/105. The cell stays 15 px and the last tab stays at 500.
# F90 makes the footer 3281 px, so the window is 3329 wide and each tab is 320.9 px.
# The hundred-and-thirty-third wing fills row 106 and opens row 107. Row 106 ends full. Row 107 takes four seats and leaves six. Row 108 stays closed.
# The row count is 107, so the gap moves to -252/106. The cell stays 15 px and the last tab stays at 500.
# F91 makes the footer 3306 px, so the window is 3354 wide and each tab is 323.4 px.
# The hundred-and-thirty-fourth wing fills row 107 and opens row 108. Row 107 ends full. Row 108 takes two seats and leaves eight. Row 109 stays closed.
# The row count is 108, so the gap moves to -259/107. The cell stays 15 px and the last tab stays at 500.
# F92 makes the footer 3331 px, so the window is 3379 wide and each tab is 325.9 px.
# The hundred-and-thirty-fifth wing fills row 108. Row 108 ends full. Row 109 stays closed.
# The row count stays 108, so the gap stays -259/107. The cell stays 15 px and the last tab stays at 500.
# F93 makes the footer 3356 px, so the window is 3404 wide and each tab is 328.4 px.
# The hundred-and-thirty-sixth wing fills row 108 and opens row 109. Row 108 stays full. Row 109 takes eight seats and leaves two. Row 110 stays closed.
# The row count is 109, so the gap moves to -266/108. The cell stays 15 px and the last tab stays at 500.
# F94 makes the footer 3381 px, so the window is 3429 wide and each tab is 330.9 px.
# The hundred-and-thirty-seventh wing fills row 109 and opens row 110. Row 109 ends full. Row 110 takes six seats and leaves four. Row 111 stays closed.
# The row count is 110, so the gap moves to -273/109. The cell stays 15 px and the last tab stays at 500.
# F95 makes the footer 3407 px, so the window is 3455 wide and each tab is 333.5 px.
# The hundred-and-thirty-eighth wing fills row 110 and opens row 111. Row 110 ends full. Row 111 takes four seats and leaves six. Row 112 stays closed.
# The row count is 111, so the gap moves to -280/110. The cell stays 15 px and the last tab stays at 500.
# F96 makes the footer 3432 px, so the window is 3480 wide and each tab is 336 px.
# The hundred-and-thirty-ninth wing fills row 111 and opens row 112. Row 111 ends full. Row 112 takes two seats and leaves eight. Row 113 stays closed.
# The row count is 112, so the gap moves to -287/111. The cell stays 15 px and the last tab stays at 500.
# F97 makes the footer 3457 px, so the window is 3505 wide and each tab is 338.5 px.
# The hundred-and-fortieth wing fills row 112. Row 112 ends full. Row 113 stays closed.
# The row count stays 112, so the gap stays -287/111. The cell stays 15 px and the last tab stays at 500.
# F98 makes the footer 3482 px, so the window is 3530 wide and each tab is 341 px.
# The hundred-and-forty-first wing opens row 113. Row 112 ends full. Row 113 takes eight seats and leaves two. Row 114 stays closed.
# The row count is 113, so the gap moves to -294/112. The cell stays 15 px and the last tab stays at 500.
# F99 makes the footer 3507 px, so the window is 3555 wide and each tab is 343.5 px.
# The hundred-and-forty-second wing fills row 113 and opens row 114. Row 113 ends full. Row 114 takes six seats and leaves four. Row 115 stays closed.
# The row count is 114, so the gap moves to -301/113. The cell stays 15 px and the last tab stays at 500.
# F100 makes the footer 3540 px, so the window is 3588 wide and each tab is 346.8 px.
# The hundred-and-forty-third wing fills row 114 and opens row 115. Row 114 ends full. Row 115 takes four seats and leaves six. Row 116 stays closed.
# The row count is 115, so the gap moves to -308/114. The cell stays 15 px and the last tab stays at 500.
# F101 makes the footer 3572 px, so the window is 3620 wide and each tab is 350 px.
# The hundred-and-forty-fourth wing fills row 115 and opens row 116. Row 115 ends full. Row 116 takes two seats and leaves eight. Row 117 stays closed.
# The row count is 116, so the gap moves to -315/115. The cell stays 15 px and the last tab stays at 500.
# F102 makes the footer 3605 px, so the window is 3653 wide and each tab is 353.3 px.
# The hundred-and-forty-fifth wing fills row 116. Row 116 ends full. Row 117 stays closed.
# The row count stays 116, so the gap stays -315/115. The cell stays 15 px and the last tab stays at 500.
# F103 makes the footer 3638 px, so the window is 3686 wide and each tab is 356.6 px.
# The hundred-and-forty-sixth wing opens row 117. Row 116 stays full. Row 117 takes eight seats and leaves two. Row 118 stays closed.
# The row count is 117, so the gap moves to -322/116. The cell stays 15 px and the last tab stays at 500.
# F104 makes the footer 3670 px, so the window is 3718 wide and each tab is 359.8 px.
# The hundred-and-forty-seventh wing fills row 117 and opens row 118. Row 117 ends full. Row 118 takes six seats and leaves four. Row 119 stays closed.
# The row count is 118, so the gap moves to -329/117. The cell stays 15 px and the last tab stays at 500.
# F105 makes the footer 3703 px, so the window is 3751 wide and each tab is 363.1 px.
# The hundred-and-forty-eighth wing fills row 118 and opens row 119. Row 118 ends full. Row 119 takes four seats and leaves six. Row 120 stays closed.
# The row count is 119, so the gap moves to -336/118. The cell stays 15 px and the last tab stays at 500.
# F106 makes the footer 3736 px, so the window is 3784 wide and each tab is 366.4 px.
# The hundred-and-forty-ninth wing fills row 119 and opens row 120. Row 119 ends full. Row 120 takes two seats and leaves eight. Row 121 stays closed.
# The row count is 120, so the gap moves to -343/119. The cell stays 15 px and the last tab stays at 500.
# F107 makes the footer 3768 px, so the window is 3816 wide and each tab is 369.6 px.
# The hundred-and-fiftieth wing fills row 120. Row 120 ends full. Row 121 stays closed.
# The row count stays 120, so the gap stays -343/119. The cell stays 15 px and the last tab stays at 500.
# F108 makes the footer 3801 px, so the window is 3849 wide and each tab is 372.9 px.
# The hundred-and-fifty-first wing fills row 120 and opens row 121. Row 120 ends full. Row 121 takes eight seats and leaves two. Row 122 stays closed.
# The row count is 121, so the gap moves to -350/120. The cell stays 15 px and the last tab stays at 500.
# F109 makes the footer 3833 px, so the window is 3881 wide and each tab is 376.1 px.
# The hundred-and-fifty-second wing fills row 121 and opens row 122. Row 121 ends full. Row 122 takes six seats and leaves four. Row 123 stays closed.
# The row count is 122, so the gap moves to -357/121. The cell stays 15 px and the last tab stays at 500.
# F110 makes the footer 3866 px, so the window is 3914 wide and each tab is 379.4 px.
# The hundred-and-fifty-third wing fills row 122 and opens row 123. Row 122 ends full. Row 123 takes four seats and leaves six. Row 124 stays closed.
# The row count is 123, so the gap moves to -364/122. The cell stays 15 px and the last tab stays at 500.
# F111 makes the footer 3899 px, so the window is 3947 wide and each tab is 382.7 px.
# The hundred-and-fifty-fourth wing fills row 123 and opens row 124. Row 123 ends full. Row 124 takes two seats and leaves eight. Row 125 stays closed.
# The row count is 124, so the gap moves to -371/123. The cell stays 15 px and the last tab stays at 500.
# F112 makes the footer 3931 px, so the window is 3979 wide and each tab is 385.9 px.
# The hundred-and-fifty-fifth wing fills row 124. Row 123 stays full. Row 124 ends full. Row 125 stays closed.
# The row count stays 124, so the gap stays -371/123. The cell stays 15 px and the last tab stays at 500.
# F113 makes the footer 3964 px, so the window is 4012 wide and each tab is 389.2 px.
# The hundred-and-fifty-sixth wing opens row 125. Rows 80 through 124 stay full. Row 125 takes eight seats and leaves two. Row 126 stays closed.
# The row count is 125, so the gap moves to -378/124. The cell stays 15 px and the last tab stays at 500.
# F114 makes the footer 3996 px, so the window is 4044 wide and each tab is 392.4 px.
# The hundred-and-fifty-seventh wing fills row 125 and opens row 126. Rows 80 through 125 stay full. Row 126 takes six seats and leaves four. Row 127 stays closed.
# The row count is 126, so the gap moves to -385/125. The cell stays 15 px and the last tab stays at 500.
# F115 makes the footer 4029 px, so the window is 4077 wide and each tab is 395.7 px.
# The hundred-and-fifty-eighth wing fills row 126 and opens row 127. Rows 80 through 126 stay full. Row 127 takes four seats and leaves six. Row 128 stays closed.
# The row count is 127, so the gap moves to -392/126. The cell stays 15 px and the last tab stays at 500.
# F116 makes the footer 4062 px, so the window is 4110 wide and each tab is 399.0 px.
# The hundred-and-fifty-ninth wing fills row 127 and opens row 128. Rows 80 through 127 stay full. Row 128 takes two seats and leaves eight. Row 129 stays closed.
# The row count is 128, so the gap moves to -399/127. The cell stays 15 px and the last tab stays at 500.
# F117 makes the footer 4094 px, so the window is 4142 wide and each tab is 402.2 px.
# The hundred-and-sixtieth wing fills row 128. Rows 80 through 128 stay full. Row 129 stays closed.
# The row count stays 128, so the gap stays -399/127. The cell stays 15 px and the last tab stays at 500.
	# Shorter tabs give that row back so the rule text keeps its space.
	var per_row := 8
	var tab_h := 30.0
	var row_gap := 4.0
	if rooms.size() > 360:
		per_row = 10
		tab_h = 7.0
		row_gap = 1.0
	elif rooms.size() > 330:
		per_row = 10
		tab_h = 8.0
		row_gap = 1.0
	elif rooms.size() > 296:
		per_row = 10
		tab_h = 9.0
		row_gap = 1.0
	elif rooms.size() > 264:
		per_row = 10
		tab_h = 10.0
		row_gap = 1.0
	elif rooms.size() > 248:
		per_row = 10
		tab_h = 11.0
		row_gap = 1.0
	elif rooms.size() > 224:
		per_row = 10
		tab_h = 12.0
		row_gap = 1.0
	elif rooms.size() > 216:
		per_row = 10
		tab_h = 13.0
		row_gap = 1.0
	elif rooms.size() > 200:
		per_row = 10
		tab_h = 14.0
		row_gap = 1.0
	elif rooms.size() > 184:
		per_row = 10
		tab_h = 15.0
		row_gap = 1.0
	elif rooms.size() > 56:
		per_row = 10
		tab_h = 16.0
		row_gap = 1.0
	elif rooms.size() > 48:
		per_row = 10
		tab_h = 18.0
		row_gap = 2.0
	elif rooms.size() > 40:
		per_row = 10
		tab_h = 20.0
		row_gap = 2.0
	elif rooms.size() > 32:
		per_row = 10
		tab_h = 22.0
		row_gap = 2.0
	elif rooms.size() > 24:
		per_row = 11
	if rooms.size() > 1264:
		row_gap = -399.0 / 127.0
	elif rooms.size() > 1256:
		row_gap = -392.0 / 126.0
	elif rooms.size() > 1248:
		row_gap = -385.0 / 125.0
	elif rooms.size() > 1240:
		row_gap = -378.0 / 124.0
	elif rooms.size() > 1224:
		row_gap = -371.0 / 123.0
	elif rooms.size() > 1216:
		row_gap = -364.0 / 122.0
	elif rooms.size() > 1208:
		row_gap = -357.0 / 121.0
	elif rooms.size() > 1200:
		row_gap = -350.0 / 120.0
	elif rooms.size() > 1184:
		row_gap = -343.0 / 119.0
	elif rooms.size() > 1176:
		row_gap = -336.0 / 118.0
	elif rooms.size() > 1168:
		row_gap = -329.0 / 117.0
	elif rooms.size() > 1160:
		row_gap = -322.0 / 116.0
	elif rooms.size() > 1144:
		row_gap = -315.0 / 115.0
	elif rooms.size() > 1136:
		row_gap = -308.0 / 114.0
	elif rooms.size() > 1128:
		row_gap = -301.0 / 113.0
	elif rooms.size() > 1120:
		row_gap = -294.0 / 112.0
	elif rooms.size() > 1096:
		row_gap = -287.0 / 111.0
	elif rooms.size() > 1088:
		row_gap = -280.0 / 110.0
	elif rooms.size() > 1080:
		row_gap = -273.0 / 109.0
	elif rooms.size() > 1072:
		row_gap = -266.0 / 108.0
	elif rooms.size() > 1064:
		row_gap = -259.0 / 107.0
	elif rooms.size() > 1056:
		row_gap = -252.0 / 106.0
	elif rooms.size() > 1048:
		row_gap = -245.0 / 105.0
	elif rooms.size() > 1040:
		row_gap = -238.0 / 104.0
	elif rooms.size() > 1024:
		row_gap = -231.0 / 103.0
	elif rooms.size() > 1016:
		row_gap = -224.0 / 102.0
	elif rooms.size() > 1008:
		row_gap = -217.0 / 101.0
	elif rooms.size() > 1000:
		row_gap = -210.0 / 100.0
	elif rooms.size() > 984:
		row_gap = -203.0 / 99.0
	elif rooms.size() > 976:
		row_gap = -196.0 / 98.0
	elif rooms.size() > 968:
		row_gap = -189.0 / 97.0
	elif rooms.size() > 960:
		row_gap = -182.0 / 96.0
	elif rooms.size() > 944:
		row_gap = -175.0 / 95.0
	elif rooms.size() > 936:
		row_gap = -168.0 / 94.0
	elif rooms.size() > 928:
		row_gap = -161.0 / 93.0
	elif rooms.size() > 920:
		row_gap = -154.0 / 92.0
	elif rooms.size() > 904:
		row_gap = -147.0 / 91.0
	elif rooms.size() > 896:
		row_gap = -140.0 / 90.0
	elif rooms.size() > 888:
		row_gap = -133.0 / 89.0
	elif rooms.size() > 880:
		row_gap = -126.0 / 88.0
	elif rooms.size() > 864:
		row_gap = -119.0 / 87.0
	elif rooms.size() > 856:
		row_gap = -112.0 / 86.0
	elif rooms.size() > 848:
		row_gap = -105.0 / 85.0
	elif rooms.size() > 840:
		row_gap = -98.0 / 84.0
	elif rooms.size() > 824:
		row_gap = -91.0 / 83.0
	elif rooms.size() > 816:
		row_gap = -84.0 / 82.0
	elif rooms.size() > 808:
		row_gap = -77.0 / 81.0
	elif rooms.size() > 800:
		row_gap = -70.0 / 80.0
	elif rooms.size() > 784:
		row_gap = -63.0 / 79.0
	elif rooms.size() > 776:
		row_gap = -56.0 / 78.0
	elif rooms.size() > 760:
		row_gap = -49.0 / 77.0
	elif rooms.size() > 752:
		row_gap = -42.0 / 76.0
	elif rooms.size() > 744:
		row_gap = -35.0 / 75.0
	elif rooms.size() > 736:
		row_gap = -28.0 / 74.0
	elif rooms.size() > 728:
		row_gap = -21.0 / 73.0
	elif rooms.size() > 720:
		row_gap = -14.0 / 72.0
	elif rooms.size() > 704:
		row_gap = -7.0 / 71.0
	elif rooms.size() > 696:
		row_gap = 0.0
	elif rooms.size() > 688:
		row_gap = 5.0 / 69.0
	elif rooms.size() > 680:
		row_gap = 12.0 / 68.0
	elif rooms.size() > 656:
		row_gap = 19.0 / 67.0
	elif rooms.size() > 648:
		row_gap = 26.0 / 66.0
	elif rooms.size() > 640:
		row_gap = 33.0 / 65.0
	elif rooms.size() > 632:
		row_gap = 40.0 / 64.0
	elif rooms.size() > 624:
		row_gap = 47.0 / 63.0
	elif rooms.size() > 616:
		row_gap = 54.0 / 62.0
	var rows := 1
	if not rooms.is_empty():
		rows = ceili(float(rooms.size()) / float(per_row))
	var tab_y := 3.0 if rooms.size() > 696 else (5.0 if rooms.size() > 608 else (13.0 if rooms.size() > 600 else (21.0 if rooms.size() > 584 else (29.0 if rooms.size() > 576 else (37.0 if rooms.size() > 568 else (45.0 if rooms.size() > 560 else 48.0))))))
	var tab_gap := 8.0
	var tabs: Array = []
	var tab_w := (size.x - 48.0 - tab_gap * float(per_row - 1)) / float(per_row)
	for index in rooms.size():
		var col := index % per_row
		var row: int = index / per_row
		tabs.append(Rect2(24.0 + float(col) * (tab_w + tab_gap), tab_y + float(row) * (tab_h + row_gap), tab_w, tab_h))
	var tabs_bottom := tab_y + float(rows) * tab_h + float(maxi(rows - 1, 0)) * row_gap
	var head := 42.0
	if rooms.size() > 560:
		head = 8.0
	elif rooms.size() > 544:
		head = 13.0
	elif rooms.size() > 536:
		head = 21.0
	elif rooms.size() > 528:
		head = 29.0
	elif rooms.size() > 520:
		head = 37.0
	var top := tabs_bottom + head
	var footer := 156.0
	if rooms.size() > 520:
		footer = 122.0
	elif rooms.size() > 504:
		footer = 125.0
	elif rooms.size() > 496:
		footer = 133.0
	elif rooms.size() > 488:
		footer = 141.0
	elif rooms.size() > 480:
		footer = 149.0
	var play := Rect2(24, top, size.x - 24 - 312, size.y - top - footer)
	var side := Rect2(size.x - 300, top, 276, play.size.y)
	var room := _room()
	var cell := minf(96.0, minf(play.size.x / float(room.w), play.size.y / float(room.h)))
	var grid_size := Vector2(cell * float(room.w), cell * float(room.h))
	var origin := play.position + (play.size - grid_size) * 0.5
	var kinds := _tray_kinds()
	var slot := Vector2(158, 88)
	var gap := 10.0
	var total := kinds.size() * slot.x + maxf(0, kinds.size() - 1) * gap
	var x0 := (size.x - total) * 0.5
	var y0 := size.y - slot.y - 34.0
	var tray: Array = []
	for index in kinds.size():
		tray.append({
			"kind": kinds[index],
			"rect": Rect2(x0 + index * (slot.x + gap), y0, slot.x, slot.y),
		})
	return {
		"size": size,
		"tabs": tabs,
		"play": play,
		"side": side,
		"origin": origin,
		"cell": cell,
		"grid": Rect2(origin, grid_size),
		"run_btn": Rect2(side.position.x + 14, side.position.y + side.size.y - 118, side.size.x - 28, 42),
		"restart_btn": Rect2(side.position.x + 14, side.position.y + side.size.y - 68, side.size.x - 28, 36),
		"tray": tray,
		"blurb": Rect2(24, tabs_bottom + (0.0 if rooms.size() > 560 else (1.0 if rooms.size() > 528 else 6.0)), size.x - 48, 8.0 if rooms.size() > 560 else (12.0 if rooms.size() > 544 else (20.0 if rooms.size() > 536 else (24.0 if rooms.size() > 528 else 30.0)))),
	}


func _cell_at(pos: Vector2) -> Vector2i:
	if rooms.is_empty():
		return Vector2i(-1, -1)
	var lay := _layout()
	var origin: Vector2 = lay.origin
	var cell: float = lay.cell
	var room := _room()
	var local := pos - origin
	if local.x < 0.0 or local.y < 0.0:
		return Vector2i(-1, -1)
	var x := int(local.x / cell)
	var y := int(local.y / cell)
	if x < 0 or y < 0 or x >= int(room.w) or y >= int(room.h):
		return Vector2i(-1, -1)
	return Vector2i(x, y)


func _draw() -> void:
	if rooms.is_empty() or font == null:
		return
	var lay := _layout()
	var size: Vector2 = lay.size
	draw_rect(Rect2(Vector2.ZERO, size), COL_BG)
	var title_y := 0.0 if rooms.size() > 576 else (6.0 if rooms.size() > 568 else 14.0)
	var title_size := 2 if rooms.size() > 608 else (10 if rooms.size() > 600 else (18 if rooms.size() > 584 else (26 if rooms.size() > 576 else 28)))
	var wing_y := 0.0 if rooms.size() > 600 else (3.0 if rooms.size() > 584 else (11.0 if rooms.size() > 576 else (18.0 if rooms.size() > 568 else 26.0)))
	var minute_y := 0.0 if rooms.size() > 600 else (10.0 if rooms.size() > 584 else (18.0 if rooms.size() > 576 else 26.0))
	var head_size := 2 if rooms.size() > 608 else (10 if rooms.size() > 600 else 15)
	_text(Vector2(24, title_y), "KILN ROUTE", title_size, COL_TEXT)
	_text(Vector2(236, wing_y), "one hundred forty-six wings" if rooms.size() > 1160 else ("one hundred forty-five wings" if rooms.size() > 1152 else ("one hundred forty-four wings" if rooms.size() > 1144 else ("one hundred forty-three wings" if rooms.size() > 1136 else ("one hundred forty-two wings" if rooms.size() > 1128 else ("one hundred forty-one wings" if rooms.size() > 1120 else ("one hundred forty wings" if rooms.size() > 1112 else ("one hundred thirty-nine wings" if rooms.size() > 1104 else ("one hundred thirty-eight wings" if rooms.size() > 1096 else ("one hundred thirty-seven wings" if rooms.size() > 1088 else ("one hundred thirty-six wings" if rooms.size() > 1080 else ("one hundred thirty-five wings" if rooms.size() > 1072 else ("one hundred thirty-four wings" if rooms.size() > 1064 else ("one hundred thirty-three wings" if rooms.size() > 1056 else ("one hundred thirty-two wings" if rooms.size() > 1048 else ("one hundred thirty-one wings" if rooms.size() > 1040 else ("one hundred thirty wings" if rooms.size() > 1032 else ("one hundred twenty-nine wings" if rooms.size() > 1024 else ("one hundred twenty-eight wings" if rooms.size() > 1016 else ("one hundred twenty-seven wings" if rooms.size() > 1008 else ("one hundred twenty-six wings" if rooms.size() > 1000 else ("one hundred twenty-five wings" if rooms.size() > 992 else ("one hundred twenty-four wings" if rooms.size() > 984 else ("one hundred twenty-three wings" if rooms.size() > 976 else ("one hundred twenty-two wings" if rooms.size() > 968 else ("one hundred twenty-one wings" if rooms.size() > 960 else ("one hundred twenty wings" if rooms.size() > 952 else ("one hundred nineteen wings" if rooms.size() > 944 else ("one hundred eighteen wings" if rooms.size() > 936 else ("one hundred seventeen wings" if rooms.size() > 928 else ("one hundred sixteen wings" if rooms.size() > 920 else ("one hundred fifteen wings" if rooms.size() > 912 else ("one hundred fourteen wings" if rooms.size() > 904 else ("one hundred thirteen wings" if rooms.size() > 896 else ("one hundred twelve wings" if rooms.size() > 888 else ("one hundred eleven wings" if rooms.size() > 880 else ("one hundred ten wings" if rooms.size() > 872 else ("one hundred nine wings" if rooms.size() > 864 else ("one hundred eight wings" if rooms.size() > 856 else ("one hundred seven wings" if rooms.size() > 848 else ("one hundred six wings" if rooms.size() > 840 else ("one hundred five wings" if rooms.size() > 832 else ("one hundred four wings" if rooms.size() > 824 else ("one hundred three wings" if rooms.size() > 816 else ("one hundred two wings" if rooms.size() > 808 else ("one hundred one wings" if rooms.size() > 800 else ("one hundred wings" if rooms.size() > 792 else ("ninety-nine wings" if rooms.size() > 784 else ("ninety-eight wings" if rooms.size() > 776 else ("ninety-seven wings" if rooms.size() > 768 else ("ninety-six wings" if rooms.size() > 760 else ("ninety-five wings" if rooms.size() > 752 else ("ninety-four wings" if rooms.size() > 744 else ("ninety-three wings" if rooms.size() > 736 else ("ninety-two wings" if rooms.size() > 728 else ("ninety-one wings" if rooms.size() > 720 else ("ninety wings" if rooms.size() > 712 else ("eighty-nine wings" if rooms.size() > 704 else ("eighty-eight wings" if rooms.size() > 696 else ("eighty-seven wings" if rooms.size() > 688 else ("eighty-six wings" if rooms.size() > 680 else ("eighty-five wings" if rooms.size() > 672 else ("eighty-four wings" if rooms.size() > 664 else ("eighty-three wings" if rooms.size() > 656 else ("eighty-two wings" if rooms.size() > 648 else ("eighty-one wings" if rooms.size() > 640 else ("eighty wings" if rooms.size() > 632 else ("seventy-nine wings" if rooms.size() > 624 else ("seventy-eight wings" if rooms.size() > 616 else ("seventy-seven wings" if rooms.size() > 608 else ("seventy-six wings" if rooms.size() > 600 else ("seventy-five wings" if rooms.size() > 592 else ("seventy-four wings" if rooms.size() > 584 else ("seventy-three wings" if rooms.size() > 576 else ("seventy-two wings" if rooms.size() > 568 else "seventy-one wings")))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), head_size, COL_DIM)
	var minute := "minute  %d / %d" % [_shown_tick(), Rules.SIM_TICKS]
	var minute_w := font.get_string_size(minute, HORIZONTAL_ALIGNMENT_LEFT, -1, head_size).x
	_text(Vector2(size.x - 24 - minute_w, minute_y), minute, head_size, COL_DIM)
	_draw_tabs(lay)
	if rooms.size() <= 536:
		_text_in(lay.blurb, _room().blurb, 16, COL_TEXT, HORIZONTAL_ALIGNMENT_LEFT)
	draw_rect((lay.play as Rect2).grow(8), COL_PANEL)
	if rooms.size() > 536:
		_text_in(lay.blurb, _room().blurb, 6 if rooms.size() > 560 else (10 if rooms.size() > 544 else 16), COL_TEXT, HORIZONTAL_ALIGNMENT_LEFT)
	_draw_grid(lay)
	_draw_side(lay)
	_draw_tray(lay)
	_text(Vector2(24, size.y - 28), "1-9 0 - = \\ ; , ' . / ` y u i o p t g h j k l m n b v c x z d a s w Tab Home End Insert Delete Page Down Page Up F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 F13 F14 F15 F16 F17 F18 F19 F20 F21 F22 F23 F24 F25 F26 F27 F28 F29 F30 F31 F33 F34 F35 F36 F37 F38 F39 F40 F41 F42 F43 F44 F45 F46 F47 F48 F49 F50 F51 F52 F53 F54 F55 F56 F57 F58 F59 F60 F61 F62 F63 F64 F65 F66 F67 F68 F69 F70 F71 F72 F73 F74 F75 F76 F77 F78 F79 F80 F81 F82 F83 F84 F85 F86 F87 F88 F89 F90 F91 F92 F93 F94 F95 F96 F97 F98 F99 F100 F101 F102 F103 F104 F105 F106 F107 F108 F109 F110 F111 F112 F113 F114 F115 F116 F117 select R rotate LMB place/pickup RMB rotate Space run F skip Bksp restart", 13, COL_DIM)


func _draw_tabs(lay: Dictionary) -> void:
	for index in lay.tabs.size():
		if index >= rooms.size():
			break
		var rect: Rect2 = lay.tabs[index]
		var room: Dictionary = rooms[index]
		var unlocked := is_unlocked(int(room.id))
		var current: bool = int(index) == room_index
		var bg := COL_PANEL
		if current:
			bg = Color("3a2618")
		elif not unlocked:
			bg = Color("171410")
		draw_rect(rect, bg)
		draw_rect(rect, COL_ACCENT if current else COL_EDGE, false, 2.0)
		if current:
			draw_rect(Rect2(rect.position.x, rect.position.y + rect.size.y - 3, rect.size.x, 3), COL_ACCENT)
		var label := "%d  %s" % [int(room.id), room.name]
		var tab_size := 15
		if rooms.size() > 56:
			tab_size = 10
		elif rooms.size() > 48:
			tab_size = 11
		elif rooms.size() > 24:
			tab_size = 12
		elif rooms.size() > 8:
			tab_size = 14
		_text_in(rect, label, tab_size, COL_TEXT if unlocked else COL_LOCK)
		var mark := rect.position + Vector2(rect.size.x - 14, rect.size.y * 0.5)
		if cleared.has(int(room.id)):
			draw_circle(mark, 4.0, COL_OK)
		elif not unlocked:
			_padlock(mark)


func _draw_grid(lay: Dictionary) -> void:
	var room := _room()
	var origin: Vector2 = lay.origin
	var cell: float = lay.cell
	var blocked: Dictionary = _planner().blocked
	for y in int(room.h):
		for x in int(room.w):
			var rect := Rect2(origin + Vector2(x, y) * cell, Vector2(cell, cell))
			var inner := rect.grow(-maxf(3.0, cell * 0.06))
			var pos := Vector2i(x, y)
			if blocked.has(pos):
				_draw_fixed(inner, pos)
			else:
				draw_rect(inner, COL_TILE)
				draw_rect(inner, COL_EDGE, false, 1.5)
				_draw_rivets(inner)
			var placed = _planner().at(x, y)
			if placed != null:
				var live = null
				if world != null:
					live = world.machines.get(pos)
				_draw_piece(inner, int(placed.kind), int(placed.dir), 1.0, live)
	_draw_ghost(lay)
	if mode == Mode.DONE and not last_result.is_empty():
		var border := COL_OK if last_result.success else COL_BAD
		draw_rect(lay.grid, border, false, 4.0)


func _draw_fixed(rect: Rect2, pos: Vector2i) -> void:
	var room := _room()
	for src in room.sources:
		if int(src.x) == pos.x and int(src.y) == pos.y:
			draw_rect(rect, COL_SOURCE)
			_arrow(rect.get_center(), int(src.dir), rect.size.x * 0.28, rect.size.x * 0.16, Color("ffd7b0"))
			var pending := _source_pending(pos)
			if pending >= 0:
				_draw_item(rect.get_center(), pending, rect.size.x / 88.0)
			var pattern_label := _pattern_label(src.pattern)
			var pattern_size := 10 if pattern_label.length() > 11 else 12
			_text_in(Rect2(rect.position.x, rect.position.y + rect.size.y - 18, rect.size.x, 16), pattern_label, pattern_size, COL_TEXT)
			return
	for sink in room.sinks:
		if int(sink.x) == pos.x and int(sink.y) == pos.y:
			draw_rect(rect, COL_SINK)
			var well := rect.grow(-rect.size.x * 0.22)
			draw_rect(well, Color("1c3d34"))
			_text_in(rect, _accept_label(sink.accepts), 13, COL_TEXT)
			return
	for chute in room.chutes:
		if int(chute.x) == pos.x and int(chute.y) == pos.y:
			draw_rect(rect, COL_CHUTE)
			draw_circle(rect.get_center(), rect.size.x * 0.22, Color("0c0a0d"))
			draw_circle(rect.get_center(), rect.size.x * 0.22, Color("5c4a55"), false, 2.0)
			_text_in(Rect2(rect.position.x, rect.position.y + rect.size.y - 18, rect.size.x, 16), "Waste", 12, COL_DIM)
			return
	draw_rect(rect, COL_WALL)
	draw_line(rect.position, rect.position + rect.size, COL_EDGE, 2.0)
	draw_line(rect.position + Vector2(rect.size.x, 0), rect.position + Vector2(0, rect.size.y), COL_EDGE, 2.0)


func _draw_ghost(lay: Dictionary) -> void:
	if hover.x < 0 or mode == Mode.RUN:
		return
	var planner = _planner()
	var origin: Vector2 = lay.origin
	var cell: float = lay.cell
	var rect := Rect2(origin + Vector2(hover) * cell, Vector2(cell, cell)).grow(-maxf(3.0, cell * 0.06))
	if planner.at(hover.x, hover.y) != null:
		draw_rect(rect, COL_ACCENT, false, 2.5)
		return
	if planner.can_place(selected_kind, hover.x, hover.y):
		_draw_piece(rect, selected_kind, selected_dir, 0.45, null)
	elif not planner.blocked.has(hover):
		draw_rect(rect, Color(COL_BAD.r, COL_BAD.g, COL_BAD.b, 0.28))


func _draw_piece(rect: Rect2, kind: int, dir: int, alpha: float, live) -> void:
	var phase := 0
	if live != null:
		phase = int(live.phase)
	_glyph(rect, kind, dir, alpha, phase)
	if live == null:
		return
	var center := rect.get_center()
	var scale := rect.size.x / 88.0
	if kind == Rules.Kind.BRIDGE:
		var fwd := Vector2(Rules.vec(dir)) * rect.size.x * 0.1
		var across := Vector2(Rules.vec(Rules.right(dir))) * rect.size.x * 0.16
		if int(live.hold) >= 0:
			_draw_item(center + fwd, int(live.hold), scale * 0.72)
		if int(live.cross) >= 0:
			_draw_item(center + across, int(live.cross), scale * 0.72)
		return
	if int(live.hold) >= 0:
		_draw_item(center, int(live.hold), scale)
	elif live.output_ready:
		var mat := Rules.Mat.INGOT if kind == Rules.Kind.KILN else Rules.Mat.PLATE
		_draw_item(center, mat, scale)
	elif kind == Rules.Kind.KILN and int(live.timer) > 0:
		_draw_item(center, Rules.Mat.ORE, scale * 0.8)
		var frac := 1.0 - float(live.timer) / float(Rules.KILN_DELAY)
		draw_arc(center, 16.0 * scale, -PI * 0.5, -PI * 0.5 + TAU * frac, 18, COL_ACCENT, 2.5, true)
	elif kind == Rules.Kind.PRESS and int(live.buffer) > 0:
		for index in int(live.buffer):
			_draw_item(center + Vector2(-8 + index * 16, 6) * scale, Rules.Mat.INGOT, scale * 0.5)


func _glyph(rect: Rect2, kind: int, dir: int, alpha: float, phase: int) -> void:
	var color := _kind_color(kind)
	color.a = alpha
	var body := rect.grow(-rect.size.x * 0.14)
	draw_rect(body.grow(3), Color(0, 0, 0, 0.35 * alpha))
	draw_rect(body, color)
	var center := body.get_center()
	var light := Color(1, 1, 1, 0.9 * alpha)
	var front := center + Vector2(Rules.vec(dir)) * body.size.x * 0.18
	if kind == Rules.Kind.KILN:
		var chim := Rect2(body.position + Vector2(body.size.x * 0.18, -body.size.y * 0.16), Vector2(body.size.x * 0.18, body.size.y * 0.28))
		draw_rect(chim, color.darkened(0.25))
		draw_rect(Rect2(chim.position + Vector2(1, 0), Vector2(chim.size.x - 2, 4)), Color(COL_ACCENT.r, COL_ACCENT.g, COL_ACCENT.b, alpha))
	elif kind == Rules.Kind.PRESS:
		var ram := Rect2(body.position + Vector2(body.size.x * 0.18, body.size.y * 0.16), Vector2(body.size.x * 0.46, body.size.y * 0.18))
		draw_rect(ram, Color(0.22, 0.25, 0.3, alpha))
	elif kind == Rules.Kind.ROLLER:
		var axle := Color(0.12, 0.18, 0.26, alpha)
		var along := Vector2(Rules.vec(dir))
		draw_circle(center - along * body.size.x * 0.2, body.size.x * 0.09, axle)
		draw_circle(center + along * body.size.x * 0.02, body.size.x * 0.09, axle)
	elif kind == Rules.Kind.BRIDGE:
		var across := Vector2(Rules.vec(Rules.right(dir)))
		draw_line(center - across * body.size.x * 0.36, center + across * body.size.x * 0.36, Color(1, 1, 1, 0.34 * alpha), maxf(2.0, body.size.x * 0.08))
	elif kind == Rules.Kind.HOOK:
		var along := Vector2(Rules.vec(dir))
		var aside := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color(1, 1, 1, 0.72 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var tail := center - along * body.size.x * 0.28
		var bend := center + along * body.size.x * 0.02
		var tip := bend + aside * body.size.x * 0.28
		draw_line(tail, bend, ink, thick)
		draw_line(bend, tip, ink, thick)
	elif kind == Rules.Kind.ARM:
		var along := Vector2(Rules.vec(dir))
		var aside := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color(1, 1, 1, 0.72 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var grip := center + aside * body.size.x * 0.3
		var bend := center
		var tip := bend + along * body.size.x * 0.24
		draw_line(grip, bend, ink, thick)
		draw_line(bend, tip, ink, thick)
	elif kind == Rules.Kind.DROP:
		var along := Vector2(Rules.vec(dir))
		var aside := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.72 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var lip := center + along * body.size.x * 0.28
		var bend := center
		var tip := bend + aside * body.size.x * 0.28
		draw_line(lip, bend, ink, thick)
		draw_line(bend, tip, ink, thick)
	elif kind == Rules.Kind.LIFT:
		var along := Vector2(Rules.vec(dir))
		var aside := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.72 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var lip := center + aside * body.size.x * 0.28
		var bend := center
		var tip := bend - along * body.size.x * 0.28
		draw_line(lip, bend, ink, thick)
		draw_line(bend, tip, ink, thick)
	elif kind == Rules.Kind.DWELL:
		var along := Vector2(Rules.vec(dir))
		var across := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.78 * alpha)
		var thick := maxf(2.0, body.size.x * 0.08)
		var back := center - along * body.size.x * 0.2
		draw_line(back - across * body.size.x * 0.16, back + across * body.size.x * 0.16, ink, thick)
		var rear := back - along * body.size.x * 0.14
		draw_line(rear - across * body.size.x * 0.16, rear + across * body.size.x * 0.16, ink, thick)
	elif kind == Rules.Kind.TWIN:
		var along := Vector2(Rules.vec(dir))
		var ink := Color(1, 1, 1, 0.82 * alpha)
		var rear := center - along * body.size.x * 0.2
		draw_circle(rear - along * body.size.x * 0.12, body.size.x * 0.075, ink)
		draw_circle(rear + along * body.size.x * 0.08, body.size.x * 0.075, ink)
	elif kind == Rules.Kind.PASS:
		var along := Vector2(Rules.vec(dir))
		var across := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.82 * alpha)
		var thick := maxf(2.0, body.size.x * 0.08)
		var gate := center - along * body.size.x * 0.16
		draw_line(gate - across * body.size.x * 0.28, gate - across * body.size.x * 0.08, ink, thick)
		draw_line(gate + across * body.size.x * 0.08, gate + across * body.size.x * 0.28, ink, thick)
	elif kind == Rules.Kind.SLIP:
		var along := Vector2(Rules.vec(dir))
		var across := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.88 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var seat := center - along * body.size.x * 0.2
		var half := body.size.x * 0.1
		draw_rect(Rect2(seat - Vector2(half, half), Vector2(half * 2.0, half * 2.0)), ink)
		var tail := center + across * body.size.x * 0.22 - along * body.size.x * 0.02
		var tip := center - across * body.size.x * 0.16 + along * body.size.x * 0.28
		draw_line(tail, tip, ink, thick)
	elif kind == Rules.Kind.SHED:
		var along := Vector2(Rules.vec(dir))
		var left := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color(1, 1, 1, 0.88 * alpha)
		var thick := maxf(2.0, body.size.x * 0.08)
		var seat := center - along * body.size.x * 0.22
		var half := body.size.x * 0.11
		draw_rect(Rect2(seat - Vector2(half, half), Vector2(half * 2.0, half * 2.0)), ink)
		var root := center + along * body.size.x * 0.02
		var tip := root + left * body.size.x * 0.36
		draw_line(root, tip, ink, thick)
	elif kind == Rules.Kind.RAKE:
		# The square is the waiting item. The spur leaves that square and runs left.
		# A shed's spur starts ahead of its square, at the arrival.
		var along := Vector2(Rules.vec(dir))
		var left := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.08)
		var seat := center - along * body.size.x * 0.02
		var half := body.size.x * 0.13
		draw_rect(Rect2(seat - Vector2(half, half), Vector2(half * 2.0, half * 2.0)), ink)
		var root := seat + left * half
		var tip := root + left * body.size.x * 0.28
		draw_line(root, tip, ink, thick)
	elif kind == Rules.Kind.HOE:
		# The square is the waiting item. The spur leaves that square and runs right.
		# A rake's spur leaves that same square to the left.
		# A shed's spur starts ahead of its square, at the arrival, and runs left.
		var along := Vector2(Rules.vec(dir))
		var right_dir := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.08)
		var seat := center - along * body.size.x * 0.02
		var half := body.size.x * 0.13
		draw_rect(Rect2(seat - Vector2(half, half), Vector2(half * 2.0, half * 2.0)), ink)
		var root := seat + right_dir * half
		var tip := root + right_dir * body.size.x * 0.28
		draw_line(root, tip, ink, thick)
	elif kind == Rules.Kind.HARROW:
		# A row of teeth across the bar. The hoe is a square with one spur to the right.
		var along := Vector2(Rules.vec(dir))
		var across := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.055)
		var bar := center - along * body.size.x * 0.08
		var span := body.size.x * 0.32
		draw_line(bar - across * span, bar + across * span, ink, thick)
		var tooth := along * body.size.x * 0.26
		var tooth_at: Array[float] = [-0.28, -0.14, 0.0, 0.14, 0.28]
		for offset in tooth_at:
			var root := bar + across * body.size.x * offset
			draw_line(root, root + tooth, ink, thick)
	elif kind == Rules.Kind.FORK:
		# Two teeth pointing opposite ways, with a gap between them.
		# A harrow is a row of teeth on one bar. A hoe is a square and one spur.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hub := center + along * body.size.x * 0.02
		var gap := body.size.x * 0.1
		var reach := body.size.x * 0.28
		var left_root := hub + left_v * gap
		var right_root := hub + right_v * gap
		draw_line(left_root, left_root + left_v * reach, ink, thick)
		draw_line(right_root, right_root + right_v * reach, ink, thick)
		var nick := along * body.size.x * 0.12
		draw_line(left_root + left_v * reach * 0.62, left_root + left_v * reach * 0.62 + nick, ink, thick)
		draw_line(right_root + right_v * reach * 0.62, right_root + right_v * reach * 0.62 + nick, ink, thick)
	elif kind == Rules.Kind.PRONG:
		# The right tine leaves from the waiting item. The left tine leaves from the arrival, ahead of it.
		# A fork's two tines share one hub.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.16
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.26
		draw_line(rear, rear + right_v * reach, ink, thick)
		draw_line(ahead, ahead + left_v * reach, ink, thick)
		var nick := along * body.size.x * 0.1
		draw_line(rear + right_v * reach * 0.55, rear + right_v * reach * 0.55 - nick, ink, thick)
		draw_line(ahead + left_v * reach * 0.55, ahead + left_v * reach * 0.55 + nick, ink, thick)
	elif kind == Rules.Kind.SHARE:
		# The forward stroke leaves from the waiting item. The left stroke leaves from the arrival, ahead of it.
		# A prong's strokes leave right and left. A fork's two tines share one hub.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.18
		var ahead := center + along * body.size.x * 0.12
		var reach := body.size.x * 0.28
		draw_line(rear, rear + along * reach, ink, thick)
		draw_line(ahead, ahead + left_v * reach, ink, thick)
		var nick := left_v * body.size.x * 0.08
		draw_line(rear + along * reach * 0.55, rear + along * reach * 0.55 + nick, ink, thick)
	elif kind == Rules.Kind.COULTER:
		# The forward stroke leaves from the waiting item. The right stroke leaves from the arrival, ahead of it.
		# A share's side stroke leaves left.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color(1, 1, 1, 0.92 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.18
		var ahead := center + along * body.size.x * 0.12
		var reach := body.size.x * 0.28
		draw_line(rear, rear + along * reach, ink, thick)
		draw_line(ahead, ahead + right_v * reach, ink, thick)
		var nick := right_v * body.size.x * 0.08
		draw_line(rear + along * reach * 0.55, rear + along * reach * 0.55 - nick, ink, thick)
	elif kind == Rules.Kind.MOLDBOARD:
		# The left stroke leaves from the waiting item. The forward stroke leaves from the arrival, ahead of it.
		# A share's strokes are the same two exits with the items swapped. A coulter's side stroke leaves right.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("f3e1a8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.24
		var shoulder := rear + left_v * body.size.x * 0.3
		var belly := center + left_v * body.size.x * 0.18
		var nose := ahead + along * body.size.x * 0.04
		var tip := ahead + along * body.size.x * 0.22 - left_v * body.size.x * 0.02
		draw_polyline(PackedVector2Array([shoulder, belly, nose, tip]), ink, thick)
		draw_line(rear, rear + left_v * reach, ink, thick)
		draw_line(ahead, ahead + along * reach, ink, thick)
	elif kind == Rules.Kind.LANDSIDE:
		# The right stroke leaves from the waiting item. The forward stroke leaves from the arrival, ahead of it.
		# A moldboard's side stroke leaves left. A coulter sends the waiter forward and the arrival right.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0c9a0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.24
		var shoulder := rear + right_v * body.size.x * 0.3
		var belly := center + right_v * body.size.x * 0.18
		var nose := ahead + along * body.size.x * 0.04
		var tip := ahead + along * body.size.x * 0.22 - right_v * body.size.x * 0.02
		draw_polyline(PackedVector2Array([shoulder, belly, nose, tip]), ink, thick)
		draw_line(rear, rear + right_v * reach, ink, thick)
		draw_line(ahead, ahead + along * reach, ink, thick)
	elif kind == Rules.Kind.SLADE:
		# The backward stroke leaves from the waiting item. The forward stroke leaves from the arrival.
		# A landside's side stroke leaves right. A moldboard's side stroke leaves left.
		var along := Vector2(Rules.vec(dir))
		var back_v := -along
		var ink := Color("d5e4ef", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.24
		draw_line(rear, rear + back_v * reach, ink, thick)
		draw_line(ahead, ahead + along * reach, ink, thick)
	elif kind == Rules.Kind.HEEL:
		# The forward stroke leaves from the waiting item. The backward stroke leaves from the arrival.
		# A slade sends the waiter backward and the arrival forward.
		var along := Vector2(Rules.vec(dir))
		var back_v := -along
		var ink := Color("e7d7a2", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.24
		draw_line(rear, rear + along * reach, ink, thick)
		draw_line(ahead, ahead + back_v * reach, ink, thick)
	elif kind == Rules.Kind.STILT:
		# Entry is the left side. The waiter leaves backward. The arrival leaves forward.
		# A slade uses those same exits, but only for an arrival from behind.
		var along := Vector2(Rules.vec(dir))
		var back_v := -along
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("d7f3ee", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.24
		var hip := center + left_v * body.size.x * 0.16
		draw_line(hip, hip + left_v * body.size.x * 0.16, ink, thick)
		draw_line(rear, rear + back_v * reach, ink, thick)
		draw_line(ahead, ahead + along * reach, ink, thick)
	elif kind == Rules.Kind.CLEVIS:
		# Entry is the right side. The waiter leaves forward. The arrival leaves backward.
		# A heel uses those same exits, but only for an arrival from behind.
		var along := Vector2(Rules.vec(dir))
		var back_v := -along
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f3d0d8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var ahead := center + along * body.size.x * 0.14
		var reach := body.size.x * 0.24
		var hip := center + right_v * body.size.x * 0.16
		draw_line(hip, hip + right_v * body.size.x * 0.16, ink, thick)
		draw_line(rear, rear + along * reach, ink, thick)
		draw_line(ahead, ahead + back_v * reach, ink, thick)
	elif kind == Rules.Kind.BEAM:
		# Entry is from ahead. The waiter leaves backward. The arrival leaves left.
		var along := Vector2(Rules.vec(dir))
		var back_v := -along
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("e6dcf3", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var reach := body.size.x * 0.24
		var nose := center + along * body.size.x * 0.16
		var hip := center + left_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(rear, rear + back_v * reach, ink, thick)
		draw_line(hip, hip + left_v * reach, ink, thick)
	elif kind == Rules.Kind.HAKE:
		# Entry is from ahead. The waiter leaves backward. The arrival leaves right.
		# A beam uses the same entry and sends the arrival left.
		var along := Vector2(Rules.vec(dir))
		var back_v := -along
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("cfe6ef", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var rear := center - along * body.size.x * 0.2
		var reach := body.size.x * 0.24
		var nose := center + along * body.size.x * 0.16
		var hip := center + right_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(rear, rear + back_v * reach, ink, thick)
		draw_line(hip, hip + right_v * reach, ink, thick)
	elif kind == Rules.Kind.SOLE:
		# Entry is from ahead. The waiter leaves forward. The arrival leaves right.
		# A hake uses the same entry and sends the waiter backward.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0d4c2", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var nose := center + along * body.size.x * 0.16
		var reach := body.size.x * 0.24
		var hip := center + right_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(center, center + along * reach, ink, thick)
		draw_line(hip, hip + right_v * reach, ink, thick)
	elif kind == Rules.Kind.FROG:
		# Entry is from ahead. The waiter leaves forward. The arrival leaves left.
		# A sole uses the same entry and sends the arrival right.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("d7efc4", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var nose := center + along * body.size.x * 0.16
		var reach := body.size.x * 0.24
		var hip := center + left_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(center, center + along * reach, ink, thick)
		draw_line(hip, hip + left_v * reach, ink, thick)
	elif kind == Rules.Kind.SHIN:
		# Entry is from ahead. The waiter leaves left. The arrival leaves forward.
		# A frog uses the same entry and sends the waiter forward.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("e4d6f2", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var nose := center + along * body.size.x * 0.16
		var reach := body.size.x * 0.24
		var hip := center + left_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + left_v * reach, ink, thick)
		draw_line(center, center + along * reach, ink, thick)
	elif kind == Rules.Kind.POINT:
		# Entry is from ahead. The waiter leaves right. The arrival leaves forward.
		# A shin uses the same entry and sends the waiter left.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f3dcc4", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var nose := center + along * body.size.x * 0.16
		var reach := body.size.x * 0.24
		var hip := center + right_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + right_v * reach, ink, thick)
		draw_line(center, center + along * reach, ink, thick)
	elif kind == Rules.Kind.THROAT:
		# Entry is from ahead. The waiter leaves behind. The arrival leaves forward.
		# A point uses the same entry and sends the waiter right.
		var along := Vector2(Rules.vec(dir))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("f0c8d4", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var nose := center + along * body.size.x * 0.16
		var reach := body.size.x * 0.24
		var hip := center + back_v * body.size.x * 0.1
		draw_line(nose, nose + along * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + back_v * reach, ink, thick)
		draw_line(center, center + along * reach, ink, thick)
	elif kind == Rules.Kind.WREST:
		# Entry is from ahead. The waiter leaves left. The arrival leaves right.
		# Neither leaves forward. A throat sends the waiter behind.
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("e0ecc8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + left_v * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + left_v * reach, ink, thick)
		draw_line(hip_r, hip_r + right_v * reach, ink, thick)
	elif kind == Rules.Kind.JOINTER:
		# Entry is from ahead. The waiter leaves right. The arrival leaves left.
		# Neither leaves forward. A wrest sends the waiter left.
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("c8d4f0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + right_v * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + right_v * reach, ink, thick)
		draw_line(hip_l, hip_l + left_v * reach, ink, thick)
	elif kind == Rules.Kind.BRIDLE:
		# Entry is from ahead. The waiter leaves left. The arrival leaves behind.
		# Neither leaves forward. A jointer sends the waiter right.
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("d4ccf0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + left_v * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + left_v * reach, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
	elif kind == Rules.Kind.TRASHBOARD:
		# Entry is from ahead. The waiter leaves right. The arrival leaves behind.
		# Neither leaves forward. A bridle sends the waiter left.
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("f0d4c0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + right_v * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + right_v * reach, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
	elif kind == Rules.Kind.GAUGE:
		# Entry is from ahead. The waiter leaves forward. The arrival leaves behind.
		# A trashboard sends the waiter right.
		var along := Vector2(Rules.vec(dir))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("c8e4f0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + along * reach, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
	elif kind == Rules.Kind.BREAST:
		# Entry is from ahead. The waiter leaves behind. The arrival leaves forward.
		# A gauge sends the waiter forward.
		var along := Vector2(Rules.vec(dir))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("f4c0d0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
		draw_line(hip, hip + along * reach, ink, thick)
	elif kind == Rules.Kind.HARDIE:
		# Entry is from ahead. The waiter leaves forward. The arrival leaves left.
		# A breast sends the waiter behind.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("d8f0c0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip, hip + along * reach, ink, thick)
		draw_line(hip_l, hip_l + left_v * reach, ink, thick)
	elif kind == Rules.Kind.FULLER:
		# Entry is from ahead. The waiter leaves left. The arrival leaves forward.
		# A hardie sends the waiter forward.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("f0d8a0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip_l, hip_l + left_v * reach, ink, thick)
		draw_line(hip, hip + along * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.SWAGE:
		# Entry is from ahead. The waiter leaves right. The arrival leaves forward.
		# A fuller sends the waiter left.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("e4c8f0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip_r, hip_r + right_v * reach, ink, thick)
		draw_line(hip, hip + along * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.FLATTER:
		# Entry is from ahead. The waiter leaves behind. The arrival leaves forward.
		# A throat does not step the arrival through a source.
		var along := Vector2(Rules.vec(dir))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("d8ecc0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + back_v * body.size.x * 0.16, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
		draw_line(hip, hip + along * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.DRIFT:
		# Entry is from ahead. The waiter leaves left and can step through a source.
		# The arrival leaves forward and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("c8d8f0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
		draw_line(hip, hip + along * reach, ink, thick)
	elif kind == Rules.Kind.PUNCH:
		# Entry is from ahead. The waiter leaves right and can step through a source.
		# The arrival leaves forward and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0d0c0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
		draw_line(hip, hip + along * reach, ink, thick)
	elif kind == Rules.Kind.SETT:
		# Entry is from ahead. The waiter leaves behind and can step through a source.
		# The arrival leaves forward and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("d0f0e0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip := center + along * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + Vector2(Rules.vec(Rules.opposite(dir))) * body.size.x * 0.16, ink, thick)
		draw_line(hip_b, hip_b + back_v * body.size.x * 0.36, ink, thick)
		draw_line(hip, hip + along * reach, ink, thick)
	elif kind == Rules.Kind.BOLSTER:
		# Entry is from ahead. The waiter leaves left and can step through a source.
		# The arrival leaves behind and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("f3e2b0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_l := center + left_v * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
	elif kind == Rules.Kind.SNAP:
		# Entry is from ahead. The waiter leaves right and can step through a source.
		# The arrival leaves behind and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("c8e8f8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_r := center + right_v * body.size.x * 0.1
		var hip_b := center + back_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_b, hip_b + back_v * reach, ink, thick)
	elif kind == Rules.Kind.ANVIL:
		# Entry is from ahead. The waiter leaves forward and can step through a source.
		# The arrival leaves right and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0d0a8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_f := center + along * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_f, hip_f + along * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * reach, ink, thick)
	elif kind == Rules.Kind.SLEDGE:
		# Entry is from ahead. The waiter leaves behind and can step through a source.
		# The arrival leaves right and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("d8d4ea", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_b := center + back_v * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_b, hip_b + back_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * reach, ink, thick)
	elif kind == Rules.Kind.BICK:
		# Entry is from ahead. The waiter leaves behind and can step through a source.
		# The arrival leaves left and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var back_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("c8f0d8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_b := center + back_v * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_b, hip_b + back_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_l, hip_l + left_v * reach, ink, thick)
	elif kind == Rules.Kind.PRITCHEL:
		# Entry is from ahead. The waiter leaves right and can step through a source.
		# The arrival leaves left and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("f4c8e0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_r := center + right_v * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_l, hip_l + left_v * reach, ink, thick)
	elif kind == Rules.Kind.MANDREL:
		# Entry is from ahead. The waiter leaves left and can step through a source.
		# The arrival leaves right and does not step through a source.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0b8a0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var reach := body.size.x * 0.24
		var hip_l := center + left_v * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.16, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * reach, ink, thick)
	elif kind == Rules.Kind.STAKE:
		# Entry is from ahead. The waiter leaves right and can step through a source.
		# The arrival leaves forward and can step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0e0a8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.CREASER:
		# Entry is from ahead. The waiter leaves forward and can step through a source.
		# The arrival leaves right and can step through a source.
		var along := Vector2(Rules.vec(dir))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("b8e0d0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.ROUNDER:
		# Entry is from ahead. The waiter leaves left and can step through a source.
		# The arrival leaves forward and can step through a source.
		var along := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("d0c8f0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(center, center + along * body.size.x * 0.36, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.HEADER:
		# Entry is from ahead. The waiter leaves left and can step through a source.
		# The arrival leaves right and can step through a source.
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("c8e8f8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_l := center + left_v * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.CROSSPEEN:
		# Entry is from ahead. The waiter leaves right and can step through a source.
		# The arrival leaves left and can step through a source.
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("f0d8b0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_r := center + right_v * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.SETHAMMER:
		# Entry is from ahead. The waiter leaves behind and can step through a source.
		# The arrival leaves left and can step through a source.
		var behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("e8d0f8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_b := center + behind_v * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(hip_b, hip_b + behind_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.BALLPEEN:
		# Entry is from ahead. The waiter leaves behind and can step through a source.
		# The arrival leaves right and can step through a source.
		var behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ink := Color("f0c0d0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_b := center + behind_v * body.size.x * 0.1
		var hip_r := center + right_v * body.size.x * 0.1
		draw_line(hip_b, hip_b + behind_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.STRAIGHTPEEN:
		# Entry is from ahead. The waiter leaves forward and can step through a source.
		# The arrival leaves behind and can step through a source.
		var forward_v := Vector2(Rules.vec(dir))
		var behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("c8e8a0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_f := center + forward_v * body.size.x * 0.1
		var hip_b := center + behind_v * body.size.x * 0.1
		draw_line(hip_f, hip_f + forward_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_b, hip_b + behind_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.RAISING:
		# Entry is from ahead. The waiter leaves left and can step through a source.
		# The arrival leaves behind and can step through a source.
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("8ec8f0", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_l := center + left_v * body.size.x * 0.1
		var hip_b := center + behind_v * body.size.x * 0.1
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_b, hip_b + behind_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.PLANISHING:
		# Entry is from ahead. The waiter leaves right and can step through a source.
		# The arrival leaves behind and can step through a source.
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ink := Color("f0c090", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_r := center + right_v * body.size.x * 0.1
		var hip_b := center + behind_v * body.size.x * 0.1
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_b, hip_b + behind_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.EMBOSSING:
		# Entry is from ahead. The waiter leaves forward and can step through a source.
		# The arrival leaves left and can step through a source.
		var forward_v := Vector2(Rules.vec(dir))
		var left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ink := Color("e8b0d8", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_f := center + forward_v * body.size.x * 0.1
		var hip_l := center + left_v * body.size.x * 0.1
		draw_line(hip_f, hip_f + forward_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_l, hip_l + left_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.FLUTING:
		# Entry is from ahead. The waiter leaves right and can step through two sources.
		# The arrival leaves forward and can step through two sources.
		var right_v := Vector2(Rules.vec(Rules.right(dir)))
		var forward_v := Vector2(Rules.vec(dir))
		var ink := Color("d0c0ff", 0.95 * alpha)
		var thick := maxf(2.0, body.size.x * 0.07)
		var hip_r := center + right_v * body.size.x * 0.1
		var hip_f := center + forward_v * body.size.x * 0.1
		draw_line(hip_r, hip_r + right_v * body.size.x * 0.36, ink, thick)
		draw_line(hip_f, hip_f + forward_v * body.size.x * 0.36, ink, thick)
	elif kind == Rules.Kind.CHASING:
		# Entry is from ahead. The waiter leaves behind and can step through two sources.
		# The arrival leaves right and can step through two sources.
		var behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var chase_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var chase_ink := Color("f8c0a0", 0.95 * alpha)
		var chase_thick := maxf(2.0, body.size.x * 0.07)
		var hip_b := center + behind_v * body.size.x * 0.1
		var hip_cr := center + chase_right_v * body.size.x * 0.1
		draw_line(hip_b, hip_b + behind_v * body.size.x * 0.36, chase_ink, chase_thick)
		draw_line(hip_cr, hip_cr + chase_right_v * body.size.x * 0.36, chase_ink, chase_thick)
	elif kind == Rules.Kind.SINKING:
		# Entry is from ahead. The waiter leaves left and can step through two sources.
		# The arrival leaves forward and can step through two sources.
		var sink_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var sink_forward_v := Vector2(Rules.vec(dir))
		var sink_ink := Color("a0e8d8", 0.95 * alpha)
		var sink_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sl := center + sink_left_v * body.size.x * 0.1
		var hip_sf := center + sink_forward_v * body.size.x * 0.1
		draw_line(hip_sl, hip_sl + sink_left_v * body.size.x * 0.36, sink_ink, sink_thick)
		draw_line(hip_sf, hip_sf + sink_forward_v * body.size.x * 0.36, sink_ink, sink_thick)
	elif kind == Rules.Kind.UPSETTING:
		# Entry is from ahead. The waiter leaves forward and can step through two sources.
		# The arrival leaves left and can step through two sources.
		var upset_forward_v := Vector2(Rules.vec(dir))
		var upset_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var upset_ink := Color("f0e0a0", 0.95 * alpha)
		var upset_thick := maxf(2.0, body.size.x * 0.07)
		var hip_uf := center + upset_forward_v * body.size.x * 0.1
		var hip_ul := center + upset_left_v * body.size.x * 0.1
		draw_line(hip_uf, hip_uf + upset_forward_v * body.size.x * 0.36, upset_ink, upset_thick)
		draw_line(hip_ul, hip_ul + upset_left_v * body.size.x * 0.36, upset_ink, upset_thick)
	elif kind == Rules.Kind.DRAWING:
		# Entry is from ahead. The waiter leaves left and can step through two sources.
		# The arrival leaves behind and can step through two sources.
		var draw_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var draw_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var draw_ink := Color("c8e0a0", 0.95 * alpha)
		var draw_thick := maxf(2.0, body.size.x * 0.07)
		var hip_dl := center + draw_left_v * body.size.x * 0.1
		var hip_db := center + draw_behind_v * body.size.x * 0.1
		draw_line(hip_dl, hip_dl + draw_left_v * body.size.x * 0.36, draw_ink, draw_thick)
		draw_line(hip_db, hip_db + draw_behind_v * body.size.x * 0.36, draw_ink, draw_thick)
	elif kind == Rules.Kind.SCARFING:
		# Entry is from ahead. The waiter leaves forward and can step through two sources.
		# The arrival leaves right and can step through two sources.
		var scarf_forward_v := Vector2(Rules.vec(dir))
		var scarf_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var scarf_ink := Color("e0c8a0", 0.95 * alpha)
		var scarf_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sf := center + scarf_forward_v * body.size.x * 0.1
		var hip_sr := center + scarf_right_v * body.size.x * 0.1
		draw_line(hip_sf, hip_sf + scarf_forward_v * body.size.x * 0.36, scarf_ink, scarf_thick)
		draw_line(hip_sr, hip_sr + scarf_right_v * body.size.x * 0.36, scarf_ink, scarf_thick)
	elif kind == Rules.Kind.SHOULDERING:
		# Entry is from ahead. The waiter leaves right and can step through two sources.
		# The arrival leaves behind and can step through two sources.
		var shoulder_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var shoulder_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var shoulder_ink := Color("a8c0d8", 0.95 * alpha)
		var shoulder_thick := maxf(2.0, body.size.x * 0.07)
		var hip_shr := center + shoulder_right_v * body.size.x * 0.1
		var hip_shb := center + shoulder_behind_v * body.size.x * 0.1
		draw_line(hip_shr, hip_shr + shoulder_right_v * body.size.x * 0.36, shoulder_ink, shoulder_thick)
		draw_line(hip_shb, hip_shb + shoulder_behind_v * body.size.x * 0.36, shoulder_ink, shoulder_thick)
	elif kind == Rules.Kind.RIVETING:
		# Entry is from ahead. The waiter leaves behind and can step through two sources.
		# The arrival leaves left and can step through two sources.
		var rivet_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var rivet_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var rivet_ink := Color("c8a0e0", 0.95 * alpha)
		var rivet_thick := maxf(2.0, body.size.x * 0.07)
		var hip_rvb := center + rivet_behind_v * body.size.x * 0.1
		var hip_rvl := center + rivet_left_v * body.size.x * 0.1
		draw_line(hip_rvb, hip_rvb + rivet_behind_v * body.size.x * 0.36, rivet_ink, rivet_thick)
		draw_line(hip_rvl, hip_rvl + rivet_left_v * body.size.x * 0.36, rivet_ink, rivet_thick)
	elif kind == Rules.Kind.WELDING:
		# Entry is from ahead. The waiter leaves left and can step through two sources.
		# The arrival leaves right and can step through two sources.
		var weld_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var weld_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var weld_ink := Color("e8c878", 0.95 * alpha)
		var weld_thick := maxf(2.0, body.size.x * 0.07)
		var hip_wl := center + weld_left_v * body.size.x * 0.1
		var hip_wr := center + weld_right_v * body.size.x * 0.1
		draw_line(hip_wl, hip_wl + weld_left_v * body.size.x * 0.36, weld_ink, weld_thick)
		draw_line(hip_wr, hip_wr + weld_right_v * body.size.x * 0.36, weld_ink, weld_thick)
	elif kind == Rules.Kind.BRAZING:
		# Entry is from ahead. The waiter leaves right and can step through two sources.
		# The arrival leaves left and can step through two sources.
		var braze_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var braze_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var braze_ink := Color("d87848", 0.95 * alpha)
		var braze_thick := maxf(2.0, body.size.x * 0.07)
		var hip_br := center + braze_right_v * body.size.x * 0.1
		var hip_bl := center + braze_left_v * body.size.x * 0.1
		draw_line(hip_br, hip_br + braze_right_v * body.size.x * 0.36, braze_ink, braze_thick)
		draw_line(hip_bl, hip_bl + braze_left_v * body.size.x * 0.36, braze_ink, braze_thick)
	elif kind == Rules.Kind.SOLDERING:
		# Entry is from ahead. The waiter leaves forward and can step through two sources.
		# The arrival leaves behind and can step through two sources.
		var solder_forward_v := Vector2(Rules.vec(dir))
		var solder_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var solder_ink := Color("8eb4c4", 0.95 * alpha)
		var solder_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sf := center + solder_forward_v * body.size.x * 0.1
		var hip_sb := center + solder_behind_v * body.size.x * 0.1
		draw_line(hip_sf, hip_sf + solder_forward_v * body.size.x * 0.36, solder_ink, solder_thick)
		draw_line(hip_sb, hip_sb + solder_behind_v * body.size.x * 0.36, solder_ink, solder_thick)
	elif kind == Rules.Kind.TEMPERING:
		# Entry is from ahead. The waiter leaves behind and can step through two sources.
		# The arrival leaves forward and can step through two sources.
		var temper_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var temper_forward_v := Vector2(Rules.vec(dir))
		var temper_ink := Color("c6b07a", 0.95 * alpha)
		var temper_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tb := center + temper_behind_v * body.size.x * 0.1
		var hip_tf := center + temper_forward_v * body.size.x * 0.1
		draw_line(hip_tb, hip_tb + temper_behind_v * body.size.x * 0.36, temper_ink, temper_thick)
		draw_line(hip_tf, hip_tf + temper_forward_v * body.size.x * 0.36, temper_ink, temper_thick)
	elif kind == Rules.Kind.ANNEALING:
		# Entry is from ahead. The waiter leaves right and can step through three sources.
		# The arrival leaves forward and can step through three sources.
		var anneal_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var anneal_forward_v := Vector2(Rules.vec(dir))
		var anneal_ink := Color("9d8ec4", 0.95 * alpha)
		var anneal_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ar := center + anneal_right_v * body.size.x * 0.1
		var hip_af := center + anneal_forward_v * body.size.x * 0.1
		draw_line(hip_ar, hip_ar + anneal_right_v * body.size.x * 0.36, anneal_ink, anneal_thick)
		draw_line(hip_af, hip_af + anneal_forward_v * body.size.x * 0.36, anneal_ink, anneal_thick)
	elif kind == Rules.Kind.NORMALIZING:
		# Entry is from ahead. The waiter leaves behind and can step through three sources.
		# The arrival leaves right and can step through three sources.
		var norm_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var norm_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var norm_ink := Color("c48a9d", 0.95 * alpha)
		var norm_thick := maxf(2.0, body.size.x * 0.07)
		var hip_nb := center + norm_behind_v * body.size.x * 0.1
		var hip_nr := center + norm_right_v * body.size.x * 0.1
		draw_line(hip_nb, hip_nb + norm_behind_v * body.size.x * 0.36, norm_ink, norm_thick)
		draw_line(hip_nr, hip_nr + norm_right_v * body.size.x * 0.36, norm_ink, norm_thick)
	elif kind == Rules.Kind.QUENCHING:
		# Entry is from ahead. The waiter leaves left and can step through three sources.
		# The arrival leaves behind and can step through three sources.
		var quench_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var quench_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var quench_ink := Color("7dcaa5", 0.95 * alpha)
		var quench_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ql := center + quench_left_v * body.size.x * 0.1
		var hip_qb := center + quench_behind_v * body.size.x * 0.1
		draw_line(hip_ql, hip_ql + quench_left_v * body.size.x * 0.36, quench_ink, quench_thick)
		draw_line(hip_qb, hip_qb + quench_behind_v * body.size.x * 0.36, quench_ink, quench_thick)
	elif kind == Rules.Kind.CARBURIZING:
		# Entry is from ahead. The waiter leaves forward and can step through three sources.
		# The arrival leaves left and can step through three sources.
		var carb_forward_v := Vector2(Rules.vec(dir))
		var carb_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var carb_ink := Color("d28a6a", 0.95 * alpha)
		var carb_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cf := center + carb_forward_v * body.size.x * 0.1
		var hip_cl := center + carb_left_v * body.size.x * 0.1
		draw_line(hip_cf, hip_cf + carb_forward_v * body.size.x * 0.36, carb_ink, carb_thick)
		draw_line(hip_cl, hip_cl + carb_left_v * body.size.x * 0.36, carb_ink, carb_thick)
	elif kind == Rules.Kind.NITRIDING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var nit_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var nit_forward_v := Vector2(Rules.vec(dir))
		var nit_ink := Color("9ec4b0", 0.95 * alpha)
		var nit_thick := maxf(2.0, body.size.x * 0.07)
		var hip_nr := center + nit_right_v * body.size.x * 0.1
		var hip_nf := center + nit_forward_v * body.size.x * 0.1
		draw_line(hip_nr, hip_nr + nit_right_v * body.size.x * 0.36, nit_ink, nit_thick)
		draw_line(hip_nf, hip_nf + nit_forward_v * body.size.x * 0.36, nit_ink, nit_thick)
	elif kind == Rules.Kind.SPHEROIDIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var sph_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var sph_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var sph_ink := Color("c4b07a", 0.95 * alpha)
		var sph_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sb := center + sph_behind_v * body.size.x * 0.1
		var hip_sr := center + sph_right_v * body.size.x * 0.1
		draw_line(hip_sb, hip_sb + sph_behind_v * body.size.x * 0.36, sph_ink, sph_thick)
		draw_line(hip_sr, hip_sr + sph_right_v * body.size.x * 0.36, sph_ink, sph_thick)
	elif kind == Rules.Kind.AUSTEMPERING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var aus_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var aus_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var aus_ink := Color("7aa0c4", 0.95 * alpha)
		var aus_thick := maxf(2.0, body.size.x * 0.07)
		var hip_al := center + aus_left_v * body.size.x * 0.1
		var hip_ab := center + aus_behind_v * body.size.x * 0.1
		draw_line(hip_al, hip_al + aus_left_v * body.size.x * 0.36, aus_ink, aus_thick)
		draw_line(hip_ab, hip_ab + aus_behind_v * body.size.x * 0.36, aus_ink, aus_thick)
	elif kind == Rules.Kind.MARTEMPERING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var mar_forward_v := Vector2(Rules.vec(dir))
		var mar_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var mar_ink := Color("c46a7a", 0.95 * alpha)
		var mar_thick := maxf(2.0, body.size.x * 0.07)
		var hip_mf := center + mar_forward_v * body.size.x * 0.1
		var hip_ml := center + mar_left_v * body.size.x * 0.1
		draw_line(hip_mf, hip_mf + mar_forward_v * body.size.x * 0.36, mar_ink, mar_thick)
		draw_line(hip_ml, hip_ml + mar_left_v * body.size.x * 0.36, mar_ink, mar_thick)
	elif kind == Rules.Kind.CYANIDING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var cya_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var cya_forward_v := Vector2(Rules.vec(dir))
		var cya_ink := Color("8fd4c4", 0.95 * alpha)
		var cya_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cr := center + cya_right_v * body.size.x * 0.1
		var hip_cf := center + cya_forward_v * body.size.x * 0.1
		draw_line(hip_cr, hip_cr + cya_right_v * body.size.x * 0.36, cya_ink, cya_thick)
		draw_line(hip_cf, hip_cf + cya_forward_v * body.size.x * 0.36, cya_ink, cya_thick)
	elif kind == Rules.Kind.CARBONITRIDING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var carb_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var carb_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var carb_ink := Color("e2c27a", 0.95 * alpha)
		var carb_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cb := center + carb_behind_v * body.size.x * 0.1
		var hip_crr := center + carb_right_v * body.size.x * 0.1
		draw_line(hip_cb, hip_cb + carb_behind_v * body.size.x * 0.36, carb_ink, carb_thick)
		draw_line(hip_crr, hip_crr + carb_right_v * body.size.x * 0.36, carb_ink, carb_thick)
	elif kind == Rules.Kind.BORIDING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var bor_forward_v := Vector2(Rules.vec(dir))
		var bor_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var bor_ink := Color("b7c4a1", 0.95 * alpha)
		var bor_thick := maxf(2.0, body.size.x * 0.07)
		var hip_bf := center + bor_forward_v * body.size.x * 0.1
		var hip_br := center + bor_right_v * body.size.x * 0.1
		draw_line(hip_bf, hip_bf + bor_forward_v * body.size.x * 0.36, bor_ink, bor_thick)
		draw_line(hip_br, hip_br + bor_right_v * body.size.x * 0.36, bor_ink, bor_thick)
	elif kind == Rules.Kind.SHERARDIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var shr_forward_v := Vector2(Rules.vec(dir))
		var shr_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var shr_ink := Color("e0b07a", 0.95 * alpha)
		var shr_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sf := center + shr_forward_v * body.size.x * 0.1
		var hip_sr := center + shr_right_v * body.size.x * 0.1
		draw_line(hip_sf, hip_sf + shr_forward_v * body.size.x * 0.36, shr_ink, shr_thick)
		draw_line(hip_sr, hip_sr + shr_right_v * body.size.x * 0.36, shr_ink, shr_thick)
	elif kind == Rules.Kind.CALORIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var cal_forward_v := Vector2(Rules.vec(dir))
		var cal_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var cal_ink := Color("d0a0e8", 0.95 * alpha)
		var cal_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cf := center + cal_forward_v * body.size.x * 0.1
		var hip_cr := center + cal_right_v * body.size.x * 0.1
		draw_line(hip_cf, hip_cf + cal_forward_v * body.size.x * 0.36, cal_ink, cal_thick)
		draw_line(hip_cr, hip_cr + cal_right_v * body.size.x * 0.36, cal_ink, cal_thick)
	elif kind == Rules.Kind.CHROMIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var chm_forward_v := Vector2(Rules.vec(dir))
		var chm_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var chm_ink := Color("c5d4e4", 0.95 * alpha)
		var chm_thick := maxf(2.0, body.size.x * 0.07)
		var hip_xf := center + chm_forward_v * body.size.x * 0.1
		var hip_xr := center + chm_right_v * body.size.x * 0.1
		draw_line(hip_xf, hip_xf + chm_forward_v * body.size.x * 0.36, chm_ink, chm_thick)
		draw_line(hip_xr, hip_xr + chm_right_v * body.size.x * 0.36, chm_ink, chm_thick)
	elif kind == Rules.Kind.ALUMINIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var alu_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var alu_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var alu_ink := Color("e8b89a", 0.95 * alpha)
		var alu_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ll := center + alu_left_v * body.size.x * 0.1
		var hip_lb := center + alu_behind_v * body.size.x * 0.1
		draw_line(hip_ll, hip_ll + alu_left_v * body.size.x * 0.36, alu_ink, alu_thick)
		draw_line(hip_lb, hip_lb + alu_behind_v * body.size.x * 0.36, alu_ink, alu_thick)
	elif kind == Rules.Kind.SILICONIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var sil_forward_v := Vector2(Rules.vec(dir))
		var sil_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var sil_ink := Color("d7b48a", 0.95 * alpha)
		var sil_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sf := center + sil_forward_v * body.size.x * 0.1
		var hip_sl := center + sil_left_v * body.size.x * 0.1
		draw_line(hip_sf, hip_sf + sil_forward_v * body.size.x * 0.36, sil_ink, sil_thick)
		draw_line(hip_sl, hip_sl + sil_left_v * body.size.x * 0.36, sil_ink, sil_thick)
	elif kind == Rules.Kind.VANADIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var van_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var van_forward_v := Vector2(Rules.vec(dir))
		var van_ink := Color("b7d4c4", 0.95 * alpha)
		var van_thick := maxf(2.0, body.size.x * 0.07)
		var hip_vr := center + van_right_v * body.size.x * 0.1
		var hip_vf := center + van_forward_v * body.size.x * 0.1
		draw_line(hip_vr, hip_vr + van_right_v * body.size.x * 0.36, van_ink, van_thick)
		draw_line(hip_vf, hip_vf + van_forward_v * body.size.x * 0.36, van_ink, van_thick)
	elif kind == Rules.Kind.TITANIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var tit_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var tit_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var tit_ink := Color("c9b7d4", 0.95 * alpha)
		var tit_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tb := center + tit_behind_v * body.size.x * 0.1
		var hip_tr := center + tit_right_v * body.size.x * 0.1
		draw_line(hip_tb, hip_tb + tit_behind_v * body.size.x * 0.36, tit_ink, tit_thick)
		draw_line(hip_tr, hip_tr + tit_right_v * body.size.x * 0.36, tit_ink, tit_thick)
	elif kind == Rules.Kind.NIOBIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var nio_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var nio_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var nio_ink := Color("b8c4e8", 0.95 * alpha)
		var nio_thick := maxf(2.0, body.size.x * 0.07)
		var hip_nl := center + nio_left_v * body.size.x * 0.1
		var hip_nb := center + nio_behind_v * body.size.x * 0.1
		draw_line(hip_nl, hip_nl + nio_left_v * body.size.x * 0.36, nio_ink, nio_thick)
		draw_line(hip_nb, hip_nb + nio_behind_v * body.size.x * 0.36, nio_ink, nio_thick)
	elif kind == Rules.Kind.STANNIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var sta_forward_v := Vector2(Rules.vec(dir))
		var sta_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var sta_ink := Color("d8c4a4", 0.95 * alpha)
		var sta_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sfw := center + sta_forward_v * body.size.x * 0.1
		var hip_slv := center + sta_left_v * body.size.x * 0.1
		draw_line(hip_sfw, hip_sfw + sta_forward_v * body.size.x * 0.36, sta_ink, sta_thick)
		draw_line(hip_slv, hip_slv + sta_left_v * body.size.x * 0.36, sta_ink, sta_thick)
	elif kind == Rules.Kind.ZIRCONIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var zir_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var zir_forward_v := Vector2(Rules.vec(dir))
		var zir_ink := Color("c4d4a8", 0.95 * alpha)
		var zir_thick := maxf(2.0, body.size.x * 0.07)
		var hip_zrt := center + zir_right_v * body.size.x * 0.1
		var hip_zfw := center + zir_forward_v * body.size.x * 0.1
		draw_line(hip_zrt, hip_zrt + zir_right_v * body.size.x * 0.36, zir_ink, zir_thick)
		draw_line(hip_zfw, hip_zfw + zir_forward_v * body.size.x * 0.36, zir_ink, zir_thick)
	elif kind == Rules.Kind.MANGANIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var man_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var man_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var man_ink := Color("e7c9a2", 0.95 * alpha)
		var man_thick := maxf(2.0, body.size.x * 0.07)
		var hip_mbe := center + man_behind_v * body.size.x * 0.1
		var hip_mrt := center + man_right_v * body.size.x * 0.1
		draw_line(hip_mbe, hip_mbe + man_behind_v * body.size.x * 0.36, man_ink, man_thick)
		draw_line(hip_mrt, hip_mrt + man_right_v * body.size.x * 0.36, man_ink, man_thick)
	elif kind == Rules.Kind.MOLYBDENIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var mol_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var mol_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var mol_ink := Color("c8e6d8", 0.95 * alpha)
		var mol_thick := maxf(2.0, body.size.x * 0.07)
		var hip_mll := center + mol_left_v * body.size.x * 0.1
		var hip_mbb := center + mol_behind_v * body.size.x * 0.1
		draw_line(hip_mll, hip_mll + mol_left_v * body.size.x * 0.36, mol_ink, mol_thick)
		draw_line(hip_mbb, hip_mbb + mol_behind_v * body.size.x * 0.36, mol_ink, mol_thick)
	elif kind == Rules.Kind.PHOSPHATIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var pho_forward_v := Vector2(Rules.vec(dir))
		var pho_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var pho_ink := Color("e6d4c8", 0.95 * alpha)
		var pho_thick := maxf(2.0, body.size.x * 0.07)
		var hip_pfw := center + pho_forward_v * body.size.x * 0.1
		var hip_plt := center + pho_left_v * body.size.x * 0.1
		draw_line(hip_pfw, hip_pfw + pho_forward_v * body.size.x * 0.36, pho_ink, pho_thick)
		draw_line(hip_plt, hip_plt + pho_left_v * body.size.x * 0.36, pho_ink, pho_thick)
	elif kind == Rules.Kind.PLATINIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var pla_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var pla_forward_v := Vector2(Rules.vec(dir))
		var pla_ink := Color("c8d4e6", 0.95 * alpha)
		var pla_thick := maxf(2.0, body.size.x * 0.07)
		var hip_plr := center + pla_right_v * body.size.x * 0.1
		var hip_plf := center + pla_forward_v * body.size.x * 0.1
		draw_line(hip_plr, hip_plr + pla_right_v * body.size.x * 0.36, pla_ink, pla_thick)
		draw_line(hip_plf, hip_plf + pla_forward_v * body.size.x * 0.36, pla_ink, pla_thick)
	elif kind == Rules.Kind.PALLADIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var pal_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var pal_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var pal_ink := Color("d4e6c8", 0.95 * alpha)
		var pal_thick := maxf(2.0, body.size.x * 0.07)
		var hip_pbe := center + pal_behind_v * body.size.x * 0.1
		var hip_prt := center + pal_right_v * body.size.x * 0.1
		draw_line(hip_pbe, hip_pbe + pal_behind_v * body.size.x * 0.36, pal_ink, pal_thick)
		draw_line(hip_prt, hip_prt + pal_right_v * body.size.x * 0.36, pal_ink, pal_thick)
	elif kind == Rules.Kind.COBALTIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var cob_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var cob_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var cob_ink := Color("e0c8e6", 0.95 * alpha)
		var cob_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cle := center + cob_left_v * body.size.x * 0.1
		var hip_cbe := center + cob_behind_v * body.size.x * 0.1
		draw_line(hip_cle, hip_cle + cob_left_v * body.size.x * 0.36, cob_ink, cob_thick)
		draw_line(hip_cbe, hip_cbe + cob_behind_v * body.size.x * 0.36, cob_ink, cob_thick)
	elif kind == Rules.Kind.BORONIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var bor_forward_v := Vector2(Rules.vec(dir))
		var bor_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var bor_ink := Color("c8e0e6", 0.95 * alpha)
		var bor_thick := maxf(2.0, body.size.x * 0.07)
		var hip_bfw := center + bor_forward_v * body.size.x * 0.1
		var hip_blt := center + bor_left_v * body.size.x * 0.1
		draw_line(hip_bfw, hip_bfw + bor_forward_v * body.size.x * 0.36, bor_ink, bor_thick)
		draw_line(hip_blt, hip_blt + bor_left_v * body.size.x * 0.36, bor_ink, bor_thick)
	elif kind == Rules.Kind.TANTALIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var tant_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var tant_forward_v := Vector2(Rules.vec(dir))
		var tant_ink := Color("e6e0c8", 0.95 * alpha)
		var tant_thick := maxf(2.0, body.size.x * 0.07)
		var hip_trt := center + tant_right_v * body.size.x * 0.1
		var hip_tfw := center + tant_forward_v * body.size.x * 0.1
		draw_line(hip_trt, hip_trt + tant_right_v * body.size.x * 0.36, tant_ink, tant_thick)
		draw_line(hip_tfw, hip_tfw + tant_forward_v * body.size.x * 0.36, tant_ink, tant_thick)
	elif kind == Rules.Kind.BERYLLIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var bery_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var bery_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var bery_ink := Color("c4e8dc", 0.95 * alpha)
		var bery_thick := maxf(2.0, body.size.x * 0.07)
		var hip_bbe := center + bery_behind_v * body.size.x * 0.1
		var hip_brt := center + bery_right_v * body.size.x * 0.1
		draw_line(hip_bbe, hip_bbe + bery_behind_v * body.size.x * 0.36, bery_ink, bery_thick)
		draw_line(hip_brt, hip_brt + bery_right_v * body.size.x * 0.36, bery_ink, bery_thick)
	elif kind == Rules.Kind.BERYLIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var beryl_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var beryl_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var beryl_ink := Color("e6dcc8", 0.95 * alpha)
		var beryl_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ble := center + beryl_left_v * body.size.x * 0.1
		var hip_bbe := center + beryl_behind_v * body.size.x * 0.1
		draw_line(hip_ble, hip_ble + beryl_left_v * body.size.x * 0.36, beryl_ink, beryl_thick)
		draw_line(hip_bbe, hip_bbe + beryl_behind_v * body.size.x * 0.36, beryl_ink, beryl_thick)
	elif kind == Rules.Kind.IRIDIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var irid_forward_v := Vector2(Rules.vec(dir))
		var irid_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var irid_ink := Color("dcc8e6", 0.95 * alpha)
		var irid_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ifw := center + irid_forward_v * body.size.x * 0.1
		var hip_ilt := center + irid_left_v * body.size.x * 0.1
		draw_line(hip_ifw, hip_ifw + irid_forward_v * body.size.x * 0.36, irid_ink, irid_thick)
		draw_line(hip_ilt, hip_ilt + irid_left_v * body.size.x * 0.36, irid_ink, irid_thick)
	elif kind == Rules.Kind.PARKERIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var park_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var park_forward_v := Vector2(Rules.vec(dir))
		var park_ink := Color("c8dce6", 0.95 * alpha)
		var park_thick := maxf(2.0, body.size.x * 0.07)
		var hip_prt := center + park_right_v * body.size.x * 0.1
		var hip_pfw := center + park_forward_v * body.size.x * 0.1
		draw_line(hip_prt, hip_prt + park_right_v * body.size.x * 0.36, park_ink, park_thick)
		draw_line(hip_pfw, hip_pfw + park_forward_v * body.size.x * 0.36, park_ink, park_thick)
	elif kind == Rules.Kind.GALVANIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var galv_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var galv_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var galv_ink := Color("e8c4d4", 0.95 * alpha)
		var galv_thick := maxf(2.0, body.size.x * 0.07)
		var hip_gbe := center + galv_behind_v * body.size.x * 0.1
		var hip_grt := center + galv_right_v * body.size.x * 0.1
		draw_line(hip_gbe, hip_gbe + galv_behind_v * body.size.x * 0.36, galv_ink, galv_thick)
		draw_line(hip_grt, hip_grt + galv_right_v * body.size.x * 0.36, galv_ink, galv_thick)
	elif kind == Rules.Kind.SULPHIDIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var sulph_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var sulph_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var sulph_ink := Color("e4d4c8", 0.95 * alpha)
		var sulph_thick := maxf(2.0, body.size.x * 0.07)
		var hip_slf := center + sulph_left_v * body.size.x * 0.1
		var hip_sbh := center + sulph_behind_v * body.size.x * 0.1
		draw_line(hip_slf, hip_slf + sulph_left_v * body.size.x * 0.36, sulph_ink, sulph_thick)
		draw_line(hip_sbh, hip_sbh + sulph_behind_v * body.size.x * 0.36, sulph_ink, sulph_thick)
	elif kind == Rules.Kind.RUTHENIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var ruth_forward_v := Vector2(Rules.vec(dir))
		var ruth_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ruth_ink := Color("c8e4d4", 0.95 * alpha)
		var ruth_thick := maxf(2.0, body.size.x * 0.07)
		var hip_rfw := center + ruth_forward_v * body.size.x * 0.1
		var hip_rlt := center + ruth_left_v * body.size.x * 0.1
		draw_line(hip_rfw, hip_rfw + ruth_forward_v * body.size.x * 0.36, ruth_ink, ruth_thick)
		draw_line(hip_rlt, hip_rlt + ruth_left_v * body.size.x * 0.36, ruth_ink, ruth_thick)
	elif kind == Rules.Kind.ANODIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var anod_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var anod_forward_v := Vector2(Rules.vec(dir))
		var anod_ink := Color("dce8c4", 0.95 * alpha)
		var anod_thick := maxf(2.0, body.size.x * 0.07)
		var hip_art := center + anod_right_v * body.size.x * 0.1
		var hip_afw := center + anod_forward_v * body.size.x * 0.1
		draw_line(hip_art, hip_art + anod_right_v * body.size.x * 0.36, anod_ink, anod_thick)
		draw_line(hip_afw, hip_afw + anod_forward_v * body.size.x * 0.36, anod_ink, anod_thick)
	elif kind == Rules.Kind.OXIDIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var oxid_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var oxid_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var oxid_ink := Color("e8e4c4", 0.95 * alpha)
		var oxid_thick := maxf(2.0, body.size.x * 0.07)
		var hip_obh := center + oxid_behind_v * body.size.x * 0.1
		var hip_ort := center + oxid_right_v * body.size.x * 0.1
		draw_line(hip_obh, hip_obh + oxid_behind_v * body.size.x * 0.36, oxid_ink, oxid_thick)
		draw_line(hip_ort, hip_ort + oxid_right_v * body.size.x * 0.36, oxid_ink, oxid_thick)
	elif kind == Rules.Kind.GRAPHITIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var graph_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var graph_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var graph_ink := Color("c4d8e8", 0.95 * alpha)
		var graph_thick := maxf(2.0, body.size.x * 0.07)
		var hip_glf := center + graph_left_v * body.size.x * 0.1
		var hip_gbh := center + graph_behind_v * body.size.x * 0.1
		draw_line(hip_glf, hip_glf + graph_left_v * body.size.x * 0.36, graph_ink, graph_thick)
		draw_line(hip_gbh, hip_gbh + graph_behind_v * body.size.x * 0.36, graph_ink, graph_thick)
	elif kind == Rules.Kind.AUSTENITIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var austen_forward_v := Vector2(Rules.vec(dir))
		var austen_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var austen_ink := Color("e4c8dc", 0.95 * alpha)
		var austen_thick := maxf(2.0, body.size.x * 0.07)
		var hip_afw := center + austen_forward_v * body.size.x * 0.1
		var hip_alt := center + austen_left_v * body.size.x * 0.1
		draw_line(hip_afw, hip_afw + austen_forward_v * body.size.x * 0.36, austen_ink, austen_thick)
		draw_line(hip_alt, hip_alt + austen_left_v * body.size.x * 0.36, austen_ink, austen_thick)
	elif kind == Rules.Kind.HOMOGENIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var homo_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var homo_forward_v := Vector2(Rules.vec(dir))
		var homo_ink := Color("d4e4c8", 0.95 * alpha)
		var homo_thick := maxf(2.0, body.size.x * 0.07)
		var hip_hrt := center + homo_right_v * body.size.x * 0.1
		var hip_hfw := center + homo_forward_v * body.size.x * 0.1
		draw_line(hip_hrt, hip_hrt + homo_right_v * body.size.x * 0.36, homo_ink, homo_thick)
		draw_line(hip_hfw, hip_hfw + homo_forward_v * body.size.x * 0.36, homo_ink, homo_thick)
	elif kind == Rules.Kind.CADMIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var cadm_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var cadm_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var cadm_ink := Color("c8e8e0", 0.95 * alpha)
		var cadm_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cbh := center + cadm_behind_v * body.size.x * 0.1
		var hip_crt := center + cadm_right_v * body.size.x * 0.1
		draw_line(hip_cbh, hip_cbh + cadm_behind_v * body.size.x * 0.36, cadm_ink, cadm_thick)
		draw_line(hip_crt, hip_crt + cadm_right_v * body.size.x * 0.36, cadm_ink, cadm_thick)
	elif kind == Rules.Kind.SELENIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var sel_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var sel_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var sel_ink := Color("d4f0e4", 0.95 * alpha)
		var sel_thick := maxf(2.0, body.size.x * 0.07)
		var hip_slf := center + sel_left_v * body.size.x * 0.1
		var hip_sbh := center + sel_behind_v * body.size.x * 0.1
		draw_line(hip_slf, hip_slf + sel_left_v * body.size.x * 0.36, sel_ink, sel_thick)
		draw_line(hip_sbh, hip_sbh + sel_behind_v * body.size.x * 0.36, sel_ink, sel_thick)
	elif kind == Rules.Kind.TELLURIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var tell_forward_v := Vector2(Rules.vec(dir))
		var tell_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var tell_ink := Color("c8f0d0", 0.95 * alpha)
		var tell_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tfw := center + tell_forward_v * body.size.x * 0.1
		var hip_tlt := center + tell_left_v * body.size.x * 0.1
		draw_line(hip_tfw, hip_tfw + tell_forward_v * body.size.x * 0.36, tell_ink, tell_thick)
		draw_line(hip_tlt, hip_tlt + tell_left_v * body.size.x * 0.36, tell_ink, tell_thick)
	elif kind == Rules.Kind.ARGENTIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var arg_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var arg_forward_v := Vector2(Rules.vec(dir))
		var arg_ink := Color("d8f0c4", 0.95 * alpha)
		var arg_thick := maxf(2.0, body.size.x * 0.07)
		var hip_art := center + arg_right_v * body.size.x * 0.1
		var hip_afw := center + arg_forward_v * body.size.x * 0.1
		draw_line(hip_art, hip_art + arg_right_v * body.size.x * 0.36, arg_ink, arg_thick)
		draw_line(hip_afw, hip_afw + arg_forward_v * body.size.x * 0.36, arg_ink, arg_thick)
	elif kind == Rules.Kind.AURIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var aur_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var aur_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var aur_ink := Color("f0d4e8", 0.95 * alpha)
		var aur_thick := maxf(2.0, body.size.x * 0.07)
		var hip_aub := center + aur_behind_v * body.size.x * 0.1
		var hip_aur := center + aur_right_v * body.size.x * 0.1
		draw_line(hip_aub, hip_aub + aur_behind_v * body.size.x * 0.36, aur_ink, aur_thick)
		draw_line(hip_aur, hip_aur + aur_right_v * body.size.x * 0.36, aur_ink, aur_thick)
	elif kind == Rules.Kind.NICKELIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var nick_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var nick_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var nick_ink := Color("f0e4d8", 0.95 * alpha)
		var nick_thick := maxf(2.0, body.size.x * 0.07)
		var hip_nlf := center + nick_left_v * body.size.x * 0.1
		var hip_nbh := center + nick_behind_v * body.size.x * 0.1
		draw_line(hip_nlf, hip_nlf + nick_left_v * body.size.x * 0.36, nick_ink, nick_thick)
		draw_line(hip_nbh, hip_nbh + nick_behind_v * body.size.x * 0.36, nick_ink, nick_thick)
	elif kind == Rules.Kind.COLUMBIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var colu_forward_v := Vector2(Rules.vec(dir))
		var colu_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var colu_ink := Color("e4f0d8", 0.95 * alpha)
		var colu_thick := maxf(2.0, body.size.x * 0.07)
		var hip_cfw := center + colu_forward_v * body.size.x * 0.1
		var hip_clt := center + colu_left_v * body.size.x * 0.1
		draw_line(hip_cfw, hip_cfw + colu_forward_v * body.size.x * 0.36, colu_ink, colu_thick)
		draw_line(hip_clt, hip_clt + colu_left_v * body.size.x * 0.36, colu_ink, colu_thick)
	elif kind == Rules.Kind.HAFNIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var haf_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var haf_forward_v := Vector2(Rules.vec(dir))
		var haf_ink := Color("d4e8f0", 0.95 * alpha)
		var haf_thick := maxf(2.0, body.size.x * 0.07)
		var hip_hri := center + haf_right_v * body.size.x * 0.1
		var hip_hfo := center + haf_forward_v * body.size.x * 0.1
		draw_line(hip_hri, hip_hri + haf_right_v * body.size.x * 0.36, haf_ink, haf_thick)
		draw_line(hip_hfo, hip_hfo + haf_forward_v * body.size.x * 0.36, haf_ink, haf_thick)
	elif kind == Rules.Kind.RHENIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var rhe_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var rhe_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var rhe_ink := Color("e0f0d8", 0.95 * alpha)
		var rhe_thick := maxf(2.0, body.size.x * 0.07)
		var hip_rbh := center + rhe_behind_v * body.size.x * 0.1
		var hip_rrt := center + rhe_right_v * body.size.x * 0.1
		draw_line(hip_rbh, hip_rbh + rhe_behind_v * body.size.x * 0.36, rhe_ink, rhe_thick)
		draw_line(hip_rrt, hip_rrt + rhe_right_v * body.size.x * 0.36, rhe_ink, rhe_thick)
	elif kind == Rules.Kind.INDIUMIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var ind_forward_v := Vector2(Rules.vec(dir))
		var ind_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ind_ink := Color("e8d4f0", 0.95 * alpha)
		var ind_thick := maxf(2.0, body.size.x * 0.07)
		var hip_idf := center + ind_forward_v * body.size.x * 0.1
		var hip_idr := center + ind_right_v * body.size.x * 0.1
		draw_line(hip_idf, hip_idf + ind_forward_v * body.size.x * 0.36, ind_ink, ind_thick)
		draw_line(hip_idr, hip_idr + ind_right_v * body.size.x * 0.36, ind_ink, ind_thick)
	elif kind == Rules.Kind.ANTIMONIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var amo_forward_v := Vector2(Rules.vec(dir))
		var amo_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var amo_ink := Color("f0d8e4", 0.95 * alpha)
		var amo_thick := maxf(2.0, body.size.x * 0.07)
		var hip_amf := center + amo_forward_v * body.size.x * 0.1
		var hip_amr := center + amo_right_v * body.size.x * 0.1
		draw_line(hip_amf, hip_amf + amo_forward_v * body.size.x * 0.36, amo_ink, amo_thick)
		draw_line(hip_amr, hip_amr + amo_right_v * body.size.x * 0.36, amo_ink, amo_thick)
	elif kind == Rules.Kind.BISMUTHIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var bmu_forward_v := Vector2(Rules.vec(dir))
		var bmu_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var bmu_ink := Color("f0e8d4", 0.95 * alpha)
		var bmu_thick := maxf(2.0, body.size.x * 0.07)
		var hip_bmf := center + bmu_forward_v * body.size.x * 0.1
		var hip_bmr := center + bmu_right_v * body.size.x * 0.1
		draw_line(hip_bmf, hip_bmf + bmu_forward_v * body.size.x * 0.36, bmu_ink, bmu_thick)
		draw_line(hip_bmr, hip_bmr + bmu_right_v * body.size.x * 0.36, bmu_ink, bmu_thick)
	elif kind == Rules.Kind.WOLFRAMIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var wlf_forward_v := Vector2(Rules.vec(dir))
		var wlf_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var wlf_ink := Color("e6d2b8", 0.95 * alpha)
		var wlf_thick := maxf(2.0, body.size.x * 0.07)
		var hip_wff := center + wlf_forward_v * body.size.x * 0.1
		var hip_wfr := center + wlf_right_v * body.size.x * 0.1
		draw_line(hip_wff, hip_wff + wlf_forward_v * body.size.x * 0.36, wlf_ink, wlf_thick)
		draw_line(hip_wfr, hip_wfr + wlf_right_v * body.size.x * 0.36, wlf_ink, wlf_thick)
	elif kind == Rules.Kind.TUNGSTENIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var tng_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var tng_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var tng_ink := Color("d4c8a0", 0.95 * alpha)
		var tng_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tnl := center + tng_left_v * body.size.x * 0.1
		var hip_tnb := center + tng_behind_v * body.size.x * 0.1
		draw_line(hip_tnl, hip_tnl + tng_left_v * body.size.x * 0.36, tng_ink, tng_thick)
		draw_line(hip_tnb, hip_tnb + tng_behind_v * body.size.x * 0.36, tng_ink, tng_thick)
	elif kind == Rules.Kind.GERMANIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var ger_forward_v := Vector2(Rules.vec(dir))
		var ger_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ger_ink := Color("c4d0b0", 0.95 * alpha)
		var ger_thick := maxf(2.0, body.size.x * 0.07)
		var hip_gef := center + ger_forward_v * body.size.x * 0.1
		var hip_gel := center + ger_left_v * body.size.x * 0.1
		draw_line(hip_gef, hip_gef + ger_forward_v * body.size.x * 0.36, ger_ink, ger_thick)
		draw_line(hip_gel, hip_gel + ger_left_v * body.size.x * 0.36, ger_ink, ger_thick)
	elif kind == Rules.Kind.RHODIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var rho_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var rho_forward_v := Vector2(Rules.vec(dir))
		var rho_ink := Color("c8d4b8", 0.95 * alpha)
		var rho_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ror := center + rho_right_v * body.size.x * 0.1
		var hip_rof := center + rho_forward_v * body.size.x * 0.1
		draw_line(hip_ror, hip_ror + rho_right_v * body.size.x * 0.36, rho_ink, rho_thick)
		draw_line(hip_rof, hip_rof + rho_forward_v * body.size.x * 0.36, rho_ink, rho_thick)
	elif kind == Rules.Kind.OSMIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var osm_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var osm_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var osm_ink := Color("c8c0d8", 0.95 * alpha)
		var osm_thick := maxf(2.0, body.size.x * 0.07)
		var hip_osb := center + osm_behind_v * body.size.x * 0.1
		var hip_osr := center + osm_right_v * body.size.x * 0.1
		draw_line(hip_osb, hip_osb + osm_behind_v * body.size.x * 0.36, osm_ink, osm_thick)
		draw_line(hip_osr, hip_osr + osm_right_v * body.size.x * 0.36, osm_ink, osm_thick)
	elif kind == Rules.Kind.THALLIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var tha_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var tha_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var tha_ink := Color("d4c0a8", 0.95 * alpha)
		var tha_thick := maxf(2.0, body.size.x * 0.07)
		var hip_thl := center + tha_left_v * body.size.x * 0.1
		var hip_thb := center + tha_behind_v * body.size.x * 0.1
		draw_line(hip_thl, hip_thl + tha_left_v * body.size.x * 0.36, tha_ink, tha_thick)
		draw_line(hip_thb, hip_thb + tha_behind_v * body.size.x * 0.36, tha_ink, tha_thick)
	elif kind == Rules.Kind.YTTRIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var ytt_forward_v := Vector2(Rules.vec(dir))
		var ytt_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ytt_ink := Color("c4b8d8", 0.95 * alpha)
		var ytt_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ytf := center + ytt_forward_v * body.size.x * 0.1
		var hip_ytl := center + ytt_left_v * body.size.x * 0.1
		draw_line(hip_ytf, hip_ytf + ytt_forward_v * body.size.x * 0.36, ytt_ink, ytt_thick)
		draw_line(hip_ytl, hip_ytl + ytt_left_v * body.size.x * 0.36, ytt_ink, ytt_thick)
	elif kind == Rules.Kind.SCANDIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var sca_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var sca_forward_v := Vector2(Rules.vec(dir))
		var sca_ink := Color("d0c8e0", 0.95 * alpha)
		var sca_thick := maxf(2.0, body.size.x * 0.07)
		var hip_scr := center + sca_right_v * body.size.x * 0.1
		var hip_scf := center + sca_forward_v * body.size.x * 0.1
		draw_line(hip_scr, hip_scr + sca_right_v * body.size.x * 0.36, sca_ink, sca_thick)
		draw_line(hip_scf, hip_scf + sca_forward_v * body.size.x * 0.36, sca_ink, sca_thick)
	elif kind == Rules.Kind.TECHNETIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var tec_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var tec_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var tec_ink := Color("b8c4d8", 0.95 * alpha)
		var tec_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tbe := center + tec_behind_v * body.size.x * 0.1
		var hip_trt := center + tec_right_v * body.size.x * 0.1
		draw_line(hip_tbe, hip_tbe + tec_behind_v * body.size.x * 0.36, tec_ink, tec_thick)
		draw_line(hip_trt, hip_trt + tec_right_v * body.size.x * 0.36, tec_ink, tec_thick)
	elif kind == Rules.Kind.PROMETHIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var prm_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var prm_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var prm_ink := Color("d4d0c8", 0.95 * alpha)
		var prm_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ple := center + prm_left_v * body.size.x * 0.1
		var hip_pbe := center + prm_behind_v * body.size.x * 0.1
		draw_line(hip_ple, hip_ple + prm_left_v * body.size.x * 0.36, prm_ink, prm_thick)
		draw_line(hip_pbe, hip_pbe + prm_behind_v * body.size.x * 0.36, prm_ink, prm_thick)
	elif kind == Rules.Kind.LANTHANIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var lnt_forward_v := Vector2(Rules.vec(dir))
		var lnt_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var lnt_ink := Color("c8d4c0", 0.95 * alpha)
		var lnt_thick := maxf(2.0, body.size.x * 0.07)
		var hip_lfo := center + lnt_forward_v * body.size.x * 0.1
		var hip_lle := center + lnt_left_v * body.size.x * 0.1
		draw_line(hip_lfo, hip_lfo + lnt_forward_v * body.size.x * 0.36, lnt_ink, lnt_thick)
		draw_line(hip_lle, hip_lle + lnt_left_v * body.size.x * 0.36, lnt_ink, lnt_thick)
	elif kind == Rules.Kind.CERIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var cer_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var cer_forward_v := Vector2(Rules.vec(dir))
		var cer_ink := Color("e4d2a8", 0.95 * alpha)
		var cer_thick := maxf(2.0, body.size.x * 0.07)
		var hip_crr := center + cer_right_v * body.size.x * 0.1
		var hip_crf := center + cer_forward_v * body.size.x * 0.1
		draw_line(hip_crr, hip_crr + cer_right_v * body.size.x * 0.36, cer_ink, cer_thick)
		draw_line(hip_crf, hip_crf + cer_forward_v * body.size.x * 0.36, cer_ink, cer_thick)
	elif kind == Rules.Kind.PRASEODYMIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var pra_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var pra_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var pra_ink := Color("c4e0cc", 0.95 * alpha)
		var pra_thick := maxf(2.0, body.size.x * 0.07)
		var hip_pbe := center + pra_behind_v * body.size.x * 0.1
		var hip_prt := center + pra_right_v * body.size.x * 0.1
		draw_line(hip_pbe, hip_pbe + pra_behind_v * body.size.x * 0.36, pra_ink, pra_thick)
		draw_line(hip_prt, hip_prt + pra_right_v * body.size.x * 0.36, pra_ink, pra_thick)
	elif kind == Rules.Kind.NEODYMIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var neo_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var neo_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var neo_ink := Color("d8c4e0", 0.95 * alpha)
		var neo_thick := maxf(2.0, body.size.x * 0.07)
		var hip_nle := center + neo_left_v * body.size.x * 0.1
		var hip_nbe := center + neo_behind_v * body.size.x * 0.1
		draw_line(hip_nle, hip_nle + neo_left_v * body.size.x * 0.36, neo_ink, neo_thick)
		draw_line(hip_nbe, hip_nbe + neo_behind_v * body.size.x * 0.36, neo_ink, neo_thick)
	elif kind == Rules.Kind.SAMARIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var sam_forward_v := Vector2(Rules.vec(dir))
		var sam_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var sam_ink := Color("d4c8b0", 0.95 * alpha)
		var sam_thick := maxf(2.0, body.size.x * 0.07)
		var hip_sfo := center + sam_forward_v * body.size.x * 0.1
		var hip_sle := center + sam_left_v * body.size.x * 0.1
		draw_line(hip_sfo, hip_sfo + sam_forward_v * body.size.x * 0.36, sam_ink, sam_thick)
		draw_line(hip_sle, hip_sle + sam_left_v * body.size.x * 0.36, sam_ink, sam_thick)
	elif kind == Rules.Kind.EUROPIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var eur_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var eur_forward_v := Vector2(Rules.vec(dir))
		var eur_ink := Color("e8dcc0", 0.95 * alpha)
		var eur_thick := maxf(2.0, body.size.x * 0.07)
		var hip_err := center + eur_right_v * body.size.x * 0.1
		var hip_erf := center + eur_forward_v * body.size.x * 0.1
		draw_line(hip_err, hip_err + eur_right_v * body.size.x * 0.36, eur_ink, eur_thick)
		draw_line(hip_erf, hip_erf + eur_forward_v * body.size.x * 0.36, eur_ink, eur_thick)
	elif kind == Rules.Kind.GADOLINIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var gad_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var gad_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var gad_ink := Color("d8e0c4", 0.95 * alpha)
		var gad_thick := maxf(2.0, body.size.x * 0.07)
		var hip_gbe := center + gad_behind_v * body.size.x * 0.1
		var hip_grt := center + gad_right_v * body.size.x * 0.1
		draw_line(hip_gbe, hip_gbe + gad_behind_v * body.size.x * 0.36, gad_ink, gad_thick)
		draw_line(hip_grt, hip_grt + gad_right_v * body.size.x * 0.36, gad_ink, gad_thick)
	elif kind == Rules.Kind.TERBIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var ter_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ter_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var ter_ink := Color("e0d4c4", 0.95 * alpha)
		var ter_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tle := center + ter_left_v * body.size.x * 0.1
		var hip_tbe := center + ter_behind_v * body.size.x * 0.1
		draw_line(hip_tle, hip_tle + ter_left_v * body.size.x * 0.36, ter_ink, ter_thick)
		draw_line(hip_tbe, hip_tbe + ter_behind_v * body.size.x * 0.36, ter_ink, ter_thick)
	elif kind == Rules.Kind.DYSPROSIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var dys_forward_v := Vector2(Rules.vec(dir))
		var dys_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var dys_ink := Color("d0d4c8", 0.95 * alpha)
		var dys_thick := maxf(2.0, body.size.x * 0.07)
		var hip_dfo := center + dys_forward_v * body.size.x * 0.1
		var hip_dle := center + dys_left_v * body.size.x * 0.1
		draw_line(hip_dfo, hip_dfo + dys_forward_v * body.size.x * 0.36, dys_ink, dys_thick)
		draw_line(hip_dle, hip_dle + dys_left_v * body.size.x * 0.36, dys_ink, dys_thick)
	elif kind == Rules.Kind.HOLMIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var hol_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var hol_forward_v := Vector2(Rules.vec(dir))
		var hol_ink := Color("dce4d0", 0.95 * alpha)
		var hol_thick := maxf(2.0, body.size.x * 0.07)
		var hip_hrt := center + hol_right_v * body.size.x * 0.1
		var hip_hfo := center + hol_forward_v * body.size.x * 0.1
		draw_line(hip_hrt, hip_hrt + hol_right_v * body.size.x * 0.36, hol_ink, hol_thick)
		draw_line(hip_hfo, hip_hfo + hol_forward_v * body.size.x * 0.36, hol_ink, hol_thick)
	elif kind == Rules.Kind.ERBIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var erb_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var erb_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var erb_ink := Color("d4e0cc", 0.95 * alpha)
		var erb_thick := maxf(2.0, body.size.x * 0.07)
		var hip_ebe := center + erb_behind_v * body.size.x * 0.1
		var hip_ert := center + erb_right_v * body.size.x * 0.1
		draw_line(hip_ebe, hip_ebe + erb_behind_v * body.size.x * 0.36, erb_ink, erb_thick)
		draw_line(hip_ert, hip_ert + erb_right_v * body.size.x * 0.36, erb_ink, erb_thick)
	elif kind == Rules.Kind.YTTERBIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var ytt_forward_v := Vector2(Rules.vec(dir))
		var ytt_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var ytt_ink := Color("c8d0d4", 0.95 * alpha)
		var ytt_thick := maxf(2.0, body.size.x * 0.07)
		var hip_yfo := center + ytt_forward_v * body.size.x * 0.1
		var hip_yle := center + ytt_left_v * body.size.x * 0.1
		draw_line(hip_yfo, hip_yfo + ytt_forward_v * body.size.x * 0.36, ytt_ink, ytt_thick)
		draw_line(hip_yle, hip_yle + ytt_left_v * body.size.x * 0.36, ytt_ink, ytt_thick)
	elif kind == Rules.Kind.LUTETIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var lut_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var lut_forward_v := Vector2(Rules.vec(dir))
		var lut_ink := Color("d0dce4", 0.95 * alpha)
		var lut_thick := maxf(2.0, body.size.x * 0.07)
		var hip_lrt := center + lut_right_v * body.size.x * 0.1
		var hip_lfo := center + lut_forward_v * body.size.x * 0.1
		draw_line(hip_lrt, hip_lrt + lut_right_v * body.size.x * 0.36, lut_ink, lut_thick)
		draw_line(hip_lfo, hip_lfo + lut_forward_v * body.size.x * 0.36, lut_ink, lut_thick)
	elif kind == Rules.Kind.MERCURIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var mer_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var mer_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var mer_ink := Color("d8d4cc", 0.95 * alpha)
		var mer_thick := maxf(2.0, body.size.x * 0.07)
		var hip_mbe := center + mer_behind_v * body.size.x * 0.1
		var hip_mrt := center + mer_right_v * body.size.x * 0.1
		draw_line(hip_mbe, hip_mbe + mer_behind_v * body.size.x * 0.36, mer_ink, mer_thick)
		draw_line(hip_mrt, hip_mrt + mer_right_v * body.size.x * 0.36, mer_ink, mer_thick)
	elif kind == Rules.Kind.THULIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var thu_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var thu_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var thu_ink := Color("e4d8c8", 0.95 * alpha)
		var thu_thick := maxf(2.0, body.size.x * 0.07)
		var hip_tle := center + thu_left_v * body.size.x * 0.1
		var hip_tbe := center + thu_behind_v * body.size.x * 0.1
		draw_line(hip_tle, hip_tle + thu_left_v * body.size.x * 0.36, thu_ink, thu_thick)
		draw_line(hip_tbe, hip_tbe + thu_behind_v * body.size.x * 0.36, thu_ink, thu_thick)
	elif kind == Rules.Kind.LEADIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var lea_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var lea_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var lea_ink := Color("d8d0c4", 0.95 * alpha)
		var lea_thick := maxf(2.0, body.size.x * 0.07)
		var hip_lle := center + lea_left_v * body.size.x * 0.1
		var hip_lbe := center + lea_behind_v * body.size.x * 0.1
		draw_line(hip_lle, hip_lle + lea_left_v * body.size.x * 0.36, lea_ink, lea_thick)
		draw_line(hip_lbe, hip_lbe + lea_behind_v * body.size.x * 0.36, lea_ink, lea_thick)
	elif kind == Rules.Kind.ASTATINIZING:
		# Entry is from ahead. The waiter leaves right and can step through four sources.
		# The arrival leaves forward and can step through four sources.
		var ast_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var ast_forward_v := Vector2(Rules.vec(dir))
		var ast_ink := Color("d8dce0", 0.95 * alpha)
		var ast_thick := maxf(2.0, body.size.x * 0.07)
		var hip_art := center + ast_right_v * body.size.x * 0.1
		var hip_afo := center + ast_forward_v * body.size.x * 0.1
		draw_line(hip_art, hip_art + ast_right_v * body.size.x * 0.36, ast_ink, ast_thick)
		draw_line(hip_afo, hip_afo + ast_forward_v * body.size.x * 0.36, ast_ink, ast_thick)
	elif kind == Rules.Kind.RADONIZING:
		# Entry is from ahead. The waiter leaves behind and can step through four sources.
		# The arrival leaves right and can step through four sources.
		var rad_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var rad_right_v := Vector2(Rules.vec(Rules.right(dir)))
		var rad_ink := Color("d4d8dc", 0.95 * alpha)
		var rad_thick := maxf(2.0, body.size.x * 0.07)
		var hip_rbe := center + rad_behind_v * body.size.x * 0.1
		var hip_rrt := center + rad_right_v * body.size.x * 0.1
		draw_line(hip_rbe, hip_rbe + rad_behind_v * body.size.x * 0.36, rad_ink, rad_thick)
		draw_line(hip_rrt, hip_rrt + rad_right_v * body.size.x * 0.36, rad_ink, rad_thick)
	elif kind == Rules.Kind.FRANCIZING:
		# Entry is from ahead. The waiter leaves left and can step through four sources.
		# The arrival leaves behind and can step through four sources.
		var fra_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var fra_behind_v := Vector2(Rules.vec(Rules.opposite(dir)))
		var fra_ink := Color("dcd4c8", 0.95 * alpha)
		var fra_thick := maxf(2.0, body.size.x * 0.07)
		var hip_fle := center + fra_left_v * body.size.x * 0.1
		var hip_fbe := center + fra_behind_v * body.size.x * 0.1
		draw_line(hip_fle, hip_fle + fra_left_v * body.size.x * 0.36, fra_ink, fra_thick)
		draw_line(hip_fbe, hip_fbe + fra_behind_v * body.size.x * 0.36, fra_ink, fra_thick)
	elif kind == Rules.Kind.POLONIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var pol_forward_v := Vector2(Rules.vec(dir))
		var pol_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var pol_ink := Color("d4d0c8", 0.95 * alpha)
		var pol_thick := maxf(2.0, body.size.x * 0.07)
		var hip_pfo := center + pol_forward_v * body.size.x * 0.1
		var hip_ple := center + pol_left_v * body.size.x * 0.1
		draw_line(hip_pfo, hip_pfo + pol_forward_v * body.size.x * 0.36, pol_ink, pol_thick)
		draw_line(hip_ple, hip_ple + pol_left_v * body.size.x * 0.36, pol_ink, pol_thick)
	elif kind == Rules.Kind.RADIZING:
		# Entry is from ahead. The waiter leaves forward and can step through four sources.
		# The arrival leaves left and can step through four sources.
		var rdz_forward_v := Vector2(Rules.vec(dir))
		var rdz_left_v := Vector2(Rules.vec(Rules.left(dir)))
		var rdz_ink := Color("d8d4cc", 0.95 * alpha)
		var rdz_thick := maxf(2.0, body.size.x * 0.07)
		var hip_rdfo := center + rdz_forward_v * body.size.x * 0.1
		var hip_rdle := center + rdz_left_v * body.size.x * 0.1
		draw_line(hip_rdfo, hip_rdfo + rdz_forward_v * body.size.x * 0.36, rdz_ink, rdz_thick)
		draw_line(hip_rdle, hip_rdle + rdz_left_v * body.size.x * 0.36, rdz_ink, rdz_thick)
	elif kind == Rules.Kind.GRATE:
		var along := Vector2(Rules.vec(dir))
		var across := Vector2(Rules.vec(Rules.right(dir)))
		var bar := Color(1, 1, 1, 0.4 * alpha)
		var thick := maxf(1.5, body.size.x * 0.045)
		var offsets: Array[float] = [-0.18, 0.0, 0.18]
		for offset in offsets:
			var origin := center + across * body.size.x * offset
			draw_line(origin - along * body.size.x * 0.3, origin + along * body.size.x * 0.1, bar, thick)
	var forward_alpha := alpha
	var right_alpha := alpha
	if kind == Rules.Kind.SPLITTER:
		forward_alpha = alpha if phase == 0 else alpha * 0.35
		right_alpha = alpha if phase == 1 else alpha * 0.35
	elif kind == Rules.Kind.WEIR:
		right_alpha = alpha * 0.4
	var forward := light
	if kind == Rules.Kind.GRATE:
		forward = Color("d7dee6")
	if kind != Rules.Kind.HOOK and kind != Rules.Kind.DROP and kind != Rules.Kind.LIFT and kind != Rules.Kind.SHED and kind != Rules.Kind.RAKE and kind != Rules.Kind.HOE and kind != Rules.Kind.HARROW and kind != Rules.Kind.FORK and kind != Rules.Kind.PRONG and kind != Rules.Kind.SHARE and kind != Rules.Kind.COULTER and kind != Rules.Kind.MOLDBOARD and kind != Rules.Kind.LANDSIDE and kind != Rules.Kind.SLADE and kind != Rules.Kind.HEEL and kind != Rules.Kind.STILT and kind != Rules.Kind.CLEVIS and kind != Rules.Kind.BEAM and kind != Rules.Kind.HAKE and kind != Rules.Kind.SOLE and kind != Rules.Kind.FROG and kind != Rules.Kind.SHIN and kind != Rules.Kind.POINT and kind != Rules.Kind.THROAT and kind != Rules.Kind.WREST and kind != Rules.Kind.JOINTER and kind != Rules.Kind.BRIDLE and kind != Rules.Kind.TRASHBOARD and kind != Rules.Kind.GAUGE and kind != Rules.Kind.BREAST and kind != Rules.Kind.HARDIE and kind != Rules.Kind.FULLER and kind != Rules.Kind.SWAGE and kind != Rules.Kind.FLATTER and kind != Rules.Kind.DRIFT and kind != Rules.Kind.PUNCH and kind != Rules.Kind.SETT and kind != Rules.Kind.BOLSTER and kind != Rules.Kind.SNAP and kind != Rules.Kind.ANVIL and kind != Rules.Kind.SLEDGE and kind != Rules.Kind.BICK and kind != Rules.Kind.PRITCHEL and kind != Rules.Kind.MANDREL and kind != Rules.Kind.STAKE and kind != Rules.Kind.CREASER and kind != Rules.Kind.ROUNDER and kind != Rules.Kind.HEADER and kind != Rules.Kind.CROSSPEEN and kind != Rules.Kind.SETHAMMER and kind != Rules.Kind.BALLPEEN and kind != Rules.Kind.STRAIGHTPEEN and kind != Rules.Kind.RAISING and kind != Rules.Kind.PLANISHING and kind != Rules.Kind.EMBOSSING and kind != Rules.Kind.FLUTING and kind != Rules.Kind.CHASING and kind != Rules.Kind.SINKING and kind != Rules.Kind.UPSETTING and kind != Rules.Kind.DRAWING and kind != Rules.Kind.SCARFING and kind != Rules.Kind.SHOULDERING and kind != Rules.Kind.RIVETING and kind != Rules.Kind.WELDING and kind != Rules.Kind.BRAZING and kind != Rules.Kind.SOLDERING and kind != Rules.Kind.TEMPERING and kind != Rules.Kind.ANNEALING and kind != Rules.Kind.NORMALIZING and kind != Rules.Kind.QUENCHING and kind != Rules.Kind.CARBURIZING and kind != Rules.Kind.NITRIDING and kind != Rules.Kind.SPHEROIDIZING and kind != Rules.Kind.AUSTEMPERING and kind != Rules.Kind.MARTEMPERING and kind != Rules.Kind.CYANIDING and kind != Rules.Kind.CARBONITRIDING and kind != Rules.Kind.BORIDING and kind != Rules.Kind.SHERARDIZING and kind != Rules.Kind.CALORIZING and kind != Rules.Kind.CHROMIZING and kind != Rules.Kind.ALUMINIZING and kind != Rules.Kind.SILICONIZING and kind != Rules.Kind.VANADIZING and kind != Rules.Kind.TITANIZING and kind != Rules.Kind.NIOBIZING and kind != Rules.Kind.STANNIZING and kind != Rules.Kind.ZIRCONIZING and kind != Rules.Kind.MANGANIZING and kind != Rules.Kind.MOLYBDENIZING and kind != Rules.Kind.PHOSPHATIZING and kind != Rules.Kind.PLATINIZING and kind != Rules.Kind.PALLADIZING and kind != Rules.Kind.COBALTIZING and kind != Rules.Kind.BORONIZING and kind != Rules.Kind.TANTALIZING and kind != Rules.Kind.BERYLLIZING and kind != Rules.Kind.BERYLIZING and kind != Rules.Kind.IRIDIZING and kind != Rules.Kind.PARKERIZING and kind != Rules.Kind.GALVANIZING and kind != Rules.Kind.SULPHIDIZING and kind != Rules.Kind.RUTHENIZING and kind != Rules.Kind.ANODIZING and kind != Rules.Kind.OXIDIZING and kind != Rules.Kind.GRAPHITIZING and kind != Rules.Kind.AUSTENITIZING and kind != Rules.Kind.HOMOGENIZING and kind != Rules.Kind.CADMIZING and kind != Rules.Kind.SELENIZING and kind != Rules.Kind.TELLURIZING and kind != Rules.Kind.ARGENTIZING and kind != Rules.Kind.AURIZING and kind != Rules.Kind.NICKELIZING and kind != Rules.Kind.COLUMBIZING and kind != Rules.Kind.HAFNIZING and kind != Rules.Kind.RHENIZING and kind != Rules.Kind.INDIUMIZING and kind != Rules.Kind.ANTIMONIZING and kind != Rules.Kind.BISMUTHIZING and kind != Rules.Kind.WOLFRAMIZING and kind != Rules.Kind.TUNGSTENIZING and kind != Rules.Kind.GERMANIZING and kind != Rules.Kind.RHODIZING and kind != Rules.Kind.OSMIZING and kind != Rules.Kind.THALLIZING and kind != Rules.Kind.YTTRIZING and kind != Rules.Kind.SCANDIZING and kind != Rules.Kind.TECHNETIZING and kind != Rules.Kind.PROMETHIZING and kind != Rules.Kind.LANTHANIZING and kind != Rules.Kind.CERIZING and kind != Rules.Kind.PRASEODYMIZING and kind != Rules.Kind.NEODYMIZING and kind != Rules.Kind.SAMARIZING and kind != Rules.Kind.EUROPIZING and kind != Rules.Kind.GADOLINIZING and kind != Rules.Kind.TERBIZING and kind != Rules.Kind.DYSPROSIZING and kind != Rules.Kind.HOLMIZING and kind != Rules.Kind.ERBIZING and kind != Rules.Kind.THULIZING and kind != Rules.Kind.YTTERBIZING and kind != Rules.Kind.LUTETIZING and kind != Rules.Kind.MERCURIZING and kind != Rules.Kind.LEADIZING and kind != Rules.Kind.POLONIZING and kind != Rules.Kind.ASTATINIZING and kind != Rules.Kind.RADONIZING and kind != Rules.Kind.FRANCIZING and kind != Rules.Kind.RADIZING:
		_arrow(front, dir, body.size.x * 0.2, body.size.x * 0.12, Color(forward.r, forward.g, forward.b, forward_alpha))
	if kind == Rules.Kind.HOOK:
		var turn := Rules.left(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.2
		var mark := Color("f4e1b5")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.SHED:
		var turn := Rules.left(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.22
		var mark := Color("f0d2b8")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.RAKE:
		var turn := Rules.left(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.3
		var mark := Color("e7d9f6")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.HOE:
		var turn := Rules.right(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.3
		var mark := Color("d5f0c2")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.HARROW:
		var turn := Rules.right(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.3
		var mark := Color("efe6c4")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.FORK:
		var fork_mark := Color("d5e8f4")
		var left_turn := Rules.left(dir)
		var right_turn := Rules.right(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.3
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.3
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(fork_mark.r, fork_mark.g, fork_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(fork_mark.r, fork_mark.g, fork_mark.b, alpha))
	elif kind == Rules.Kind.PRONG:
		var prong_mark := Color("f3c4e0")
		var left_turn := Rules.left(dir)
		var right_turn := Rules.right(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.3
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.3
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(prong_mark.r, prong_mark.g, prong_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(prong_mark.r, prong_mark.g, prong_mark.b, alpha))
	elif kind == Rules.Kind.SHARE:
		var share_mark := Color("f6d2b4")
		var forward_turn := dir
		var left_turn := Rules.left(dir)
		var forward_side := center + Vector2(Rules.vec(forward_turn)) * body.size.x * 0.22
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.3
		_arrow(forward_side, forward_turn, body.size.x * 0.14, body.size.x * 0.09, Color(share_mark.r, share_mark.g, share_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(share_mark.r, share_mark.g, share_mark.b, alpha))
	elif kind == Rules.Kind.COULTER:
		var coulter_mark := Color("c5e6a8")
		var forward_turn := dir
		var right_turn := Rules.right(dir)
		var forward_side := center + Vector2(Rules.vec(forward_turn)) * body.size.x * 0.22
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.3
		_arrow(forward_side, forward_turn, body.size.x * 0.14, body.size.x * 0.09, Color(coulter_mark.r, coulter_mark.g, coulter_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(coulter_mark.r, coulter_mark.g, coulter_mark.b, alpha))
	elif kind == Rules.Kind.MOLDBOARD:
		var mold_mark := Color("f3e1a8")
		var left_turn := Rules.left(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(mold_mark.r, mold_mark.g, mold_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(mold_mark.r, mold_mark.g, mold_mark.b, alpha))
	elif kind == Rules.Kind.LANDSIDE:
		var land_mark := Color("f0c9a0")
		var right_turn := Rules.right(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(land_mark.r, land_mark.g, land_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(land_mark.r, land_mark.g, land_mark.b, alpha))
	elif kind == Rules.Kind.SLADE:
		var slade_mark := Color("d5e4ef")
		var back_turn := Rules.opposite(dir)
		var back_side := center + Vector2(Rules.vec(back_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(back_side, back_turn, body.size.x * 0.14, body.size.x * 0.09, Color(slade_mark.r, slade_mark.g, slade_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(slade_mark.r, slade_mark.g, slade_mark.b, alpha))
	elif kind == Rules.Kind.HEEL:
		var heel_mark := Color("e7d7a2")
		var back_turn := Rules.opposite(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		var back_side := center + Vector2(Rules.vec(back_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(heel_mark.r, heel_mark.g, heel_mark.b, alpha))
		_arrow(back_side, back_turn, body.size.x * 0.14, body.size.x * 0.09, Color(heel_mark.r, heel_mark.g, heel_mark.b, alpha))
	elif kind == Rules.Kind.STILT:
		var stilt_mark := Color("d7f3ee")
		var back_turn := Rules.opposite(dir)
		var back_side := center + Vector2(Rules.vec(back_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(back_side, back_turn, body.size.x * 0.14, body.size.x * 0.09, Color(stilt_mark.r, stilt_mark.g, stilt_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(stilt_mark.r, stilt_mark.g, stilt_mark.b, alpha))
	elif kind == Rules.Kind.CLEVIS:
		var clevis_mark := Color("f3d0d8")
		var back_turn := Rules.opposite(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		var back_side := center + Vector2(Rules.vec(back_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(clevis_mark.r, clevis_mark.g, clevis_mark.b, alpha))
		_arrow(back_side, back_turn, body.size.x * 0.14, body.size.x * 0.09, Color(clevis_mark.r, clevis_mark.g, clevis_mark.b, alpha))
	elif kind == Rules.Kind.BEAM:
		var beam_mark := Color("e6dcf3")
		var back_turn := Rules.opposite(dir)
		var left_turn := Rules.left(dir)
		var back_side := center + Vector2(Rules.vec(back_turn)) * body.size.x * 0.32
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(back_side, back_turn, body.size.x * 0.14, body.size.x * 0.09, Color(beam_mark.r, beam_mark.g, beam_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(beam_mark.r, beam_mark.g, beam_mark.b, alpha))
	elif kind == Rules.Kind.HAKE:
		var hake_mark := Color("cfe6ef")
		var back_turn := Rules.opposite(dir)
		var right_turn := Rules.right(dir)
		var back_side := center + Vector2(Rules.vec(back_turn)) * body.size.x * 0.32
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		_arrow(back_side, back_turn, body.size.x * 0.14, body.size.x * 0.09, Color(hake_mark.r, hake_mark.g, hake_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(hake_mark.r, hake_mark.g, hake_mark.b, alpha))
	elif kind == Rules.Kind.SOLE:
		var sole_mark := Color("f0d4c2")
		var right_turn := Rules.right(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(sole_mark.r, sole_mark.g, sole_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(sole_mark.r, sole_mark.g, sole_mark.b, alpha))
	elif kind == Rules.Kind.FROG:
		var frog_mark := Color("d7efc4")
		var left_turn := Rules.left(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(frog_mark.r, frog_mark.g, frog_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(frog_mark.r, frog_mark.g, frog_mark.b, alpha))
	elif kind == Rules.Kind.SHIN:
		var shin_mark := Color("e4d6f2")
		var left_turn := Rules.left(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(shin_mark.r, shin_mark.g, shin_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(shin_mark.r, shin_mark.g, shin_mark.b, alpha))
	elif kind == Rules.Kind.POINT:
		var point_mark := Color("f3dcc4")
		var right_turn := Rules.right(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(point_mark.r, point_mark.g, point_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(point_mark.r, point_mark.g, point_mark.b, alpha))
	elif kind == Rules.Kind.THROAT:
		var throat_mark := Color("f0c8d4")
		var behind_turn := Rules.opposite(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(throat_mark.r, throat_mark.g, throat_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(throat_mark.r, throat_mark.g, throat_mark.b, alpha))
	elif kind == Rules.Kind.WREST:
		var wrest_mark := Color("e0ecc8")
		var left_turn := Rules.left(dir)
		var right_turn := Rules.right(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(wrest_mark.r, wrest_mark.g, wrest_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(wrest_mark.r, wrest_mark.g, wrest_mark.b, alpha))
	elif kind == Rules.Kind.JOINTER:
		var jointer_mark := Color("c8d4f0")
		var right_turn := Rules.right(dir)
		var left_turn := Rules.left(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(jointer_mark.r, jointer_mark.g, jointer_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(jointer_mark.r, jointer_mark.g, jointer_mark.b, alpha))
	elif kind == Rules.Kind.BRIDLE:
		var bridle_mark := Color("d4ccf0")
		var left_turn := Rules.left(dir)
		var behind_turn := Rules.opposite(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(bridle_mark.r, bridle_mark.g, bridle_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(bridle_mark.r, bridle_mark.g, bridle_mark.b, alpha))
	elif kind == Rules.Kind.TRASHBOARD:
		var trashboard_mark := Color("f0d4c0")
		var right_turn := Rules.right(dir)
		var behind_turn := Rules.opposite(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(trashboard_mark.r, trashboard_mark.g, trashboard_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(trashboard_mark.r, trashboard_mark.g, trashboard_mark.b, alpha))
	elif kind == Rules.Kind.GAUGE:
		var gauge_mark := Color("c8e4f0")
		var behind_turn := Rules.opposite(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(gauge_mark.r, gauge_mark.g, gauge_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(gauge_mark.r, gauge_mark.g, gauge_mark.b, alpha))
	elif kind == Rules.Kind.BREAST:
		var breast_mark := Color("f4c0d0")
		var behind_turn := Rules.opposite(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(breast_mark.r, breast_mark.g, breast_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(breast_mark.r, breast_mark.g, breast_mark.b, alpha))
	elif kind == Rules.Kind.HARDIE:
		var hardie_mark := Color("d8f0c0")
		var left_turn := Rules.left(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(hardie_mark.r, hardie_mark.g, hardie_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(hardie_mark.r, hardie_mark.g, hardie_mark.b, alpha))
	elif kind == Rules.Kind.FULLER:
		var fuller_mark := Color("f0d8a0")
		var left_turn := Rules.left(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(fuller_mark.r, fuller_mark.g, fuller_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(fuller_mark.r, fuller_mark.g, fuller_mark.b, alpha))
	elif kind == Rules.Kind.SWAGE:
		var swage_mark := Color("e4c8f0")
		var right_turn := Rules.right(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(swage_mark.r, swage_mark.g, swage_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(swage_mark.r, swage_mark.g, swage_mark.b, alpha))
	elif kind == Rules.Kind.FLATTER:
		var flatter_mark := Color("d8ecc0")
		var behind_turn := Rules.opposite(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.32
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(flatter_mark.r, flatter_mark.g, flatter_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(flatter_mark.r, flatter_mark.g, flatter_mark.b, alpha))
	elif kind == Rules.Kind.DRIFT:
		var drift_mark := Color("c8d8f0")
		var left_turn := Rules.left(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(drift_mark.r, drift_mark.g, drift_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(drift_mark.r, drift_mark.g, drift_mark.b, alpha))
	elif kind == Rules.Kind.PUNCH:
		var punch_mark := Color("f0d0c0")
		var right_turn := Rules.right(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(punch_mark.r, punch_mark.g, punch_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(punch_mark.r, punch_mark.g, punch_mark.b, alpha))
	elif kind == Rules.Kind.SETT:
		var sett_mark := Color("d0f0e0")
		var behind_turn := Rules.opposite(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.32
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sett_mark.r, sett_mark.g, sett_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.14, body.size.x * 0.09, Color(sett_mark.r, sett_mark.g, sett_mark.b, alpha))
	elif kind == Rules.Kind.BOLSTER:
		var bolster_mark := Color("f3e2b0")
		var left_turn := Rules.left(dir)
		var behind_turn := Rules.opposite(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.32
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bolster_mark.r, bolster_mark.g, bolster_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(bolster_mark.r, bolster_mark.g, bolster_mark.b, alpha))
	elif kind == Rules.Kind.SNAP:
		var snap_mark := Color("c8e8f8")
		var right_turn := Rules.right(dir)
		var behind_turn := Rules.opposite(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.32
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(snap_mark.r, snap_mark.g, snap_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.14, body.size.x * 0.09, Color(snap_mark.r, snap_mark.g, snap_mark.b, alpha))
	elif kind == Rules.Kind.ANVIL:
		var anvil_mark := Color("f0d0a8")
		var right_turn := Rules.right(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.32
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(anvil_mark.r, anvil_mark.g, anvil_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(anvil_mark.r, anvil_mark.g, anvil_mark.b, alpha))
	elif kind == Rules.Kind.SLEDGE:
		var sledge_mark := Color("d8d4ea")
		var right_turn := Rules.right(dir)
		var behind_turn := Rules.opposite(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.32
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sledge_mark.r, sledge_mark.g, sledge_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(sledge_mark.r, sledge_mark.g, sledge_mark.b, alpha))
	elif kind == Rules.Kind.BICK:
		var bick_mark := Color("c8f0d8")
		var left_turn := Rules.left(dir)
		var behind_turn := Rules.opposite(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.32
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bick_mark.r, bick_mark.g, bick_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(bick_mark.r, bick_mark.g, bick_mark.b, alpha))
	elif kind == Rules.Kind.PRITCHEL:
		var pritchel_mark := Color("f4c8e0")
		var right_turn := Rules.right(dir)
		var left_turn := Rules.left(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.32
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pritchel_mark.r, pritchel_mark.g, pritchel_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.14, body.size.x * 0.09, Color(pritchel_mark.r, pritchel_mark.g, pritchel_mark.b, alpha))
	elif kind == Rules.Kind.MANDREL:
		var mandrel_mark := Color("f0b8a0")
		var left_turn := Rules.left(dir)
		var right_turn := Rules.right(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.32
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mandrel_mark.r, mandrel_mark.g, mandrel_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.14, body.size.x * 0.09, Color(mandrel_mark.r, mandrel_mark.g, mandrel_mark.b, alpha))
	elif kind == Rules.Kind.STAKE:
		var stake_mark := Color("f0e0a8")
		var right_turn := Rules.right(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(stake_mark.r, stake_mark.g, stake_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(stake_mark.r, stake_mark.g, stake_mark.b, alpha))
	elif kind == Rules.Kind.CREASER:
		var creaser_mark := Color("b8e0d0")
		var right_turn := Rules.right(dir)
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(creaser_mark.r, creaser_mark.g, creaser_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(creaser_mark.r, creaser_mark.g, creaser_mark.b, alpha))
	elif kind == Rules.Kind.ROUNDER:
		var rounder_mark := Color("d0c8f0")
		var left_turn := Rules.left(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(dir)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rounder_mark.r, rounder_mark.g, rounder_mark.b, alpha))
		_arrow(forward_side, dir, body.size.x * 0.18, body.size.x * 0.09, Color(rounder_mark.r, rounder_mark.g, rounder_mark.b, alpha))
	elif kind == Rules.Kind.HEADER:
		var header_mark := Color("c8e8f8")
		var left_turn := Rules.left(dir)
		var right_turn := Rules.right(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(header_mark.r, header_mark.g, header_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(header_mark.r, header_mark.g, header_mark.b, alpha))
	elif kind == Rules.Kind.CROSSPEEN:
		var crosspeen_mark := Color("f0d8b0")
		var right_turn := Rules.right(dir)
		var left_turn := Rules.left(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(crosspeen_mark.r, crosspeen_mark.g, crosspeen_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(crosspeen_mark.r, crosspeen_mark.g, crosspeen_mark.b, alpha))
	elif kind == Rules.Kind.SETHAMMER:
		var sethammer_mark := Color("e8d0f8")
		var behind_turn := Rules.opposite(dir)
		var left_turn := Rules.left(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sethammer_mark.r, sethammer_mark.g, sethammer_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sethammer_mark.r, sethammer_mark.g, sethammer_mark.b, alpha))
	elif kind == Rules.Kind.BALLPEEN:
		var ballpeen_mark := Color("f0c0d0")
		var behind_turn := Rules.opposite(dir)
		var right_turn := Rules.right(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ballpeen_mark.r, ballpeen_mark.g, ballpeen_mark.b, alpha))
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ballpeen_mark.r, ballpeen_mark.g, ballpeen_mark.b, alpha))
	elif kind == Rules.Kind.STRAIGHTPEEN:
		var straight_mark := Color("c8e8a0")
		var forward_turn := dir
		var behind_turn := Rules.opposite(dir)
		var forward_side := center + Vector2(Rules.vec(forward_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		_arrow(forward_side, forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(straight_mark.r, straight_mark.g, straight_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(straight_mark.r, straight_mark.g, straight_mark.b, alpha))
	elif kind == Rules.Kind.RAISING:
		var raising_mark := Color("8ec8f0")
		var left_turn := Rules.left(dir)
		var behind_turn := Rules.opposite(dir)
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(raising_mark.r, raising_mark.g, raising_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(raising_mark.r, raising_mark.g, raising_mark.b, alpha))
	elif kind == Rules.Kind.PLANISHING:
		var planish_mark := Color("f0c090")
		var right_turn := Rules.right(dir)
		var behind_turn := Rules.opposite(dir)
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(planish_mark.r, planish_mark.g, planish_mark.b, alpha))
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(planish_mark.r, planish_mark.g, planish_mark.b, alpha))
	elif kind == Rules.Kind.EMBOSSING:
		var emboss_mark := Color("e8b0d8")
		var forward_turn := dir
		var left_turn := Rules.left(dir)
		var forward_side := center + Vector2(Rules.vec(forward_turn)) * body.size.x * 0.28
		var left_side := center + Vector2(Rules.vec(left_turn)) * body.size.x * 0.28
		_arrow(forward_side, forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(emboss_mark.r, emboss_mark.g, emboss_mark.b, alpha))
		_arrow(left_side, left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(emboss_mark.r, emboss_mark.g, emboss_mark.b, alpha))
	elif kind == Rules.Kind.FLUTING:
		var flute_mark := Color("d0c0ff")
		var right_turn := Rules.right(dir)
		var forward_turn := dir
		var right_side := center + Vector2(Rules.vec(right_turn)) * body.size.x * 0.28
		var forward_side := center + Vector2(Rules.vec(forward_turn)) * body.size.x * 0.28
		_arrow(right_side, right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(flute_mark.r, flute_mark.g, flute_mark.b, alpha))
		_arrow(forward_side, forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(flute_mark.r, flute_mark.g, flute_mark.b, alpha))
	elif kind == Rules.Kind.CHASING:
		var chase_mark := Color("f8c0a0")
		var behind_turn := Rules.opposite(dir)
		var chase_right_turn := Rules.right(dir)
		var behind_side := center + Vector2(Rules.vec(behind_turn)) * body.size.x * 0.28
		var chase_right_side := center + Vector2(Rules.vec(chase_right_turn)) * body.size.x * 0.28
		_arrow(behind_side, behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(chase_mark.r, chase_mark.g, chase_mark.b, alpha))
		_arrow(chase_right_side, chase_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(chase_mark.r, chase_mark.g, chase_mark.b, alpha))
	elif kind == Rules.Kind.SINKING:
		var sink_mark := Color("a0e8d8")
		var sink_left_turn := Rules.left(dir)
		var sink_forward_turn := dir
		var sink_left_side := center + Vector2(Rules.vec(sink_left_turn)) * body.size.x * 0.28
		var sink_forward_side := center + Vector2(Rules.vec(sink_forward_turn)) * body.size.x * 0.28
		_arrow(sink_left_side, sink_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sink_mark.r, sink_mark.g, sink_mark.b, alpha))
		_arrow(sink_forward_side, sink_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sink_mark.r, sink_mark.g, sink_mark.b, alpha))
	elif kind == Rules.Kind.UPSETTING:
		var upset_mark := Color("f0e0a0")
		var upset_forward_turn := dir
		var upset_left_turn := Rules.left(dir)
		var upset_forward_side := center + Vector2(Rules.vec(upset_forward_turn)) * body.size.x * 0.28
		var upset_left_side := center + Vector2(Rules.vec(upset_left_turn)) * body.size.x * 0.28
		_arrow(upset_forward_side, upset_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(upset_mark.r, upset_mark.g, upset_mark.b, alpha))
		_arrow(upset_left_side, upset_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(upset_mark.r, upset_mark.g, upset_mark.b, alpha))
	elif kind == Rules.Kind.DRAWING:
		var draw_mark := Color("c8e0a0")
		var draw_left_turn := Rules.left(dir)
		var draw_behind_turn := Rules.opposite(dir)
		var draw_left_side := center + Vector2(Rules.vec(draw_left_turn)) * body.size.x * 0.28
		var draw_behind_side := center + Vector2(Rules.vec(draw_behind_turn)) * body.size.x * 0.28
		_arrow(draw_left_side, draw_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(draw_mark.r, draw_mark.g, draw_mark.b, alpha))
		_arrow(draw_behind_side, draw_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(draw_mark.r, draw_mark.g, draw_mark.b, alpha))
	elif kind == Rules.Kind.SCARFING:
		var scarf_mark := Color("e0c8a0")
		var scarf_forward_turn := dir
		var scarf_right_turn := Rules.right(dir)
		var scarf_forward_side := center + Vector2(Rules.vec(scarf_forward_turn)) * body.size.x * 0.28
		var scarf_right_side := center + Vector2(Rules.vec(scarf_right_turn)) * body.size.x * 0.28
		_arrow(scarf_forward_side, scarf_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(scarf_mark.r, scarf_mark.g, scarf_mark.b, alpha))
		_arrow(scarf_right_side, scarf_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(scarf_mark.r, scarf_mark.g, scarf_mark.b, alpha))
	elif kind == Rules.Kind.SHOULDERING:
		var shoulder_mark := Color("a8c0d8")
		var shoulder_right_turn := Rules.right(dir)
		var shoulder_behind_turn := Rules.opposite(dir)
		var shoulder_right_side := center + Vector2(Rules.vec(shoulder_right_turn)) * body.size.x * 0.28
		var shoulder_behind_side := center + Vector2(Rules.vec(shoulder_behind_turn)) * body.size.x * 0.28
		_arrow(shoulder_right_side, shoulder_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(shoulder_mark.r, shoulder_mark.g, shoulder_mark.b, alpha))
		_arrow(shoulder_behind_side, shoulder_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(shoulder_mark.r, shoulder_mark.g, shoulder_mark.b, alpha))
	elif kind == Rules.Kind.RIVETING:
		var rivet_mark := Color("c8a0e0")
		var rivet_behind_turn := Rules.opposite(dir)
		var rivet_left_turn := Rules.left(dir)
		var rivet_behind_side := center + Vector2(Rules.vec(rivet_behind_turn)) * body.size.x * 0.28
		var rivet_left_side := center + Vector2(Rules.vec(rivet_left_turn)) * body.size.x * 0.28
		_arrow(rivet_behind_side, rivet_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rivet_mark.r, rivet_mark.g, rivet_mark.b, alpha))
		_arrow(rivet_left_side, rivet_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rivet_mark.r, rivet_mark.g, rivet_mark.b, alpha))
	elif kind == Rules.Kind.WELDING:
		var weld_mark := Color("e8c878")
		var weld_left_turn := Rules.left(dir)
		var weld_right_turn := Rules.right(dir)
		var weld_left_side := center + Vector2(Rules.vec(weld_left_turn)) * body.size.x * 0.28
		var weld_right_side := center + Vector2(Rules.vec(weld_right_turn)) * body.size.x * 0.28
		_arrow(weld_left_side, weld_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(weld_mark.r, weld_mark.g, weld_mark.b, alpha))
		_arrow(weld_right_side, weld_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(weld_mark.r, weld_mark.g, weld_mark.b, alpha))
	elif kind == Rules.Kind.BRAZING:
		var braze_mark := Color("d87848")
		var braze_right_turn := Rules.right(dir)
		var braze_left_turn := Rules.left(dir)
		var braze_right_side := center + Vector2(Rules.vec(braze_right_turn)) * body.size.x * 0.28
		var braze_left_side := center + Vector2(Rules.vec(braze_left_turn)) * body.size.x * 0.28
		_arrow(braze_right_side, braze_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(braze_mark.r, braze_mark.g, braze_mark.b, alpha))
		_arrow(braze_left_side, braze_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(braze_mark.r, braze_mark.g, braze_mark.b, alpha))
	elif kind == Rules.Kind.SOLDERING:
		var solder_mark := Color("8eb4c4")
		var solder_forward_turn := dir
		var solder_behind_turn := Rules.opposite(dir)
		var solder_forward_side := center + Vector2(Rules.vec(solder_forward_turn)) * body.size.x * 0.28
		var solder_behind_side := center + Vector2(Rules.vec(solder_behind_turn)) * body.size.x * 0.28
		_arrow(solder_forward_side, solder_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(solder_mark.r, solder_mark.g, solder_mark.b, alpha))
		_arrow(solder_behind_side, solder_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(solder_mark.r, solder_mark.g, solder_mark.b, alpha))
	elif kind == Rules.Kind.TEMPERING:
		var temper_mark := Color("c6b07a")
		var temper_behind_turn := Rules.opposite(dir)
		var temper_forward_turn := dir
		var temper_behind_side := center + Vector2(Rules.vec(temper_behind_turn)) * body.size.x * 0.28
		var temper_forward_side := center + Vector2(Rules.vec(temper_forward_turn)) * body.size.x * 0.28
		_arrow(temper_behind_side, temper_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(temper_mark.r, temper_mark.g, temper_mark.b, alpha))
		_arrow(temper_forward_side, temper_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(temper_mark.r, temper_mark.g, temper_mark.b, alpha))
	elif kind == Rules.Kind.ANNEALING:
		var anneal_mark := Color("9d8ec4")
		var anneal_right_turn := Rules.right(dir)
		var anneal_forward_turn := dir
		var anneal_right_side := center + Vector2(Rules.vec(anneal_right_turn)) * body.size.x * 0.28
		var anneal_forward_side := center + Vector2(Rules.vec(anneal_forward_turn)) * body.size.x * 0.28
		_arrow(anneal_right_side, anneal_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(anneal_mark.r, anneal_mark.g, anneal_mark.b, alpha))
		_arrow(anneal_forward_side, anneal_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(anneal_mark.r, anneal_mark.g, anneal_mark.b, alpha))
	elif kind == Rules.Kind.NORMALIZING:
		var norm_mark := Color("c48a9d")
		var norm_behind_turn := Rules.opposite(dir)
		var norm_right_turn := Rules.right(dir)
		var norm_behind_side := center + Vector2(Rules.vec(norm_behind_turn)) * body.size.x * 0.28
		var norm_right_side := center + Vector2(Rules.vec(norm_right_turn)) * body.size.x * 0.28
		_arrow(norm_behind_side, norm_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(norm_mark.r, norm_mark.g, norm_mark.b, alpha))
		_arrow(norm_right_side, norm_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(norm_mark.r, norm_mark.g, norm_mark.b, alpha))
	elif kind == Rules.Kind.QUENCHING:
		var quench_mark := Color("7dcaa5")
		var quench_left_turn := Rules.left(dir)
		var quench_behind_turn := Rules.opposite(dir)
		var quench_left_side := center + Vector2(Rules.vec(quench_left_turn)) * body.size.x * 0.28
		var quench_behind_side := center + Vector2(Rules.vec(quench_behind_turn)) * body.size.x * 0.28
		_arrow(quench_left_side, quench_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(quench_mark.r, quench_mark.g, quench_mark.b, alpha))
		_arrow(quench_behind_side, quench_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(quench_mark.r, quench_mark.g, quench_mark.b, alpha))
	elif kind == Rules.Kind.CARBURIZING:
		var carb_mark := Color("d28a6a")
		var carb_forward_turn := dir
		var carb_left_turn := Rules.left(dir)
		var carb_forward_side := center + Vector2(Rules.vec(carb_forward_turn)) * body.size.x * 0.28
		var carb_left_side := center + Vector2(Rules.vec(carb_left_turn)) * body.size.x * 0.28
		_arrow(carb_forward_side, carb_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(carb_mark.r, carb_mark.g, carb_mark.b, alpha))
		_arrow(carb_left_side, carb_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(carb_mark.r, carb_mark.g, carb_mark.b, alpha))
	elif kind == Rules.Kind.NITRIDING:
		var nit_mark := Color("9ec4b0")
		var nit_right_turn := Rules.right(dir)
		var nit_forward_turn := dir
		var nit_right_side := center + Vector2(Rules.vec(nit_right_turn)) * body.size.x * 0.28
		var nit_forward_side := center + Vector2(Rules.vec(nit_forward_turn)) * body.size.x * 0.28
		_arrow(nit_right_side, nit_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(nit_mark.r, nit_mark.g, nit_mark.b, alpha))
		_arrow(nit_forward_side, nit_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(nit_mark.r, nit_mark.g, nit_mark.b, alpha))
	elif kind == Rules.Kind.SPHEROIDIZING:
		var sph_mark := Color("c4b07a")
		var sph_behind_turn := Rules.opposite(dir)
		var sph_right_turn := Rules.right(dir)
		var sph_behind_side := center + Vector2(Rules.vec(sph_behind_turn)) * body.size.x * 0.28
		var sph_right_side := center + Vector2(Rules.vec(sph_right_turn)) * body.size.x * 0.28
		_arrow(sph_behind_side, sph_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sph_mark.r, sph_mark.g, sph_mark.b, alpha))
		_arrow(sph_right_side, sph_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sph_mark.r, sph_mark.g, sph_mark.b, alpha))
	elif kind == Rules.Kind.AUSTEMPERING:
		var aus_mark := Color("7aa0c4")
		var aus_left_turn := Rules.left(dir)
		var aus_behind_turn := Rules.opposite(dir)
		var aus_left_side := center + Vector2(Rules.vec(aus_left_turn)) * body.size.x * 0.28
		var aus_behind_side := center + Vector2(Rules.vec(aus_behind_turn)) * body.size.x * 0.28
		_arrow(aus_left_side, aus_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(aus_mark.r, aus_mark.g, aus_mark.b, alpha))
		_arrow(aus_behind_side, aus_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(aus_mark.r, aus_mark.g, aus_mark.b, alpha))
	elif kind == Rules.Kind.MARTEMPERING:
		var mar_mark := Color("c46a7a")
		var mar_forward_turn := dir
		var mar_left_turn := Rules.left(dir)
		var mar_forward_side := center + Vector2(Rules.vec(mar_forward_turn)) * body.size.x * 0.28
		var mar_left_side := center + Vector2(Rules.vec(mar_left_turn)) * body.size.x * 0.28
		_arrow(mar_forward_side, mar_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mar_mark.r, mar_mark.g, mar_mark.b, alpha))
		_arrow(mar_left_side, mar_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mar_mark.r, mar_mark.g, mar_mark.b, alpha))
	elif kind == Rules.Kind.CYANIDING:
		var cya_mark := Color("8fd4c4")
		var cya_right_turn := Rules.right(dir)
		var cya_forward_turn := dir
		var cya_right_side := center + Vector2(Rules.vec(cya_right_turn)) * body.size.x * 0.28
		var cya_forward_side := center + Vector2(Rules.vec(cya_forward_turn)) * body.size.x * 0.28
		_arrow(cya_right_side, cya_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cya_mark.r, cya_mark.g, cya_mark.b, alpha))
		_arrow(cya_forward_side, cya_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cya_mark.r, cya_mark.g, cya_mark.b, alpha))
	elif kind == Rules.Kind.CARBONITRIDING:
		var carb_mark := Color("e2c27a")
		var carb_behind_turn := Rules.opposite(dir)
		var carb_right_turn := Rules.right(dir)
		var carb_behind_side := center + Vector2(Rules.vec(carb_behind_turn)) * body.size.x * 0.28
		var carb_right_side := center + Vector2(Rules.vec(carb_right_turn)) * body.size.x * 0.28
		_arrow(carb_behind_side, carb_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(carb_mark.r, carb_mark.g, carb_mark.b, alpha))
		_arrow(carb_right_side, carb_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(carb_mark.r, carb_mark.g, carb_mark.b, alpha))
	elif kind == Rules.Kind.BORIDING:
		var bor_mark := Color("b7c4a1")
		var bor_forward_turn := dir
		var bor_right_turn := Rules.right(dir)
		var bor_forward_side := center + Vector2(Rules.vec(bor_forward_turn)) * body.size.x * 0.28
		var bor_right_side := center + Vector2(Rules.vec(bor_right_turn)) * body.size.x * 0.28
		_arrow(bor_forward_side, bor_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bor_mark.r, bor_mark.g, bor_mark.b, alpha))
		_arrow(bor_right_side, bor_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bor_mark.r, bor_mark.g, bor_mark.b, alpha))
	elif kind == Rules.Kind.SHERARDIZING:
		var shr_mark := Color("e0b07a")
		var shr_forward_turn := dir
		var shr_right_turn := Rules.right(dir)
		var shr_forward_side := center + Vector2(Rules.vec(shr_forward_turn)) * body.size.x * 0.28
		var shr_right_side := center + Vector2(Rules.vec(shr_right_turn)) * body.size.x * 0.28
		_arrow(shr_forward_side, shr_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(shr_mark.r, shr_mark.g, shr_mark.b, alpha))
		_arrow(shr_right_side, shr_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(shr_mark.r, shr_mark.g, shr_mark.b, alpha))
	elif kind == Rules.Kind.CALORIZING:
		var cal_mark := Color("d0a0e8")
		var cal_forward_turn := dir
		var cal_right_turn := Rules.right(dir)
		var cal_forward_side := center + Vector2(Rules.vec(cal_forward_turn)) * body.size.x * 0.28
		var cal_right_side := center + Vector2(Rules.vec(cal_right_turn)) * body.size.x * 0.28
		_arrow(cal_forward_side, cal_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cal_mark.r, cal_mark.g, cal_mark.b, alpha))
		_arrow(cal_right_side, cal_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cal_mark.r, cal_mark.g, cal_mark.b, alpha))
	elif kind == Rules.Kind.CHROMIZING:
		var chm_mark := Color("c5d4e4")
		var chm_forward_turn := dir
		var chm_right_turn := Rules.right(dir)
		var chm_forward_side := center + Vector2(Rules.vec(chm_forward_turn)) * body.size.x * 0.28
		var chm_right_side := center + Vector2(Rules.vec(chm_right_turn)) * body.size.x * 0.28
		_arrow(chm_forward_side, chm_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(chm_mark.r, chm_mark.g, chm_mark.b, alpha))
		_arrow(chm_right_side, chm_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(chm_mark.r, chm_mark.g, chm_mark.b, alpha))
	elif kind == Rules.Kind.ALUMINIZING:
		var alu_mark := Color("e8b89a")
		var alu_left_turn := Rules.left(dir)
		var alu_behind_turn := Rules.opposite(dir)
		var alu_left_side := center + Vector2(Rules.vec(alu_left_turn)) * body.size.x * 0.28
		var alu_behind_side := center + Vector2(Rules.vec(alu_behind_turn)) * body.size.x * 0.28
		_arrow(alu_left_side, alu_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(alu_mark.r, alu_mark.g, alu_mark.b, alpha))
		_arrow(alu_behind_side, alu_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(alu_mark.r, alu_mark.g, alu_mark.b, alpha))
	elif kind == Rules.Kind.SILICONIZING:
		var sil_mark := Color("d7b48a")
		var sil_forward_turn := dir
		var sil_left_turn := Rules.left(dir)
		var sil_forward_side := center + Vector2(Rules.vec(sil_forward_turn)) * body.size.x * 0.28
		var sil_left_side := center + Vector2(Rules.vec(sil_left_turn)) * body.size.x * 0.28
		_arrow(sil_forward_side, sil_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sil_mark.r, sil_mark.g, sil_mark.b, alpha))
		_arrow(sil_left_side, sil_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sil_mark.r, sil_mark.g, sil_mark.b, alpha))
	elif kind == Rules.Kind.VANADIZING:
		var van_mark := Color("b7d4c4")
		var van_right_turn := Rules.right(dir)
		var van_forward_turn := dir
		var van_right_side := center + Vector2(Rules.vec(van_right_turn)) * body.size.x * 0.28
		var van_forward_side := center + Vector2(Rules.vec(van_forward_turn)) * body.size.x * 0.28
		_arrow(van_right_side, van_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(van_mark.r, van_mark.g, van_mark.b, alpha))
		_arrow(van_forward_side, van_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(van_mark.r, van_mark.g, van_mark.b, alpha))
	elif kind == Rules.Kind.TITANIZING:
		var tit_mark := Color("c9b7d4")
		var tit_behind_turn := Rules.opposite(dir)
		var tit_right_turn := Rules.right(dir)
		var tit_behind_side := center + Vector2(Rules.vec(tit_behind_turn)) * body.size.x * 0.28
		var tit_right_side := center + Vector2(Rules.vec(tit_right_turn)) * body.size.x * 0.28
		_arrow(tit_behind_side, tit_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tit_mark.r, tit_mark.g, tit_mark.b, alpha))
		_arrow(tit_right_side, tit_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tit_mark.r, tit_mark.g, tit_mark.b, alpha))
	elif kind == Rules.Kind.NIOBIZING:
		var nio_mark := Color("b8c4e8")
		var nio_left_turn := Rules.left(dir)
		var nio_behind_turn := Rules.opposite(dir)
		var nio_left_side := center + Vector2(Rules.vec(nio_left_turn)) * body.size.x * 0.28
		var nio_behind_side := center + Vector2(Rules.vec(nio_behind_turn)) * body.size.x * 0.28
		_arrow(nio_left_side, nio_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(nio_mark.r, nio_mark.g, nio_mark.b, alpha))
		_arrow(nio_behind_side, nio_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(nio_mark.r, nio_mark.g, nio_mark.b, alpha))
	elif kind == Rules.Kind.STANNIZING:
		var sta_mark := Color("d8c4a4")
		var sta_forward_turn := dir
		var sta_left_turn := Rules.left(dir)
		var sta_forward_side := center + Vector2(Rules.vec(sta_forward_turn)) * body.size.x * 0.28
		var sta_left_side := center + Vector2(Rules.vec(sta_left_turn)) * body.size.x * 0.28
		_arrow(sta_forward_side, sta_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sta_mark.r, sta_mark.g, sta_mark.b, alpha))
		_arrow(sta_left_side, sta_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sta_mark.r, sta_mark.g, sta_mark.b, alpha))
	elif kind == Rules.Kind.ZIRCONIZING:
		var zir_mark := Color("c4d4a8")
		var zir_right_turn := Rules.right(dir)
		var zir_forward_turn := dir
		var zir_right_side := center + Vector2(Rules.vec(zir_right_turn)) * body.size.x * 0.28
		var zir_forward_side := center + Vector2(Rules.vec(zir_forward_turn)) * body.size.x * 0.28
		_arrow(zir_right_side, zir_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(zir_mark.r, zir_mark.g, zir_mark.b, alpha))
		_arrow(zir_forward_side, zir_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(zir_mark.r, zir_mark.g, zir_mark.b, alpha))
	elif kind == Rules.Kind.MANGANIZING:
		var man_mark := Color("e7c9a2")
		var man_behind_turn := Rules.opposite(dir)
		var man_right_turn := Rules.right(dir)
		var man_behind_side := center + Vector2(Rules.vec(man_behind_turn)) * body.size.x * 0.28
		var man_right_side := center + Vector2(Rules.vec(man_right_turn)) * body.size.x * 0.28
		_arrow(man_behind_side, man_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(man_mark.r, man_mark.g, man_mark.b, alpha))
		_arrow(man_right_side, man_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(man_mark.r, man_mark.g, man_mark.b, alpha))
	elif kind == Rules.Kind.MOLYBDENIZING:
		var mol_mark := Color("c8e6d8")
		var mol_left_turn := Rules.left(dir)
		var mol_behind_turn := Rules.opposite(dir)
		var mol_left_side := center + Vector2(Rules.vec(mol_left_turn)) * body.size.x * 0.28
		var mol_behind_side := center + Vector2(Rules.vec(mol_behind_turn)) * body.size.x * 0.28
		_arrow(mol_left_side, mol_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mol_mark.r, mol_mark.g, mol_mark.b, alpha))
		_arrow(mol_behind_side, mol_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mol_mark.r, mol_mark.g, mol_mark.b, alpha))
	elif kind == Rules.Kind.PHOSPHATIZING:
		var pho_mark := Color("e6d4c8")
		var pho_forward_turn := dir
		var pho_left_turn := Rules.left(dir)
		var pho_forward_side := center + Vector2(Rules.vec(pho_forward_turn)) * body.size.x * 0.28
		var pho_left_side := center + Vector2(Rules.vec(pho_left_turn)) * body.size.x * 0.28
		_arrow(pho_forward_side, pho_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pho_mark.r, pho_mark.g, pho_mark.b, alpha))
		_arrow(pho_left_side, pho_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pho_mark.r, pho_mark.g, pho_mark.b, alpha))
	elif kind == Rules.Kind.PLATINIZING:
		var pla_mark := Color("c8d4e6")
		var pla_right_turn := Rules.right(dir)
		var pla_forward_turn := dir
		var pla_right_side := center + Vector2(Rules.vec(pla_right_turn)) * body.size.x * 0.28
		var pla_forward_side := center + Vector2(Rules.vec(pla_forward_turn)) * body.size.x * 0.28
		_arrow(pla_right_side, pla_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pla_mark.r, pla_mark.g, pla_mark.b, alpha))
		_arrow(pla_forward_side, pla_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pla_mark.r, pla_mark.g, pla_mark.b, alpha))
	elif kind == Rules.Kind.PALLADIZING:
		var pal_mark := Color("d4e6c8")
		var pal_behind_turn := Rules.opposite(dir)
		var pal_right_turn := Rules.right(dir)
		var pal_behind_side := center + Vector2(Rules.vec(pal_behind_turn)) * body.size.x * 0.28
		var pal_right_side := center + Vector2(Rules.vec(pal_right_turn)) * body.size.x * 0.28
		_arrow(pal_behind_side, pal_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pal_mark.r, pal_mark.g, pal_mark.b, alpha))
		_arrow(pal_right_side, pal_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pal_mark.r, pal_mark.g, pal_mark.b, alpha))
	elif kind == Rules.Kind.COBALTIZING:
		var cob_mark := Color("e0c8e6")
		var cob_left_turn := Rules.left(dir)
		var cob_behind_turn := Rules.opposite(dir)
		var cob_left_side := center + Vector2(Rules.vec(cob_left_turn)) * body.size.x * 0.28
		var cob_behind_side := center + Vector2(Rules.vec(cob_behind_turn)) * body.size.x * 0.28
		_arrow(cob_left_side, cob_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cob_mark.r, cob_mark.g, cob_mark.b, alpha))
		_arrow(cob_behind_side, cob_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cob_mark.r, cob_mark.g, cob_mark.b, alpha))
	elif kind == Rules.Kind.BORONIZING:
		var bor_mark := Color("c8e0e6")
		var bor_forward_turn := dir
		var bor_left_turn := Rules.left(dir)
		var bor_forward_side := center + Vector2(Rules.vec(bor_forward_turn)) * body.size.x * 0.28
		var bor_left_side := center + Vector2(Rules.vec(bor_left_turn)) * body.size.x * 0.28
		_arrow(bor_forward_side, bor_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bor_mark.r, bor_mark.g, bor_mark.b, alpha))
		_arrow(bor_left_side, bor_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bor_mark.r, bor_mark.g, bor_mark.b, alpha))
	elif kind == Rules.Kind.TANTALIZING:
		var tant_mark := Color("e6e0c8")
		var tant_right_turn := Rules.right(dir)
		var tant_forward_turn := dir
		var tant_right_side := center + Vector2(Rules.vec(tant_right_turn)) * body.size.x * 0.28
		var tant_forward_side := center + Vector2(Rules.vec(tant_forward_turn)) * body.size.x * 0.28
		_arrow(tant_right_side, tant_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tant_mark.r, tant_mark.g, tant_mark.b, alpha))
		_arrow(tant_forward_side, tant_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tant_mark.r, tant_mark.g, tant_mark.b, alpha))
	elif kind == Rules.Kind.BERYLLIZING:
		var bery_mark := Color("c4e8dc")
		var bery_behind_turn := Rules.opposite(dir)
		var bery_right_turn := Rules.right(dir)
		var bery_behind_side := center + Vector2(Rules.vec(bery_behind_turn)) * body.size.x * 0.28
		var bery_right_side := center + Vector2(Rules.vec(bery_right_turn)) * body.size.x * 0.28
		_arrow(bery_behind_side, bery_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bery_mark.r, bery_mark.g, bery_mark.b, alpha))
		_arrow(bery_right_side, bery_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bery_mark.r, bery_mark.g, bery_mark.b, alpha))
	elif kind == Rules.Kind.BERYLIZING:
		var beryl_mark := Color("e6dcc8")
		var beryl_left_turn := Rules.left(dir)
		var beryl_behind_turn := Rules.opposite(dir)
		var beryl_left_side := center + Vector2(Rules.vec(beryl_left_turn)) * body.size.x * 0.28
		var beryl_behind_side := center + Vector2(Rules.vec(beryl_behind_turn)) * body.size.x * 0.28
		_arrow(beryl_left_side, beryl_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(beryl_mark.r, beryl_mark.g, beryl_mark.b, alpha))
		_arrow(beryl_behind_side, beryl_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(beryl_mark.r, beryl_mark.g, beryl_mark.b, alpha))
	elif kind == Rules.Kind.IRIDIZING:
		var irid_mark := Color("dcc8e6")
		var irid_forward_turn := dir
		var irid_left_turn := Rules.left(dir)
		var irid_forward_side := center + Vector2(Rules.vec(irid_forward_turn)) * body.size.x * 0.28
		var irid_left_side := center + Vector2(Rules.vec(irid_left_turn)) * body.size.x * 0.28
		_arrow(irid_forward_side, irid_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(irid_mark.r, irid_mark.g, irid_mark.b, alpha))
		_arrow(irid_left_side, irid_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(irid_mark.r, irid_mark.g, irid_mark.b, alpha))
	elif kind == Rules.Kind.PARKERIZING:
		var park_mark := Color("c8dce6")
		var park_right_turn := Rules.right(dir)
		var park_forward_turn := dir
		var park_right_side := center + Vector2(Rules.vec(park_right_turn)) * body.size.x * 0.28
		var park_forward_side := center + Vector2(Rules.vec(park_forward_turn)) * body.size.x * 0.28
		_arrow(park_right_side, park_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(park_mark.r, park_mark.g, park_mark.b, alpha))
		_arrow(park_forward_side, park_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(park_mark.r, park_mark.g, park_mark.b, alpha))
	elif kind == Rules.Kind.GALVANIZING:
		var galv_mark := Color("e8c4d4")
		var galv_behind_turn := Rules.opposite(dir)
		var galv_right_turn := Rules.right(dir)
		var galv_behind_side := center + Vector2(Rules.vec(galv_behind_turn)) * body.size.x * 0.28
		var galv_right_side := center + Vector2(Rules.vec(galv_right_turn)) * body.size.x * 0.28
		_arrow(galv_behind_side, galv_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(galv_mark.r, galv_mark.g, galv_mark.b, alpha))
		_arrow(galv_right_side, galv_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(galv_mark.r, galv_mark.g, galv_mark.b, alpha))
	elif kind == Rules.Kind.SULPHIDIZING:
		var sulph_mark := Color("e4d4c8")
		var sulph_left_turn := Rules.left(dir)
		var sulph_behind_turn := Rules.opposite(dir)
		var sulph_left_side := center + Vector2(Rules.vec(sulph_left_turn)) * body.size.x * 0.28
		var sulph_behind_side := center + Vector2(Rules.vec(sulph_behind_turn)) * body.size.x * 0.28
		_arrow(sulph_left_side, sulph_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sulph_mark.r, sulph_mark.g, sulph_mark.b, alpha))
		_arrow(sulph_behind_side, sulph_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sulph_mark.r, sulph_mark.g, sulph_mark.b, alpha))
	elif kind == Rules.Kind.RUTHENIZING:
		var ruth_mark := Color("c8e4d4")
		var ruth_forward_turn := dir
		var ruth_left_turn := Rules.left(dir)
		var ruth_forward_side := center + Vector2(Rules.vec(ruth_forward_turn)) * body.size.x * 0.28
		var ruth_left_side := center + Vector2(Rules.vec(ruth_left_turn)) * body.size.x * 0.28
		_arrow(ruth_forward_side, ruth_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ruth_mark.r, ruth_mark.g, ruth_mark.b, alpha))
		_arrow(ruth_left_side, ruth_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ruth_mark.r, ruth_mark.g, ruth_mark.b, alpha))
	elif kind == Rules.Kind.ANODIZING:
		var anod_mark := Color("dce8c4")
		var anod_right_turn := Rules.right(dir)
		var anod_forward_turn := dir
		var anod_right_side := center + Vector2(Rules.vec(anod_right_turn)) * body.size.x * 0.28
		var anod_forward_side := center + Vector2(Rules.vec(anod_forward_turn)) * body.size.x * 0.28
		_arrow(anod_right_side, anod_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(anod_mark.r, anod_mark.g, anod_mark.b, alpha))
		_arrow(anod_forward_side, anod_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(anod_mark.r, anod_mark.g, anod_mark.b, alpha))
	elif kind == Rules.Kind.OXIDIZING:
		var oxid_mark := Color("e8e4c4")
		var oxid_behind_turn := Rules.opposite(dir)
		var oxid_right_turn := Rules.right(dir)
		var oxid_behind_side := center + Vector2(Rules.vec(oxid_behind_turn)) * body.size.x * 0.28
		var oxid_right_side := center + Vector2(Rules.vec(oxid_right_turn)) * body.size.x * 0.28
		_arrow(oxid_behind_side, oxid_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(oxid_mark.r, oxid_mark.g, oxid_mark.b, alpha))
		_arrow(oxid_right_side, oxid_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(oxid_mark.r, oxid_mark.g, oxid_mark.b, alpha))
	elif kind == Rules.Kind.GRAPHITIZING:
		var graph_mark := Color("c4d8e8")
		var graph_left_turn := Rules.left(dir)
		var graph_behind_turn := Rules.opposite(dir)
		var graph_left_side := center + Vector2(Rules.vec(graph_left_turn)) * body.size.x * 0.28
		var graph_behind_side := center + Vector2(Rules.vec(graph_behind_turn)) * body.size.x * 0.28
		_arrow(graph_left_side, graph_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(graph_mark.r, graph_mark.g, graph_mark.b, alpha))
		_arrow(graph_behind_side, graph_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(graph_mark.r, graph_mark.g, graph_mark.b, alpha))
	elif kind == Rules.Kind.AUSTENITIZING:
		var austen_mark := Color("e4c8dc")
		var austen_forward_turn := dir
		var austen_left_turn := Rules.left(dir)
		var austen_forward_side := center + Vector2(Rules.vec(austen_forward_turn)) * body.size.x * 0.28
		var austen_left_side := center + Vector2(Rules.vec(austen_left_turn)) * body.size.x * 0.28
		_arrow(austen_forward_side, austen_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(austen_mark.r, austen_mark.g, austen_mark.b, alpha))
		_arrow(austen_left_side, austen_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(austen_mark.r, austen_mark.g, austen_mark.b, alpha))
	elif kind == Rules.Kind.HOMOGENIZING:
		var homo_mark := Color("d4e4c8")
		var homo_right_turn := Rules.right(dir)
		var homo_forward_turn := dir
		var homo_right_side := center + Vector2(Rules.vec(homo_right_turn)) * body.size.x * 0.28
		var homo_forward_side := center + Vector2(Rules.vec(homo_forward_turn)) * body.size.x * 0.28
		_arrow(homo_right_side, homo_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(homo_mark.r, homo_mark.g, homo_mark.b, alpha))
		_arrow(homo_forward_side, homo_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(homo_mark.r, homo_mark.g, homo_mark.b, alpha))
	elif kind == Rules.Kind.CADMIZING:
		var cadm_mark := Color("c8e8e0")
		var cadm_behind_turn := Rules.opposite(dir)
		var cadm_right_turn := Rules.right(dir)
		var cadm_behind_side := center + Vector2(Rules.vec(cadm_behind_turn)) * body.size.x * 0.28
		var cadm_right_side := center + Vector2(Rules.vec(cadm_right_turn)) * body.size.x * 0.28
		_arrow(cadm_behind_side, cadm_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cadm_mark.r, cadm_mark.g, cadm_mark.b, alpha))
		_arrow(cadm_right_side, cadm_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cadm_mark.r, cadm_mark.g, cadm_mark.b, alpha))
	elif kind == Rules.Kind.SELENIZING:
		var sel_mark := Color("d4f0e4")
		var sel_left_turn := Rules.left(dir)
		var sel_behind_turn := Rules.opposite(dir)
		var sel_left_side := center + Vector2(Rules.vec(sel_left_turn)) * body.size.x * 0.28
		var sel_behind_side := center + Vector2(Rules.vec(sel_behind_turn)) * body.size.x * 0.28
		_arrow(sel_left_side, sel_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sel_mark.r, sel_mark.g, sel_mark.b, alpha))
		_arrow(sel_behind_side, sel_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sel_mark.r, sel_mark.g, sel_mark.b, alpha))
	elif kind == Rules.Kind.TELLURIZING:
		var tell_mark := Color("c8f0d0")
		var tell_forward_turn := dir
		var tell_left_turn := Rules.left(dir)
		var tell_forward_side := center + Vector2(Rules.vec(tell_forward_turn)) * body.size.x * 0.28
		var tell_left_side := center + Vector2(Rules.vec(tell_left_turn)) * body.size.x * 0.28
		_arrow(tell_forward_side, tell_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tell_mark.r, tell_mark.g, tell_mark.b, alpha))
		_arrow(tell_left_side, tell_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tell_mark.r, tell_mark.g, tell_mark.b, alpha))
	elif kind == Rules.Kind.ARGENTIZING:
		var arg_mark := Color("d8f0c4")
		var arg_right_turn := Rules.right(dir)
		var arg_forward_turn := dir
		var arg_right_side := center + Vector2(Rules.vec(arg_right_turn)) * body.size.x * 0.28
		var arg_forward_side := center + Vector2(Rules.vec(arg_forward_turn)) * body.size.x * 0.28
		_arrow(arg_right_side, arg_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(arg_mark.r, arg_mark.g, arg_mark.b, alpha))
		_arrow(arg_forward_side, arg_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(arg_mark.r, arg_mark.g, arg_mark.b, alpha))
	elif kind == Rules.Kind.AURIZING:
		var aur_mark := Color("f0d4e8")
		var aur_behind_turn := Rules.opposite(dir)
		var aur_right_turn := Rules.right(dir)
		var aur_behind_side := center + Vector2(Rules.vec(aur_behind_turn)) * body.size.x * 0.28
		var aur_right_side := center + Vector2(Rules.vec(aur_right_turn)) * body.size.x * 0.28
		_arrow(aur_behind_side, aur_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(aur_mark.r, aur_mark.g, aur_mark.b, alpha))
		_arrow(aur_right_side, aur_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(aur_mark.r, aur_mark.g, aur_mark.b, alpha))
	elif kind == Rules.Kind.NICKELIZING:
		var nick_mark := Color("f0e4d8")
		var nick_left_turn := Rules.left(dir)
		var nick_behind_turn := Rules.opposite(dir)
		var nick_left_side := center + Vector2(Rules.vec(nick_left_turn)) * body.size.x * 0.28
		var nick_behind_side := center + Vector2(Rules.vec(nick_behind_turn)) * body.size.x * 0.28
		_arrow(nick_left_side, nick_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(nick_mark.r, nick_mark.g, nick_mark.b, alpha))
		_arrow(nick_behind_side, nick_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(nick_mark.r, nick_mark.g, nick_mark.b, alpha))
	elif kind == Rules.Kind.COLUMBIZING:
		var colu_mark := Color("e4f0d8")
		var colu_forward_turn := dir
		var colu_left_turn := Rules.left(dir)
		var colu_forward_side := center + Vector2(Rules.vec(colu_forward_turn)) * body.size.x * 0.28
		var colu_left_side := center + Vector2(Rules.vec(colu_left_turn)) * body.size.x * 0.28
		_arrow(colu_forward_side, colu_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(colu_mark.r, colu_mark.g, colu_mark.b, alpha))
		_arrow(colu_left_side, colu_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(colu_mark.r, colu_mark.g, colu_mark.b, alpha))
	elif kind == Rules.Kind.HAFNIZING:
		var haf_mark := Color("d4e8f0")
		var haf_right_turn := Rules.right(dir)
		var haf_forward_turn := dir
		var haf_right_side := center + Vector2(Rules.vec(haf_right_turn)) * body.size.x * 0.28
		var haf_forward_side := center + Vector2(Rules.vec(haf_forward_turn)) * body.size.x * 0.28
		_arrow(haf_right_side, haf_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(haf_mark.r, haf_mark.g, haf_mark.b, alpha))
		_arrow(haf_forward_side, haf_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(haf_mark.r, haf_mark.g, haf_mark.b, alpha))
	elif kind == Rules.Kind.RHENIZING:
		var rhe_mark := Color("e0f0d8")
		var rhe_behind_turn := Rules.opposite(dir)
		var rhe_right_turn := Rules.right(dir)
		var rhe_behind_side := center + Vector2(Rules.vec(rhe_behind_turn)) * body.size.x * 0.28
		var rhe_right_side := center + Vector2(Rules.vec(rhe_right_turn)) * body.size.x * 0.28
		_arrow(rhe_behind_side, rhe_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rhe_mark.r, rhe_mark.g, rhe_mark.b, alpha))
		_arrow(rhe_right_side, rhe_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rhe_mark.r, rhe_mark.g, rhe_mark.b, alpha))
	elif kind == Rules.Kind.INDIUMIZING:
		var ind_mark := Color("e8d4f0")
		var ind_forward_turn := dir
		var ind_right_turn := Rules.right(dir)
		var ind_forward_side := center + Vector2(Rules.vec(ind_forward_turn)) * body.size.x * 0.28
		var ind_right_side := center + Vector2(Rules.vec(ind_right_turn)) * body.size.x * 0.28
		_arrow(ind_forward_side, ind_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ind_mark.r, ind_mark.g, ind_mark.b, alpha))
		_arrow(ind_right_side, ind_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ind_mark.r, ind_mark.g, ind_mark.b, alpha))
	elif kind == Rules.Kind.ANTIMONIZING:
		var amo_mark := Color("f0d8e4")
		var amo_forward_turn := dir
		var amo_right_turn := Rules.right(dir)
		var amo_forward_side := center + Vector2(Rules.vec(amo_forward_turn)) * body.size.x * 0.28
		var amo_right_side := center + Vector2(Rules.vec(amo_right_turn)) * body.size.x * 0.28
		_arrow(amo_forward_side, amo_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(amo_mark.r, amo_mark.g, amo_mark.b, alpha))
		_arrow(amo_right_side, amo_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(amo_mark.r, amo_mark.g, amo_mark.b, alpha))
	elif kind == Rules.Kind.BISMUTHIZING:
		var bmu_mark := Color("f0e8d4")
		var bmu_forward_turn := dir
		var bmu_right_turn := Rules.right(dir)
		var bmu_forward_side := center + Vector2(Rules.vec(bmu_forward_turn)) * body.size.x * 0.28
		var bmu_right_side := center + Vector2(Rules.vec(bmu_right_turn)) * body.size.x * 0.28
		_arrow(bmu_forward_side, bmu_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bmu_mark.r, bmu_mark.g, bmu_mark.b, alpha))
		_arrow(bmu_right_side, bmu_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(bmu_mark.r, bmu_mark.g, bmu_mark.b, alpha))
	elif kind == Rules.Kind.WOLFRAMIZING:
		var wlf_mark := Color("e6d2b8")
		var wlf_forward_turn := dir
		var wlf_right_turn := Rules.right(dir)
		var wlf_forward_side := center + Vector2(Rules.vec(wlf_forward_turn)) * body.size.x * 0.28
		var wlf_right_side := center + Vector2(Rules.vec(wlf_right_turn)) * body.size.x * 0.28
		_arrow(wlf_forward_side, wlf_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(wlf_mark.r, wlf_mark.g, wlf_mark.b, alpha))
		_arrow(wlf_right_side, wlf_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(wlf_mark.r, wlf_mark.g, wlf_mark.b, alpha))
	elif kind == Rules.Kind.TUNGSTENIZING:
		var tng_mark := Color("d4c8a0")
		var tng_left_turn := Rules.left(dir)
		var tng_behind_turn := Rules.opposite(dir)
		var tng_left_side := center + Vector2(Rules.vec(tng_left_turn)) * body.size.x * 0.28
		var tng_behind_side := center + Vector2(Rules.vec(tng_behind_turn)) * body.size.x * 0.28
		_arrow(tng_left_side, tng_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tng_mark.r, tng_mark.g, tng_mark.b, alpha))
		_arrow(tng_behind_side, tng_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tng_mark.r, tng_mark.g, tng_mark.b, alpha))
	elif kind == Rules.Kind.GERMANIZING:
		var ger_mark := Color("c4d0b0")
		var ger_forward_turn := dir
		var ger_left_turn := Rules.left(dir)
		var ger_forward_side := center + Vector2(Rules.vec(ger_forward_turn)) * body.size.x * 0.28
		var ger_left_side := center + Vector2(Rules.vec(ger_left_turn)) * body.size.x * 0.28
		_arrow(ger_forward_side, ger_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ger_mark.r, ger_mark.g, ger_mark.b, alpha))
		_arrow(ger_left_side, ger_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ger_mark.r, ger_mark.g, ger_mark.b, alpha))
	elif kind == Rules.Kind.RHODIZING:
		var rho_mark := Color("c8d4b8")
		var rho_right_turn := Rules.right(dir)
		var rho_forward_turn := dir
		var rho_right_side := center + Vector2(Rules.vec(rho_right_turn)) * body.size.x * 0.28
		var rho_forward_side := center + Vector2(Rules.vec(rho_forward_turn)) * body.size.x * 0.28
		_arrow(rho_right_side, rho_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rho_mark.r, rho_mark.g, rho_mark.b, alpha))
		_arrow(rho_forward_side, rho_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rho_mark.r, rho_mark.g, rho_mark.b, alpha))
	elif kind == Rules.Kind.OSMIZING:
		var osm_mark := Color("c8c0d8")
		var osm_behind_turn := Rules.opposite(dir)
		var osm_right_turn := Rules.right(dir)
		var osm_behind_side := center + Vector2(Rules.vec(osm_behind_turn)) * body.size.x * 0.28
		var osm_right_side := center + Vector2(Rules.vec(osm_right_turn)) * body.size.x * 0.28
		_arrow(osm_behind_side, osm_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(osm_mark.r, osm_mark.g, osm_mark.b, alpha))
		_arrow(osm_right_side, osm_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(osm_mark.r, osm_mark.g, osm_mark.b, alpha))
	elif kind == Rules.Kind.THALLIZING:
		var tha_mark := Color("d4c0a8")
		var tha_left_turn := Rules.left(dir)
		var tha_behind_turn := Rules.opposite(dir)
		var tha_left_side := center + Vector2(Rules.vec(tha_left_turn)) * body.size.x * 0.28
		var tha_behind_side := center + Vector2(Rules.vec(tha_behind_turn)) * body.size.x * 0.28
		_arrow(tha_left_side, tha_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tha_mark.r, tha_mark.g, tha_mark.b, alpha))
		_arrow(tha_behind_side, tha_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tha_mark.r, tha_mark.g, tha_mark.b, alpha))
	elif kind == Rules.Kind.YTTRIZING:
		var ytt_mark := Color("c4b8d8")
		var ytt_forward_turn := dir
		var ytt_left_turn := Rules.left(dir)
		var ytt_forward_side := center + Vector2(Rules.vec(ytt_forward_turn)) * body.size.x * 0.28
		var ytt_left_side := center + Vector2(Rules.vec(ytt_left_turn)) * body.size.x * 0.28
		_arrow(ytt_forward_side, ytt_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ytt_mark.r, ytt_mark.g, ytt_mark.b, alpha))
		_arrow(ytt_left_side, ytt_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ytt_mark.r, ytt_mark.g, ytt_mark.b, alpha))
	elif kind == Rules.Kind.SCANDIZING:
		var sca_mark := Color("d0c8e0")
		var sca_right_turn := Rules.right(dir)
		var sca_forward_turn := dir
		var sca_right_side := center + Vector2(Rules.vec(sca_right_turn)) * body.size.x * 0.28
		var sca_forward_side := center + Vector2(Rules.vec(sca_forward_turn)) * body.size.x * 0.28
		_arrow(sca_right_side, sca_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sca_mark.r, sca_mark.g, sca_mark.b, alpha))
		_arrow(sca_forward_side, sca_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sca_mark.r, sca_mark.g, sca_mark.b, alpha))
	elif kind == Rules.Kind.TECHNETIZING:
		var tec_mark := Color("b8c4d8")
		var tec_behind_turn := Rules.opposite(dir)
		var tec_right_turn := Rules.right(dir)
		var tec_behind_side := center + Vector2(Rules.vec(tec_behind_turn)) * body.size.x * 0.28
		var tec_right_side := center + Vector2(Rules.vec(tec_right_turn)) * body.size.x * 0.28
		_arrow(tec_behind_side, tec_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tec_mark.r, tec_mark.g, tec_mark.b, alpha))
		_arrow(tec_right_side, tec_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(tec_mark.r, tec_mark.g, tec_mark.b, alpha))
	elif kind == Rules.Kind.PROMETHIZING:
		var prm_mark := Color("d4d0c8")
		var prm_left_turn := Rules.left(dir)
		var prm_behind_turn := Rules.opposite(dir)
		var prm_left_side := center + Vector2(Rules.vec(prm_left_turn)) * body.size.x * 0.28
		var prm_behind_side := center + Vector2(Rules.vec(prm_behind_turn)) * body.size.x * 0.28
		_arrow(prm_left_side, prm_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(prm_mark.r, prm_mark.g, prm_mark.b, alpha))
		_arrow(prm_behind_side, prm_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(prm_mark.r, prm_mark.g, prm_mark.b, alpha))
	elif kind == Rules.Kind.LANTHANIZING:
		var lnt_mark := Color("c8d4c0")
		var lnt_forward_turn := dir
		var lnt_left_turn := Rules.left(dir)
		var lnt_forward_side := center + Vector2(Rules.vec(lnt_forward_turn)) * body.size.x * 0.28
		var lnt_left_side := center + Vector2(Rules.vec(lnt_left_turn)) * body.size.x * 0.28
		_arrow(lnt_forward_side, lnt_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(lnt_mark.r, lnt_mark.g, lnt_mark.b, alpha))
		_arrow(lnt_left_side, lnt_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(lnt_mark.r, lnt_mark.g, lnt_mark.b, alpha))
	elif kind == Rules.Kind.CERIZING:
		var cer_mark := Color("e4d2a8")
		var cer_right_turn := Rules.right(dir)
		var cer_forward_turn := dir
		var cer_right_side := center + Vector2(Rules.vec(cer_right_turn)) * body.size.x * 0.28
		var cer_forward_side := center + Vector2(Rules.vec(cer_forward_turn)) * body.size.x * 0.28
		_arrow(cer_right_side, cer_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cer_mark.r, cer_mark.g, cer_mark.b, alpha))
		_arrow(cer_forward_side, cer_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(cer_mark.r, cer_mark.g, cer_mark.b, alpha))
	elif kind == Rules.Kind.PRASEODYMIZING:
		var pra_mark := Color("c4e0cc")
		var pra_behind_turn := Rules.opposite(dir)
		var pra_right_turn := Rules.right(dir)
		var pra_behind_side := center + Vector2(Rules.vec(pra_behind_turn)) * body.size.x * 0.28
		var pra_right_side := center + Vector2(Rules.vec(pra_right_turn)) * body.size.x * 0.28
		_arrow(pra_behind_side, pra_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pra_mark.r, pra_mark.g, pra_mark.b, alpha))
		_arrow(pra_right_side, pra_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pra_mark.r, pra_mark.g, pra_mark.b, alpha))
	elif kind == Rules.Kind.NEODYMIZING:
		var neo_mark := Color("d8c4e0")
		var neo_left_turn := Rules.left(dir)
		var neo_behind_turn := Rules.opposite(dir)
		var neo_left_side := center + Vector2(Rules.vec(neo_left_turn)) * body.size.x * 0.28
		var neo_behind_side := center + Vector2(Rules.vec(neo_behind_turn)) * body.size.x * 0.28
		_arrow(neo_left_side, neo_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(neo_mark.r, neo_mark.g, neo_mark.b, alpha))
		_arrow(neo_behind_side, neo_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(neo_mark.r, neo_mark.g, neo_mark.b, alpha))
	elif kind == Rules.Kind.SAMARIZING:
		var sam_mark := Color("d4c8b0")
		var sam_forward_turn := dir
		var sam_left_turn := Rules.left(dir)
		var sam_forward_side := center + Vector2(Rules.vec(sam_forward_turn)) * body.size.x * 0.28
		var sam_left_side := center + Vector2(Rules.vec(sam_left_turn)) * body.size.x * 0.28
		_arrow(sam_forward_side, sam_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sam_mark.r, sam_mark.g, sam_mark.b, alpha))
		_arrow(sam_left_side, sam_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(sam_mark.r, sam_mark.g, sam_mark.b, alpha))
	elif kind == Rules.Kind.EUROPIZING:
		var eur_mark := Color("e8dcc0")
		var eur_right_turn := Rules.right(dir)
		var eur_forward_turn := dir
		var eur_right_side := center + Vector2(Rules.vec(eur_right_turn)) * body.size.x * 0.28
		var eur_forward_side := center + Vector2(Rules.vec(eur_forward_turn)) * body.size.x * 0.28
		_arrow(eur_right_side, eur_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(eur_mark.r, eur_mark.g, eur_mark.b, alpha))
		_arrow(eur_forward_side, eur_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(eur_mark.r, eur_mark.g, eur_mark.b, alpha))
	elif kind == Rules.Kind.GADOLINIZING:
		var gad_mark := Color("d8e0c4")
		var gad_behind_turn := Rules.opposite(dir)
		var gad_right_turn := Rules.right(dir)
		var gad_behind_side := center + Vector2(Rules.vec(gad_behind_turn)) * body.size.x * 0.28
		var gad_right_side := center + Vector2(Rules.vec(gad_right_turn)) * body.size.x * 0.28
		_arrow(gad_behind_side, gad_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(gad_mark.r, gad_mark.g, gad_mark.b, alpha))
		_arrow(gad_right_side, gad_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(gad_mark.r, gad_mark.g, gad_mark.b, alpha))
	elif kind == Rules.Kind.TERBIZING:
		var ter_mark := Color("e0d4c4")
		var ter_left_turn := Rules.left(dir)
		var ter_behind_turn := Rules.opposite(dir)
		var ter_left_side := center + Vector2(Rules.vec(ter_left_turn)) * body.size.x * 0.28
		var ter_behind_side := center + Vector2(Rules.vec(ter_behind_turn)) * body.size.x * 0.28
		_arrow(ter_left_side, ter_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ter_mark.r, ter_mark.g, ter_mark.b, alpha))
		_arrow(ter_behind_side, ter_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ter_mark.r, ter_mark.g, ter_mark.b, alpha))
	elif kind == Rules.Kind.DYSPROSIZING:
		var dys_mark := Color("d0d4c8")
		var dys_forward_turn := dir
		var dys_left_turn := Rules.left(dir)
		var dys_forward_side := center + Vector2(Rules.vec(dys_forward_turn)) * body.size.x * 0.28
		var dys_left_side := center + Vector2(Rules.vec(dys_left_turn)) * body.size.x * 0.28
		_arrow(dys_forward_side, dys_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(dys_mark.r, dys_mark.g, dys_mark.b, alpha))
		_arrow(dys_left_side, dys_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(dys_mark.r, dys_mark.g, dys_mark.b, alpha))
	elif kind == Rules.Kind.HOLMIZING:
		var hol_mark := Color("dce4d0")
		var hol_right_turn := Rules.right(dir)
		var hol_forward_turn := dir
		var hol_right_side := center + Vector2(Rules.vec(hol_right_turn)) * body.size.x * 0.28
		var hol_forward_side := center + Vector2(Rules.vec(hol_forward_turn)) * body.size.x * 0.28
		_arrow(hol_right_side, hol_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(hol_mark.r, hol_mark.g, hol_mark.b, alpha))
		_arrow(hol_forward_side, hol_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(hol_mark.r, hol_mark.g, hol_mark.b, alpha))
	elif kind == Rules.Kind.ERBIZING:
		var erb_mark := Color("d4e0cc")
		var erb_behind_turn := Rules.opposite(dir)
		var erb_right_turn := Rules.right(dir)
		var erb_behind_side := center + Vector2(Rules.vec(erb_behind_turn)) * body.size.x * 0.28
		var erb_right_side := center + Vector2(Rules.vec(erb_right_turn)) * body.size.x * 0.28
		_arrow(erb_behind_side, erb_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(erb_mark.r, erb_mark.g, erb_mark.b, alpha))
		_arrow(erb_right_side, erb_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(erb_mark.r, erb_mark.g, erb_mark.b, alpha))
	elif kind == Rules.Kind.YTTERBIZING:
		var ytt_mark := Color("c8d0d4")
		var ytt_forward_turn := dir
		var ytt_left_turn := Rules.left(dir)
		var ytt_forward_side := center + Vector2(Rules.vec(ytt_forward_turn)) * body.size.x * 0.28
		var ytt_left_side := center + Vector2(Rules.vec(ytt_left_turn)) * body.size.x * 0.28
		_arrow(ytt_forward_side, ytt_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ytt_mark.r, ytt_mark.g, ytt_mark.b, alpha))
		_arrow(ytt_left_side, ytt_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ytt_mark.r, ytt_mark.g, ytt_mark.b, alpha))
	elif kind == Rules.Kind.LUTETIZING:
		var lut_mark := Color("d0dce4")
		var lut_right_turn := Rules.right(dir)
		var lut_forward_turn := dir
		var lut_right_side := center + Vector2(Rules.vec(lut_right_turn)) * body.size.x * 0.28
		var lut_forward_side := center + Vector2(Rules.vec(lut_forward_turn)) * body.size.x * 0.28
		_arrow(lut_right_side, lut_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(lut_mark.r, lut_mark.g, lut_mark.b, alpha))
		_arrow(lut_forward_side, lut_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(lut_mark.r, lut_mark.g, lut_mark.b, alpha))
	elif kind == Rules.Kind.MERCURIZING:
		var mer_mark := Color("d8d4cc")
		var mer_behind_turn := Rules.opposite(dir)
		var mer_right_turn := Rules.right(dir)
		var mer_behind_side := center + Vector2(Rules.vec(mer_behind_turn)) * body.size.x * 0.28
		var mer_right_side := center + Vector2(Rules.vec(mer_right_turn)) * body.size.x * 0.28
		_arrow(mer_behind_side, mer_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mer_mark.r, mer_mark.g, mer_mark.b, alpha))
		_arrow(mer_right_side, mer_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(mer_mark.r, mer_mark.g, mer_mark.b, alpha))
	elif kind == Rules.Kind.THULIZING:
		var thu_mark := Color("e4d8c8")
		var thu_left_turn := Rules.left(dir)
		var thu_behind_turn := Rules.opposite(dir)
		var thu_left_side := center + Vector2(Rules.vec(thu_left_turn)) * body.size.x * 0.28
		var thu_behind_side := center + Vector2(Rules.vec(thu_behind_turn)) * body.size.x * 0.28
		_arrow(thu_left_side, thu_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(thu_mark.r, thu_mark.g, thu_mark.b, alpha))
		_arrow(thu_behind_side, thu_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(thu_mark.r, thu_mark.g, thu_mark.b, alpha))
	elif kind == Rules.Kind.LEADIZING:
		var lea_mark := Color("d8d0c4")
		var lea_left_turn := Rules.left(dir)
		var lea_behind_turn := Rules.opposite(dir)
		var lea_left_side := center + Vector2(Rules.vec(lea_left_turn)) * body.size.x * 0.28
		var lea_behind_side := center + Vector2(Rules.vec(lea_behind_turn)) * body.size.x * 0.28
		_arrow(lea_left_side, lea_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(lea_mark.r, lea_mark.g, lea_mark.b, alpha))
		_arrow(lea_behind_side, lea_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(lea_mark.r, lea_mark.g, lea_mark.b, alpha))
	elif kind == Rules.Kind.ASTATINIZING:
		var ast_mark := Color("d8dce0")
		var ast_right_turn := Rules.right(dir)
		var ast_forward_turn := dir
		var ast_right_side := center + Vector2(Rules.vec(ast_right_turn)) * body.size.x * 0.28
		var ast_forward_side := center + Vector2(Rules.vec(ast_forward_turn)) * body.size.x * 0.28
		_arrow(ast_right_side, ast_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ast_mark.r, ast_mark.g, ast_mark.b, alpha))
		_arrow(ast_forward_side, ast_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(ast_mark.r, ast_mark.g, ast_mark.b, alpha))
	elif kind == Rules.Kind.RADONIZING:
		var rad_mark := Color("d4d8dc")
		var rad_behind_turn := Rules.opposite(dir)
		var rad_right_turn := Rules.right(dir)
		var rad_behind_side := center + Vector2(Rules.vec(rad_behind_turn)) * body.size.x * 0.28
		var rad_right_side := center + Vector2(Rules.vec(rad_right_turn)) * body.size.x * 0.28
		_arrow(rad_behind_side, rad_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rad_mark.r, rad_mark.g, rad_mark.b, alpha))
		_arrow(rad_right_side, rad_right_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rad_mark.r, rad_mark.g, rad_mark.b, alpha))
	elif kind == Rules.Kind.FRANCIZING:
		var fra_mark := Color("dcd4c8")
		var fra_left_turn := Rules.left(dir)
		var fra_behind_turn := Rules.opposite(dir)
		var fra_left_side := center + Vector2(Rules.vec(fra_left_turn)) * body.size.x * 0.28
		var fra_behind_side := center + Vector2(Rules.vec(fra_behind_turn)) * body.size.x * 0.28
		_arrow(fra_left_side, fra_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(fra_mark.r, fra_mark.g, fra_mark.b, alpha))
		_arrow(fra_behind_side, fra_behind_turn, body.size.x * 0.18, body.size.x * 0.09, Color(fra_mark.r, fra_mark.g, fra_mark.b, alpha))
	elif kind == Rules.Kind.POLONIZING:
		var pol_mark := Color("d4d0c8")
		var pol_forward_turn := dir
		var pol_left_turn := Rules.left(dir)
		var pol_forward_side := center + Vector2(Rules.vec(pol_forward_turn)) * body.size.x * 0.28
		var pol_left_side := center + Vector2(Rules.vec(pol_left_turn)) * body.size.x * 0.28
		_arrow(pol_forward_side, pol_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pol_mark.r, pol_mark.g, pol_mark.b, alpha))
		_arrow(pol_left_side, pol_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(pol_mark.r, pol_mark.g, pol_mark.b, alpha))
	elif kind == Rules.Kind.RADIZING:
		var rdz_mark := Color("d8d4cc")
		var rdz_forward_turn := dir
		var rdz_left_turn := Rules.left(dir)
		var rdz_forward_side := center + Vector2(Rules.vec(rdz_forward_turn)) * body.size.x * 0.28
		var rdz_left_side := center + Vector2(Rules.vec(rdz_left_turn)) * body.size.x * 0.28
		_arrow(rdz_forward_side, rdz_forward_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rdz_mark.r, rdz_mark.g, rdz_mark.b, alpha))
		_arrow(rdz_left_side, rdz_left_turn, body.size.x * 0.18, body.size.x * 0.09, Color(rdz_mark.r, rdz_mark.g, rdz_mark.b, alpha))
	elif kind == Rules.Kind.DROP:
		var turn := Rules.right(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.2
		var mark := Color("e4d4f4")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.LIFT:
		var turn := Rules.opposite(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.2
		var mark := Color("d6f0e4")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, alpha))
	elif kind == Rules.Kind.FILTER or kind == Rules.Kind.SPLITTER or kind == Rules.Kind.WEIR or kind == Rules.Kind.GRATE:
		var turn := Rules.right(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.18
		var mark := light
		if kind == Rules.Kind.FILTER:
			mark = Color("f2d48a")
		elif kind == Rules.Kind.GRATE:
			mark = Color("e7b15a")
		_arrow(side, turn, body.size.x * 0.16, body.size.x * 0.1, Color(mark.r, mark.g, mark.b, right_alpha))
	elif kind == Rules.Kind.BRIDGE:
		var turn := Rules.right(dir)
		var side := center + Vector2(Rules.vec(turn)) * body.size.x * 0.22
		_arrow(side, turn, body.size.x * 0.14, body.size.x * 0.09, Color(light.r, light.g, light.b, alpha))


func _draw_side(lay: Dictionary) -> void:
	var side: Rect2 = lay.side
	draw_rect(side, COL_PANEL)
	draw_rect(side, COL_EDGE, false, 2.0)
	var room := _room()
	var x := side.position.x + 16.0
	var y := side.position.y + 14.0
	_text(Vector2(x, y), "%02d   %s" % [int(room.id), room.name], 22, COL_TEXT)
	y += 40
	_text(Vector2(x, y), "QUOTA", 12, COL_DIM)
	y += 20
	var counts := _counts_now()
	var mats: Array = room.quota.keys()
	mats.sort()
	for mat in mats:
		var have := int(counts.get(int(mat), 0))
		var need := int(room.quota[mat])
		var done := have >= need and mode != Mode.EDIT
		_text(Vector2(x, y), Rules.MAT_NAME[int(mat)], 18, COL_OK if done else COL_TEXT)
		var ratio := "%d / %d" % [have, need]
		var ratio_w := font.get_string_size(ratio, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
		_text(Vector2(side.position.x + side.size.x - 16 - ratio_w, y), ratio, 18, COL_OK if done else COL_ACCENT)
		y += 28
	y += 8
	_text(Vector2(x, y), "RULE", 12, COL_DIM)
	y += 18
	var limit := (lay.run_btn as Rect2).position.y - 40.0
	for line in _wrap(str(room.rule), side.size.x - 32.0, 14):
		if y > limit:
			break
		_text(Vector2(x, y), line, 14, COL_DIM)
		y += 18
	var run_label := "Run minute"
	if mode == Mode.RUN:
		run_label = "Skip to end"
	elif mode == Mode.DONE:
		run_label = "Run again"
	_button(lay.run_btn, run_label, true)
	_button(lay.restart_btn, "Restart room", false)
	if mode == Mode.DONE and not last_result.is_empty():
		var msg := "CLEARED"
		var col := COL_OK
		if not last_result.quota_ok:
			msg = "QUOTA MISSED"
			col = COL_BAD
		elif not last_result.budget_ok:
			msg = "OVER BUDGET"
			col = COL_BAD
		_text(Vector2(x, (lay.run_btn as Rect2).position.y - 18), msg, 16, col)


func _draw_tray(lay: Dictionary) -> void:
	for slot in lay.tray:
		var rect: Rect2 = slot.rect
		var kind := int(slot.kind)
		var selected := kind == selected_kind
		draw_rect(rect, Color("2a211b") if selected else COL_PANEL)
		draw_rect(rect, COL_ACCENT if selected else COL_EDGE, false, 2.0)
		var glyph := Rect2(rect.position + Vector2(8, 12), Vector2(64, 64))
		_glyph(glyph, kind, selected_dir if selected else Rules.Dir.EAST, 1.0, 0)
		var text_x := rect.position.x + 80.0
		_text(Vector2(text_x, rect.position.y + 14), Rules.KIND_NAME[kind], 15, COL_TEXT)
		var left: int = _planner().remaining(kind)
		_text(Vector2(text_x, rect.position.y + 36), _tray_count_line(kind, left), 18, COL_TEXT if left > 0 else COL_LOCK)
		_text(Vector2(text_x, rect.position.y + 60), "key %s" % _key_label(kind), 12, COL_DIM)


func _button(rect: Rect2, label: String, hot: bool) -> void:
	draw_rect(rect, COL_ACCENT if hot else Color("2a241e"))
	draw_rect(rect, COL_ACCENT if hot else COL_EDGE, false, 2.0)
	_text_in(rect, label, 16, Color("1a120c") if hot else COL_TEXT)


func _padlock(center: Vector2) -> void:
	draw_line(center + Vector2(-4, 0), center + Vector2(-4, -5), COL_LOCK, 1.5)
	draw_line(center + Vector2(-4, -5), center + Vector2(4, -5), COL_LOCK, 1.5)
	draw_line(center + Vector2(4, -5), center + Vector2(4, 0), COL_LOCK, 1.5)
	draw_rect(Rect2(center + Vector2(-5, 0), Vector2(10, 8)), COL_LOCK)


func _arrow(center: Vector2, dir: int, length: float, width: float, color: Color) -> void:
	var heading := Vector2(Rules.vec(dir))
	var normal := Vector2(-heading.y, heading.x)
	var tip := center + heading * length
	var base := center - heading * length * 0.35
	draw_colored_polygon(PackedVector2Array([tip, base + normal * width, base - normal * width]), color)


func _draw_rivets(rect: Rect2) -> void:
	var inset := 6.0
	var radius := 1.6
	var col := Color(1, 1, 1, 0.08)
	for corner in [
		rect.position + Vector2(inset, inset),
		rect.position + Vector2(rect.size.x - inset, inset),
		rect.position + Vector2(inset, rect.size.y - inset),
		rect.position + Vector2(rect.size.x - inset, rect.size.y - inset),
	]:
		draw_circle(corner, radius, col)


func _draw_item(center: Vector2, mat: int, scale: float) -> void:
	var col := _mat_color(mat)
	if mat == Rules.Mat.ORE:
		draw_circle(center, 12.0 * scale, Color(0, 0, 0, 0.45))
		draw_circle(center, 10.0 * scale, col)
		draw_circle(center + Vector2(-3, -3) * scale, 3.2 * scale, col.lightened(0.28))
	elif mat == Rules.Mat.INGOT:
		var size := Vector2(26, 11) * scale
		draw_rect(Rect2(center - size * 0.5 + Vector2(1, 1), size), Color(0, 0, 0, 0.4))
		draw_rect(Rect2(center - size * 0.5, size), col)
	else:
		var size := Vector2(34, 8) * scale
		draw_rect(Rect2(center - size * 0.5 + Vector2(1, 1), size), Color(0, 0, 0, 0.4))
		draw_rect(Rect2(center - size * 0.5, size), col)


func _key_label(kind: int) -> String:
	if kind == Rules.Kind.HOOK:
		return "0"
	if kind == Rules.Kind.ARM:
		return "-"
	if kind == Rules.Kind.DROP:
		return "="
	if kind == Rules.Kind.LIFT:
		return "\\"
	if kind == Rules.Kind.DWELL:
		return ";"
	if kind == Rules.Kind.TWIN:
		return ","
	if kind == Rules.Kind.PASS:
		return "'"
	if kind == Rules.Kind.SLIP:
		return "."
	if kind == Rules.Kind.SHED:
		return "/"
	if kind == Rules.Kind.RAKE:
		return "`"
	if kind == Rules.Kind.HOE:
		return "y"
	if kind == Rules.Kind.HARROW:
		return "u"
	if kind == Rules.Kind.FORK:
		return "i"
	if kind == Rules.Kind.PRONG:
		return "o"
	if kind == Rules.Kind.SHARE:
		return "p"
	if kind == Rules.Kind.COULTER:
		return "t"
	if kind == Rules.Kind.MOLDBOARD:
		return "g"
	if kind == Rules.Kind.LANDSIDE:
		return "h"
	if kind == Rules.Kind.SLADE:
		return "j"
	if kind == Rules.Kind.HEEL:
		return "k"
	if kind == Rules.Kind.STILT:
		return "l"
	if kind == Rules.Kind.CLEVIS:
		return "m"
	if kind == Rules.Kind.BEAM:
		return "n"
	if kind == Rules.Kind.HAKE:
		return "b"
	if kind == Rules.Kind.SOLE:
		return "v"
	if kind == Rules.Kind.FROG:
		return "c"
	if kind == Rules.Kind.SHIN:
		return "x"
	if kind == Rules.Kind.POINT:
		return "z"
	if kind == Rules.Kind.THROAT:
		return "d"
	if kind == Rules.Kind.WREST:
		return "a"
	if kind == Rules.Kind.JOINTER:
		return "s"
	if kind == Rules.Kind.BRIDLE:
		return "w"
	if kind == Rules.Kind.TRASHBOARD:
		return "Tab"
	if kind == Rules.Kind.GAUGE:
		return "Home"
	if kind == Rules.Kind.BREAST:
		return "End"
	if kind == Rules.Kind.HARDIE:
		return "Insert"
	if kind == Rules.Kind.FULLER:
		return "Delete"
	if kind == Rules.Kind.SWAGE:
		return "Page Down"
	if kind == Rules.Kind.FLATTER:
		return "Page Up"
	if kind == Rules.Kind.DRIFT:
		return "F1"
	if kind == Rules.Kind.PUNCH:
		return "F2"
	if kind == Rules.Kind.SETT:
		return "F3"
	if kind == Rules.Kind.BOLSTER:
		return "F4"
	if kind == Rules.Kind.SNAP:
		return "F5"
	if kind == Rules.Kind.ANVIL:
		return "F6"
	if kind == Rules.Kind.SLEDGE:
		return "F7"
	if kind == Rules.Kind.BICK:
		return "F8"
	if kind == Rules.Kind.PRITCHEL:
		return "F9"
	if kind == Rules.Kind.MANDREL:
		return "F10"
	if kind == Rules.Kind.STAKE:
		return "F11"
	if kind == Rules.Kind.CREASER:
		return "F12"
	if kind == Rules.Kind.ROUNDER:
		return "F13"
	if kind == Rules.Kind.HEADER:
		return "F14"
	if kind == Rules.Kind.CROSSPEEN:
		return "F15"
	if kind == Rules.Kind.SETHAMMER:
		return "F16"
	if kind == Rules.Kind.BALLPEEN:
		return "F17"
	if kind == Rules.Kind.STRAIGHTPEEN:
		return "F18"
	if kind == Rules.Kind.RAISING:
		return "F19"
	if kind == Rules.Kind.PLANISHING:
		return "F20"
	if kind == Rules.Kind.EMBOSSING:
		return "F21"
	if kind == Rules.Kind.FLUTING:
		return "F22"
	if kind == Rules.Kind.CHASING:
		return "F23"
	if kind == Rules.Kind.SINKING:
		return "F24"
	if kind == Rules.Kind.UPSETTING:
		return "F25"
	if kind == Rules.Kind.DRAWING:
		return "F26"
	if kind == Rules.Kind.SCARFING:
		return "F27"
	if kind == Rules.Kind.SHOULDERING:
		return "F28"
	if kind == Rules.Kind.RIVETING:
		return "F29"
	if kind == Rules.Kind.WELDING:
		return "F30"
	if kind == Rules.Kind.BRAZING:
		return "F31"
	if kind == Rules.Kind.SOLDERING:
		return "F32"
	if kind == Rules.Kind.TEMPERING:
		return "F33"
	if kind == Rules.Kind.ANNEALING:
		return "F34"
	if kind == Rules.Kind.NORMALIZING:
		return "F35"
	if kind == Rules.Kind.QUENCHING:
		return "F36"
	if kind == Rules.Kind.CARBURIZING:
		return "F37"
	if kind == Rules.Kind.NITRIDING:
		return "F38"
	if kind == Rules.Kind.SPHEROIDIZING:
		return "F39"
	if kind == Rules.Kind.AUSTEMPERING:
		return "F40"
	if kind == Rules.Kind.MARTEMPERING:
		return "F41"
	if kind == Rules.Kind.CYANIDING:
		return "F42"
	if kind == Rules.Kind.RADIZING:
		return "F117"
	if kind == Rules.Kind.FRANCIZING:
		return "F116"
	if kind == Rules.Kind.RADONIZING:
		return "F115"
	if kind == Rules.Kind.ASTATINIZING:
		return "F114"
	if kind == Rules.Kind.POLONIZING:
		return "F113"
	if kind == Rules.Kind.LEADIZING:
		return "F112"
	if kind == Rules.Kind.MERCURIZING:
		return "F111"
	if kind == Rules.Kind.LUTETIZING:
		return "F110"
	if kind == Rules.Kind.YTTERBIZING:
		return "F109"
	if kind == Rules.Kind.THULIZING:
		return "F108"
	if kind == Rules.Kind.ERBIZING:
		return "F107"
	if kind == Rules.Kind.HOLMIZING:
		return "F106"
	if kind == Rules.Kind.DYSPROSIZING:
		return "F105"
	if kind == Rules.Kind.TERBIZING:
		return "F104"
	if kind == Rules.Kind.GADOLINIZING:
		return "F103"
	if kind == Rules.Kind.EUROPIZING:
		return "F102"
	if kind == Rules.Kind.SAMARIZING:
		return "F101"
	if kind == Rules.Kind.NEODYMIZING:
		return "F100"
	if kind == Rules.Kind.PRASEODYMIZING:
		return "F99"
	if kind == Rules.Kind.CERIZING:
		return "F98"
	if kind == Rules.Kind.LANTHANIZING:
		return "F97"
	if kind == Rules.Kind.PROMETHIZING:
		return "F96"
	if kind == Rules.Kind.TECHNETIZING:
		return "F95"
	if kind == Rules.Kind.SCANDIZING:
		return "F94"
	if kind == Rules.Kind.YTTRIZING:
		return "F93"
	if kind == Rules.Kind.THALLIZING:
		return "F92"
	if kind == Rules.Kind.OSMIZING:
		return "F91"
	if kind == Rules.Kind.RHODIZING:
		return "F90"
	if kind == Rules.Kind.GERMANIZING:
		return "F89"
	if kind == Rules.Kind.TUNGSTENIZING:
		return "F88"
	if kind == Rules.Kind.WOLFRAMIZING:
		return "F87"
	if kind == Rules.Kind.BISMUTHIZING:
		return "F86"
	if kind == Rules.Kind.ANTIMONIZING:
		return "F85"
	if kind == Rules.Kind.INDIUMIZING:
		return "F84"
	if kind == Rules.Kind.RHENIZING:
		return "F83"
	if kind == Rules.Kind.HAFNIZING:
		return "F82"
	if kind == Rules.Kind.COLUMBIZING:
		return "F81"
	if kind == Rules.Kind.NICKELIZING:
		return "F80"
	if kind == Rules.Kind.AURIZING:
		return "F79"
	if kind == Rules.Kind.ARGENTIZING:
		return "F78"
	if kind == Rules.Kind.TELLURIZING:
		return "F77"
	if kind == Rules.Kind.SELENIZING:
		return "F76"
	if kind == Rules.Kind.CADMIZING:
		return "F75"
	if kind == Rules.Kind.HOMOGENIZING:
		return "F74"
	if kind == Rules.Kind.AUSTENITIZING:
		return "F73"
	if kind == Rules.Kind.GRAPHITIZING:
		return "F72"
	if kind == Rules.Kind.OXIDIZING:
		return "F71"
	if kind == Rules.Kind.ANODIZING:
		return "F70"
	if kind == Rules.Kind.RUTHENIZING:
		return "F69"
	if kind == Rules.Kind.SULPHIDIZING:
		return "F68"
	if kind == Rules.Kind.GALVANIZING:
		return "F67"
	if kind == Rules.Kind.PARKERIZING:
		return "F66"
	if kind == Rules.Kind.IRIDIZING:
		return "F65"
	if kind == Rules.Kind.BERYLIZING:
		return "F64"
	if kind == Rules.Kind.BERYLLIZING:
		return "F63"
	if kind == Rules.Kind.TANTALIZING:
		return "F62"
	if kind == Rules.Kind.BORONIZING:
		return "F61"
	if kind == Rules.Kind.COBALTIZING:
		return "F60"
	if kind == Rules.Kind.PALLADIZING:
		return "F59"
	if kind == Rules.Kind.PLATINIZING:
		return "F58"
	if kind == Rules.Kind.PHOSPHATIZING:
		return "F57"
	if kind == Rules.Kind.MOLYBDENIZING:
		return "F56"
	if kind == Rules.Kind.MANGANIZING:
		return "F55"
	if kind == Rules.Kind.ZIRCONIZING:
		return "F54"
	if kind == Rules.Kind.STANNIZING:
		return "F53"
	if kind == Rules.Kind.NIOBIZING:
		return "F52"
	if kind == Rules.Kind.TITANIZING:
		return "F51"
	if kind == Rules.Kind.VANADIZING:
		return "F50"
	if kind == Rules.Kind.SILICONIZING:
		return "F49"
	if kind == Rules.Kind.ALUMINIZING:
		return "F48"
	if kind == Rules.Kind.CHROMIZING:
		return "F47"
	if kind == Rules.Kind.CALORIZING:
		return "F46"
	if kind == Rules.Kind.SHERARDIZING:
		return "F45"
	if kind == Rules.Kind.BORIDING:
		return "F44"
	if kind == Rules.Kind.CARBONITRIDING:
		return "F43"
	return str(kind + 1)


func _tray_count_line(kind: int, count: int) -> String:
	# The clevis count reads "right" so room 201 shows "1 right" beside Clevis and its key.
	if kind == Rules.Kind.CLEVIS:
		return "%d right" % count
	# The beam count reads "ahead" so room 209 shows "1 ahead" beside Beam and its key.
	if kind == Rules.Kind.BEAM:
		return "%d ahead" % count
	# The hake count reads "ahead" so room 217 shows "1 ahead" beside Hake and its key.
	if kind == Rules.Kind.HAKE:
		return "%d ahead" % count
	# The sole count reads "ahead" so room 225 shows "1 ahead" beside Sole and its key.
	if kind == Rules.Kind.SOLE:
		return "%d ahead" % count
	# The frog count reads "ahead" so room 233 shows "1 ahead" beside Frog and its key.
	if kind == Rules.Kind.FROG:
		return "%d ahead" % count
	# The shin count reads "ahead" so room 241 shows "1 ahead" beside Shin and its key.
	if kind == Rules.Kind.SHIN:
		return "%d ahead" % count
	# The point count reads "ahead" so room 249 shows "1 ahead" beside Point and its key.
	if kind == Rules.Kind.POINT:
		return "%d ahead" % count
	# The throat count reads "ahead" so room 257 shows "1 ahead" beside Throat and its key.
	if kind == Rules.Kind.THROAT:
		return "%d ahead" % count
	# The wrest count reads "ahead" so room 265 shows "1 ahead" beside Wrest and its key.
	if kind == Rules.Kind.WREST:
		return "%d ahead" % count
	# The jointer count reads "ahead" so room 273 shows "1 ahead" beside Jointer and its key.
	if kind == Rules.Kind.JOINTER:
		return "%d ahead" % count
	# The bridle count reads "ahead" so room 281 shows "1 ahead" beside Bridle and its key.
	if kind == Rules.Kind.BRIDLE:
		return "%d ahead" % count
	# The trashboard count reads "ahead" so room 289 shows "1 ahead" beside Trashboard and its key.
	if kind == Rules.Kind.TRASHBOARD:
		return "%d ahead" % count
	# The gauge count reads "ahead" so room 297 shows "1 ahead" beside Gauge and its key.
	if kind == Rules.Kind.GAUGE:
		return "%d ahead" % count
	# The breast count reads "ahead" so room 305 shows "1 ahead" beside Breast and its key.
	if kind == Rules.Kind.BREAST:
		return "%d ahead" % count
	# The hardie count reads "ahead" so room 313 shows "1 ahead" beside Hardie and its key.
	if kind == Rules.Kind.HARDIE:
		return "%d ahead" % count
	# The fuller count reads "ahead" so room 321 shows "1 ahead" beside Fuller and its key.
	if kind == Rules.Kind.FULLER:
		return "%d ahead" % count
	# The swage count reads "ahead" so room 329 shows "1 ahead" beside Swage and its key.
	if kind == Rules.Kind.SWAGE:
		return "%d ahead" % count
	# The flatter count reads "ahead" so room 337 shows "1 ahead" beside Flatter and its key.
	if kind == Rules.Kind.FLATTER:
		return "%d ahead" % count
	# The drift count reads "ahead" so room 345 shows "1 ahead" beside Drift and its key.
	if kind == Rules.Kind.DRIFT:
		return "%d ahead" % count
	# The punch count reads "ahead" so room 353 shows "1 ahead" beside Punch and its key.
	if kind == Rules.Kind.PUNCH:
		return "%d ahead" % count
	# The sett count reads "ahead" so room 361 shows "1 ahead" beside Sett and its key.
	if kind == Rules.Kind.SETT:
		return "%d ahead" % count
	# The bolster count reads "ahead" so room 369 shows "1 ahead" beside Bolster and its key.
	if kind == Rules.Kind.BOLSTER:
		return "%d ahead" % count
	# The snap count reads "ahead" so room 377 shows "1 ahead" beside Snap and its key.
	if kind == Rules.Kind.SNAP:
		return "%d ahead" % count
	# The anvil count reads "ahead" so room 385 shows "1 ahead" beside Anvil and its key.
	if kind == Rules.Kind.ANVIL:
		return "%d ahead" % count
	# The sledge count reads "ahead" so room 393 shows "1 ahead" beside Sledge and its key.
	if kind == Rules.Kind.SLEDGE:
		return "%d ahead" % count
	# The bick count reads "ahead" so room 401 shows "1 ahead" beside Bick and its key.
	if kind == Rules.Kind.BICK:
		return "%d ahead" % count
	# The pritchel count reads "ahead" so room 409 shows "1 ahead" beside Pritchel and its key.
	if kind == Rules.Kind.PRITCHEL:
		return "%d ahead" % count
	# The mandrel count reads "ahead" so room 417 shows "1 ahead" beside Mandrel and its key.
	if kind == Rules.Kind.MANDREL:
		return "%d ahead" % count
	# The stake count reads "ahead" so room 425 shows "1 ahead" beside Stake and its key.
	if kind == Rules.Kind.STAKE:
		return "%d ahead" % count
	# The creaser count reads "ahead" so room 433 shows "1 ahead" beside Creaser and its key.
	if kind == Rules.Kind.CREASER:
		return "%d ahead" % count
	# The rounder count reads "ahead" so room 441 shows "1 ahead" beside Rounder and its key.
	if kind == Rules.Kind.ROUNDER:
		return "%d ahead" % count
	# The header count reads "ahead" so room 449 shows "1 ahead" beside Header and its key.
	if kind == Rules.Kind.HEADER:
		return "%d ahead" % count
	# The crosspeen count reads "ahead" so room 457 shows "1 ahead" beside Crosspeen and its key.
	if kind == Rules.Kind.CROSSPEEN:
		return "%d ahead" % count
	# The sethammer count reads "ahead" so room 465 shows "1 ahead" beside Sethammer and its key.
	if kind == Rules.Kind.SETHAMMER:
		return "%d ahead" % count
	# The ballpeen count reads "ahead" so room 473 shows "1 ahead" beside Ballpeen and its key.
	if kind == Rules.Kind.BALLPEEN:
		return "%d ahead" % count
	# The straightpeen count reads "ahead" so room 481 shows "1 ahead" beside Straightpeen and its key.
	if kind == Rules.Kind.STRAIGHTPEEN:
		return "%d ahead" % count
	# The raising count reads "ahead" so room 489 shows "1 ahead" beside Raising and its key.
	if kind == Rules.Kind.RAISING:
		return "%d ahead" % count
	if kind == Rules.Kind.PLANISHING:
		return "%d ahead" % count
	if kind == Rules.Kind.EMBOSSING:
		return "%d ahead" % count
	if kind == Rules.Kind.FLUTING:
		return "%d ahead" % count
	if kind == Rules.Kind.CHASING:
		return "%d ahead" % count
	if kind == Rules.Kind.SINKING:
		return "%d ahead" % count
	if kind == Rules.Kind.UPSETTING:
		return "%d ahead" % count
	if kind == Rules.Kind.DRAWING:
		return "%d ahead" % count
	if kind == Rules.Kind.SCARFING:
		return "%d ahead" % count
	if kind == Rules.Kind.SHOULDERING:
		return "%d ahead" % count
	if kind == Rules.Kind.RIVETING:
		return "%d ahead" % count
	# The welding count reads "ahead" so room 577 shows "1 ahead" beside Welding and its key.
	if kind == Rules.Kind.WELDING:
		return "%d ahead" % count
	# The brazing count reads "ahead" so room 585 shows "1 ahead" beside Brazing and its key.
	if kind == Rules.Kind.BRAZING:
		return "%d ahead" % count
	# The soldering count reads "ahead" so room 593 shows "1 ahead" beside Soldering and its key.
	if kind == Rules.Kind.SOLDERING:
		return "%d ahead" % count
	# The tempering count reads "ahead" so room 601 shows "1 ahead" beside Tempering and its key.
	if kind == Rules.Kind.TEMPERING:
		return "%d ahead" % count
	# The annealing count reads "ahead" so room 609 shows "1 ahead" beside Annealing and its key.
	if kind == Rules.Kind.ANNEALING:
		return "%d ahead" % count
	# The normalizing count reads "ahead" so room 617 shows "1 ahead" beside Normalizing and its key.
	if kind == Rules.Kind.NORMALIZING:
		return "%d ahead" % count
	# The quenching count reads "ahead" so room 625 shows "1 ahead" beside Quenching and its key.
	if kind == Rules.Kind.QUENCHING:
		return "%d ahead" % count
	# The carburizing count reads "ahead" so room 633 shows "1 ahead" beside Carburizing and its key.
	if kind == Rules.Kind.CARBURIZING:
		return "%d ahead" % count
	# The nitriding count reads "ahead" so room 641 shows "1 ahead" beside Nitriding and its key.
	if kind == Rules.Kind.NITRIDING:
		return "%d ahead" % count
	# The spheroidizing count reads "ahead" so room 649 shows "1 ahead" beside Spheroidizing and its key.
	if kind == Rules.Kind.SPHEROIDIZING:
		return "%d ahead" % count
	# The austempering count reads "ahead" so room 657 shows "1 ahead" beside Austempering and its key.
	if kind == Rules.Kind.AUSTEMPERING:
		return "%d ahead" % count
	# The martempering count reads "ahead" so room 665 shows "1 ahead" beside Martempering and its key.
	if kind == Rules.Kind.MARTEMPERING:
		return "%d ahead" % count
	# The cyaniding count reads "ahead" so room 673 shows "1 ahead" beside Cyaniding and its key.
	if kind == Rules.Kind.CYANIDING:
		return "%d ahead" % count
	# The carbonitriding count reads "ahead" so room 681 shows "1 ahead" beside Carbonitriding and its key.
	# The boriding count reads "ahead" so room 689 shows "1 ahead" beside Boriding and its key.
	if kind == Rules.Kind.RADIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.FRANCIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.RADONIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ASTATINIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.POLONIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.LEADIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.MERCURIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.LUTETIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.YTTERBIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.THULIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ERBIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.HOLMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.DYSPROSIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.TERBIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.GADOLINIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.EUROPIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.SAMARIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.NEODYMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.PRASEODYMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.CERIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.LANTHANIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.PROMETHIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.TECHNETIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.SCANDIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.YTTRIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.THALLIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.OSMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.RHODIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.GERMANIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.TUNGSTENIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.WOLFRAMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.BISMUTHIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ANTIMONIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.INDIUMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.RHENIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.HAFNIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.COLUMBIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.NICKELIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.AURIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ARGENTIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.TELLURIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.SELENIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.CADMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.HOMOGENIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.AUSTENITIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.GRAPHITIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.OXIDIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ANODIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.RUTHENIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.SULPHIDIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.GALVANIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.PARKERIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.IRIDIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.BERYLIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.BERYLLIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.TANTALIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.BORONIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.COBALTIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.PALLADIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.PLATINIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.PHOSPHATIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.MOLYBDENIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.MANGANIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ZIRCONIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.STANNIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.NIOBIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.TITANIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.VANADIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.SILICONIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.ALUMINIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.CHROMIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.CALORIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.SHERARDIZING:
		return "%d ahead" % count
	if kind == Rules.Kind.BORIDING:
		return "%d ahead" % count
	if kind == Rules.Kind.CARBONITRIDING:
		return "%d ahead" % count
	return "%d left" % count


func _kind_color(kind: int) -> Color:
	if kind == Rules.Kind.BELT:
		return Color("e0a44a")
	if kind == Rules.Kind.KILN:
		return Color("d4532c")
	if kind == Rules.Kind.PRESS:
		return Color("b7c0cb")
	if kind == Rules.Kind.FILTER:
		return Color("3cb8b0")
	if kind == Rules.Kind.SPLITTER:
		return Color("c792ef")
	if kind == Rules.Kind.ROLLER:
		return Color("6aa6d8")
	if kind == Rules.Kind.WEIR:
		return Color("8fbf6a")
	if kind == Rules.Kind.BRIDGE:
		return Color("6f8f9a")
	if kind == Rules.Kind.GRATE:
		return Color("b56b7c")
	if kind == Rules.Kind.HOOK:
		return Color("3d6ea8")
	if kind == Rules.Kind.ARM:
		return Color("a35d3a")
	if kind == Rules.Kind.DROP:
		return Color("6e5aa8")
	if kind == Rules.Kind.LIFT:
		return Color("2a9a78")
	if kind == Rules.Kind.DWELL:
		return Color("c4a35a")
	if kind == Rules.Kind.TWIN:
		return Color("7d6bbd")
	if kind == Rules.Kind.PASS:
		return Color("d07a8c")
	if kind == Rules.Kind.SLIP:
		return Color("3f6f78")
	if kind == Rules.Kind.SHED:
		return Color("a34b3c")
	if kind == Rules.Kind.RAKE:
		return Color("5c4e86")
	if kind == Rules.Kind.HOE:
		return Color("c46a2f")
	if kind == Rules.Kind.HARROW:
		return Color("6e7a48")
	if kind == Rules.Kind.FORK:
		return Color("3d6f8a")
	if kind == Rules.Kind.PRONG:
		return Color("7a3e6d")
	if kind == Rules.Kind.SHARE:
		return Color("b85c38")
	if kind == Rules.Kind.COULTER:
		return Color("3f6b4e")
	if kind == Rules.Kind.MOLDBOARD:
		return Color("1e4d6b")
	if kind == Rules.Kind.LANDSIDE:
		return Color("6e4428")
	if kind == Rules.Kind.SLADE:
		return Color("3a5160")
	if kind == Rules.Kind.HEEL:
		return Color("8c6a2f")
	if kind == Rules.Kind.STILT:
		return Color("355e62")
	if kind == Rules.Kind.CLEVIS:
		return Color("6a3a4a")
	if kind == Rules.Kind.BEAM:
		return Color("4a3d62")
	if kind == Rules.Kind.HAKE:
		return Color("2a4a58")
	if kind == Rules.Kind.SOLE:
		return Color("5c3d2e")
	if kind == Rules.Kind.FROG:
		return Color("3e5a32")
	if kind == Rules.Kind.SHIN:
		return Color("4e3d6a")
	if kind == Rules.Kind.POINT:
		return Color("5a3e2a")
	if kind == Rules.Kind.THROAT:
		return Color("6a3040")
	if kind == Rules.Kind.WREST:
		return Color("4a5a30")
	if kind == Rules.Kind.JOINTER:
		return Color("28486a")
	if kind == Rules.Kind.BRIDLE:
		return Color("3a3068")
	if kind == Rules.Kind.TRASHBOARD:
		return Color("6a4030")
	if kind == Rules.Kind.GAUGE:
		return Color("2a5a68")
	if kind == Rules.Kind.BREAST:
		return Color("7a2848")
	if kind == Rules.Kind.HARDIE:
		return Color("3a6840")
	if kind == Rules.Kind.FULLER:
		return Color("8a5a18")
	if kind == Rules.Kind.SWAGE:
		return Color("5c3a6a")
	if kind == Rules.Kind.FLATTER:
		return Color("4a6238")
	if kind == Rules.Kind.DRIFT:
		return Color("2a4a6a")
	if kind == Rules.Kind.PUNCH:
		return Color("8a3a2a")
	if kind == Rules.Kind.SETT:
		return Color("2a5a4a")
	if kind == Rules.Kind.BOLSTER:
		return Color("6a5030")
	if kind == Rules.Kind.SNAP:
		return Color("2a4a68")
	if kind == Rules.Kind.ANVIL:
		return Color("8a6848")
	if kind == Rules.Kind.SLEDGE:
		return Color("4a4568")
	if kind == Rules.Kind.BICK:
		return Color("2a5840")
	if kind == Rules.Kind.PRITCHEL:
		return Color("5a3048")
	if kind == Rules.Kind.MANDREL:
		return Color("6a3028")
	if kind == Rules.Kind.STAKE:
		return Color("5a4818")
	if kind == Rules.Kind.CREASER:
		return Color("1e4a40")
	if kind == Rules.Kind.ROUNDER:
		return Color("3a3058")
	if kind == Rules.Kind.HEADER:
		return Color("1e3a58")
	if kind == Rules.Kind.CROSSPEEN:
		return Color("6a4428")
	if kind == Rules.Kind.SETHAMMER:
		return Color("3a2858")
	if kind == Rules.Kind.BALLPEEN:
		return Color("9a4060")
	if kind == Rules.Kind.STRAIGHTPEEN:
		return Color("4a6a28")
	if kind == Rules.Kind.RAISING:
		return Color("245878")
	if kind == Rules.Kind.PLANISHING:
		return Color("6a4820")
	if kind == Rules.Kind.EMBOSSING:
		return Color("6a3858")
	if kind == Rules.Kind.FLUTING:
		return Color("3a2868")
	if kind == Rules.Kind.CHASING:
		return Color("6a3018")
	if kind == Rules.Kind.SINKING:
		return Color("1a4840")
	if kind == Rules.Kind.UPSETTING:
		return Color("5a4820")
	if kind == Rules.Kind.DRAWING:
		return Color("3a4820")
	if kind == Rules.Kind.SCARFING:
		return Color("4a3820")
	if kind == Rules.Kind.SHOULDERING:
		return Color("203040")
	if kind == Rules.Kind.RIVETING:
		return Color("402050")
	if kind == Rules.Kind.WELDING:
		return Color("504010")
	if kind == Rules.Kind.BRAZING:
		return Color("502818")
	if kind == Rules.Kind.SOLDERING:
		return Color("1a3038")
	if kind == Rules.Kind.TEMPERING:
		return Color("2a2618")
	if kind == Rules.Kind.ANNEALING:
		return Color("241c30")
	if kind == Rules.Kind.NORMALIZING:
		return Color("301824")
	if kind == Rules.Kind.QUENCHING:
		return Color("143028")
	if kind == Rules.Kind.CARBURIZING:
		return Color("2a1814")
	if kind == Rules.Kind.NITRIDING:
		return Color("102018")
	if kind == Rules.Kind.SPHEROIDIZING:
		return Color("241c10")
	if kind == Rules.Kind.AUSTEMPERING:
		return Color("101820")
	if kind == Rules.Kind.MARTEMPERING:
		return Color("201018")
	if kind == Rules.Kind.CYANIDING:
		return Color("10241c")
	if kind == Rules.Kind.RADIZING:
		return Color("1c1a18")
	if kind == Rules.Kind.FRANCIZING:
		return Color("1a1816")
	if kind == Rules.Kind.RADONIZING:
		return Color("14181a")
	if kind == Rules.Kind.ASTATINIZING:
		return Color("16181c")
	if kind == Rules.Kind.POLONIZING:
		return Color("181816")
	if kind == Rules.Kind.LEADIZING:
		return Color("1a1814")
	if kind == Rules.Kind.MERCURIZING:
		return Color("1c1a16")
	if kind == Rules.Kind.LUTETIZING:
		return Color("14181c")
	if kind == Rules.Kind.YTTERBIZING:
		return Color("14181c")
	if kind == Rules.Kind.THULIZING:
		return Color("1c1814")
	if kind == Rules.Kind.ERBIZING:
		return Color("161814")
	if kind == Rules.Kind.HOLMIZING:
		return Color("141816")
	if kind == Rules.Kind.DYSPROSIZING:
		return Color("161814")
	if kind == Rules.Kind.TERBIZING:
		return Color("1c1814")
	if kind == Rules.Kind.GADOLINIZING:
		return Color("181c14")
	if kind == Rules.Kind.EUROPIZING:
		return Color("1c1810")
	if kind == Rules.Kind.SAMARIZING:
		return Color("181610")
	if kind == Rules.Kind.NEODYMIZING:
		return Color("1c1820")
	if kind == Rules.Kind.PRASEODYMIZING:
		return Color("1a221c")
	if kind == Rules.Kind.CERIZING:
		return Color("201c14")
	if kind == Rules.Kind.LANTHANIZING:
		return Color("141816")
	if kind == Rules.Kind.PROMETHIZING:
		return Color("181614")
	if kind == Rules.Kind.TECHNETIZING:
		return Color("12141c")
	if kind == Rules.Kind.SCANDIZING:
		return Color("141218")
	if kind == Rules.Kind.YTTRIZING:
		return Color("16121c")
	if kind == Rules.Kind.THALLIZING:
		return Color("1c1612")
	if kind == Rules.Kind.OSMIZING:
		return Color("1a1816")
	if kind == Rules.Kind.RHODIZING:
		return Color("161814")
	if kind == Rules.Kind.GERMANIZING:
		return Color("141814")
	if kind == Rules.Kind.TUNGSTENIZING:
		return Color("1e1a14")
	if kind == Rules.Kind.WOLFRAMIZING:
		return Color("1a1612")
	if kind == Rules.Kind.BISMUTHIZING:
		return Color("1c1a16")
	if kind == Rules.Kind.ANTIMONIZING:
		return Color("1a181c")
	if kind == Rules.Kind.INDIUMIZING:
		return Color("1c1a18")
	if kind == Rules.Kind.RHENIZING:
		return Color("161c1a")
	if kind == Rules.Kind.HAFNIZING:
		return Color("181a1c")
	if kind == Rules.Kind.COLUMBIZING:
		return Color("1c1a1e")
	if kind == Rules.Kind.NICKELIZING:
		return Color("1e1c1a")
	if kind == Rules.Kind.AURIZING:
		return Color("1e1a1c")
	if kind == Rules.Kind.ARGENTIZING:
		return Color("1c1e1a")
	if kind == Rules.Kind.TELLURIZING:
		return Color("161e1c")
	if kind == Rules.Kind.SELENIZING:
		return Color("1a1e1c")
	if kind == Rules.Kind.CADMIZING:
		return Color("181c1a")
	if kind == Rules.Kind.HOMOGENIZING:
		return Color("161c18")
	if kind == Rules.Kind.AUSTENITIZING:
		return Color("14161c")
	if kind == Rules.Kind.GRAPHITIZING:
		return Color("14181c")
	if kind == Rules.Kind.OXIDIZING:
		return Color("141c1a")
	if kind == Rules.Kind.ANODIZING:
		return Color("1c1814")
	if kind == Rules.Kind.RUTHENIZING:
		return Color("141c18")
	if kind == Rules.Kind.SULPHIDIZING:
		return Color("181c14")
	if kind == Rules.Kind.GALVANIZING:
		return Color("1c1418")
	if kind == Rules.Kind.PARKERIZING:
		return Color("18141c")
	if kind == Rules.Kind.IRIDIZING:
		return Color("16141c")
	if kind == Rules.Kind.BERYLIZING:
		return Color("1c1410")
	if kind == Rules.Kind.BERYLLIZING:
		return Color("0e241c")
	if kind == Rules.Kind.TANTALIZING:
		return Color("20141c")
	if kind == Rules.Kind.BORONIZING:
		return Color("141820")
	if kind == Rules.Kind.COBALTIZING:
		return Color("1c1420")
	if kind == Rules.Kind.PALLADIZING:
		return Color("14201c")
	if kind == Rules.Kind.PLATINIZING:
		return Color("141c20")
	if kind == Rules.Kind.PHOSPHATIZING:
		return Color("201814")
	if kind == Rules.Kind.MOLYBDENIZING:
		return Color("142018")
	if kind == Rules.Kind.MANGANIZING:
		return Color("1a1410")
	if kind == Rules.Kind.ZIRCONIZING:
		return Color("182014")
	if kind == Rules.Kind.STANNIZING:
		return Color("1a2018")
	if kind == Rules.Kind.NIOBIZING:
		return Color("1c2430")
	if kind == Rules.Kind.TITANIZING:
		return Color("281c24")
	if kind == Rules.Kind.VANADIZING:
		return Color("1c2418")
	if kind == Rules.Kind.SILICONIZING:
		return Color("2a2214")
	if kind == Rules.Kind.ALUMINIZING:
		return Color("241810")
	if kind == Rules.Kind.CHROMIZING:
		return Color("121820")
	if kind == Rules.Kind.CALORIZING:
		return Color("1c1424")
	if kind == Rules.Kind.SHERARDIZING:
		return Color("241c12")
	if kind == Rules.Kind.BORIDING:
		return Color("161c14")
	if kind == Rules.Kind.CARBONITRIDING:
		return Color("1c1810")
	return Color("c792ef")


func _mat_color(mat: int) -> Color:
	if mat == Rules.Mat.ORE:
		return Color("c4844a")
	if mat == Rules.Mat.INGOT:
		return Color("f2d48a")
	return Color("d7dee6")


func _pattern_label(pattern: Array) -> String:
	if pattern.size() == 1:
		return Rules.MAT_NAME[int(pattern[0])]
	var names: PackedStringArray = []
	var short := ["Ore", "Ing", "Plt"]
	var squeeze := pattern.size() >= 3
	for mat in pattern:
		var index := int(mat)
		names.append(short[index] if squeeze else Rules.MAT_NAME[index])
	return "/".join(names)


func _accept_label(accepts: Array) -> String:
	if accepts.size() >= 2:
		return "Ing+Plt"
	return Rules.MAT_NAME[int(accepts[0])]


func _source_pending(pos: Vector2i) -> int:
	if world == null:
		return -1
	for source in world.sources:
		if source.pos == pos:
			return int(source.pending)
	return -1


func _shown_tick() -> int:
	if world == null:
		return 0
	return int(world.tick)


func _text(pos: Vector2, text: String, size: int, color: Color) -> void:
	if font == null:
		return
	draw_string(font, pos + Vector2(0, font.get_ascent(size)), text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)


func _text_in(rect: Rect2, text: String, size: int, color: Color, align: HorizontalAlignment = HORIZONTAL_ALIGNMENT_CENTER) -> void:
	if font == null:
		return
	var ascent := font.get_ascent(size)
	var descent := font.get_descent(size)
	var baseline := rect.position.y + (rect.size.y - ascent - descent) * 0.5 + ascent
	draw_string(font, Vector2(rect.position.x + (8 if align == HORIZONTAL_ALIGNMENT_LEFT else 0), baseline), text, align, rect.size.x - (8 if align == HORIZONTAL_ALIGNMENT_LEFT else 0), size, color)


func _wrap(text: String, width: float, size: int) -> PackedStringArray:
	var lines: PackedStringArray = []
	if font == null:
		lines.append(text)
		return lines
	var current := ""
	for word in text.split(" "):
		var trial := word if current == "" else current + " " + word
		if font.get_string_size(trial, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width and current != "":
			lines.append(current)
			current = word
		else:
			current = trial
	if current != "":
		lines.append(current)
	return lines


func _launched_by_tests() -> bool:
	for arg in OS.get_cmdline_args():
		if str(arg).contains("run_tests"):
			return true
	for arg in OS.get_cmdline_user_args():
		if str(arg).contains("run_tests"):
			return true
	return false


func _load_progress() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	for room_id in config.get_value("progress", "cleared", []):
		cleared[int(room_id)] = true


func _save_progress() -> void:
	if not save_enabled:
		return
	var config := ConfigFile.new()
	var ids: Array = []
	for room_id in cleared.keys():
		ids.append(int(room_id))
	ids.sort()
	config.set_value("progress", "cleared", ids)
	config.save(SAVE_PATH)


func testing_isolate() -> void:
	save_enabled = false
	cleared = {}


func testing_tray(kind: int) -> int:
	return _planner().remaining(kind)


func testing_place(kind: int, x: int, y: int, dir: int) -> bool:
	return _try_place(kind, x, y, dir)


func testing_pickup(x: int, y: int) -> bool:
	var ok := _try_pickup(x, y)
	queue_redraw()
	return ok


func testing_select(index: int) -> bool:
	if index < 0 or index >= rooms.size():
		return false
	if not is_unlocked(rooms[index].id):
		return false
	_select_room(index)
	return room_index == index


func testing_start_only() -> void:
	_start_run()


func testing_mode_edit() -> bool:
	return mode == Mode.EDIT


func testing_apply_and_run(placements: Array) -> Dictionary:
	if mode != Mode.EDIT:
		_back_to_edit()
	var snapshot: Array = _planner().placements.duplicate(true)
	for piece in snapshot:
		if not _try_pickup(int(piece.x), int(piece.y)):
			return {"success": false, "quota_ok": false, "budget_ok": false, "text": "pickup failed"}
	for piece in placements:
		if not _try_place(int(piece.kind), int(piece.x), int(piece.y), int(piece.dir)):
			return {"success": false, "quota_ok": false, "budget_ok": false, "text": "place failed %s" % str(piece)}
	_start_run()
	var guard := Rules.SIM_TICKS + 5
	while mode == Mode.RUN and guard > 0:
		_advance_tick()
		guard -= 1
	if mode != Mode.DONE:
		return {"success": false, "quota_ok": false, "budget_ok": false, "text": "run did not finish"}
	return last_result
