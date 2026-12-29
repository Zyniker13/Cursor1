extends Control

const Sport = preload("res://scripts/sport.gd")
const SeriesScript = preload("res://scripts/series.gd")

const COL_BG := Color("1B2430")
const COL_PANEL := Color("273244")
const COL_PANEL_2 := Color("314056")
const COL_TEXT := Color("F4EFE6")
const COL_MUTED := Color("C5BEB2")
const COL_ACCENT := Color("E2A23A")
const COL_HOME := Color("D4652F")
const COL_AWAY := Color("2A9D8F")
const COL_THIRD := Color("7E8CC4")
const COL_FOURTH := Color("C46B8A")
const COL_FIFTH := Color("9A7B4F")
const COL_SIXTH := Color("7D9A78")
const COL_SEVENTH := Color("4C8C9E")
const COL_EIGHTH := Color("C47A3A")
const COL_NINTH := Color("8B6BB5")
const COL_TENTH := Color("5C6B8A")
const COL_ELEVENTH := Color("4A6FA5")
const COL_TWELFTH := Color("2E7D6F")
const COL_THIRTEENTH := Color("9C5A3C")
const COL_FOURTEENTH := Color("4E7C8A")
const COL_FIFTEENTH := Color("A34B6B")
const COL_SIXTEENTH := Color("6E8B3D")
const COL_SEVENTEENTH := Color("6B4E8A")
const COL_EIGHTEENTH := Color("A15C38")
const COL_NINETEENTH := Color("3F7A6E")
const COL_TWENTIETH := Color("8C4A6F")
const COL_TWENTY_FIRST := Color("3E6E8C")
const COL_TWENTY_SECOND := Color("8A5A3E")
const COL_TWENTY_THIRD := Color("5C6E4A")
const COL_TWENTY_FOURTH := Color("6E4A5C")
const COL_TWENTY_FIFTH := Color("7A6E4A")
const COL_TWENTY_SIXTH := Color("4A5C7A")
const COL_TWENTY_SEVENTH := Color("4A6E6A")
const COL_TWENTY_EIGHTH := Color("7A4A6E")
const COL_TWENTY_NINTH := Color("8A3E4A")
const COL_THIRTIETH := Color("3E5A8A")
const COL_THIRTY_FIRST := Color("5A4E8A")
const COL_THIRTY_SECOND := Color("4E7A5A")
const COL_THIRTY_THIRD := Color("7A5A3E")
const COL_THIRTY_FOURTH := Color("3E6A7A")
const COL_THIRTY_FIFTH := Color("7A4E6A")
const COL_THIRTY_SIXTH := Color("8A6A3E")
const COL_THIRTY_SEVENTH := Color("5A6A3E")
const COL_THIRTY_EIGHTH := Color("6A3E5A")
const COL_THIRTY_NINTH := Color("3E5A6A")
const COL_FORTIETH := Color("4E3E6A")
const COL_FORTY_FIRST := Color("5A3E6A")
const COL_FORTY_SECOND := Color("3A5A4E")
const COL_FORTY_THIRD := Color("3E4E6A")
const COL_FORTY_FOURTH := Color("4E6A5A")
const COL_FORTY_FIFTH := Color("6A4E3A")
const COL_FORTY_SIXTH := Color("5A4A7A")
const COL_FORTY_SEVENTH := Color("4A7A68")
const COL_FORTY_EIGHTH := Color("7A5A68")
const COL_FORTY_NINTH := Color("6A7A5A")
const COL_FIFTIETH := Color("5A6A7A")
const COL_FIFTY_FIRST := Color("7A685A")
const COL_FIFTY_SECOND := Color("5A7A68")
const COL_FIFTY_THIRD := Color("4A8A6A")
const COL_FIFTY_FOURTH := Color("3A6A8A")
const COL_FIFTY_FIFTH := Color("6A5A3A")
const COL_FIFTY_SIXTH := Color("3A6A5A")
const COL_FIFTY_SEVENTH := Color("5A4A6A")
const COL_BAD := Color("E07A6A")
const COL_GOOD := Color("8FCB7A")

const TACTIC_HELP := {
	"aggressive": "Aggressive drives with Lash against the fielder's Arm and leans Far. Scores come more often. Field is built to take that drive away.",
	"patient": "Patient places with Eye against the fielder's Glove and leans Near. Marks come more often than clean scores. A second mark scores the first.",
	"field": "Field lifts defensive Arm by 3 and Glove by 1, and the rover's Arm by 1. Batting uses the Lash/Eye blend and drops Read by 1.",
}

const WATCH_SECONDS := 1.0

var series = null
var phase := "office"
var lineup: Array = [0, 1, 2, 3]
var selected_slot := 0
var tactic := "aggressive"
var training := "lash"
var watch_log: Array = []
var shown := 0
var current_match: Dictionary = {}

var office_panel: Control
var match_panel: Control
var board_panel: Control
var board_label: Label
var explanation_label: Label
var log_label: Label
var log_scroll: ScrollContainer
var error_label: Label
var result_label: Label
var skip_button: Button
var watch_button: Button
var continue_button: Button
var restart_button: Button
var board_restart_button: Button
var match_skip_button: Button
var roster_buttons: Array = []
var tactic_buttons: Array = []
var training_buttons: Array = []
var slot_buttons: Array = []
var lineup_name_labels: Array = []
var field_board = null
var ticker: Timer
var score_label: Label
var pa_label: Label
var status_label: Label
var stat_strip: Label
var week_label: Label
var record_label: Label
var goal_label: Label
var rule_label: Label
var shape_label: Label
var schedule_label: Label
var standings_label: Label
var fixture_title: Label
var opponent_label: Label
var tactic_help: Label
var training_help: Label
var seed_label: Label
var help_label: Label
var board_intro: Label


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	_build_ui()
	ticker = Timer.new()
	ticker.wait_time = WATCH_SECONDS
	ticker.one_shot = false
	ticker.timeout.connect(_on_tick)
	add_child(ticker)
	start_new_series(606)


func start_new_series(series_seed: int) -> void:
	if ticker != null:
		ticker.stop()
	series = SeriesScript.new(series_seed)
	lineup = [0, 1, 2, 3]
	selected_slot = 0
	tactic = "aggressive"
	training = "lash"
	watch_log = []
	shown = 0
	current_match = {}
	phase = "office"
	if error_label != null:
		error_label.text = ""
	if result_label != null:
		result_label.text = ""
	_sync_log_label()
	_refresh_office()
	_apply_visibility()
	_focus_control(watch_button)


func press_watch() -> void:
	if phase != "office":
		return
	if not _start_playback():
		return
	if _pa_count() == 0:
		_enter_result()
		return
	phase = "watch"
	_apply_visibility()
	_reveal(0)
	shown = 1
	ticker.start()
	_focus_control(match_skip_button)


func press_skip() -> void:
	if phase == "office":
		if not _start_playback():
			return
		phase = "watch"
		shown = 0
		_apply_visibility()
	if phase != "watch":
		return
	ticker.stop()
	var total := _pa_count()
	while shown < total:
		_reveal(shown)
		shown += 1
	_enter_result()


func fast_forward_watch() -> void:
	if phase != "watch":
		return
	ticker.stop()
	var total := _pa_count()
	while shown < total:
		_reveal(shown)
		shown += 1


func press_continue() -> void:
	if phase != "result":
		return
	var committed: Dictionary = series.commit_match()
	if not bool(committed.get("ok", false)):
		error_label.text = str(committed.get("error", "Could not record the match."))
		return
	if series.is_over():
		_show_board()
	else:
		_show_office()


func press_restart() -> void:
	var next_seed := 606
	if series != null:
		next_seed = int(series.seed) + 1
	start_new_series(next_seed)


func cycle_slot(slot: int, direction: int) -> void:
	if phase != "office":
		return
	if slot < 0 or slot >= lineup.size():
		return
	selected_slot = slot
	var count: int = series.player_roster.size()
	var candidate := int(lineup[slot])
	for _step in count:
		candidate = (candidate + direction) % count
		if candidate < 0:
			candidate += count
		var used := false
		for i in lineup.size():
			if i != slot and int(lineup[i]) == candidate:
				used = true
		if not used:
			lineup[slot] = candidate
			_refresh_office()
			return


func assign_player_to_selected(roster_index: int) -> void:
	if phase != "office":
		return
	var other := -1
	for i in lineup.size():
		if int(lineup[i]) == roster_index:
			other = i
	if other == selected_slot:
		_refresh_office()
		return
	if other >= 0:
		var tmp = lineup[selected_slot]
		lineup[selected_slot] = lineup[other]
		lineup[other] = tmp
	else:
		lineup[selected_slot] = roster_index
	_refresh_office()


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return
	var key := event as InputEventKey
	if not key.pressed or key.echo:
		return
	var code := key.keycode
	var handled := false
	if phase == "office":
		if code == KEY_1 or code == KEY_KP_1:
			_select_slot(0)
			handled = true
		elif code == KEY_2 or code == KEY_KP_2:
			_select_slot(1)
			handled = true
		elif code == KEY_3 or code == KEY_KP_3:
			_select_slot(2)
			handled = true
		elif code == KEY_4 or code == KEY_KP_4:
			_select_slot(3)
			handled = true
		elif code == KEY_LEFT or code == KEY_A:
			cycle_slot(selected_slot, -1)
			handled = true
		elif code == KEY_RIGHT or code == KEY_D:
			cycle_slot(selected_slot, 1)
			handled = true
		elif code == KEY_T:
			_cycle_tactic()
			handled = true
		elif code == KEY_Y:
			_cycle_training()
			handled = true
		elif code == KEY_W:
			press_watch()
			handled = true
		elif code == KEY_S:
			press_skip()
			handled = true
		elif code == KEY_R:
			press_restart()
			handled = true
	elif phase == "watch" and code == KEY_S:
		press_skip()
		handled = true
	elif phase == "result" and (code == KEY_N or code == KEY_ENTER or code == KEY_KP_ENTER):
		press_continue()
		handled = true
	elif phase == "board" and (code == KEY_R or code == KEY_N or code == KEY_ENTER or code == KEY_KP_ENTER):
		press_restart()
		handled = true
	if handled:
		var viewport := get_viewport()
		if viewport != null:
			viewport.set_input_as_handled()


func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = COL_BG
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	office_panel = _full_margin()
	add_child(office_panel)
	var office_scroll := ScrollContainer.new()
	office_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	office_scroll.follow_focus = true
	office_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	office_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	office_panel.add_child(office_scroll)
	var office := VBoxContainer.new()
	office.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	office.add_theme_constant_override("separation", 8)
	office_scroll.add_child(office)

	var title_row := HBoxContainer.new()
	title_row.add_theme_constant_override("separation", 16)
	office.add_child(title_row)
	title_row.add_child(_label("LOWBALL", 32, COL_ACCENT))
	title_row.add_child(_label(Sport.TOWN, 20, COL_TEXT))
	week_label = _label("Week 1 of %d" % Sport.SERIES_WEEKS, 18, COL_TEXT)
	title_row.add_child(week_label)
	record_label = _label("", 16, COL_TEXT)
	title_row.add_child(record_label)
	seed_label = _label("", 14, COL_MUTED)
	title_row.add_child(seed_label)

	goal_label = _label(Sport.GOAL_TEXT, 16, COL_ACCENT)
	goal_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	office.add_child(goal_label)
	rule_label = _label("%s %s %s %s" % [Sport.FINAL_TEXT, Sport.FINAL_TIE_TEXT, Sport.TIE_RULE, Sport.SEED_RULE], 14, COL_TEXT)
	rule_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	office.add_child(rule_label)

	var round_row := HBoxContainer.new()
	round_row.add_theme_constant_override("separation", 16)
	round_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	office.add_child(round_row)
	var schedule_box := VBoxContainer.new()
	schedule_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	schedule_box.size_flags_stretch_ratio = 1.45
	round_row.add_child(schedule_box)
	shape_label = _label(Sport.SCHEDULE_TEXT, 13, COL_MUTED)
	shape_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	schedule_box.add_child(shape_label)
	schedule_label = _label("", 14, COL_TEXT)
	schedule_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	schedule_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	schedule_box.add_child(schedule_label)
	var standings_box := VBoxContainer.new()
	standings_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	round_row.add_child(standings_box)
	standings_box.add_child(_label("Table", 16, COL_TEXT))
	standings_label = _label("", 14, COL_TEXT)
	standings_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	standings_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	standings_box.add_child(standings_label)

	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 12)
	columns.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	office.add_child(columns)

	var roster_panel := _section()
	roster_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	roster_panel.size_flags_stretch_ratio = 1.35
	columns.add_child(roster_panel)
	var roster_box := VBoxContainer.new()
	roster_box.add_theme_constant_override("separation", 4)
	roster_panel.add_child(roster_box)
	roster_box.add_child(_label(Sport.PLAYER_CLUB, 18, COL_HOME))
	roster_box.add_child(_label("Click a name to fill the selected slot. Keys 1-4 and Left/Right do the same.", 13, COL_MUTED))
	for i in Sport.ROSTER_SIZE:
		var roster_button := _make_button("Player")
		roster_button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		roster_button.pressed.connect(_on_roster_pressed.bind(i))
		roster_box.add_child(roster_button)
		roster_buttons.append(roster_button)

	var right_column := VBoxContainer.new()
	right_column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_column.add_theme_constant_override("separation", 6)
	columns.add_child(right_column)
	var opponent_panel := _section()
	opponent_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right_column.add_child(opponent_panel)
	var opponent_box := VBoxContainer.new()
	opponent_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	opponent_panel.add_child(opponent_box)
	fixture_title = _label("This week", 18, COL_AWAY)
	opponent_box.add_child(fixture_title)
	opponent_label = _label("", 14, COL_TEXT)
	opponent_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	opponent_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	opponent_box.add_child(opponent_label)
	right_column.add_child(_label("Lineup. Order is also Near, Mid, Far, and Rover.", 15, COL_TEXT))
	for slot in Sport.LINEUP_SIZE:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 6)
		right_column.add_child(row)
		var select := _make_button(str(slot + 1))
		select.custom_minimum_size = Vector2(44, 36)
		select.pressed.connect(_select_slot.bind(slot))
		row.add_child(select)
		slot_buttons.append(select)
		var previous := _make_button("<")
		previous.custom_minimum_size = Vector2(44, 36)
		previous.pressed.connect(cycle_slot.bind(slot, -1))
		row.add_child(previous)
		var name_label := _label("Batter", 16, COL_TEXT)
		name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(name_label)
		lineup_name_labels.append(name_label)
		var next := _make_button(">")
		next.custom_minimum_size = Vector2(44, 36)
		next.pressed.connect(cycle_slot.bind(slot, 1))
		row.add_child(next)
		row.add_child(_label("Fields " + str(Sport.SLOT_ROLE[slot]), 14, COL_MUTED))

	var choice_row := HBoxContainer.new()
	choice_row.add_theme_constant_override("separation", 18)
	office.add_child(choice_row)
	var tactic_box := VBoxContainer.new()
	tactic_box.add_theme_constant_override("separation", 4)
	choice_row.add_child(tactic_box)
	tactic_box.add_child(_label("Tactic", 16, COL_TEXT))
	var tactic_buttons_row := HBoxContainer.new()
	tactic_buttons_row.add_theme_constant_override("separation", 6)
	tactic_box.add_child(tactic_buttons_row)
	for tactic_name in Sport.TACTICS:
		var tactic_button := _make_button(Sport.TACTIC_LABEL[tactic_name])
		tactic_button.pressed.connect(_set_tactic.bind(tactic_name))
		tactic_buttons_row.add_child(tactic_button)
		tactic_buttons.append(tactic_button)
	var training_box := VBoxContainer.new()
	training_box.add_theme_constant_override("separation", 4)
	choice_row.add_child(training_box)
	training_box.add_child(_label("Training focus", 16, COL_TEXT))
	var training_buttons_row := HBoxContainer.new()
	training_buttons_row.add_theme_constant_override("separation", 6)
	training_box.add_child(training_buttons_row)
	for stat_name in Sport.STATS:
		var training_button := _make_button(Sport.STAT_LABEL[stat_name])
		training_button.pressed.connect(_set_training.bind(stat_name))
		training_buttons_row.add_child(training_button)
		training_buttons.append(training_button)

	tactic_help = _label("", 14, COL_TEXT)
	tactic_help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	office.add_child(tactic_help)
	training_help = _label("", 14, COL_MUTED)
	training_help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	office.add_child(training_help)
	error_label = _label("", 14, COL_BAD)
	error_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	office.add_child(error_label)

	var action_row := HBoxContainer.new()
	action_row.add_theme_constant_override("separation", 8)
	office.add_child(action_row)
	watch_button = _make_button("Watch at 1x")
	watch_button.pressed.connect(press_watch)
	action_row.add_child(watch_button)
	skip_button = _make_button("Skip to result")
	skip_button.pressed.connect(press_skip)
	action_row.add_child(skip_button)
	restart_button = _make_button("Restart series")
	restart_button.pressed.connect(press_restart)
	action_row.add_child(restart_button)

	help_label = _label(_office_help_text(), 13, COL_MUTED)
	help_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	office.add_child(help_label)

	match_panel = _full_margin()
	add_child(match_panel)
	var match_box := VBoxContainer.new()
	match_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	match_box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	match_box.add_theme_constant_override("separation", 6)
	match_panel.add_child(match_box)
	score_label = _label("", 22, COL_TEXT)
	match_box.add_child(score_label)
	pa_label = _label("", 15, COL_MUTED)
	match_box.add_child(pa_label)
	stat_strip = _label("", 14, COL_TEXT)
	stat_strip.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	match_box.add_child(stat_strip)
	field_board = FieldBoard.new()
	field_board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	field_board.size_flags_vertical = Control.SIZE_EXPAND_FILL
	field_board.custom_minimum_size = Vector2(0, 240)
	match_box.add_child(field_board)
	status_label = _label("", 14, COL_ACCENT)
	match_box.add_child(status_label)
	explanation_label = _label("", 16, COL_TEXT)
	explanation_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	explanation_label.custom_minimum_size = Vector2(0, 78)
	match_box.add_child(explanation_label)
	result_label = _label("", 15, COL_GOOD)
	result_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	result_label.visible = false
	match_box.add_child(result_label)
	log_scroll = ScrollContainer.new()
	log_scroll.custom_minimum_size = Vector2(0, 96)
	log_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	log_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	match_box.add_child(log_scroll)
	log_label = _label("", 13, COL_MUTED)
	log_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	log_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	log_scroll.add_child(log_label)
	var match_actions := HBoxContainer.new()
	match_actions.add_theme_constant_override("separation", 8)
	match_box.add_child(match_actions)
	match_skip_button = _make_button("Skip to result")
	match_skip_button.pressed.connect(press_skip)
	match_actions.add_child(match_skip_button)
	continue_button = _make_button("Continue")
	continue_button.pressed.connect(press_continue)
	match_actions.add_child(continue_button)
	var match_restart := _make_button("Restart series")
	match_restart.pressed.connect(press_restart)
	match_actions.add_child(match_restart)

	board_panel = _full_margin()
	add_child(board_panel)
	var board_scroll := ScrollContainer.new()
	board_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	board_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	board_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	board_panel.add_child(board_scroll)
	var board_box := VBoxContainer.new()
	board_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	board_box.add_theme_constant_override("separation", 10)
	board_scroll.add_child(board_box)
	board_box.add_child(_label("Board meeting", 32, COL_ACCENT))
	board_intro = _label(_board_intro_text(), 18, COL_TEXT)
	board_intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	board_box.add_child(board_intro)
	board_label = _label("", 16, COL_TEXT)
	board_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	board_box.add_child(board_label)
	board_restart_button = _make_button("Restart series")
	board_restart_button.pressed.connect(press_restart)
	board_box.add_child(board_restart_button)
	board_box.add_child(_label("Enter or R starts a new series. The new roster uses the next seed.", 14, COL_MUTED))


func _full_margin() -> MarginContainer:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 16)
	margin.add_theme_constant_override("margin_top", 12)
	margin.add_theme_constant_override("margin_right", 16)
	margin.add_theme_constant_override("margin_bottom", 12)
	return margin


func _section() -> PanelContainer:
	var panel := PanelContainer.new()
	var style := _box(COL_PANEL, Color(0, 0, 0, 0), 0)
	style.content_margin_left = 10
	style.content_margin_right = 10
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	panel.add_theme_stylebox_override("panel", style)
	return panel


func _label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _make_button(text: String) -> Button:
	var button := Button.new()
	button.text = text
	button.focus_mode = Control.FOCUS_ALL
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.custom_minimum_size = Vector2(0, 36)
	_paint_button(button, false)
	return button


func _box(bg: Color, border: Color, border_width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = bg
	style.set_corner_radius_all(4)
	style.content_margin_left = 10
	style.content_margin_right = 10
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	style.border_color = border
	style.set_border_width_all(border_width)
	return style


func _paint_button(button: Button, selected: bool) -> void:
	var bg := COL_ACCENT if selected else COL_PANEL_2
	var fg := COL_BG if selected else COL_TEXT
	button.add_theme_color_override("font_color", fg)
	button.add_theme_color_override("font_hover_color", fg)
	button.add_theme_color_override("font_pressed_color", fg)
	button.add_theme_color_override("font_focus_color", COL_BG if selected else COL_ACCENT)
	button.add_theme_stylebox_override("normal", _box(bg, Color(0, 0, 0, 0), 0))
	button.add_theme_stylebox_override("hover", _box(bg.lightened(0.08), COL_ACCENT, 1))
	button.add_theme_stylebox_override("pressed", _box(bg.darkened(0.08), COL_ACCENT, 2))
	button.add_theme_stylebox_override("focus", _box(bg, COL_ACCENT, 3))
	button.add_theme_stylebox_override("disabled", _box(COL_PANEL, COL_MUTED, 0))


func _apply_visibility() -> void:
	office_panel.visible = phase == "office"
	match_panel.visible = phase == "watch" or phase == "result"
	board_panel.visible = phase == "board"
	if result_label != null:
		result_label.visible = phase == "result"
	if match_skip_button != null:
		match_skip_button.visible = phase == "watch"
	if continue_button != null:
		continue_button.visible = phase == "result"


func _show_office() -> void:
	phase = "office"
	_refresh_office()
	_apply_visibility()
	_focus_control(watch_button)


func _show_board() -> void:
	phase = "board"
	if ticker != null:
		ticker.stop()
	_refresh_season_copy()
	board_label.text = _board_text()
	_apply_visibility()
	_focus_control(board_restart_button)


func _office_help_text() -> String:
	if Sport.CLUB_COUNT <= 20:
		return "The schedule lists all ten matches every week. There is no bye. Watch and Skip play your match, and the other nine matches are recorded with it. Training still drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 20th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 21:
		return "The schedule lists ten matches and one bye every week. Watch and Skip play your match, and the other nine matches are recorded with it. On a bye there is no match to watch. The other ten matches are recorded, and training still drills. Forty-two weeks means forty-two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 21st, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 22:
		return "The schedule lists all eleven matches every week. There is no bye. Watch and Skip play your match, and the other ten matches are recorded with it. Training still drills. Forty-two weeks means forty-two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 22nd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 23:
		return "The schedule lists eleven matches and one bye every week. Watch and Skip play your match, and the other ten matches are recorded with it. On a bye there is no match to watch. The other eleven matches are recorded, and training still drills. Forty-six weeks means forty-six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 23rd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 24:
		return "The schedule lists all twelve matches every week. There is no bye. Watch and Skip play your match, and the other eleven matches are recorded with it. Training still drills. Forty-six weeks means forty-six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 24th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 25:
		return "The schedule lists twelve matches and one bye every week. Watch and Skip play your match, and the other eleven matches are recorded with it. On a bye there is no match to watch. The other twelve matches are recorded, and training still drills. Fifty weeks means fifty drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 25th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 26:
		return "The schedule lists all thirteen matches every week. There is no bye. Watch and Skip play your match, and the other twelve matches are recorded with it. Training still drills. Fifty weeks means fifty drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 26th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 27:
		return "The schedule lists thirteen matches and one bye every week. Watch and Skip play your match, and the other twelve matches are recorded with it. On a bye there is no match to watch. The other thirteen matches are recorded, and training still drills. Fifty-four weeks means fifty-four drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 27th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 28:
		return "The schedule lists all fourteen matches every week. There is no bye. Watch and Skip play your match, and the other thirteen matches are recorded with it. Training still drills. Fifty-four weeks means fifty-four drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 28th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 29:
		return "The schedule lists fourteen matches and one bye every week. Watch and Skip play your match, and the other thirteen matches are recorded with it. On a bye there is no match to watch. The other fourteen matches are recorded, and training still drills. Fifty-eight weeks means fifty-eight drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 29th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 30:
		return "The schedule lists all fifteen matches every week. There is no bye. Watch and Skip play your match, and the other fourteen matches are recorded with it. Training still drills. Fifty-eight weeks means fifty-eight drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 30th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 31:
		return "The schedule lists fifteen matches and one bye every week. Watch and Skip play your match, and the other fourteen matches are recorded with it. On a bye there is no match to watch. The other fifteen matches are recorded, and training still drills. Sixty-two weeks means sixty-two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 31st, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 32:
		return "The schedule lists all sixteen matches every week. There is no bye. Watch and Skip play your match, and the other fifteen matches are recorded with it. Training still drills. Sixty-two weeks means sixty-two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 32nd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 33:
		return "The schedule lists sixteen matches and one bye every week. Watch and Skip play your match, and the other fifteen matches are recorded with it. On a bye there is no match to watch. The other sixteen matches are recorded, and training still drills. Sixty-six weeks means sixty-six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 33rd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 34:
		return "The schedule lists all seventeen matches every week. There is no bye. Watch and Skip play your match, and the other sixteen matches are recorded with it. Training still drills. Sixty-six weeks means sixty-six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 34th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 35:
		return "The schedule lists seventeen matches and one bye every week. Watch and Skip play your match, and the other sixteen matches are recorded with it. On a bye there is no match to watch. The other seventeen matches are recorded, and training still drills. Seventy weeks means seventy drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 35th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 36:
		return "The schedule lists all eighteen matches every week. There is no bye. Watch and Skip play your match, and the other seventeen matches are recorded with it. Training still drills. Seventy weeks means seventy drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 36th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 37:
		return "The schedule lists eighteen matches and one bye every week. Watch and Skip play your match, and the other seventeen matches are recorded with it. On a bye there is no match to watch. The other eighteen matches are recorded, and training still drills. Seventy-four weeks means seventy-four drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 37th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 38:
		return "The schedule lists all nineteen matches every week. There is no bye. Watch and Skip play your match, and the other eighteen matches are recorded with it. Training still drills. Seventy-four weeks means seventy-four drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 38th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 39:
		return "The schedule lists nineteen matches and one bye every week. Watch and Skip play your match, and the other eighteen matches are recorded with it. On a bye there is no match to watch. The other nineteen matches are recorded, and training still drills. Seventy-eight weeks means seventy-eight drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 39th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 40:
		return "The schedule lists all twenty matches every week. There is no bye. Watch and Skip play your match, and the other nineteen matches are recorded with it. Training still drills. Seventy-eight weeks means seventy-eight drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 40th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 41:
		return "The schedule lists twenty matches and one bye every week. Watch and Skip play your match, and the other nineteen matches are recorded with it. On a bye there is no match to watch. The other twenty matches are recorded, and training still drills. Eighty-two weeks means eighty-two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 41st, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 42:
		return "The schedule lists all twenty-one matches every week. There is no bye. Watch and Skip play your match, and the other twenty matches are recorded with it. Training still drills. Eighty-two weeks means eighty-two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 42nd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 43:
		return "The schedule lists twenty-one matches and one bye every week. Watch and Skip play your match, and the other twenty matches are recorded with it. On a bye there is no match to watch. The other twenty-one matches are recorded, and training still drills. Eighty-six weeks means eighty-six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 43rd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 44:
		return "The schedule lists all twenty-two matches every week. There is no bye. Watch and Skip play your match, and the other twenty-one matches are recorded with it. Training still drills. Eighty-six weeks means eighty-six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 44th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 45:
		return "The schedule lists twenty-two matches and one bye every week. Watch and Skip play your match, and the other twenty-one matches are recorded with it. On a bye there is no match to watch. The other twenty-two matches are recorded, and training still drills. Ninety weeks means ninety drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 45th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 46:
		return "The schedule lists all twenty-three matches every week. There is no bye. Watch and Skip play your match, and the other twenty-two matches are recorded with it. Training still drills. Ninety weeks means ninety drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 46th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 47:
		return "The schedule lists twenty-three matches and one bye every week. Watch and Skip play your match, and the other twenty-two matches are recorded with it. On a bye there is no match to watch. The other twenty-three matches are recorded, and training still drills. Ninety-four weeks means ninety-four drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 47th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 48:
		return "The schedule lists all twenty-four matches every week. There is no bye. Watch and Skip play your match, and the other twenty-three matches are recorded with it. Training still drills. Ninety-four weeks means ninety-four drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 48th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 49:
		return "The schedule lists twenty-four matches and one bye every week. Watch and Skip play your match, and the other twenty-three matches are recorded with it. On a bye there is no match to watch. The other twenty-four matches are recorded, and training still drills. Ninety-eight weeks means ninety-eight drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 49th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 50:
		return "The schedule lists all twenty-five matches every week. There is no bye. Watch and Skip play your match, and the other twenty-four matches are recorded with it. Training still drills. Ninety-eight weeks means ninety-eight drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 50th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 51:
		return "The schedule lists twenty-five matches and one bye every week. Watch and Skip play your match, and the other twenty-four matches are recorded with it. On a bye there is no match to watch. The other twenty-five matches are recorded, and training still drills. One hundred two weeks means one hundred two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 51st, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 52:
		return "The schedule lists all twenty-six matches every week. There is no bye. Watch and Skip play your match, and the other twenty-five matches are recorded with it. Training still drills. One hundred two weeks means one hundred two drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 52nd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 53:
		return "The schedule lists twenty-six matches and one bye every week. Watch and Skip play your match, and the other twenty-five matches are recorded with it. On a bye there is no match to watch. The other twenty-six matches are recorded, and training still drills. One hundred six weeks means one hundred six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 53rd, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 54:
		return "The schedule lists all twenty-seven matches every week. There is no bye. Watch and Skip play your match, and the other twenty-six matches are recorded with it. Training still drills. One hundred six weeks means one hundred six drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 54th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 55:
		return "The schedule lists twenty-seven matches and one bye every week. Watch and Skip play your match, and the other twenty-six matches are recorded with it. On a bye there is no match to watch. The other twenty-seven matches are recorded, and training still drills. One hundred ten weeks means one hundred ten drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 55th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	if Sport.CLUB_COUNT == 56:
		return "The schedule lists all twenty-eight matches every week. There is no bye. Watch and Skip play your match, and the other twenty-seven matches are recorded with it. Training still drills. One hundred ten weeks means one hundred ten drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 56th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."
	return "The schedule lists twenty-eight matches and one bye every week. Watch and Skip play your match, and the other twenty-seven matches are recorded with it. On a bye there is no match to watch. The other twenty-eight matches are recorded, and training still drills. One hundred fourteen weeks means one hundred fourteen drills. The final is a series, and the same lineup, tactic, training, Watch, and Skip work for every final game. A tie in a final game is not a win for either side, and the series continues until one club has two wins. If Lumen Reedmice finish 3rd through 57th, the season ends on the board. Keyboard: Tab then Enter. Keys 1-4 pick a slot, Left/Right change that batter, T tactic, Y training, W watch, S skip, N continue, R restart on the office or the board."


func _board_intro_text() -> String:
	if Sport.CLUB_COUNT <= 20:
		return "Thirty-eight-week double round-robin in %s, ten matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 21:
		return "Forty-two-week double round-robin in %s, ten matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 22:
		return "Forty-two-week double round-robin in %s, eleven matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 23:
		return "Forty-six-week double round-robin in %s, eleven matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 24:
		return "Forty-six-week double round-robin in %s, twelve matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 25:
		return "Fifty-week double round-robin in %s, twelve matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 26:
		return "Fifty-week double round-robin in %s, thirteen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 27:
		return "Fifty-four-week double round-robin in %s, thirteen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 28:
		return "Fifty-four-week double round-robin in %s, fourteen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 29:
		return "Fifty-eight-week double round-robin in %s, fourteen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 30:
		return "Fifty-eight-week double round-robin in %s, fifteen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 31:
		return "Sixty-two-week double round-robin in %s, fifteen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 32:
		return "Sixty-two-week double round-robin in %s, sixteen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 33:
		return "Sixty-six-week double round-robin in %s, sixteen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 34:
		return "Sixty-six-week double round-robin in %s, seventeen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 35:
		return "Seventy-week double round-robin in %s, seventeen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 36:
		return "Seventy-week double round-robin in %s, eighteen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 37:
		return "Seventy-four-week double round-robin in %s, eighteen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 38:
		return "Seventy-four-week double round-robin in %s, nineteen matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 39:
		return "Seventy-eight-week double round-robin in %s, nineteen matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 40:
		return "Seventy-eight-week double round-robin in %s, twenty matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 41:
		return "Eighty-two-week double round-robin in %s, twenty matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 42:
		return "Eighty-two-week double round-robin in %s, twenty-one matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 43:
		return "Eighty-six-week double round-robin in %s, twenty-one matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 44:
		return "Eighty-six-week double round-robin in %s, twenty-two matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 45:
		return "Ninety-week double round-robin in %s, twenty-two matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 46:
		return "Ninety-week double round-robin in %s, twenty-three matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 47:
		return "Ninety-four-week double round-robin in %s, twenty-three matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 48:
		return "Ninety-four-week double round-robin in %s, twenty-four matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 49:
		return "Ninety-eight-week double round-robin in %s, twenty-four matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 50:
		return "Ninety-eight-week double round-robin in %s, twenty-five matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 51:
		return "One-hundred-two-week double round-robin in %s, twenty-five matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 52:
		return "One-hundred-two-week double round-robin in %s, twenty-six matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 53:
		return "One-hundred-six-week double round-robin in %s, twenty-six matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 54:
		return "One-hundred-six-week double round-robin in %s, twenty-seven matches a week and no bye, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 55:
		return "One-hundred-ten-week double round-robin in %s, twenty-seven matches and one bye a week, then a best-of-three final." % Sport.TOWN
	if Sport.CLUB_COUNT == 56:
		return "One-hundred-ten-week double round-robin in %s, twenty-eight matches a week and no bye, then a best-of-three final." % Sport.TOWN
	return "One-hundred-fourteen-week double round-robin in %s, twenty-eight matches and one bye a week, then a best-of-three final." % Sport.TOWN


func _refresh_season_copy() -> void:
	if rule_label != null:
		rule_label.text = "%s %s %s %s" % [Sport.FINAL_TEXT, Sport.FINAL_TIE_TEXT, Sport.TIE_RULE, Sport.SEED_RULE]
	if shape_label != null:
		shape_label.text = Sport.SCHEDULE_TEXT
	if help_label != null:
		help_label.text = _office_help_text()
	if board_intro != null:
		board_intro.text = _board_intro_text()


func _refresh_office() -> void:
	if series == null or week_label == null:
		return
	_refresh_season_copy()
	if series.is_over():
		return
	var rec: Dictionary = series.record()
	var series_counts: Array = series.series_win_counts()
	var final_opponent := Sport.PLAYER_INDEX
	if series.in_final():
		final_opponent = _final_opponent_index()
		var game_no := int(series.final_game_index()) + 1
		week_label.text = "Final game %d" % game_no
		var note := "You reached the final."
		if series.final_games.size() > 0:
			var last: Dictionary = series.final_games[series.final_games.size() - 1]
			if str(last.get("winner", "")) == "tie":
				note = "Game %d was a tie, so it was not a win for either side. The series continues." % series.final_games.size()
		goal_label.text = "%s  %s Series wins: %s %d, %s %d." % [
			Sport.GOAL_TEXT,
			note,
			Sport.PLAYER_CLUB,
			int(series_counts[Sport.PLAYER_INDEX]),
			str(Sport.CLUB_NAMES[final_opponent]),
			int(series_counts[final_opponent]),
		]
	else:
		var shown_week: int = mini(int(series.week) + 1, Sport.SERIES_WEEKS)
		week_label.text = "Week %d of %d" % [shown_week, Sport.SERIES_WEEKS]
		goal_label.text = "%s  Points so far: %d from %d." % [Sport.GOAL_TEXT, int(rec["points"]), int(rec["played"])]
	seed_label.text = "Series seed %d" % int(series.seed)
	var on_bye: bool = (not series.in_final()) and bool(series.fixture().get("is_bye", false))
	var bat_note := "Bye week." if on_bye else ("You bat second." if series.player_bats_second() else "You bat first.")
	if series.in_final():
		record_label.text = "Record %d-%d-%d. Series %d-%d. %s" % [
			int(rec["wins"]),
			int(rec["losses"]),
			int(rec["ties"]),
			int(series_counts[Sport.PLAYER_INDEX]),
			int(series_counts[final_opponent]),
			bat_note,
		]
	else:
		record_label.text = "Record %d-%d-%d. %s" % [
			int(rec["wins"]),
			int(rec["losses"]),
			int(rec["ties"]),
			bat_note,
		]
	schedule_label.text = _schedule_text()
	standings_label.text = _standings_text()
	var card: Dictionary = series.fixture()
	if on_bye:
		fixture_title.text = "Bye week"
		fixture_title.add_theme_color_override("font_color", COL_MUTED)
	else:
		var opponent_name := str(card["away_club"]) if int(card["home"]) == Sport.PLAYER_INDEX else str(card["home_club"])
		if series.in_final():
			fixture_title.text = "Final game %d: %s" % [int(card.get("final_game", series.final_game_index() + 1)), opponent_name]
		else:
			fixture_title.text = opponent_name
		fixture_title.add_theme_color_override("font_color", _club_color(opponent_name))
	for i in roster_buttons.size():
		var player: Dictionary = series.player_roster[i]
		var slot_of := -1
		for slot in lineup.size():
			if int(lineup[slot]) == i:
				slot_of = slot
		var prefix := "Slot %d  " % (slot_of + 1) if slot_of >= 0 else "Bench   "
		var bits := prefix + str(player["player_name"])
		for key in Sport.STATS:
			bits += "   %s %d" % [Sport.STAT_LABEL[key], Sport.get_stat(player, key)]
		roster_buttons[i].text = bits
		_paint_button(roster_buttons[i], slot_of >= 0)
	for slot in lineup.size():
		var player: Dictionary = series.player_roster[int(lineup[slot])]
		lineup_name_labels[slot].text = str(player["player_name"])
		var selected := slot == selected_slot
		slot_buttons[slot].text = "%d%s" % [slot + 1, " *" if selected else ""]
		_paint_button(slot_buttons[slot], selected)
	for i in tactic_buttons.size():
		var tactic_name: String = Sport.TACTICS[i]
		var on := tactic_name == tactic
		tactic_buttons[i].text = Sport.TACTIC_LABEL[tactic_name] + (" [on]" if on else "")
		_paint_button(tactic_buttons[i], on)
	for i in training_buttons.size():
		var stat_name: String = Sport.STATS[i]
		var on := stat_name == training
		training_buttons[i].text = Sport.STAT_LABEL[stat_name] + (" [on]" if on else "")
		_paint_button(training_buttons[i], on)
	var tactic_line := str(TACTIC_HELP[tactic])
	if series.in_final():
		tactic_help.text = "%s %s" % [tactic_line, Sport.FINAL_TIE_TEXT]
		training_help.text = "After this final game, every %s player gains +1 %s, capped at %d. All %d clubs drill after every final game, including the clubs left out. The table does not change." % [
			Sport.PLAYER_CLUB, Sport.STAT_LABEL[training], Sport.STAT_CAP, Sport.CLUB_COUNT,
		]
	elif on_bye:
		tactic_help.text = tactic_line + " This week is a bye, so the tactic is not used. There is no match to watch."
		var bye_word: String = "ten" if Sport.MATCHES_PER_WEEK == 10 else ("eleven" if Sport.MATCHES_PER_WEEK == 11 else ("twelve" if Sport.MATCHES_PER_WEEK == 12 else ("thirteen" if Sport.MATCHES_PER_WEEK == 13 else ("fourteen" if Sport.MATCHES_PER_WEEK == 14 else ("fifteen" if Sport.MATCHES_PER_WEEK == 15 else ("sixteen" if Sport.MATCHES_PER_WEEK == 16 else ("seventeen" if Sport.MATCHES_PER_WEEK == 17 else ("eighteen" if Sport.MATCHES_PER_WEEK == 18 else ("nineteen" if Sport.MATCHES_PER_WEEK == 19 else ("twenty" if Sport.MATCHES_PER_WEEK == 20 else ("twenty-one" if Sport.MATCHES_PER_WEEK == 21 else ("twenty-two" if Sport.MATCHES_PER_WEEK == 22 else ("twenty-three" if Sport.MATCHES_PER_WEEK == 23 else ("twenty-four" if Sport.MATCHES_PER_WEEK == 24 else ("twenty-five" if Sport.MATCHES_PER_WEEK == 25 else ("twenty-six" if Sport.MATCHES_PER_WEEK == 26 else ("twenty-seven" if Sport.MATCHES_PER_WEEK == 27 else "twenty-eight")))))))))))))))))
		training_help.text = "After the week, every %s player gains +1 %s, capped at %d. All %d clubs drill every week, including the bye. The other %s matches are recorded." % [
			Sport.PLAYER_CLUB, Sport.STAT_LABEL[training], Sport.STAT_CAP, Sport.CLUB_COUNT, bye_word,
		]
	else:
		tactic_help.text = tactic_line
		var other_word: String = "nine" if Sport.MATCHES_PER_WEEK == 10 else ("ten" if Sport.MATCHES_PER_WEEK == 11 else ("eleven" if Sport.MATCHES_PER_WEEK == 12 else ("twelve" if Sport.MATCHES_PER_WEEK == 13 else ("thirteen" if Sport.MATCHES_PER_WEEK == 14 else ("fourteen" if Sport.MATCHES_PER_WEEK == 15 else ("fifteen" if Sport.MATCHES_PER_WEEK == 16 else ("sixteen" if Sport.MATCHES_PER_WEEK == 17 else ("seventeen" if Sport.MATCHES_PER_WEEK == 18 else ("eighteen" if Sport.MATCHES_PER_WEEK == 19 else ("nineteen" if Sport.MATCHES_PER_WEEK == 20 else ("twenty" if Sport.MATCHES_PER_WEEK == 21 else ("twenty-one" if Sport.MATCHES_PER_WEEK == 22 else ("twenty-two" if Sport.MATCHES_PER_WEEK == 23 else ("twenty-three" if Sport.MATCHES_PER_WEEK == 24 else ("twenty-four" if Sport.MATCHES_PER_WEEK == 25 else ("twenty-five" if Sport.MATCHES_PER_WEEK == 26 else ("twenty-six" if Sport.MATCHES_PER_WEEK == 27 else "twenty-seven")))))))))))))))))
		training_help.text = "After the week, every %s player gains +1 %s, capped at %d. All %d clubs drill every week. The other %s matches are recorded with yours." % [
			Sport.PLAYER_CLUB, Sport.STAT_LABEL[training], Sport.STAT_CAP, Sport.CLUB_COUNT, other_word,
		]
	opponent_label.text = _opponent_blurb()


func _lineup_bits(roster: Array, indices: Array) -> String:
	var bits: Array = []
	for n in indices.size():
		var player: Dictionary = roster[int(indices[n])]
		bits.append("%d %s (%s)" % [n + 1, str(player["player_name"]), str(Sport.SLOT_ROLE[n])])
	return ", ".join(bits)


func _final_opponent_index() -> int:
	var pair: Array = series.finalist_indices()
	if int(pair[0]) == Sport.PLAYER_INDEX:
		return int(pair[1])
	return int(pair[0])


func _place_word(place: int) -> String:
	if place == 1:
		return "1st"
	if place == 2:
		return "2nd"
	if place == 3:
		return "3rd"
	return "%dth" % place


func _posted_plans(card: Dictionary, plan_week: int) -> String:
	var home_i := int(card["home"])
	var away_i := int(card["away"])
	var home_plan: Dictionary = Sport.opponent_plan(series.rosters[home_i], plan_week, home_i)
	var away_plan: Dictionary = Sport.opponent_plan(series.rosters[away_i], plan_week, away_i)
	return "%s host %s. %s posted %s. Lineup: %s. %s posted %s. Lineup: %s." % [
		str(card["home_club"]),
		str(card["away_club"]),
		str(card["home_club"]),
		Sport.TACTIC_LABEL[str(home_plan["tactic"])],
		_lineup_bits(series.rosters[home_i], home_plan["lineup"]),
		str(card["away_club"]),
		Sport.TACTIC_LABEL[str(away_plan["tactic"])],
		_lineup_bits(series.rosters[away_i], away_plan["lineup"]),
	]


func _other_fixture_line(card: Dictionary, plan_week: int) -> String:
	return "Other match: %s" % _posted_plans(card, plan_week)


func _opponent_blurb() -> String:
	var card: Dictionary = series.fixture()
	if bool(card.get("is_bye", false)):
		var bye_lines: Array = []
		var bye_word: String = "ten" if Sport.MATCHES_PER_WEEK == 10 else ("eleven" if Sport.MATCHES_PER_WEEK == 11 else ("twelve" if Sport.MATCHES_PER_WEEK == 12 else ("thirteen" if Sport.MATCHES_PER_WEEK == 13 else ("fourteen" if Sport.MATCHES_PER_WEEK == 14 else ("fifteen" if Sport.MATCHES_PER_WEEK == 15 else ("sixteen" if Sport.MATCHES_PER_WEEK == 16 else ("seventeen" if Sport.MATCHES_PER_WEEK == 17 else ("eighteen" if Sport.MATCHES_PER_WEEK == 18 else ("nineteen" if Sport.MATCHES_PER_WEEK == 19 else ("twenty" if Sport.MATCHES_PER_WEEK == 20 else ("twenty-one" if Sport.MATCHES_PER_WEEK == 21 else ("twenty-two" if Sport.MATCHES_PER_WEEK == 22 else ("twenty-three" if Sport.MATCHES_PER_WEEK == 23 else ("twenty-four" if Sport.MATCHES_PER_WEEK == 24 else ("twenty-five" if Sport.MATCHES_PER_WEEK == 25 else ("twenty-six" if Sport.MATCHES_PER_WEEK == 26 else ("twenty-seven" if Sport.MATCHES_PER_WEEK == 27 else "twenty-eight")))))))))))))))))
		bye_lines.append("Bye. There is no match to watch. The other %s matches are recorded. No match is recorded for %s." % [bye_word, str(card["bye_club"])])
		for other in series.other_fixtures():
			bye_lines.append(_other_fixture_line(other, int(series.week)))
		bye_lines.append("You still drill. Lineup and tactic wait for your next match. Batting second gives no stat bonus.")
		return "\n".join(bye_lines)
	var plan_week := int(series.week)
	var opponent_i := int(card["away"]) if int(card["home"]) == Sport.PLAYER_INDEX else int(card["home"])
	if series.in_final():
		plan_week = Sport.SERIES_WEEKS + series.final_game_index()
	var plan: Dictionary = Sport.opponent_plan(series.rosters[opponent_i], plan_week, opponent_i)
	var where := "You are home and bat second." if series.player_bats_second() else "You are away and bat first."
	var drill_when := "the week"
	if series.in_final():
		var ahead := str(Sport.CLUB_NAMES[int(series.finalist_indices()[0])])
		where = "Final game %d. %s The club that led after the league was %s. That club is home for game 1 and game 3. %s" % [
			int(card.get("final_game", 1)), where, ahead, Sport.FINAL_TIE_TEXT,
		]
		drill_when = "this game"
	var lines := "%s\nPosted tactic: %s.\nLineup: %s.\nThey drill %s after %s.\nBatting second gives no stat bonus. The side that bats second is only the bottom of each inning." % [
		where,
		Sport.TACTIC_LABEL[str(plan["tactic"])],
		_lineup_bits(series.rosters[opponent_i], plan["lineup"]),
		Sport.STAT_LABEL[str(plan["training"])],
		drill_when,
	]
	if series.in_final():
		return lines
	var extras: Array = [lines]
	for other in series.other_fixtures():
		extras.append(_other_fixture_line(other, plan_week))
	return "\n".join(extras)


func _schedule_text() -> String:
	var lines: Array = []
	for w in Sport.SERIES_WEEKS:
		var cards: Array = Sport.week_fixtures(w)
		var current := w == int(series.week) and int(series.week) < Sport.SERIES_WEEKS
		var prefix := "> " if current else "  "
		for slot in cards.size():
			var card: Dictionary = cards[slot]
			var result_index := w * Sport.MATCHES_PER_WEEK + slot
			var match_bit := "%s vs %s" % [str(card["home_club"]), str(card["away_club"])]
			if result_index < series.results.size():
				var result: Dictionary = series.results[result_index]
				match_bit = "%s %d, %s %d" % [
					str(result["home_club"]),
					int(result["home_score"]),
					str(result["away_club"]),
					int(result["away_score"]),
				]
			if slot == 0:
				lines.append("%sWeek %d   %s" % [prefix, w + 1, match_bit])
			else:
				lines.append("           %s" % match_bit)
		var bye_index := Sport.week_bye(w)
		if bye_index >= 0:
			lines.append("           %s bye" % str(Sport.CLUB_NAMES[bye_index]))
	if int(series.week) >= Sport.SERIES_WEEKS and series.reached_final():
		for game in series.final_games:
			lines.append("  Final game %d   %s %d, %s %d" % [
				int(game["final_game"]),
				str(game["home_club"]),
				int(game["home_score"]),
				str(game["away_club"]),
				int(game["away_score"]),
			])
		if series.in_final():
			var final_card: Dictionary = series.fixture()
			lines.append("> Final game %d   %s vs %s" % [
				int(final_card["final_game"]),
				str(final_card["home_club"]),
				str(final_card["away_club"]),
			])
	elif int(series.week) >= Sport.SERIES_WEEKS:
		var ordered: Array = Sport.sorted_table(series.table())
		lines.append("  Final   not played. %s finished %s." % [Sport.PLAYER_CLUB, _place_word(series.place())])
		lines.append("  The clubs ahead were %s and %s." % [str(ordered[0]["club"]), str(ordered[1]["club"])])
	return "\n".join(lines)


func _ppg_text(points: int, played: int) -> String:
	if played <= 0:
		return "-"
	var milli := int((float(points) * 1000.0) / float(played))
	return "%d.%03d per game" % [int(milli / 1000.0), milli % 1000]


func _run_diff_text(value: int) -> String:
	if value > 0:
		return "run diff +%d" % value
	return "run diff %d" % value


func _standings_text() -> String:
	var rows: Array = Sport.sorted_table(series.table())
	var lines: Array = [
		Sport.TIE_RULE,
		"Series seed order: %s." % Sport.seed_order_names(int(series.seed)),
	]
	if int(series.week) >= Sport.SERIES_WEEKS:
		lines.append("The final does not change the table.")
	if series.reached_final():
		var counts: Array = series.series_win_counts()
		var pair: Array = series.finalist_indices()
		lines.append("Final series wins: %s %d, %s %d. First club to %d wins takes the series." % [
			str(Sport.CLUB_NAMES[int(pair[0])]),
			int(counts[int(pair[0])]),
			str(Sport.CLUB_NAMES[int(pair[1])]),
			int(counts[int(pair[1])]),
			Sport.FINAL_WINS_NEEDED,
		])
	for row in rows:
		lines.append("%s   %d-%d-%d   %d pts from %d   %s   %s" % [
			str(row["club"]),
			int(row["wins"]),
			int(row["losses"]),
			int(row["ties"]),
			int(row["points"]),
			int(row["played"]),
			_ppg_text(int(row["points"]), int(row["played"])),
			_run_diff_text(int(row["run_diff"])),
		])
	return "\n".join(lines)


func _select_slot(slot: int) -> void:
	if phase != "office":
		return
	selected_slot = clampi(slot, 0, Sport.LINEUP_SIZE - 1)
	_refresh_office()


func _set_tactic(next_tactic: String) -> void:
	if phase != "office":
		return
	tactic = next_tactic
	_refresh_office()


func _set_training(next_focus: String) -> void:
	if phase != "office":
		return
	training = next_focus
	_refresh_office()


func _cycle_tactic() -> void:
	var index := Sport.TACTICS.find(tactic)
	if index < 0:
		index = 0
	tactic = str(Sport.TACTICS[(index + 1) % Sport.TACTICS.size()])
	_refresh_office()


func _cycle_training() -> void:
	var index := Sport.STATS.find(training)
	if index < 0:
		index = 0
	training = str(Sport.STATS[(index + 1) % Sport.STATS.size()])
	_refresh_office()


func _on_roster_pressed(index: int) -> void:
	assign_player_to_selected(index)


func _start_playback() -> bool:
	var played: Dictionary = series.begin_match(lineup, tactic, training)
	if not bool(played.get("ok", false)):
		error_label.text = str(played.get("error", "Could not start the match."))
		return false
	error_label.text = ""
	current_match = played
	watch_log = []
	shown = 0
	_sync_log_label()
	result_label.text = ""
	return true


func _pa_count() -> int:
	if current_match.is_empty():
		return 0
	return (current_match["plate_appearances"] as Array).size()


func _reveal(index: int) -> void:
	var appearances: Array = current_match["plate_appearances"]
	var pa: Dictionary = appearances[index]
	if watch_log.size() == index:
		watch_log.append(str(pa["explanation"]))
		_sync_log_label()
	explanation_label.text = str(pa["explanation"])
	var away_score := int(pa["away_score"])
	var home_score := int(pa["home_score"])
	score_label.text = "%s  %d      %s  %d" % [
		str(current_match["away_club"]), away_score, str(current_match["home_club"]), home_score,
	]
	pa_label.text = "Inning %d %s  ·  plate appearance %d of %d  ·  %s batting  ·  1x, one plate appearance a second" % [
		int(pa["inning"]), str(pa["half"]), index + 1, appearances.size(), str(pa["batting_club"]),
	]
	stat_strip.text = _batter_strip(pa)
	var fielding_names: Array = current_match["away_names"]
	if str(pa["fielding_club"]) == str(current_match["home_club"]):
		fielding_names = current_match["home_names"]
	field_board.present(
		pa,
		fielding_names,
		_club_color(str(pa["batting_club"])),
		_club_color(str(pa["fielding_club"]))
	)
	var status := ""
	if index > 0:
		var previous: Dictionary = appearances[index - 1]
		var new_half := str(previous["half"]) != str(pa["half"]) or int(previous["inning"]) != int(pa["inning"])
		if bool(previous["mark_after"]) and new_half:
			status = "The mark did not carry into this half."
	status_label.text = status


func _batter_strip(pa: Dictionary) -> String:
	return "%s    Lash %d   Eye %d   Legs %d   Glove %d   Arm %d   Read %d" % [
		str(pa["batter_name"]),
		int(pa["base_lash"]),
		int(pa["base_eye"]),
		int(pa["base_legs"]),
		int(pa["batter_glove"]),
		int(pa["batter_arm"]),
		int(pa["base_read"]),
	]


func _sync_log_label() -> void:
	if log_label == null:
		return
	if watch_log.is_empty():
		log_label.text = "Watch log"
	else:
		log_label.text = "Watch log\n" + "\n".join(watch_log)


func _on_tick() -> void:
	if phase != "watch":
		ticker.stop()
		return
	var total := _pa_count()
	if shown >= total:
		ticker.stop()
		_enter_result()
		return
	_reveal(shown)
	shown += 1


func _enter_result() -> void:
	phase = "result"
	if ticker != null:
		ticker.stop()
	result_label.text = _result_text(current_match)
	_apply_visibility()
	_focus_control(continue_button)


func _other_match_line(other: Dictionary) -> String:
	return "Other match: %s" % _score_sentence(other)


func _score_sentence(other: Dictionary) -> String:
	var home_club := str(other["home_club"])
	var away_club := str(other["away_club"])
	var verdict := "Tie"
	if int(other["home_score"]) > int(other["away_score"]):
		verdict = "%s won" % home_club
	elif int(other["away_score"]) > int(other["home_score"]):
		verdict = "%s won" % away_club
	return "%s %d, %s %d. %s." % [
		home_club, int(other["home_score"]), away_club, int(other["away_score"]), verdict,
	]


func _wins_including(played: Dictionary) -> Array:
	var counts: Array = series.series_win_counts()
	var winner := str(played.get("winner", "tie"))
	if winner == "home":
		var home_index := int(played["home_index"])
		counts[home_index] = int(counts[home_index]) + 1
	elif winner == "away":
		var away_index := int(played["away_index"])
		counts[away_index] = int(counts[away_index]) + 1
	return counts


func _series_follow(played: Dictionary) -> String:
	var counts := _wins_including(played)
	var player_wins := int(counts[Sport.PLAYER_INDEX])
	var opponent_index := int(played["opponent_index"])
	var opponent_wins := int(counts[opponent_index])
	var game_no := int(played["final_game"])
	if player_wins >= Sport.FINAL_WINS_NEEDED:
		return "%s won the series, %s to %s." % [Sport.PLAYER_CLUB, _wins_word(player_wins), _wins_word(opponent_wins)]
	if opponent_wins >= Sport.FINAL_WINS_NEEDED:
		return "%s lost the series, %s to %s." % [Sport.PLAYER_CLUB, _wins_word(player_wins), _wins_word(opponent_wins)]
	var next_home: int = series.final_home_index(game_no)
	var next_name := str(Sport.CLUB_NAMES[next_home])
	if str(played.get("winner", "")) == "tie":
		return "A tie is not a win for either side. The series continues to game %d. %s will be home and bat second." % [game_no + 1, next_name]
	return "The series continues to game %d. Neither club has two wins. %s will be home and bat second." % [game_no + 1, next_name]


func _result_text(played: Dictionary) -> String:
	var lines: Array = []
	if bool(played.get("is_final", false)):
		var word := _result_word(str(played["player_result"]))
		var order := "second" if bool(played["player_bats_second"]) else "first"
		lines.append("Final game %d: %s %d, %s %d. %s. You batted %s. %s against %s." % [
			int(played["final_game"]),
			Sport.PLAYER_CLUB,
			int(played["player_score"]),
			str(played["opponent_club"]),
			int(played["opponent_score"]),
			word,
			order,
			Sport.TACTIC_LABEL[str(played["player_tactic"])],
			Sport.TACTIC_LABEL[str(played["opponent_tactic"])],
		])
		lines.append(_series_follow(played))
	elif str(played.get("player_result", "")) == "bye":
		var bye_word: String = "ten" if Sport.MATCHES_PER_WEEK == 10 else ("eleven" if Sport.MATCHES_PER_WEEK == 11 else ("twelve" if Sport.MATCHES_PER_WEEK == 12 else ("thirteen" if Sport.MATCHES_PER_WEEK == 13 else ("fourteen" if Sport.MATCHES_PER_WEEK == 14 else ("fifteen" if Sport.MATCHES_PER_WEEK == 15 else ("sixteen" if Sport.MATCHES_PER_WEEK == 16 else ("seventeen" if Sport.MATCHES_PER_WEEK == 17 else ("eighteen" if Sport.MATCHES_PER_WEEK == 18 else ("nineteen" if Sport.MATCHES_PER_WEEK == 19 else ("twenty" if Sport.MATCHES_PER_WEEK == 20 else ("twenty-one" if Sport.MATCHES_PER_WEEK == 21 else ("twenty-two" if Sport.MATCHES_PER_WEEK == 22 else ("twenty-three" if Sport.MATCHES_PER_WEEK == 23 else ("twenty-four" if Sport.MATCHES_PER_WEEK == 24 else ("twenty-five" if Sport.MATCHES_PER_WEEK == 25 else ("twenty-six" if Sport.MATCHES_PER_WEEK == 26 else ("twenty-seven" if Sport.MATCHES_PER_WEEK == 27 else "twenty-eight")))))))))))))))))
		lines.append("Bye. There is no match to watch. The other %s matches are recorded. No match is recorded for %s." % [bye_word, str(played.get("bye_club", ""))])
		if played.has("other_matches"):
			for other in played["other_matches"]:
				lines.append(_other_match_line(other))
	elif bool(played["player_played"]):
		var word := _result_word(str(played["player_result"]))
		var order := "second" if bool(played["player_bats_second"]) else "first"
		lines.append("Score: %s %d, %s %d. %s. You batted %s. %s against %s." % [
			Sport.PLAYER_CLUB,
			int(played["player_score"]),
			str(played["opponent_club"]),
			int(played["opponent_score"]),
			word,
			order,
			Sport.TACTIC_LABEL[str(played["player_tactic"])],
			Sport.TACTIC_LABEL[str(played["opponent_tactic"])],
		])
		if played.has("other_matches"):
			for other in played["other_matches"]:
				lines.append(_other_match_line(other))
	var focuses: Array = played["focuses"]
	for club_index in Sport.CLUB_COUNT:
		var notes: Array = Sport.preview_training(series.rosters[club_index], str(focuses[club_index]))
		var sentence := _drill_sentence(notes, str(Sport.CLUB_NAMES[club_index]))
		if sentence != "":
			lines.append(sentence)
	return "\n".join(lines)


func _drill_sentence(notes: Array, club: String) -> String:
	if notes.is_empty():
		return ""
	var raised := 0
	var capped := 0
	for note in notes:
		if int(note["after"]) == int(note["before"]):
			capped += 1
		else:
			raised += 1
	return "%s drill %s: %d gained 1, %d already at %d." % [
		club, Sport.STAT_LABEL[str(notes[0]["stat"])], raised, capped, Sport.STAT_CAP,
	]


func _board_match_line(result: Dictionary, lead: String) -> String:
	if bool(result["player_played"]):
		var order := "Batted second" if bool(result["player_bats_second"]) else "Batted first"
		return "%s: %s %d, %s %d. %s. %s. %s against %s." % [
			lead,
			Sport.PLAYER_CLUB,
			int(result["player_score"]),
			str(result["opponent_club"]),
			int(result["opponent_score"]),
			_result_word(str(result["player_result"])),
			order,
			Sport.TACTIC_LABEL[str(result["player_tactic"])],
			Sport.TACTIC_LABEL[str(result["opponent_tactic"])],
		]
	var home_club := str(result["home_club"])
	var away_club := str(result["away_club"])
	var verdict := "Tie"
	if int(result["home_score"]) > int(result["away_score"]):
		verdict = "%s won" % home_club
	elif int(result["away_score"]) > int(result["home_score"]):
		verdict = "%s won" % away_club
	return "%s: %s %d, %s %d. %s." % [
		lead,
		home_club,
		int(result["home_score"]),
		away_club,
		int(result["away_score"]),
		verdict,
	]


func _final_board_lines() -> Array:
	var ordered: Array = Sport.sorted_table(series.table())
	var home_name := str(ordered[0]["club"])
	var away_name := str(ordered[1]["club"])
	var lines: Array = []
	if not series.reached_final():
		lines.append("The final: not played. %s finished %s and missed it, so the season ends without a final." % [
			Sport.PLAYER_CLUB, _place_word(series.place()),
		])
		lines.append("The clubs ahead were %s at home and %s away." % [home_name, away_name])
		return lines
	for game in series.final_games:
		lines.append(_board_match_line(game, "Final game %d" % int(game["final_game"])))
		if str(game.get("winner", "")) == "tie":
			lines.append("Game %d was a tie. A tie is not a win for either side, so the series continued." % int(game["final_game"]))
	var counts: Array = series.series_win_counts()
	var opponent_index := _final_opponent_index()
	var player_wins := int(counts[Sport.PLAYER_INDEX])
	var opponent_wins := int(counts[opponent_index])
	if series.series_winner_index() == Sport.PLAYER_INDEX:
		lines.append("%s reached the final and won the series, %s to %s." % [Sport.PLAYER_CLUB, _wins_word(player_wins), _wins_word(opponent_wins)])
	elif series.series_winner_index() >= 0:
		lines.append("%s reached the final and lost the series, %s to %s." % [Sport.PLAYER_CLUB, _wins_word(player_wins), _wins_word(opponent_wins)])
	else:
		lines.append("The series is unfinished.")
	return lines


func _board_text() -> String:
	var rec: Dictionary = series.record()
	var verdict := "MET" if series.goal_met() else "MISSED"
	var lines: Array = []
	lines.append(Sport.GOAL_TEXT)
	lines.append(Sport.FINAL_TEXT)
	lines.append(Sport.FINAL_TIE_TEXT)
	lines.append(Sport.TIE_RULE)
	lines.append(Sport.SEED_RULE)
	lines.append("Series seed order: %s." % Sport.seed_order_names(int(series.seed)))
	lines.append(Sport.SCHEDULE_TEXT)
	lines.append("Result: %s" % verdict)
	lines.append("Your points: %d from %d. Record %d-%d-%d." % [
		int(rec["points"]), int(rec["played"]), int(rec["wins"]), int(rec["losses"]), int(rec["ties"]),
	])
	lines.append("")
	lines.append(_standings_text())
	lines.append("")
	for line in _final_board_lines():
		lines.append(line)
	lines.append("")
	for w in Sport.SERIES_WEEKS:
		var announced_bye := false
		for slot in Sport.MATCHES_PER_WEEK:
			var index := w * Sport.MATCHES_PER_WEEK + slot
			if index >= series.results.size():
				continue
			var result: Dictionary = series.results[index]
			if not announced_bye and int(result.get("bye_index", -1)) == Sport.PLAYER_INDEX:
				lines.append("Week %d: Bye. There is no match to watch. You had the bye." % (w + 1))
				announced_bye = true
			var lead := "Week %d" % (w + 1)
			if not bool(result["player_played"]):
				lead = "Week %d other match" % (w + 1)
			lines.append(_board_match_line(result, lead))
	lines.append("")
	lines.append("Roster after drilling (cap %d):" % Sport.STAT_CAP)
	for player in series.player_roster:
		var bits := str(player["player_name"])
		for key in Sport.STATS:
			bits += "  %s %d" % [Sport.STAT_LABEL[key], Sport.get_stat(player, key)]
		lines.append(bits)
	return "\n".join(lines)


func _wins_word(count: int) -> String:
	if count == 1:
		return "1 win"
	return "%d wins" % count


func _result_word(kind: String) -> String:
	if kind == "win":
		return "Win"
	if kind == "loss":
		return "Loss"
	return "Tie"


func _club_color(club: String) -> Color:
	if club == str(Sport.CLUB_NAMES[0]):
		return COL_HOME
	if club == str(Sport.CLUB_NAMES[1]):
		return COL_AWAY
	if club == str(Sport.CLUB_NAMES[2]):
		return COL_THIRD
	if club == str(Sport.CLUB_NAMES[3]):
		return COL_FOURTH
	if club == str(Sport.CLUB_NAMES[4]):
		return COL_FIFTH
	if club == str(Sport.CLUB_NAMES[5]):
		return COL_SIXTH
	if club == str(Sport.CLUB_NAMES[6]):
		return COL_SEVENTH
	if club == str(Sport.CLUB_NAMES[7]):
		return COL_EIGHTH
	if club == str(Sport.CLUB_NAMES[8]):
		return COL_NINTH
	if club == str(Sport.CLUB_NAMES[9]):
		return COL_TENTH
	if club == str(Sport.CLUB_NAMES[10]):
		return COL_ELEVENTH
	if club == str(Sport.CLUB_NAMES[11]):
		return COL_TWELFTH
	if club == str(Sport.CLUB_NAMES[12]):
		return COL_THIRTEENTH
	if club == str(Sport.CLUB_NAMES[13]):
		return COL_FOURTEENTH
	if club == str(Sport.CLUB_NAMES[14]):
		return COL_FIFTEENTH
	if club == str(Sport.CLUB_NAMES[15]):
		return COL_SIXTEENTH
	if club == str(Sport.CLUB_NAMES[16]):
		return COL_SEVENTEENTH
	if club == str(Sport.CLUB_NAMES[17]):
		return COL_EIGHTEENTH
	if club == str(Sport.CLUB_NAMES[18]):
		return COL_NINETEENTH
	if club == str(Sport.CLUB_NAMES[19]):
		return COL_TWENTIETH
	if Sport.CLUB_NAMES.size() > 20 and club == str(Sport.CLUB_NAMES[20]):
		return COL_TWENTY_FIRST
	if Sport.CLUB_NAMES.size() > 21 and club == str(Sport.CLUB_NAMES[21]):
		return COL_TWENTY_SECOND
	if Sport.CLUB_NAMES.size() > 22 and club == str(Sport.CLUB_NAMES[22]):
		return COL_TWENTY_THIRD
	if Sport.CLUB_NAMES.size() > 23 and club == str(Sport.CLUB_NAMES[23]):
		return COL_TWENTY_FOURTH
	if Sport.CLUB_NAMES.size() > 24 and club == str(Sport.CLUB_NAMES[24]):
		return COL_TWENTY_FIFTH
	if Sport.CLUB_NAMES.size() > 25 and club == str(Sport.CLUB_NAMES[25]):
		return COL_TWENTY_SIXTH
	if Sport.CLUB_NAMES.size() > 26 and club == str(Sport.CLUB_NAMES[26]):
		return COL_TWENTY_SEVENTH
	if Sport.CLUB_NAMES.size() > 27 and club == str(Sport.CLUB_NAMES[27]):
		return COL_TWENTY_EIGHTH
	if Sport.CLUB_NAMES.size() > 28 and club == str(Sport.CLUB_NAMES[28]):
		return COL_TWENTY_NINTH
	if Sport.CLUB_NAMES.size() > 29 and club == str(Sport.CLUB_NAMES[29]):
		return COL_THIRTIETH
	if Sport.CLUB_NAMES.size() > 30 and club == str(Sport.CLUB_NAMES[30]):
		return COL_THIRTY_FIRST
	if Sport.CLUB_NAMES.size() > 31 and club == str(Sport.CLUB_NAMES[31]):
		return COL_THIRTY_SECOND
	if Sport.CLUB_NAMES.size() > 32 and club == str(Sport.CLUB_NAMES[32]):
		return COL_THIRTY_THIRD
	if Sport.CLUB_NAMES.size() > 33 and club == str(Sport.CLUB_NAMES[33]):
		return COL_THIRTY_FOURTH
	if Sport.CLUB_NAMES.size() > 34 and club == str(Sport.CLUB_NAMES[34]):
		return COL_THIRTY_FIFTH
	if Sport.CLUB_NAMES.size() > 35 and club == str(Sport.CLUB_NAMES[35]):
		return COL_THIRTY_SIXTH
	if Sport.CLUB_NAMES.size() > 36 and club == str(Sport.CLUB_NAMES[36]):
		return COL_THIRTY_SEVENTH
	if Sport.CLUB_NAMES.size() > 37 and club == str(Sport.CLUB_NAMES[37]):
		return COL_THIRTY_EIGHTH
	if Sport.CLUB_NAMES.size() > 38 and club == str(Sport.CLUB_NAMES[38]):
		return COL_THIRTY_NINTH
	if Sport.CLUB_NAMES.size() > 39 and club == str(Sport.CLUB_NAMES[39]):
		return COL_FORTIETH
	if Sport.CLUB_NAMES.size() > 40 and club == str(Sport.CLUB_NAMES[40]):
		return COL_FORTY_FIRST
	if Sport.CLUB_NAMES.size() > 41 and club == str(Sport.CLUB_NAMES[41]):
		return COL_FORTY_SECOND
	if Sport.CLUB_NAMES.size() > 42 and club == str(Sport.CLUB_NAMES[42]):
		return COL_FORTY_THIRD
	if Sport.CLUB_NAMES.size() > 43 and club == str(Sport.CLUB_NAMES[43]):
		return COL_FORTY_FOURTH
	if Sport.CLUB_NAMES.size() > 44 and club == str(Sport.CLUB_NAMES[44]):
		return COL_FORTY_FIFTH
	if Sport.CLUB_NAMES.size() > 45 and club == str(Sport.CLUB_NAMES[45]):
		return COL_FORTY_SIXTH
	if Sport.CLUB_NAMES.size() > 46 and club == str(Sport.CLUB_NAMES[46]):
		return COL_FORTY_SEVENTH
	if Sport.CLUB_NAMES.size() > 47 and club == str(Sport.CLUB_NAMES[47]):
		return COL_FORTY_EIGHTH
	if Sport.CLUB_NAMES.size() > 48 and club == str(Sport.CLUB_NAMES[48]):
		return COL_FORTY_NINTH
	if Sport.CLUB_NAMES.size() > 49 and club == str(Sport.CLUB_NAMES[49]):
		return COL_FIFTIETH
	if Sport.CLUB_NAMES.size() > 50 and club == str(Sport.CLUB_NAMES[50]):
		return COL_FIFTY_FIRST
	if Sport.CLUB_NAMES.size() > 51 and club == str(Sport.CLUB_NAMES[51]):
		return COL_FIFTY_SECOND
	if Sport.CLUB_NAMES.size() > 52 and club == str(Sport.CLUB_NAMES[52]):
		return COL_FIFTY_THIRD
	if Sport.CLUB_NAMES.size() > 53 and club == str(Sport.CLUB_NAMES[53]):
		return COL_FIFTY_FOURTH
	if Sport.CLUB_NAMES.size() > 54 and club == str(Sport.CLUB_NAMES[54]):
		return COL_FIFTY_FIFTH
	if Sport.CLUB_NAMES.size() > 55 and club == str(Sport.CLUB_NAMES[55]):
		return COL_FIFTY_SIXTH
	if Sport.CLUB_NAMES.size() > 56 and club == str(Sport.CLUB_NAMES[56]):
		return COL_FIFTY_SEVENTH
	return COL_MUTED


func _focus_control(control: Control) -> void:
	if control == null or not is_inside_tree():
		return
	if not control.visible:
		return
	control.grab_focus()


class FieldBoard extends Control:
	var active_zone := ""
	var mark_on := false
	var batter_name := ""
	var names: Array = ["", "", "", ""]
	var batting_color := Color("D4652F")
	var fielding_color := Color("2A9D8F")

	func _ready() -> void:
		resized.connect(queue_redraw)

	func present(pa: Dictionary, fielding_names: Array, bat_color: Color, field_color: Color) -> void:
		active_zone = str(pa["zone"])
		mark_on = bool(pa["mark_after"])
		batter_name = str(pa["batter_name"])
		names = fielding_names
		batting_color = bat_color
		fielding_color = field_color
		queue_redraw()

	func _draw() -> void:
		var width := size.x
		var height := size.y
		if width < 20.0 or height < 20.0:
			return
		draw_rect(Rect2(Vector2.ZERO, size), Color("14361C"))
		var font := ThemeDB.fallback_font
		var top := 8.0
		var band_h := (height - 64.0) / 3.0
		if band_h < 8.0:
			return
		var zones := ["far", "mid", "near"]
		var zone_slot := [2, 1, 0]
		var fills := [Color("1A4A28"), Color("2A6B3C"), Color("3D8A50")]
		var titles := ["Far", "Mid", "Near"]
		for i in 3:
			var rect := Rect2(Vector2(10, top + band_h * i), Vector2(width - 20, band_h - 8))
			draw_rect(rect, fills[i])
			if zones[i] == active_zone:
				_stroke(rect, Color("F4EFE6"), 3.0)
			if font != null:
				draw_string(font, rect.position + Vector2(12, 22), titles[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("F4EFE6"))
			var dot := rect.position + Vector2(rect.size.x * 0.68, rect.size.y * 0.58)
			_person(dot, fielding_color, _family(int(zone_slot[i])), font)
			if zones[i] == active_zone:
				var ball := rect.position + Vector2(rect.size.x * 0.42, rect.size.y * 0.48)
				draw_circle(ball, 8, Color("F4EFE6"))
				draw_arc(ball, 9, 0, TAU, 20, Color("1B2430"), 2.0)
		var batter_at := Vector2(width * 0.40, height - 28)
		_person(batter_at, batting_color, _short(batter_name), font)
		draw_rect(Rect2(Vector2(width * 0.30, height - 12), Vector2(width * 0.18, 4)), Color("F4EFE6"))
		var rover_at := Vector2(width * 0.62, height - 36)
		_person(rover_at, fielding_color, _family(3), font)
		if font != null:
			draw_string(font, rover_at + Vector2(18, 4), "Rover", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("F4EFE6"))
		if mark_on:
			var mark_at := Vector2(28, height - 40)
			var diamond := PackedVector2Array([
				mark_at + Vector2(0, -12),
				mark_at + Vector2(12, 0),
				mark_at + Vector2(0, 12),
				mark_at + Vector2(-12, 0),
			])
			draw_colored_polygon(diamond, Color("E2A23A"))
			if font != null:
				draw_string(font, mark_at + Vector2(16, 4), "Mark", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("E2A23A"))

	func _person(at: Vector2, color: Color, caption: String, font: Font) -> void:
		draw_circle(at, 15, Color("0E1A12"))
		draw_circle(at, 12, color)
		if font != null and caption != "":
			draw_string(font, at + Vector2(16, 4), caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("F4EFE6"))

	func _family(index: int) -> String:
		if index < 0 or index >= names.size():
			return ""
		return _short(str(names[index]))

	func _short(full_name: String) -> String:
		var parts := full_name.split(" ")
		if parts.is_empty():
			return ""
		return str(parts[parts.size() - 1])

	func _stroke(rect: Rect2, color: Color, thickness: float) -> void:
		draw_rect(Rect2(rect.position, Vector2(rect.size.x, thickness)), color)
		draw_rect(Rect2(rect.position + Vector2(0, rect.size.y - thickness), Vector2(rect.size.x, thickness)), color)
		draw_rect(Rect2(rect.position, Vector2(thickness, rect.size.y)), color)
		draw_rect(Rect2(rect.position + Vector2(rect.size.x - thickness, 0), Vector2(thickness, rect.size.y)), color)
