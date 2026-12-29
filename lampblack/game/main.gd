extends Node2D

const Rules = preload("res://rules/rules.gd")
const Puzzles = preload("res://puzzles/puzzles.gd")
const SessionScript = preload("res://game/session.gd")

const INK := Color("14110e")
const GROUT := Color("1a1714")
const FLOOR := Color("2c2824")
const FLOOR_ALT := Color("332e29")
const WALL := Color("3c352d")
const WALL_EDGE := Color("6a5e50")
const LIT := Color("7c623c")
const LIGHT := Color(1.0, 0.78, 0.4, 0.34)
const WATCH := Color(0.9, 0.16, 0.12, 0.45)
const PLAYER_COLOR := Color("f4e6d4")
const BRASS := Color("e0c17a")
const FLAME := Color("ffb24a")
const EXIT_COLOR := Color("9dbe93")
const ARROW := Color("ffe7a3")
const CREAM := Color("f6ead8")
const MUTED := Color("b7a892")

var session = null
var puzzle_index := 0
var puzzle: Dictionary = {}
var origin := Vector2.ZERO
var tile := 64.0
var hover := Vector2i(-1, -1)
var frozen := false
var status := ""

var title_label: Label
var lesson_label: Label
var status_label: Label
var legend_label: Label
var controls_label: Label
var turn_label: Label
var buttons: Array = []
var top_panel: Panel
var bottom_panel: Panel
var bottom_h := 140.0


func _ready() -> void:
	session = SessionScript.new()
	_build_hud()
	get_viewport().size_changed.connect(_layout)
	_select_puzzle(0)


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)

	top_panel = Panel.new()
	top_panel.add_theme_stylebox_override("panel", _panel_style())
	layer.add_child(top_panel)

	title_label = Label.new()
	title_label.add_theme_font_size_override("font_size", 28)
	title_label.add_theme_color_override("font_color", CREAM)
	top_panel.add_child(title_label)

	lesson_label = Label.new()
	lesson_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lesson_label.add_theme_font_size_override("font_size", 16)
	lesson_label.add_theme_color_override("font_color", MUTED)
	top_panel.add_child(lesson_label)

	bottom_panel = Panel.new()
	bottom_panel.add_theme_stylebox_override("panel", _panel_style())
	layer.add_child(bottom_panel)

	controls_label = Label.new()
	controls_label.text = "Arrows moveAlt+Shift+F1-F6orielAlt+Shift+1-6veilMeta+F19-F24jeanMeta+Ctrl+F19-F24linseyMeta+Alt+F19-F24huckMeta+Shift+F19-F24dimityMeta+Ctrl+Alt+F19-F24osnaburgMeta+Ctrl+Shift+F19-F24nainsookMeta+Alt+Shift+F19-F24longclothMeta+Ctrl+Alt+Shift+F19-F24organdyCtrl+Alt+Shift+F19-F24tarlatanF19-F24percaleShift+F19-F24batisteAlt+1-6southF1-F6atticF7-F12cellarKeypad1-6galleryShift+F1-F6courtAlt+F1-F6naveCtrl+F1-F6cloisterCtrl+Shift+F1-F6porchAlt+Shift+F19-F24chambrayCtrl+F19-F24seersuckerCtrl+Alt+1-6shadeCtrl+Shift+1-6screenCtrl+Alt+Shift+1-6glazeCtrl+Alt+Shift+F1-F6micaMeta+Ctrl+Alt+Shift+F1-F6baizeMeta+Ctrl+Alt+Shift+1-6scrimMeta+Ctrl+Alt+1-6gauzeMeta+Alt+1-6voileMeta+Alt+Shift+1-6lawnMeta+Shift+1-6muslinMeta+Alt+Shift+F1-F6hollandMeta+F13-18buckramMeta+Ctrl+F13-18tickingMeta+Alt+F13-18denimMeta+Shift+F13-18canvasMeta+Ctrl+Alt+F13-18drillMeta+Ctrl+Shift+F13-18twillMeta+Alt+Shift+F13-18duckMeta+Ctrl+Alt+Shift+F13-18nankeenAlt+F19-F24broadclothCtrl+Shift+F19-F24ginghamCtrl+Alt+F19-F24shirtingF25-F30zephyrShift+F25-F30poplinAlt+F25-F30sateenAlt+Shift+F25-F30failleCtrl+F25-F30grosgrainCtrl+Shift+F25-F30taffetaCtrl+Alt+F25-F30organzaCtrl+Alt+Shift+F25-F30chiffonCtrl+Alt+Shift+Meta+F25-F30georgetteAlt+Shift+Meta+F25-F30ninonShift+Meta+F25-F30charmeuseMeta+F25-F30tulleMeta+Alt+F25-F30creponMeta+Ctrl+F25-F30habotaiMeta+Ctrl+Shift+F25-F30surahMeta+Ctrl+Alt+F25-F30foulardF13-F18pongeeShift+F13-F18shantungAlt+F13-F18dupioniAlt+Shift+F13-F18bombazineCtrl+F13-F18tussahShift+Ctrl+F13-F18radzimirCtrl+Alt+F13-F18peauCtrl+Alt+Shift+F13-F18marocainCtrl+Alt+Shift+Meta+F31-F35delaineAlt+Shift+Meta+F31-F35alpacaShift+Meta+F31-F35cashmereMeta+F31-F35sergeF31-F35kerseyKp*-Kp+meltonShift+Kp*-Kp+merinoAlt+Kp*-Kp+mockadoAlt+Shift+Kp*-Kp+ mogadoreCtrl+Kp*-Kp+ mohairCtrl+Shift+Kp*-Kp+ moireCtrl+Alt+Kp*-Kp+moleskin"
	controls_label.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	controls_label.add_theme_font_size_override("font_size", 8)
	controls_label.add_theme_color_override("font_color", MUTED)
	controls_label.position = Vector2(10, 4)
	controls_label.size = Vector2(1260, 120)
	bottom_panel.add_child(controls_label)

	var row_y := 126.0
	var wings: Array = Puzzles.wings()
	for wing_i in wings.size():
		var wing: Dictionary = wings[wing_i]
		var row := HBoxContainer.new()
		row.position = Vector2(16, row_y)
		row.add_theme_constant_override("separation", 8)
		bottom_panel.add_child(row)
		var wing_label := Label.new()
		wing_label.text = str(wing["name"])
		wing_label.custom_minimum_size = Vector2(136, 32)
		wing_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		wing_label.add_theme_font_size_override("font_size", 15)
		wing_label.add_theme_color_override("font_color", CREAM)
		row.add_child(wing_label)
		var first := int(wing["first"])
		for n in int(wing["count"]):
			var index := first + n
			var puzzle_info: Dictionary = Puzzles.get_puzzle(index)
			var button := Button.new()
			button.text = str(puzzle_info["wing_number"])
			button.tooltip_text = str(puzzle_info["title"])
			button.focus_mode = Control.FOCUS_NONE
			button.custom_minimum_size = Vector2(40, 32)
			button.pressed.connect(_select_puzzle.bind(index))
			row.add_child(button)
			buttons.append(button)
		if wing_i == wings.size() - 1:
			var restart := Button.new()
			restart.text = "Restart"
			restart.focus_mode = Control.FOCUS_NONE
			restart.custom_minimum_size = Vector2(88, 32)
			restart.pressed.connect(_restart)
			row.add_child(restart)
		row_y += 36.0

	legend_label = Label.new()
	legend_label.text = "Gold diamond — lamplight. Red diamond — a guard is watching. Arrow — that guard's next step. Iron cup — a bell. Iron bars — a grate. Stone sill — a lamp lights it, light stops there. Pale sheet — a pane. Dark cloth — a curtain. Dark louver — a shade. Pale lattice — a screen. Ivory sheet, bright cross — a glaze. Pale gray sheet, dark ring — a mica. Deep green cloth, pale hem — a baize. Pale gold cloth, dark thread — a scrim. A lamp lights it, light stops, sight passes while it is lit, you may step on it only while it is dark, and a guard cannot. Pale cloth, open stitches — a gauze. Pale sheer, broken slant — a voile. Green field, short blades — a lawn. Cream cloth, loose threads — a muslin. Pale cloth, a fine cross weave — a cambric. Warm linen, a fine rib — a holland. Stiff linen, a close rib — a buckram. Close stripes — a ticking. Blue twill — a denim. Unbleached cloth — a canvas. Khaki twill — a drill. Pale herringbone — a twill. Oatmeal cloth — a duck. Yellow cloth — a nankeen. Faded blue — a jean. Mixed wool — a linsey. Honeycomb — a huck. Raised cord — a dimity. Coarse fleck — an osnaburg. Soft dimple — a nainsook. Fine plain — a longcloth. Crisp sheer — an organdy. Stiff net — a tarlatan. Smooth sheen — a percale. Soft plain — a batiste. Firm plain — a broadcloth. Crossed weave — a chambray. Puckered stripe — a seersucker. Checked cloth — a gingham. Even weave — a shirting. Airy cloth — a zephyr. Ribbed face — a poplin. Lustrous face — a sateen. Crosswise rib — a faille. Corded ribbon — a grosgrain. Crisp rustle — a taffeta. Fine gossamer — an organza. Soft float — a chiffon. Crinkled sheer — a georgette. Open mesh — a ninon. Liquid satin — a charmeuse. Fine net — a tulle. Rippled crepe — a crepon. Plain silk — a habotai. Soft bias — a surah. Soft scarf — a foulard. Wild silk — a pongee. Honan silk — a shantung. Lustrous silk — a dupioni. Mourning cloth — a bombazine. Golden cocoon — a tussah. Evening silk — a radzimir. Fine soie — a peau. Pebbled crepe — a marocain. Light fleece — a delaine. Long suri — an alpaca. Soft pashmina — a cashmere. Steep cavalry — a serge. Heavy coating — a kersey. Felted nap — a melton. Soft wool — a merino. Inferior wool — a mockado. Ribbed silk — a mogadore. Angora hair — a mohair. Watered silk — a moire. Heavy cotton — a moleskin."
	legend_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	legend_label.position = Vector2(20, row_y + 2.0)
	legend_label.size = Vector2(1240, 260)
	legend_label.add_theme_font_size_override("font_size", 14)
	legend_label.add_theme_color_override("font_color", MUTED)
	bottom_panel.add_child(legend_label)

	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_label.add_theme_font_size_override("font_size", 16)
	status_label.add_theme_color_override("font_color", CREAM)
	status_label.position = Vector2(20, row_y + 2.0)
	status_label.size = Vector2(1240, 52)
	bottom_panel.add_child(status_label)
	bottom_h = row_y + 270.0

	turn_label = Label.new()
	turn_label.add_theme_font_size_override("font_size", 16)
	turn_label.add_theme_color_override("font_color", BRASS)
	top_panel.add_child(turn_label)


func _panel_style() -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = Color(0.08, 0.07, 0.06, 0.94)
	return box


func _button_style(active: bool) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = Color("6b5428") if active else Color("2a241c")
	box.border_color = BRASS
	box.set_border_width_all(2 if active else 1)
	box.set_corner_radius_all(2)
	box.content_margin_left = 6
	box.content_margin_right = 6
	box.content_margin_top = 4
	box.content_margin_bottom = 4
	return box


func _layout() -> void:
	var view := get_viewport_rect().size
	var top_h := 124.0
	top_panel.position = Vector2.ZERO
	top_panel.size = Vector2(view.x, top_h)
	bottom_panel.position = Vector2(0, view.y - bottom_h)
	bottom_panel.size = Vector2(view.x, bottom_h)
	if controls_label:
		controls_label.size = Vector2(maxf(200.0, view.x - 20.0), 120)
	if legend_label:
		legend_label.size = Vector2(maxf(200.0, view.x - 40.0), 260)
	if status_label:
		status_label.size = Vector2(maxf(200.0, view.x - 40.0), 52)
	title_label.position = Vector2(24, 16)
	title_label.size = Vector2(view.x - 220, 34)
	lesson_label.position = Vector2(24, 54)
	lesson_label.size = Vector2(view.x - 48, 62)
	turn_label.position = Vector2(view.x - 180, 20)
	turn_label.size = Vector2(156, 28)
	if session == null or session.state.is_empty():
		return
	var state: Dictionary = session.state
	var avail_w := view.x - 48.0
	var avail_h := view.y - top_h - bottom_h - 28.0
	tile = minf(avail_w / float(state["w"]), avail_h / float(state["h"]))
	tile = clampf(tile, 32.0, 84.0)
	var board := Vector2(tile * state["w"], tile * state["h"])
	origin = Vector2((view.x - board.x) * 0.5, top_h + (avail_h - board.y) * 0.5 + 10.0)
	queue_redraw()


func _select_puzzle(index: int) -> void:
	puzzle_index = index
	puzzle = Puzzles.get_puzzle(index)
	session.reset(puzzle["rows"], puzzle["lamps"], puzzle["guards"])
	frozen = false
	status = ""
	title_label.text = "LAMPBLACK    %s    %d  %s" % [puzzle["wing"], puzzle["wing_number"], puzzle["title"]]
	lesson_label.text = puzzle["lesson"]
	_refresh_chrome()
	_layout()


func _restart() -> void:
	_select_puzzle(puzzle_index)
	status = "The room is as you found it."
	_refresh_chrome()


func _refresh_chrome() -> void:
	turn_label.text = "Turn %d" % session.undo_stack.size()
	var showing_status := status != ""
	status_label.visible = showing_status
	status_label.text = status
	legend_label.visible = not showing_status
	for i in buttons.size():
		var button: Button = buttons[i]
		button.add_theme_stylebox_override("normal", _button_style(i == puzzle_index))
		button.add_theme_stylebox_override("hover", _button_style(i == puzzle_index))
		button.add_theme_stylebox_override("pressed", _button_style(true))
		button.add_theme_color_override("font_color", CREAM)
		button.add_theme_color_override("font_hover_color", CREAM)
	queue_redraw()


func _do(action: Dictionary) -> void:
	if frozen:
		return
	var out: Dictionary = session.act(action)
	_note(out)
	_refresh_chrome()


func _note(out: Dictionary) -> void:
	match int(out["result"]):
		Rules.Result.WIN:
			frozen = true
			status = "The door opens. You are out of the wing."
		Rules.Result.LOSS:
			frozen = true
			if out["reason"] == "guard":
				status = "A guard reached your tile. Undo, or restart."
			else:
				status = "A guard is watching that tile. Undo, or restart."
		Rules.Result.ILLEGAL:
			match str(out["reason"]):
				"lit":
					status = "Lit floor is closed to you."
				"darkgap":
					status = "That gap is dark. Cross it only while its lamp is lit."
				"range":
					status = "Stand next to the lamp to touch it."
				_:
					status = ""
		_:
			status = ""


func _undo() -> void:
	if session.undo():
		frozen = false
		status = "Undid the last turn."
	else:
		status = "Nothing to undo."
	_refresh_chrome()


func _puzzle_index_for_key(event: InputEventKey) -> int:
	var gallery := _gallery_index(event)
	if gallery >= 0:
		return 38 + gallery
	# Ctrl+Alt+F1–F6 without Shift already selects the nave. Meta+Ctrl+Alt+Shift
	# on F1–F6 selected nothing. Claim it before the mica, which rejects Meta.
	var baize := _baize_index(event)
	if baize >= 0:
		return 104 + baize
	# Ctrl+Alt+Shift on F1–F6 is the mica, and only when Meta is not held.
	# That chord has to be claimed before Ctrl+Shift without Alt selects the porch.
	var mica := _mica_index(event)
	if mica >= 0:
		return 98 + mica
	var porch := _porch_index(event)
	if porch >= 0:
		return 62 + porch
	var oriel := _oriel_index(event)
	if oriel >= 0:
		return 68 + oriel
	var court := _court_index(event)
	if court >= 0:
		return 44 + court
	var nave := _nave_index(event)
	if nave >= 0:
		return 50 + nave
	var cloister := _cloister_index(event)
	if cloister >= 0:
		return 56 + cloister
	var attic := _attic_index(event)
	if attic >= 0:
		return 26 + attic
	# Meta+F1–F6 without Ctrl, without Alt, and without Shift is the cloister.
	# Meta+Shift+F1–F6 is the porch. Meta+Alt+F1–F6 is the nave.
	# Meta+Ctrl+Alt+Shift+F1–F6 is the baize. Meta+Alt+Shift+F1–F6 without Ctrl
	# selected nothing. Claim it before a function key with no digit falls
	# through. Ctrl stays off this chord. Plain F1–F6 stay the attic.
	var holland := _holland_index(event)
	if holland >= 0:
		return 146 + holland
	# Meta+Ctrl+F1–F6 without Alt and without Shift is the cloister.
	# Meta+Ctrl+Shift+F1–F6 without Alt is the porch.
	# Meta+Ctrl+Alt+F1–F6 without Shift is the nave.
	# Meta+F7–F12 is the cellar. Meta+F13–F18 without Ctrl, without Alt, and
	# without Shift selected nothing. Claim it before a function key with no
	# digit falls through. Meta+Alt+Shift+F1–F6 stays the holland.
	var buckram := _buckram_index(event)
	if buckram >= 0:
		return 152 + buckram
	# Meta+F13–F18 without Ctrl, without Alt, and without Shift is the buckram.
	# Meta+Alt+F13–F18 without Ctrl and without Shift selected nothing, and so
	# did Meta+Shift+F13–F18 without Ctrl and without Alt. Meta+Ctrl+F13–F18
	# without Alt and without Shift selected nothing. Claim it before a
	# function key with no digit falls through. Meta+F7–F12 stays the cellar.
	var ticking := _ticking_index(event)
	if ticking >= 0:
		return 158 + ticking
	# Meta+Ctrl+F13–F18 without Alt and without Shift is the ticking.
	# Meta+F13–F18 without Ctrl, without Alt, and without Shift is the buckram.
	# Meta+Shift+F13–F18 without Ctrl and without Alt selected nothing, and so
	# did Meta+Ctrl+Alt+F13–F18 without Shift. Meta+Alt+F13–F18 without Ctrl
	# and without Shift selected nothing. Claim it before a function key with
	# no digit falls through.
	var denim := _denim_index(event)
	if denim >= 0:
		return 164 + denim
	# Meta+Alt+F13–F18 without Ctrl and without Shift is the denim.
	# Meta+Ctrl+F13–F18 without Alt and without Shift is the ticking.
	# Meta+F13–F18 without Ctrl, without Alt, and without Shift is the buckram.
	# Meta+Shift+F13–F18 without Ctrl and without Alt selected nothing.
	var canvas := _canvas_index(event)
	if canvas >= 0:
		return 170 + canvas
	# Meta+Shift+F13–F18 without Ctrl and without Alt is the canvas.
	# Meta+Alt+F13–F18 without Ctrl and without Shift is the denim.
	# Meta+Ctrl+F13–F18 without Alt and without Shift is the ticking.
	# Meta+F13–F18 without Ctrl, without Alt, and without Shift is the buckram.
	# Meta+Ctrl+Alt+F13–F18 without Shift selected nothing.
	var drill := _drill_index(event)
	if drill >= 0:
		return 176 + drill
	# Meta+Ctrl+Alt+F13–F18 without Shift is the drill.
	# Meta+Shift+F13–F18 without Ctrl and without Alt is the canvas.
	# Meta+Ctrl+Shift+F13–F18 without Alt selected nothing.
	var twill := _twill_index(event)
	if twill >= 0:
		return 182 + twill
	# Meta+Ctrl+Shift+F13–F18 without Alt is the twill.
	# Meta+Ctrl+Alt+F13–F18 without Shift is the drill.
	# Meta+Alt+Shift+F13–F18 without Ctrl selected nothing.
	var duck := _duck_index(event)
	if duck >= 0:
		return 188 + duck
	# Meta+Alt+Shift+F13–F18 without Ctrl is the duck.
	# Meta+Ctrl+Shift+F13–F18 without Alt is the twill.
	# Meta+Ctrl+Alt+Shift+F13–F18 selected nothing.
	var nankeen := _nankeen_index(event)
	if nankeen >= 0:
		return 194 + nankeen
	# Meta+Ctrl+Alt+Shift+F13–F18 is the nankeen.
	# Meta+F19–F24 without Ctrl, without Alt, and without Shift selected nothing.
	var jean := _jean_index(event)
	if jean >= 0:
		return 200 + jean
	# Meta+F19–F24 without Ctrl, without Alt, and without Shift is the jean.
	# Meta+Ctrl+F19–F24 without Alt and without Shift selected nothing.
	var linsey := _linsey_index(event)
	if linsey >= 0:
		return 206 + linsey
	# Meta+Ctrl+F19–F24 without Alt and without Shift is the linsey.
	# Meta+F19–F24 without Ctrl, without Alt, and without Shift is the jean.
	# Meta+Alt+F19–F24 without Ctrl and without Shift selected nothing.
	var huck := _huck_index(event)
	if huck >= 0:
		return 212 + huck
	# Meta+Alt+F19–F24 without Ctrl and without Shift is the huck.
	# Meta+Ctrl+F19–F24 without Alt and without Shift is the linsey.
	# Meta+F19–F24 without Ctrl, without Alt, and without Shift is the jean.
	# Meta+Shift+F19–F24 without Ctrl and without Alt selected nothing.
	var dimity := _dimity_index(event)
	if dimity >= 0:
		return 218 + dimity
	# Meta+Ctrl+Alt+F19–F24 without Shift is the osnaburg.
	var osnaburg := _osnaburg_index(event)
	if osnaburg >= 0:
		return 224 + osnaburg
	# Meta+Ctrl+Shift+F19–F24 without Alt is the nainsook.
	var nainsook := _nainsook_index(event)
	if nainsook >= 0:
		return 230 + nainsook
	# Meta+Alt+Shift+F19–F24 without Ctrl is the longcloth.
	var longcloth := _longcloth_index(event)
	if longcloth >= 0:
		return 236 + longcloth
	# Meta+Ctrl+Alt+Shift+F19–F24 is the organdy.
	var organdy := _organdy_index(event)
	if organdy >= 0:
		return 242 + organdy
	# Ctrl+Alt+Shift+F19–F24 without Meta is the tarlatan.
	# Meta+Ctrl+Alt+Shift+F19–F24 stays the organdy.
	# Ctrl+Alt+Shift+F1–F6 stays the mica.
	var tarlatan := _tarlatan_index(event)
	if tarlatan >= 0:
		return 248 + tarlatan
	# F19–F24 without Meta, Ctrl, Alt, and Shift is the percale.
	# Ctrl+Alt+Shift+F19–F24 without Meta stays the tarlatan.
	var percale := _percale_index(event)
	if percale >= 0:
		return 254 + percale
	# Shift+F19–F24 without Meta, Ctrl, and Alt is the batiste.
	# F19–F24 without Meta, Ctrl, Alt, and Shift stays the percale.
	# Shift+F1–F6 stays the court.
	var batiste := _batiste_index(event)
	if batiste >= 0:
		return 260 + batiste
	# Alt+F19–F24 without Meta, Ctrl, and Shift is the broadcloth.
	# Shift+F19–F24 without Meta, Ctrl, and Alt stays the batiste.
	# Alt+F1–F6 stays the nave.
	var broadcloth := _broadcloth_index(event)
	if broadcloth >= 0:
		return 266 + broadcloth
	# Alt+Shift+F19–F24 without Meta and Ctrl is the chambray.
	# Alt+F19–F24 without Meta, Ctrl, and Shift stays the broadcloth.
	# Alt+Shift+F1–F6 stays the oriel.
	var chambray := _chambray_index(event)
	if chambray >= 0:
		return 272 + chambray
	# Ctrl+F19–F24 without Meta, Alt, and Shift is the seersucker.
	# Alt+Shift+F19–F24 without Meta and Ctrl stays the chambray.
	# Ctrl+F1–F6 stays the cloister.
	var seersucker := _seersucker_index(event)
	if seersucker >= 0:
		return 278 + seersucker
	# Ctrl+Shift+F19–F24 without Meta and Alt is the gingham.
	# Ctrl+F19–F24 without Meta, Alt, and Shift stays the seersucker.
	# Ctrl+Shift+F1–F6 stays the porch.
	var gingham := _gingham_index(event)
	if gingham >= 0:
		return 284 + gingham
	# Ctrl+Alt+F19–F24 without Meta and Shift is the shirting.
	# Ctrl+Shift+F19–F24 without Meta and Alt stays the gingham.
	# Ctrl+Alt+1–6 stays the shade.
	var shirting := _shirting_index(event)
	if shirting >= 0:
		return 290 + shirting
	# F25–F30 without Meta, Ctrl, Alt, and Shift is the zephyr.
	# Ctrl+Alt+F19–F24 without Meta and Shift stays the shirting.
	# F19–F24 without modifiers stays the percale.
	var zephyr := _zephyr_index(event)
	if zephyr >= 0:
		return 296 + zephyr
	# Shift+F25–F30 without Meta, Ctrl, and Alt is the poplin.
	# F25–F30 without modifiers stays the zephyr.
	# Shift+F19–F24 stays the batiste.
	var poplin := _poplin_index(event)
	if poplin >= 0:
		return 302 + poplin
	# Alt+F25–F30 without Meta, Ctrl, and Shift is the sateen.
	# Shift+F25–F30 without Meta, Ctrl, and Alt stays the poplin.
	# Alt+F19–F24 stays the broadcloth.
	var sateen := _sateen_index(event)
	if sateen >= 0:
		return 308 + sateen
	# Alt+Shift+F25–F30 without Meta and Ctrl is the faille.
	# Alt+F25–F30 without Meta, Ctrl, and Shift stays the sateen.
	# Alt+Shift+F19–F24 stays the chambray.
	var faille := _faille_index(event)
	if faille >= 0:
		return 314 + faille
	# Ctrl+F25–F30 without Meta, Alt, and Shift is the grosgrain.
	# Alt+Shift+F25–F30 without Meta and Ctrl stays the faille.
	# Ctrl+F19–F24 stays the seersucker.
	var grosgrain := _grosgrain_index(event)
	if grosgrain >= 0:
		return 320 + grosgrain
	# Ctrl+Shift+F25–F30 without Meta and Alt is the taffeta.
	# Ctrl+F25–F30 without Meta, Alt, and Shift stays the grosgrain.
	# Ctrl+Shift+F19–F24 stays the gingham.
	var taffeta := _taffeta_index(event)
	if taffeta >= 0:
		return 326 + taffeta
	# Ctrl+Alt+F25–F30 without Meta and Shift is the organza.
	# Ctrl+Shift+F25–F30 without Meta and Alt stays the taffeta.
	# Ctrl+Alt+F19–F24 stays the shirting.
	var organza := _organza_index(event)
	if organza >= 0:
		return 332 + organza
	# Ctrl+Alt+Shift+F25–F30 without Meta is the chiffon.
	# Ctrl+Alt+F25–F30 without Meta and Shift stays the organza.
	# Ctrl+Alt+Shift+F19–F24 stays the tarlatan.
	var chiffon := _chiffon_index(event)
	if chiffon >= 0:
		return 338 + chiffon
	# Ctrl+Alt+Shift+Meta+F25–F30 is the georgette.
	# Ctrl+Alt+Shift+F25–F30 without Meta stays the chiffon.
	# Meta+Ctrl+Alt+Shift+F19–F24 stays the organdy.
	var georgette := _georgette_index(event)
	if georgette >= 0:
		return 344 + georgette
	# Alt+Shift+Meta+F25–F30 without Ctrl is the ninon.
	# Ctrl+Alt+Shift+Meta+F25–F30 stays the georgette.
	# Meta+Alt+Shift+F19–F24 stays the longcloth.
	var ninon := _ninon_index(event)
	if ninon >= 0:
		return 350 + ninon
	# Shift+Meta+F25–F30 without Ctrl or Alt is the charmeuse.
	# Alt+Shift+Meta+F25–F30 without Ctrl stays the ninon.
	# Meta+Shift+F19–F24 stays the dimity.
	var charmeuse := _charmeuse_index(event)
	if charmeuse >= 0:
		return 356 + charmeuse
	# Meta+F25–F30 without Ctrl, Alt, or Shift is the tulle.
	# Shift+Meta+F25–F30 stays the charmeuse.
	# Meta+F19–F24 stays the jean.
	var tulle := _tulle_index(event)
	if tulle >= 0:
		return 362 + tulle
	# Meta+Alt+F25–F30 without Ctrl or Shift is the crepon.
	# Meta+F25–F30 stays the tulle.
	# Meta+Alt+F19–F24 stays the huck.
	var crepon := _crepon_index(event)
	if crepon >= 0:
		return 368 + crepon
	# Meta+Ctrl+F25–F30 without Alt or Shift is the habotai.
	# Meta+Alt+F25–F30 stays the crepon.
	# Meta+Ctrl+F19–F24 stays the linsey.
	var habotai := _habotai_index(event)
	if habotai >= 0:
		return 374 + habotai
	# Meta+Ctrl+Shift+F25–F30 without Alt is the surah.
	# Meta+Ctrl+F25–F30 stays the habotai.
	# Meta+Ctrl+Shift+F19–F24 stays the nainsook.
	var surah := _surah_index(event)
	if surah >= 0:
		return 380 + surah
	# Meta+Ctrl+Alt+F25–F30 without Shift is the foulard.
	# Meta+Ctrl+Shift+F25–F30 stays the surah.
	# Meta+Ctrl+Alt+F19–F24 stays the osnaburg.
	var foulard := _foulard_index(event)
	if foulard >= 0:
		return 386 + foulard
	# F13–F18 without Meta, Ctrl, Alt, or Shift is the pongee.
	# Meta+F13–F18 stays the buckram.
	# F19–F24 without modifiers stays the percale.
	# F25–F30 without modifiers stays the zephyr.
	var pongee := _pongee_index(event)
	if pongee >= 0:
		return 392 + pongee
	# Shift+F13–F18 without Meta, Ctrl, or Alt is the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var shantung := _shantung_index(event)
	if shantung >= 0:
		return 398 + shantung
	# Alt+F13–F18 without Meta, Ctrl, or Shift is the dupioni.
	# Shift+F13–F18 stays the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var dupioni := _dupioni_index(event)
	if dupioni >= 0:
		return 404 + dupioni
	# Alt+Shift+F13–F18 without Meta or Ctrl is the bombazine.
	# Alt+F13–F18 stays the dupioni.
	# Shift+F13–F18 stays the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var bombazine := _bombazine_index(event)
	if bombazine >= 0:
		return 410 + bombazine
	# Ctrl+F13–F18 without Meta, Alt, or Shift is the tussah.
	# Alt+Shift+F13–F18 stays the bombazine.
	# Alt+F13–F18 stays the dupioni.
	# Shift+F13–F18 stays the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var tussah := _tussah_index(event)
	if tussah >= 0:
		return 416 + tussah
	# Shift+Ctrl+F13–F18 without Meta or Alt is the radzimir.
	# Ctrl+F13–F18 stays the tussah.
	# Alt+Shift+F13–F18 stays the bombazine.
	# Alt+F13–F18 stays the dupioni.
	# Shift+F13–F18 stays the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var radzimir := _radzimir_index(event)
	if radzimir >= 0:
		return 422 + radzimir
	# Ctrl+Alt+F13–F18 without Meta or Shift is the peau.
	# Shift+Ctrl+F13–F18 stays the radzimir.
	# Ctrl+F13–F18 stays the tussah.
	# Alt+Shift+F13–F18 stays the bombazine.
	# Alt+F13–F18 stays the dupioni.
	# Shift+F13–F18 stays the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var peau := _peau_index(event)
	if peau >= 0:
		return 428 + peau
	# Ctrl+Alt+Shift+F13–F18 without Meta is the marocain.
	# Ctrl+Alt+F13–F18 stays the peau.
	# Shift+Ctrl+F13–F18 stays the radzimir.
	# Ctrl+F13–F18 stays the tussah.
	# Alt+Shift+F13–F18 stays the bombazine.
	# Alt+F13–F18 stays the dupioni.
	# Shift+F13–F18 stays the shantung.
	# F13–F18 without modifiers stays the pongee.
	# Meta+F13–F18 stays the buckram.
	var marocain := _marocain_index(event)
	if marocain >= 0:
		return 434 + marocain
	# Ctrl+Alt+Shift+Meta+F31–F35 is the delaine.
	# F13–F18 has no free mask. Ctrl+Alt+Shift+Meta+F13–F18 stays the nankeen.
	# Ctrl+Alt+Shift+F13–F18 stays the marocain.
	var delaine := _delaine_index(event)
	if delaine >= 0:
		return 440 + delaine
	# Alt+Shift+Meta+F31–F35 is the alpaca.
	# Ctrl+Alt+Shift+Meta+F31–F35 stays the delaine.
	# Alt+Shift+Meta+F13–F18 stays the duck. Alt+Shift+Meta+F25–F30 stays the ninon.
	var alpaca := _alpaca_index(event)
	if alpaca >= 0:
		return 446 + alpaca
	# Shift+Meta+F31–F35 is the cashmere.
	# Alt+Shift+Meta+F31–F35 stays the alpaca.
	# Shift+Meta+F25–F30 stays the charmeuse. Meta+Shift+F13–F18 stays the canvas.
	var cashmere := _cashmere_index(event)
	if cashmere >= 0:
		return 452 + cashmere
	# Meta+F31–F35 is the serge.
	# Shift+Meta+F31–F35 stays the cashmere.
	# Meta+F25–F30 stays the tulle. Meta+F13–F18 stays the buckram.
	var serge := _serge_index(event)
	if serge >= 0:
		return 458 + serge
	# F31–F35 with no modifier is the kersey.
	# Meta+F31–F35 stays the serge. Shift+Meta+F31–F35 stays the cashmere.
	# F19–F24 with no modifier stays the percale. F13–F18 with no modifier stays the pongee.
	var kersey := _kersey_index(event)
	if kersey >= 0:
		return 464 + kersey
	# Keypad multiply, divide, subtract, period, and add, with no modifier, are the melton.
	# They are the five Key constants declared after F35 that this path can bind:
	# KEY_KP_MULTIPLY through KEY_KP_ADD. Keypad 1 through 6 stay the gallery.
	# F31 through F35 with no modifier stay the kersey. F36 is not a Godot key.
	var melton := _melton_index(event)
	if melton >= 0:
		return 470 + melton
	# Shift plus keypad multiply, divide, subtract, period, and add is the merino.
	# Bare keypad multiply through add stays the melton. The bands that opened bare
	# took Shift next on the same keys. Ctrl, Alt, and Meta stay off this chord.
	# Keypad 1 through 6 stay the gallery, including with Shift.
	var merino := _merino_index(event)
	if merino >= 0:
		return 476 + merino
	# Alt plus keypad multiply, divide, subtract, period, and add is the mockado.
	# Shift plus those keys stays the merino. Bare keypad multiply through add stays
	# the melton. The bands that opened bare took Shift next, then Alt, on the same
	# keys. Ctrl, Shift, and Meta stay off this chord. Keypad 1 through 6 stay the
	# gallery, including with Alt.
	var mockado := _mockado_index(event)
	if mockado >= 0:
		return 482 + mockado
	# Alt+Shift plus keypad multiply, divide, subtract, period, and add is the mogadore.
	# Alt plus those keys stays the mockado. Shift plus those keys stays the merino.
	# Bare keypad multiply through add stays the melton. The bands that opened bare
	# took Shift next, then Alt, then Alt+Shift, on the same keys. Ctrl and Meta stay
	# off this chord. Keypad 1 through 6 stay the gallery, including with Alt+Shift.
	var mogadore := _mogadore_index(event)
	if mogadore >= 0:
		return 488 + mogadore
	# Ctrl plus keypad multiply, divide, subtract, period, and add is the mohair.
	# Alt+Shift plus those keys stays the mogadore. Alt plus those keys stays the
	# mockado. Shift plus those keys stays the merino. Bare keypad multiply through
	# add stays the melton. The bands that opened bare took Shift next, then Alt,
	# then Alt+Shift, then Ctrl, on the same keys. Alt, Shift, and Meta stay off
	# this chord. Keypad 1 through 6 stay the gallery, including with Ctrl.
	var mohair := _mohair_index(event)
	if mohair >= 0:
		return 494 + mohair
	# Ctrl+Shift plus keypad multiply, divide, subtract, period, and add is the moire.
	# Ctrl plus those keys stays the mohair. Alt+Shift plus those keys stays the
	# mogadore. Alt plus those keys stays the mockado. Shift plus those keys stays
	# the merino. Bare keypad multiply through add stays the melton. The bands that
	# opened bare took Shift next, then Alt, then Alt+Shift, then Ctrl, then
	# Ctrl+Shift, on the same keys. Alt and Meta stay off this chord. Keypad 1
	# through 6 stay the gallery, including with Ctrl+Shift.
	var moire := _moire_index(event)
	if moire >= 0:
		return 500 + moire
	# Ctrl+Alt plus keypad multiply, divide, subtract, period, and add is the moleskin.
	# Ctrl+Shift plus those keys stays the moire. Ctrl plus those keys stays the mohair.
	# Alt+Shift plus those keys stays the mogadore. Alt plus those keys stays the mockado.
	# Shift plus those keys stays the merino. Bare keypad multiply through add stays the
	# melton. The bands that opened bare took Shift next, then Alt, then Alt+Shift, then
	# Ctrl, then Ctrl+Shift, then Ctrl+Alt, on the same keys. Shift and Meta stay off
	# this chord. Keypad 1 through 6 stay the gallery, including with Ctrl+Alt.
	var moleskin := _moleskin_index(event)
	if moleskin >= 0:
		return 506 + moleskin
	var cellar := _cellar_index(event)
	if cellar >= 0:
		return 32 + cellar
	var digit := _digit_from_key(event)
	if digit < 0:
		return -1
	# Meta+Ctrl+Alt+Shift on 1–6 selected nothing. Claim it before the glaze,
	# which rejects Meta. Ctrl+Alt+Shift+1–6 without Meta stays the glaze.
	var scrim := _scrim_index(event)
	if scrim >= 0:
		return 110 + scrim
	# Ctrl+Alt+Shift on a digit is the glaze, and only when Meta is not held.
	# That chord has to be claimed before Alt combined with Ctrl selects nothing.
	var glaze := _glaze_index(event)
	if glaze >= 0:
		return 92 + glaze
	# Ctrl+Alt on a digit is the shade, and only when Shift and Meta are not held.
	# That chord has to be claimed before Alt combined with Ctrl selects nothing.
	var shade := _shade_index(event)
	if shade >= 0:
		return 80 + shade
	# Ctrl+Shift on a digit is the screen, and only when Alt and Meta are not held.
	# That chord has to be claimed before Ctrl without Shift selects the north wing.
	var screen := _screen_index(event)
	if screen >= 0:
		return 86 + screen
	# Alt+Shift on a digit is the veil, and only when Ctrl and Meta are not held.
	# That chord has to be claimed before Alt combined with Shift selects nothing.
	var veil := _veil_index(event)
	if veil >= 0:
		return 74 + veil
	# Meta+Ctrl+Alt on 1–6 without Shift selected nothing, because Alt combined
	# with Ctrl returns -1. Claim it before that fallthrough. Shift stays the
	# scrim. Ctrl+Alt without Meta and without Shift stays the shade.
	var gauze := _gauze_index(event)
	if gauze >= 0:
		return 116 + gauze
	# Ctrl+Alt+Shift+1–6 is the glaze. Meta+Alt+1–6 without Ctrl and without
	# Shift selected nothing. Claim it before the fallthrough. Ctrl stays off
	# this chord, and Shift stays off it.
	var voile := _voile_index(event)
	if voile >= 0:
		return 122 + voile
	# Meta+Ctrl+1–6 without Alt and without Shift is the north wing. Meta+Alt+Shift
	# on a digit selected nothing. Claim it before the fallthrough. Ctrl stays off
	# this chord. Meta+Alt without Shift stays the voile.
	var lawn := _lawn_index(event)
	if lawn >= 0:
		return 128 + lawn
	# Meta+Ctrl+Shift+1–6 without Alt is the north wing. Meta+Shift on a digit,
	# without Ctrl and without Alt, is the muslin. Meta+Alt+Shift stays the lawn.
	var muslin := _muslin_index(event)
	if muslin >= 0:
		return 134 + muslin
	# Meta+1–6 without Ctrl, without Alt, and without Shift selects the north
	# wing, because Meta alone falls through with Ctrl. Every other Meta digit
	# chord is already a wing or is locked to that north wing. No Meta digit
	# chord selects nothing. Claim Meta alone before the fallthrough. Ctrl+1–6
	# stays the north wing. Meta+Shift stays the muslin. Meta+Ctrl and
	# Meta+Ctrl+Shift stay the north wing. Meta+Alt+Shift stays the lawn.
	var cambric := _cambric_index(event)
	if cambric >= 0:
		return 140 + cambric
	# Alt alone is the south wing. Alt combined with Ctrl, Meta, or a leftover
	# Shift selects nothing, so the other wings stay where they were.
	if event.alt_pressed:
		if event.ctrl_pressed or event.meta_pressed or event.shift_pressed or _is_shifted_digit(event.keycode):
			return -1
		if digit > 5:
			return -1
		return 20 + digit
	if event.ctrl_pressed or event.meta_pressed:
		if digit > 5:
			return -1
		return 14 + digit
	var shifted := event.shift_pressed or _is_shifted_digit(event.keycode)
	if shifted:
		if digit > 5:
			return -1
		return 8 + digit
	if digit > 7:
		return -1
	return digit


func _cambric_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or event.shift_pressed or not event.meta_pressed or _is_shifted_digit(event.keycode):
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _muslin_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or not event.meta_pressed or not event.shift_pressed or _is_shifted_digit(event.keycode):
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _lawn_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or not event.meta_pressed or not event.alt_pressed or not event.shift_pressed or _is_shifted_digit(event.keycode):
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _voile_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.shift_pressed or not event.meta_pressed or not event.alt_pressed or _is_shifted_digit(event.keycode):
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _gauze_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or not event.alt_pressed or not event.meta_pressed or event.shift_pressed or _is_shifted_digit(event.keycode):
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _scrim_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed or not event.meta_pressed:
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _baize_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed or not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _mica_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed or event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _glaze_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed or event.meta_pressed:
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _screen_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or event.alt_pressed or event.meta_pressed or not event.shift_pressed:
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _shade_index(event: InputEventKey) -> int:
	if not event.ctrl_pressed or not event.alt_pressed or event.meta_pressed or event.shift_pressed or _is_shifted_digit(event.keycode):
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _veil_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.meta_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var digit := _digit_from_key(event)
	if digit < 0 or digit > 5:
		return -1
	return digit


func _oriel_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.meta_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _porch_index(event: InputEventKey) -> int:
	if event.alt_pressed or not event.shift_pressed:
		return -1
	if not event.ctrl_pressed and not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _cloister_index(event: InputEventKey) -> int:
	if event.shift_pressed or event.alt_pressed:
		return -1
	if not event.ctrl_pressed and not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _nave_index(event: InputEventKey) -> int:
	if not event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _court_index(event: InputEventKey) -> int:
	if not event.shift_pressed or event.ctrl_pressed or event.meta_pressed or event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _gallery_index(event: InputEventKey) -> int:
	var key := event.physical_keycode
	if key < KEY_KP_1 or key > KEY_KP_6:
		key = event.keycode
	if key < KEY_KP_1 or key > KEY_KP_6:
		return -1
	return int(key) - int(KEY_KP_1)


func _holland_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or not event.meta_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _buckram_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or event.shift_pressed or not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _ticking_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _dimity_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _osnaburg_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)

func _nainsook_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)

func _longcloth_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)

func _organdy_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)

func _tarlatan_index(event: InputEventKey) -> int:
	if event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _percale_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _batiste_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _broadcloth_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.shift_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _chambray_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _seersucker_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or event.shift_pressed or not event.ctrl_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _moleskin_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.shift_pressed or not event.ctrl_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _moire_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or not event.ctrl_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _mohair_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or event.shift_pressed or not event.ctrl_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _mogadore_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.meta_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _mockado_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.shift_pressed or event.meta_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _merino_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or event.meta_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _melton_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or event.shift_pressed or event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		key = event.keycode
	if key < KEY_KP_MULTIPLY or key > KEY_KP_ADD:
		return -1
	return int(key) - int(KEY_KP_MULTIPLY)


func _kersey_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or event.shift_pressed or event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F31 or key > KEY_F35:
		key = event.keycode
	if key < KEY_F31 or key > KEY_F35:
		return -1
	return int(key) - int(KEY_F31)


func _serge_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or event.shift_pressed or not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F31 or key > KEY_F35:
		key = event.keycode
	if key < KEY_F31 or key > KEY_F35:
		return -1
	return int(key) - int(KEY_F31)


func _cashmere_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or event.alt_pressed or not event.shift_pressed or not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F31 or key > KEY_F35:
		key = event.keycode
	if key < KEY_F31 or key > KEY_F35:
		return -1
	return int(key) - int(KEY_F31)


func _alpaca_index(event: InputEventKey) -> int:
	if event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed or not event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F31 or key > KEY_F35:
		key = event.keycode
	if key < KEY_F31 or key > KEY_F35:
		return -1
	return int(key) - int(KEY_F31)


func _delaine_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F31 or key > KEY_F35:
		key = event.keycode
	if key < KEY_F31 or key > KEY_F35:
		return -1
	return int(key) - int(KEY_F31)


func _marocain_index(event: InputEventKey) -> int:
	if event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _peau_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.shift_pressed or not event.ctrl_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _radzimir_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or not event.ctrl_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _tussah_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or event.shift_pressed or not event.ctrl_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _bombazine_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _dupioni_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.shift_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _shantung_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _pongee_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _foulard_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _surah_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _habotai_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _crepon_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _tulle_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _charmeuse_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _ninon_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _georgette_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _chiffon_index(event: InputEventKey) -> int:
	if event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _organza_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.shift_pressed or not event.ctrl_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _taffeta_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or not event.ctrl_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _grosgrain_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or event.shift_pressed or not event.ctrl_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _faille_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _sateen_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.shift_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _poplin_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _zephyr_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F25 or key > KEY_F30:
		key = event.keycode
	if key < KEY_F25 or key > KEY_F30:
		return -1
	return int(key) - int(KEY_F25)


func _shirting_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.shift_pressed or not event.ctrl_pressed or not event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _gingham_index(event: InputEventKey) -> int:
	if event.meta_pressed or event.alt_pressed or not event.ctrl_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _huck_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or not event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _linsey_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _jean_index(event: InputEventKey) -> int:
	if not event.meta_pressed or event.ctrl_pressed or event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F19 or key > KEY_F24:
		key = event.keycode
	if key < KEY_F19 or key > KEY_F24:
		return -1
	return int(key) - int(KEY_F19)


func _nankeen_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or not event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _duck_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.alt_pressed or not event.shift_pressed or event.ctrl_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _twill_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.shift_pressed or event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _drill_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.ctrl_pressed or not event.alt_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _canvas_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.shift_pressed or event.ctrl_pressed or event.alt_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _denim_index(event: InputEventKey) -> int:
	if not event.meta_pressed or not event.alt_pressed or event.ctrl_pressed or event.shift_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F13 or key > KEY_F18:
		key = event.keycode
	if key < KEY_F13 or key > KEY_F18:
		return -1
	return int(key) - int(KEY_F13)


func _attic_index(event: InputEventKey) -> int:
	if event.alt_pressed or event.ctrl_pressed or event.meta_pressed:
		return -1
	var key := event.physical_keycode
	if key < KEY_F1 or key > KEY_F6:
		key = event.keycode
	if key < KEY_F1 or key > KEY_F6:
		return -1
	return int(key) - int(KEY_F1)


func _cellar_index(event: InputEventKey) -> int:
	var key := event.physical_keycode
	if key < KEY_F7 or key > KEY_F12:
		key = event.keycode
	if key < KEY_F7 or key > KEY_F12:
		return -1
	return int(key) - int(KEY_F7)


func _digit_from_key(event: InputEventKey) -> int:
	var key := event.physical_keycode
	if key >= KEY_1 and key <= KEY_8:
		return key - KEY_1
	key = event.keycode
	if key >= KEY_1 and key <= KEY_8:
		return key - KEY_1
	match key:
		KEY_EXCLAM:
			return 0
		KEY_AT:
			return 1
		KEY_NUMBERSIGN:
			return 2
		KEY_DOLLAR:
			return 3
		KEY_PERCENT:
			return 4
		KEY_ASCIICIRCUM:
			return 5
	return -1


func _is_shifted_digit(key: Key) -> bool:
	return key == KEY_EXCLAM or key == KEY_AT or key == KEY_NUMBERSIGN or key == KEY_DOLLAR or key == KEY_PERCENT or key == KEY_ASCIICIRCUM


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var cell := _cell_at(event.position)
		if cell != hover:
			hover = cell
			queue_redraw()
		return
	if not (event is InputEventKey) or not event.pressed:
		return
	var key_event := event as InputEventKey
	var key := key_event.keycode
	var puzzle_pick := _puzzle_index_for_key(key_event)
	if puzzle_pick >= 0:
		if not event.echo:
			_select_puzzle(puzzle_pick)
		get_viewport().set_input_as_handled()
		return
	if key_event.alt_pressed:
		return
	if key_event.ctrl_pressed or key_event.meta_pressed:
		return
	if key == KEY_U:
		if not event.echo:
			_undo()
		get_viewport().set_input_as_handled()
		return
	if key == KEY_R:
		if not event.echo:
			_restart()
		get_viewport().set_input_as_handled()
		return
	if key == KEY_F:
		if not event.echo:
			_toggle_facing()
		get_viewport().set_input_as_handled()
		return
	if key == KEY_SPACE:
		_do({"type": "wait"})
		get_viewport().set_input_as_handled()
		return
	var dir := Vector2i.ZERO
	match key:
		KEY_UP:
			dir = Vector2i(0, -1)
		KEY_RIGHT:
			dir = Vector2i(1, 0)
		KEY_DOWN:
			dir = Vector2i(0, 1)
		KEY_LEFT:
			dir = Vector2i(-1, 0)
	if dir == Vector2i.ZERO:
		return
	_try_move(dir)
	get_viewport().set_input_as_handled()


func _try_move(dir: Vector2i) -> void:
	if frozen:
		return
	var out: Dictionary = session.act({"type": "move", "dx": dir.x, "dy": dir.y})
	if out["result"] == Rules.Result.ILLEGAL:
		session.state["player"]["fx"] = dir.x
		session.state["player"]["fy"] = dir.y
		_note(out)
		_refresh_chrome()
		return
	_note(out)
	_refresh_chrome()


func _toggle_facing() -> void:
	if frozen:
		return
	var player: Dictionary = session.state["player"]
	var target := Vector2i(player["x"] + player["fx"], player["y"] + player["fy"])
	var index := _lamp_at(target)
	if index < 0:
		status = "No lamp in the direction you are facing."
		_refresh_chrome()
		return
	_do({"type": "toggle", "lamp": index})


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_click(event.position)


func _click(pos: Vector2) -> void:
	if frozen:
		return
	var cell := _cell_at(pos)
	if cell.x < 0:
		return
	var player: Dictionary = session.state["player"]
	var here := Vector2i(player["x"], player["y"])
	if cell == here:
		_do({"type": "wait"})
		return
	if absi(cell.x - here.x) + absi(cell.y - here.y) != 1:
		return
	var lamp := _lamp_at(cell)
	if lamp >= 0:
		_do({"type": "toggle", "lamp": lamp})
		return
	_try_move(cell - here)


func _lamp_at(cell: Vector2i) -> int:
	var lamps: Array = session.state["lamps"]
	for i in lamps.size():
		if lamps[i]["x"] == cell.x and lamps[i]["y"] == cell.y:
			return i
	return -1


func _cell_at(pos: Vector2) -> Vector2i:
	if session == null or session.state.is_empty():
		return Vector2i(-1, -1)
	var local := pos - origin
	var x := int(floor(local.x / tile))
	var y := int(floor(local.y / tile))
	var state: Dictionary = session.state
	if x < 0 or y < 0 or x >= state["w"] or y >= state["h"]:
		return Vector2i(-1, -1)
	return Vector2i(x, y)


func _draw() -> void:
	var view := get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, view), INK)
	if session == null or session.state.is_empty():
		return
	var state: Dictionary = session.state
	var lit := Rules.light_map(state)
	var watched := Rules.watched_tiles(state, lit)
	for y in state["h"]:
		for x in state["w"]:
			_draw_tile(state, x, y, lit, watched)
	for i in state["guards"].size():
		_draw_plan(state, i)
	for i in state["lamps"].size():
		_draw_lamp(state["lamps"][i])
	for i in state["guards"].size():
		_draw_guard(state["guards"][i], i)
	_draw_player(state["player"])


func _draw_tile(state: Dictionary, x: int, y: int, lit: Dictionary, watched: Dictionary) -> void:
	var rect := Rect2(origin + Vector2(x, y) * tile, Vector2(tile, tile))
	var kind := Rules.tile_at(state, x, y)
	var cell := Vector2i(x, y)
	if kind == Rules.Tile.WALL:
		draw_rect(rect, WALL)
		draw_rect(Rect2(rect.position, Vector2(rect.size.x, maxf(3.0, tile * 0.1))), WALL_EDGE)
		draw_line(rect.position + Vector2(4, tile * 0.45), rect.position + Vector2(tile - 4, tile * 0.45), Color(WALL_EDGE, 0.35), 1.0)
		draw_line(rect.position + Vector2(4, tile * 0.72), rect.position + Vector2(tile - 4, tile * 0.72), Color(WALL_EDGE, 0.25), 1.0)
		return
	if kind == Rules.Tile.PANE:
		draw_rect(rect, GROUT)
		var sheet := Rect2(rect.position + Vector2(2, 2), rect.size - Vector2(4, 4))
		_draw_pane(sheet)
		if hover == cell:
			draw_rect(sheet, Color(1, 1, 1, 0.08), false, 2.0)
		return
	var floor_color := FLOOR_ALT if (x + y) % 2 == 0 else FLOOR
	draw_rect(rect, GROUT)
	var inset := Rect2(rect.position + Vector2(2, 2), rect.size - Vector2(4, 4))
	if lit.has(cell) and kind != Rules.Tile.GRATE and kind != Rules.Tile.SHADE and kind != Rules.Tile.BAIZE:
		floor_color = LIT
	draw_rect(inset, floor_color)
	if kind == Rules.Tile.GLAZE:
		_draw_glaze_sheet(inset)
	if kind == Rules.Tile.MICA:
		_draw_mica(inset)
	if kind == Rules.Tile.BAIZE:
		_draw_baize(inset)
	if kind == Rules.Tile.SCRIM:
		_draw_scrim_cloth(inset)
	if kind == Rules.Tile.GAUZE:
		_draw_gauze_cloth(inset)
	if kind == Rules.Tile.VOILE:
		_draw_voile_cloth(inset)
	if kind == Rules.Tile.LAWN:
		_draw_lawn_field(inset)
	if kind == Rules.Tile.MUSLIN:
		_draw_muslin_cloth(inset)
	if kind == Rules.Tile.CAMBRIC:
		_draw_cambric_cloth(inset)
	if kind == Rules.Tile.HOLLAND:
		_draw_holland_cloth(inset)
	if kind == Rules.Tile.BUCKRAM:
		_draw_buckram_cloth(inset)
	if kind == Rules.Tile.TICKING:
		_draw_ticking_cloth(inset)
	if kind == Rules.Tile.DENIM:
		_draw_denim_cloth(inset)
	if kind == Rules.Tile.CANVAS:
		_draw_canvas_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.DRILL:
		_draw_drill_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.TWILL:
		_draw_twill_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.DUCK:
		_draw_duck_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.NANKEEN:
		_draw_nankeen_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.JEAN:
		_draw_jean_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.LINSEY:
		_draw_linsey_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.HUCK:
		_draw_huck_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.DIMITY:
		_draw_dimity_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.OSNABURG:
		_draw_osnaburg_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.NAINSOOK:
		_draw_nainsook_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.LONGCLOTH:
		_draw_longcloth_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.ORGANDY:
		_draw_organdy_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.TARLATAN:
		_draw_tarlatan_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.PERCALE:
		_draw_percale_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.BATISTE:
		_draw_batiste_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.BROADCLOTH:
		_draw_broadcloth_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.CHAMBRAY:
		_draw_chambray_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SEERSUCKER:
		_draw_seersucker_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.GINGHAM:
		_draw_gingham_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SHIRTING:
		_draw_shirting_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.ZEPHYR:
		_draw_zephyr_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.POPLIN:
		_draw_poplin_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SATEEN:
		_draw_sateen_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.FAILLE:
		_draw_faille_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.GROSGRAIN:
		_draw_grosgrain_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.TAFFETA:
		_draw_taffeta_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.ORGANZA:
		_draw_organza_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.CHIFFON:
		_draw_chiffon_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.GEORGETTE:
		_draw_georgette_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.NINON:
		_draw_ninon_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.CHARMEUSE:
		_draw_charmeuse_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.TULLE:
		_draw_tulle_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.CREPON:
		_draw_crepon_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.HABOTAI:
		_draw_habotai_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SURAH:
		_draw_surah_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.FOULARD:
		_draw_foulard_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.PONGEE:
		_draw_pongee_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SHANTUNG:
		_draw_shantung_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.DUPIONI:
		_draw_dupioni_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.BOMBAZINE:
		_draw_bombazine_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.TUSSAH:
		_draw_tussah_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.RADZIMIR:
		_draw_radzimir_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.PEAU:
		_draw_peau_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MAROCAIN:
		_draw_marocain_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.DELAINE:
		_draw_delaine_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.ALPACA:
		_draw_alpaca_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.CASHMERE:
		_draw_cashmere_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SERGE:
		_draw_serge_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.KERSEY:
		_draw_kersey_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MELTON:
		_draw_melton_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MERINO:
		_draw_merino_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MOCKADO:
		_draw_mockado_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MOGADOR:
		_draw_mogadore_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MOHAIR:
		_draw_mohair_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MOIRE:
		_draw_moire_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.MOLESKIN:
		_draw_moleskin_cloth(inset, lit.has(cell))
	if kind == Rules.Tile.SILL:
		_draw_sill(inset)
	if kind == Rules.Tile.CURTAIN:
		_draw_curtain(inset)
	if kind == Rules.Tile.SHADE:
		_draw_shade(inset)
	if kind == Rules.Tile.GAP:
		var pit := Rect2(inset.position + inset.size * 0.16, inset.size * 0.68)
		draw_rect(pit, Color("070605"))
		if lit.has(cell):
			for i in 3:
				var py := pit.position.y + pit.size.y * (0.22 + i * 0.26)
				draw_line(Vector2(pit.position.x + 3, py), Vector2(pit.position.x + pit.size.x - 3, py), Color("8a6a42"), maxf(2.0, tile * 0.05))
	if kind == Rules.Tile.EXIT:
		var door := Rect2(inset.position + Vector2(inset.size.x * 0.22, inset.size.y * 0.12), Vector2(inset.size.x * 0.56, inset.size.y * 0.76))
		draw_rect(Rect2(door.position - Vector2(3, 3), door.size + Vector2(6, 6)), EXIT_COLOR)
		draw_rect(door, Color("10210f"))
	var center := rect.get_center()
	if lit.has(cell) and kind != Rules.Tile.GRATE and kind != Rules.Tile.SHADE and kind != Rules.Tile.BAIZE:
		draw_colored_polygon(_diamond(center, tile * 0.34, tile * 0.34), LIGHT)
	if kind == Rules.Tile.SCREEN:
		_draw_screen(inset)
	if kind == Rules.Tile.PLATE:
		_draw_plate(center)
	if kind == Rules.Tile.BELL:
		_draw_bell(center)
	if kind == Rules.Tile.GRATE:
		_draw_grate(inset)
	if watched.has(cell):
		draw_colored_polygon(_diamond(center, tile * 0.26, tile * 0.26), WATCH)
		draw_polyline(_diamond_loop(center, tile * 0.3, tile * 0.3), Color(1, 0.55, 0.45, 0.9), 1.5)
	if kind == Rules.Tile.GLAZE:
		_draw_glaze_cross(inset)
	if kind == Rules.Tile.SCRIM:
		_draw_scrim_thread(inset)
	if kind == Rules.Tile.GAUZE:
		_draw_gauze_stitches(inset)
	if kind == Rules.Tile.VOILE:
		_draw_voile_slant(inset)
	if kind == Rules.Tile.LAWN:
		_draw_lawn_blades(inset)
	if kind == Rules.Tile.MUSLIN:
		_draw_muslin_threads(inset)
	if kind == Rules.Tile.CAMBRIC:
		_draw_cambric_weave(inset)
	if kind == Rules.Tile.HOLLAND:
		_draw_holland_rib(inset)
	if kind == Rules.Tile.BUCKRAM:
		_draw_buckram_rib(inset)
	if kind == Rules.Tile.TICKING:
		_draw_ticking_stripes(inset)
	if kind == Rules.Tile.DENIM:
		_draw_denim_twill(inset)
	if kind == Rules.Tile.CANVAS:
		_draw_canvas_weave(inset, lit.has(cell))
	if kind == Rules.Tile.DRILL:
		_draw_drill_twill(inset, lit.has(cell))
	if kind == Rules.Tile.TWILL:
		_draw_twill_bone(inset, lit.has(cell))
	if kind == Rules.Tile.DUCK:
		_draw_duck_rib(inset, lit.has(cell))
	if kind == Rules.Tile.NANKEEN:
		_draw_nankeen_slub(inset, lit.has(cell))
	if kind == Rules.Tile.JEAN:
		_draw_jean_rivet(inset, lit.has(cell))
	if kind == Rules.Tile.LINSEY:
		_draw_linsey_weft(inset, lit.has(cell))
	if kind == Rules.Tile.HUCK:
		_draw_huck_comb(inset, lit.has(cell))
	if kind == Rules.Tile.DIMITY:
		_draw_dimity_cord(inset, lit.has(cell))
	if kind == Rules.Tile.OSNABURG:
		_draw_osnaburg_fleck(inset, lit.has(cell))
	if kind == Rules.Tile.NAINSOOK:
		_draw_nainsook_dimple(inset, lit.has(cell))
	if kind == Rules.Tile.LONGCLOTH:
		_draw_longcloth_plain(inset, lit.has(cell))
	if kind == Rules.Tile.ORGANDY:
		_draw_organdy_sheer(inset, lit.has(cell))
	if kind == Rules.Tile.TARLATAN:
		_draw_tarlatan_net(inset, lit.has(cell))
	if kind == Rules.Tile.PERCALE:
		_draw_percale_sheen(inset, lit.has(cell))
	if kind == Rules.Tile.BATISTE:
		_draw_batiste_plain(inset, lit.has(cell))
	if kind == Rules.Tile.BROADCLOTH:
		_draw_broadcloth_band(inset, lit.has(cell))
	if kind == Rules.Tile.CHAMBRAY:
		_draw_chambray_cross(inset, lit.has(cell))
	if kind == Rules.Tile.SEERSUCKER:
		_draw_seersucker_puckers(inset, lit.has(cell))
	if kind == Rules.Tile.GINGHAM:
		_draw_gingham_check(inset, lit.has(cell))
	if kind == Rules.Tile.SHIRTING:
		_draw_shirting_weave(inset, lit.has(cell))
	if kind == Rules.Tile.ZEPHYR:
		_draw_zephyr_breeze(inset, lit.has(cell))
	if kind == Rules.Tile.POPLIN:
		_draw_poplin_rib(inset, lit.has(cell))
	if kind == Rules.Tile.SATEEN:
		_draw_sateen_sheen(inset, lit.has(cell))
	if kind == Rules.Tile.FAILLE:
		_draw_faille_rib(inset, lit.has(cell))
	if kind == Rules.Tile.GROSGRAIN:
		_draw_grosgrain_ribs(inset, lit.has(cell))
	if kind == Rules.Tile.TAFFETA:
		_draw_taffeta_sheen(inset, lit.has(cell))
	if kind == Rules.Tile.ORGANZA:
		_draw_organza_sheer(inset, lit.has(cell))
	if kind == Rules.Tile.CHIFFON:
		_draw_chiffon_fold(inset, lit.has(cell))
	if kind == Rules.Tile.GEORGETTE:
		_draw_georgette_crinkle(inset, lit.has(cell))
	if kind == Rules.Tile.NINON:
		_draw_ninon_mesh(inset, lit.has(cell))
	if kind == Rules.Tile.CHARMEUSE:
		_draw_charmeuse_sheen(inset, lit.has(cell))
	if kind == Rules.Tile.TULLE:
		_draw_tulle_net(inset, lit.has(cell))
	if kind == Rules.Tile.CREPON:
		_draw_crepon_wave(inset, lit.has(cell))
	if kind == Rules.Tile.HABOTAI:
		_draw_habotai_plain(inset, lit.has(cell))
	if kind == Rules.Tile.SURAH:
		_draw_surah_bias(inset, lit.has(cell))
	if kind == Rules.Tile.FOULARD:
		_draw_foulard_print(inset, lit.has(cell))
	if kind == Rules.Tile.PONGEE:
		_draw_pongee_nub(inset, lit.has(cell))
	if kind == Rules.Tile.SHANTUNG:
		_draw_shantung_honan(inset, lit.has(cell))
	if kind == Rules.Tile.DUPIONI:
		_draw_dupioni_lustre(inset, lit.has(cell))
	if kind == Rules.Tile.BOMBAZINE:
		_draw_bombazine_mourning(inset, lit.has(cell))
	if kind == Rules.Tile.TUSSAH:
		_draw_tussah_cocoon(inset, lit.has(cell))
	if kind == Rules.Tile.RADZIMIR:
		_draw_radzimir_evening(inset, lit.has(cell))
	if kind == Rules.Tile.PEAU:
		_draw_peau_soie(inset, lit.has(cell))
	if kind == Rules.Tile.MAROCAIN:
		_draw_marocain_pebble(inset, lit.has(cell))
	if kind == Rules.Tile.DELAINE:
		_draw_delaine_fleece(inset, lit.has(cell))
	if kind == Rules.Tile.ALPACA:
		_draw_alpaca_suri(inset, lit.has(cell))
	if kind == Rules.Tile.CASHMERE:
		_draw_cashmere_pashmina(inset, lit.has(cell))
	if kind == Rules.Tile.SERGE:
		_draw_serge_cavalry(inset, lit.has(cell))
	if kind == Rules.Tile.KERSEY:
		_draw_kersey_coating(inset, lit.has(cell))
	if kind == Rules.Tile.MELTON:
		_draw_melton_nap(inset, lit.has(cell))
	if kind == Rules.Tile.MERINO:
		_draw_merino_wool(inset, lit.has(cell))
	if kind == Rules.Tile.MOCKADO:
		_draw_mockado_wool(inset, lit.has(cell))
	if kind == Rules.Tile.MOGADOR:
		_draw_mogadore_rib(inset, lit.has(cell))
	if kind == Rules.Tile.MOHAIR:
		_draw_mohair_hair(inset, lit.has(cell))
	if kind == Rules.Tile.MOIRE:
		_draw_moire_water(inset, lit.has(cell))
	if kind == Rules.Tile.MOLESKIN:
		_draw_moleskin_nap(inset, lit.has(cell))
	if hover == cell:
		draw_rect(inset, Color(1, 1, 1, 0.08), false, 2.0)


func _draw_plan(state: Dictionary, index: int) -> void:
	var plan: Dictionary = Rules.plan_guard(state, state["guards"][index])
	var guard: Dictionary = state["guards"][index]
	var here := Vector2i(guard["x"], guard["y"])
	var step: Vector2i = plan["step"]
	if step == here:
		return
	_arrow(_center(here), _center(step), ARROW)


func _draw_plate(center: Vector2) -> void:
	var radius := tile * 0.32
	draw_circle(center, radius, Color("5c4524"))
	draw_circle(center, radius * 0.78, Color("c6a15a"))
	draw_circle(center, radius * 0.78, Color("3a2c16"), false, maxf(1.5, tile * 0.035))
	var rivet := maxf(1.4, tile * 0.035)
	for corner in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
		var spot: Vector2 = center + corner * radius * 0.46
		draw_circle(spot, rivet, Color("3a2c16"))
		draw_circle(spot, rivet * 0.45, Color("e7d3a1"))
	draw_rect(Rect2(center + Vector2(-tile * 0.07, -tile * 0.018), Vector2(tile * 0.14, tile * 0.036)), Color("3a2c16"))
	draw_circle(center, tile * 0.045, Color("8d7344"))
	draw_circle(center, tile * 0.02, Color("3a2c16"))


func _draw_dimity_cloth(inset: Rect2, burning: bool) -> void:
	# Raised-cord dimity. The step lights it, and the leave puts it dark.
	draw_rect(inset, Color("e7c9d6") if burning else Color("3a2c38"))


func _draw_dimity_cord(inset: Rect2, burning: bool) -> void:
	# Two raised cords, not ticking's stripes and not huck's honeycomb.
	var ink := Color("8d5d72") if burning else Color("1a1218")
	var thick := maxf(2.0, tile * 0.055)
	for i in 2:
		var x := inset.position.x + inset.size.x * (0.34 + i * 0.32)
		draw_line(Vector2(x, inset.position.y + inset.size.y * 0.14), Vector2(x, inset.position.y + inset.size.y * 0.86), ink, thick)


func _draw_osnaburg_cloth(inset: Rect2, burning: bool) -> void:
	# Coarse flecked osnaburg. The step leaves it dark, and the leave puts it dark.
	draw_rect(inset, Color("d2c3a6") if burning else Color("3f3830"))


func _draw_osnaburg_fleck(inset: Rect2, burning: bool) -> void:
	# Short coarse flecks, not dimity's cords and not nankeen's slubs.
	var ink := Color("8a7358") if burning else Color("1c1612")
	var spots: Array[Vector2] = [Vector2(0.28, 0.32), Vector2(0.62, 0.28), Vector2(0.42, 0.58), Vector2(0.74, 0.66), Vector2(0.22, 0.74)]
	var fleck := Vector2(maxf(2.0, tile * 0.06), maxf(2.0, tile * 0.045))
	for spot in spots:
		var p := inset.position + Vector2(inset.size.x * spot.x, inset.size.y * spot.y)
		draw_rect(Rect2(p, fleck), ink)

func _draw_nainsook_cloth(inset: Rect2, burning: bool) -> void:
	# Soft dimpled nainsook. The step fails and leaves it dark, and the leave puts it dark.
	draw_rect(inset, Color("e8eef1") if burning else Color("2a3338"))


func _draw_nainsook_dimple(inset: Rect2, burning: bool) -> void:
	# Small dimples, not osnaburg's flecks and not dimity's cords.
	var ink := Color("6d8494") if burning else Color("12181c")
	var spots: Array[Vector2] = [Vector2(0.32, 0.34), Vector2(0.58, 0.30), Vector2(0.46, 0.55), Vector2(0.70, 0.62), Vector2(0.28, 0.70)]
	var radius := maxf(2.0, tile * 0.045)
	for spot in spots:
		var p := inset.position + Vector2(inset.size.x * spot.x, inset.size.y * spot.y)
		draw_circle(p, radius, ink)

func _draw_longcloth_cloth(inset: Rect2, burning: bool) -> void:
	# Fine plain longcloth. The step fails and leaves it dark. The failed leave lights it.
	draw_rect(inset, Color("f3efe4") if burning else Color("3a342c"))


func _draw_longcloth_plain(inset: Rect2, burning: bool) -> void:
	# One warp and one weft, not a nainsook dimple and not an osnaburg fleck.
	var ink := Color("a89880") if burning else Color("1c1814")
	var thick := maxf(1.6, tile * 0.04)
	var mid := inset.position + inset.size * 0.5
	draw_line(Vector2(inset.position.x + inset.size.x * 0.18, mid.y), Vector2(inset.position.x + inset.size.x * 0.82, mid.y), ink, thick)
	draw_line(Vector2(mid.x, inset.position.y + inset.size.y * 0.18), Vector2(mid.x, inset.position.y + inset.size.y * 0.82), ink, thick)


func _draw_organdy_cloth(inset: Rect2, burning: bool) -> void:
	# Crisp sheer organdy. The step leaves it dark. The failed leave lights it.
	draw_rect(inset, Color("eef6f8") if burning else Color("243036"))


func _draw_organdy_sheer(inset: Rect2, burning: bool) -> void:
	# A crisp sheer edge, not a longcloth cross and not a nainsook dimple.
	var ink := Color("7f9aa3") if burning else Color("10181c")
	var thick := maxf(1.6, tile * 0.04)
	var edge := Rect2(inset.position + inset.size * 0.2, inset.size * 0.6)
	draw_rect(edge, ink, false, thick)


func _draw_tarlatan_cloth(inset: Rect2, burning: bool) -> void:
	# Stiff tarlatan. The step lights it. The failed leave puts it dark.
	draw_rect(inset, Color("f4efe2") if burning else Color("3c3428"))


func _draw_tarlatan_net(inset: Rect2, burning: bool) -> void:
	# A sized net, not an organdy edge and not a longcloth cross.
	var ink := Color("8a7a58") if burning else Color("1a1610")
	var thick := maxf(1.4, tile * 0.035)
	var left := inset.position.x + inset.size.x * 0.22
	var right := inset.position.x + inset.size.x * 0.78
	var top := inset.position.y + inset.size.y * 0.22
	var bottom := inset.position.y + inset.size.y * 0.78
	draw_line(Vector2(left, inset.position.y + inset.size.y * 0.38), Vector2(right, inset.position.y + inset.size.y * 0.38), ink, thick)
	draw_line(Vector2(left, inset.position.y + inset.size.y * 0.62), Vector2(right, inset.position.y + inset.size.y * 0.62), ink, thick)
	draw_line(Vector2(inset.position.x + inset.size.x * 0.38, top), Vector2(inset.position.x + inset.size.x * 0.38, bottom), ink, thick)
	draw_line(Vector2(inset.position.x + inset.size.x * 0.62, top), Vector2(inset.position.x + inset.size.x * 0.62, bottom), ink, thick)


func _draw_percale_cloth(inset: Rect2, burning: bool) -> void:
	# Smooth percale. The step fails and leaves it dark. The leave lights it.
	draw_rect(inset, Color("f7f4ee") if burning else Color("343230"))


func _draw_percale_sheen(inset: Rect2, burning: bool) -> void:
	# One sheen, not a tarlatan net and not an organdy edge.
	var ink := Color("c4b8a4") if burning else Color("141210")
	var thick := maxf(1.6, tile * 0.04)
	draw_line(inset.position + inset.size * 0.22, inset.position + inset.size * 0.78, ink, thick)


func _draw_batiste_cloth(inset: Rect2, burning: bool) -> void:
	# Soft batiste. The failed step lights it. The failed leave puts it dark.
	draw_rect(inset, Color("f3efe6") if burning else Color("2a2824"))


func _draw_batiste_plain(inset: Rect2, burning: bool) -> void:
	# A fine plain, not a percale sheen and not a tarlatan net.
	var ink := Color("b7ad9c") if burning else Color("12110e")
	var thick := maxf(1.2, tile * 0.03)
	var y := inset.position.y + inset.size.y * 0.5
	draw_line(Vector2(inset.position.x + inset.size.x * 0.18, y), Vector2(inset.position.x + inset.size.x * 0.82, y), ink, thick)


func _draw_broadcloth_cloth(inset: Rect2, burning: bool) -> void:
	# Firm broadcloth. The failed step lights it. The failed leave lights it.
	draw_rect(inset, Color("efeae0") if burning else Color("3a342c"))


func _draw_broadcloth_band(inset: Rect2, burning: bool) -> void:
	# A wide band, not a batiste line and not a percale sheen.
	var ink := Color("b7a88e") if burning else Color("1a1612")
	var band := Rect2(inset.position + Vector2(inset.size.x * 0.16, inset.size.y * 0.38), Vector2(inset.size.x * 0.68, inset.size.y * 0.24))
	draw_rect(band, ink)


func _draw_chambray_cloth(inset: Rect2, burning: bool) -> void:
	# Crossed chambray. The failed step lights it. The leaving step puts it dark.
	draw_rect(inset, Color("d5dee6") if burning else Color("243038"))


func _draw_chambray_cross(inset: Rect2, burning: bool) -> void:
	# A cross, not a broadcloth band and not a batiste line.
	var ink := Color("8ea4b4") if burning else Color("101820")
	var thick := maxf(1.0, inset.size.y * 0.06)
	var mid_x := inset.position.x + inset.size.x * 0.5
	var mid_y := inset.position.y + inset.size.y * 0.5
	draw_line(Vector2(inset.position.x + inset.size.x * 0.22, mid_y), Vector2(inset.position.x + inset.size.x * 0.78, mid_y), ink, thick)
	draw_line(Vector2(mid_x, inset.position.y + inset.size.y * 0.22), Vector2(mid_x, inset.position.y + inset.size.y * 0.78), ink, thick)


func _draw_seersucker_cloth(inset: Rect2, burning: bool) -> void:
	# Puckered seersucker. The failed step lights it. The leaving step lights it.
	draw_rect(inset, Color("c9d7e4") if burning else Color("1a242e"))


func _draw_seersucker_puckers(inset: Rect2, burning: bool) -> void:
	# Two puckered stripes, not a chambray cross and not a broadcloth band.
	var ink := Color("4d6d8c") if burning else Color("0e1620")
	var thick := maxf(1.0, inset.size.y * 0.08)
	var y0 := inset.position.y + inset.size.y * 0.35
	var y1 := inset.position.y + inset.size.y * 0.65
	var x0 := inset.position.x + inset.size.x * 0.16
	var x1 := inset.position.x + inset.size.x * 0.84
	draw_line(Vector2(x0, y0), Vector2(x1, y0), ink, thick)
	draw_line(Vector2(x0, y1), Vector2(x1, y1), ink, thick)


func _draw_mohair_cloth(inset: Rect2, burning: bool) -> void:
	# Angora hair. The step leaves it dark. A successful leave toggles it.
	draw_rect(inset, Color("efe6d4") if burning else Color("2a261e"))


func _draw_mohair_hair(inset: Rect2, burning: bool) -> void:
	# Two soft goat-hair strokes, not mogadore's ribs and not mockado's thread.
	var ink := Color("c4b08a") if burning else Color("16130e")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.24, y0 + h * 0.30), Vector2(x0 + w * 0.40, y0 + h * 0.70), ink, thin)
	draw_line(Vector2(x0 + w * 0.60, y0 + h * 0.30), Vector2(x0 + w * 0.76, y0 + h * 0.70), ink, thin)


func _draw_moleskin_cloth(inset: Rect2, burning: bool) -> void:
	# Heavy cotton. The step leaves it dark. A successful leave lights a dark
	# moleskin and puts a lit moleskin dark.
	draw_rect(inset, Color("d8c7a4") if burning else Color("2a2418"))


func _draw_moleskin_nap(inset: Rect2, burning: bool) -> void:
	# Short nap ticks, not moire's watered waves and not mohair's goat-hair strokes.
	var ink := Color("8a7048") if burning else Color("14110c")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.28), Vector2(x0 + w * 0.22, y0 + h * 0.46), ink, thin)
	draw_line(Vector2(x0 + w * 0.40, y0 + h * 0.34), Vector2(x0 + w * 0.40, y0 + h * 0.52), ink, thin)
	draw_line(Vector2(x0 + w * 0.58, y0 + h * 0.28), Vector2(x0 + w * 0.58, y0 + h * 0.46), ink, thin)
	draw_line(Vector2(x0 + w * 0.76, y0 + h * 0.34), Vector2(x0 + w * 0.76, y0 + h * 0.52), ink, thin)
	draw_line(Vector2(x0 + w * 0.30, y0 + h * 0.58), Vector2(x0 + w * 0.30, y0 + h * 0.76), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.62), Vector2(x0 + w * 0.50, y0 + h * 0.80), ink, thin)
	draw_line(Vector2(x0 + w * 0.70, y0 + h * 0.58), Vector2(x0 + w * 0.70, y0 + h * 0.76), ink, thin)


func _draw_moire_cloth(inset: Rect2, burning: bool) -> void:
	# Watered silk. The step lights it. A successful leave puts a lit moire dark
	# and leaves a dark moire dark.
	draw_rect(inset, Color("d9e0ea") if burning else Color("1e242c"))


func _draw_moire_water(inset: Rect2, burning: bool) -> void:
	# Two watered waves, not mohair's goat-hair strokes and not mogadore's ribs.
	var ink := Color("8aa0b8") if burning else Color("10141a")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.38), Vector2(x0 + w * 0.50, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.28), Vector2(x0 + w * 0.82, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.68), Vector2(x0 + w * 0.50, y0 + h * 0.58), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.58), Vector2(x0 + w * 0.82, y0 + h * 0.68), ink, thin)


func _draw_mogadore_cloth(inset: Rect2, burning: bool) -> void:
	# Ribbed silk. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("e8dcc8") if burning else Color("2c261c"))


func _draw_mogadore_rib(inset: Rect2, burning: bool) -> void:
	# Crosswise silk ribs, not mockado's broken thread and not merino's curl.
	var ink := Color("b89a6a") if burning else Color("14110c")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var y0 := inset.position.y + inset.size.y * 0.32
	var y1 := inset.position.y + inset.size.y * 0.50
	var y2 := inset.position.y + inset.size.y * 0.68
	var x0 := inset.position.x + inset.size.x * 0.18
	var x1 := inset.position.x + inset.size.x * 0.82
	draw_line(Vector2(x0, y0), Vector2(x1, y0), ink, thin)
	draw_line(Vector2(x0, y1), Vector2(x1, y1), ink, thin)
	draw_line(Vector2(x0, y2), Vector2(x1, y2), ink, thin)


func _draw_mockado_cloth(inset: Rect2, burning: bool) -> void:
	# Inferior wool. The step leaves it dark. A successful leave toggles it.
	draw_rect(inset, Color("d5cbb8") if burning else Color("26221c"))


func _draw_mockado_wool(inset: Rect2, burning: bool) -> void:
	# A coarse broken thread, not merino's curl and not melton's nap.
	var ink := Color("8a7a62") if burning else Color("12100c")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.34), Vector2(x0 + w * 0.48, y0 + h * 0.52), ink, thin)
	draw_line(Vector2(x0 + w * 0.52, y0 + h * 0.48), Vector2(x0 + w * 0.78, y0 + h * 0.70), ink, thin)


func _draw_merino_cloth(inset: Rect2, burning: bool) -> void:
	# Soft wool. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("e4d3c4") if burning else Color("2a2420"))


func _draw_merino_wool(inset: Rect2, burning: bool) -> void:
	# A short wool curl, not melton's nap and not kersey's close face.
	var ink := Color("a88870") if burning else Color("14100e")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.28, y0 + h * 0.62), Vector2(x0 + w * 0.46, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.46, y0 + h * 0.38), Vector2(x0 + w * 0.64, y0 + h * 0.62), ink, thin)
	draw_line(Vector2(x0 + w * 0.64, y0 + h * 0.62), Vector2(x0 + w * 0.78, y0 + h * 0.42), ink, thin)


func _draw_melton_cloth(inset: Rect2, burning: bool) -> void:
	# Felted nap. The step leaves it dark. A successful leave toggles it.
	draw_rect(inset, Color("d9d4c8") if burning else Color("242830"))


func _draw_melton_nap(inset: Rect2, burning: bool) -> void:
	# A short nap, not kersey's close face and not serge's diagonals.
	var ink := Color("8d8474") if burning else Color("10141c")
	var thin := maxf(1.0, inset.size.x * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	for i in 4:
		var x := x0 + w * (0.28 + i * 0.14)
		draw_line(Vector2(x, y0 + h * 0.34), Vector2(x, y0 + h * 0.66), ink, thin)


func _draw_kersey_cloth(inset: Rect2, burning: bool) -> void:
	# Heavy coating. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("efe6d4") if burning else Color("241810"))


func _draw_kersey_coating(inset: Rect2, burning: bool) -> void:
	# A close face, not serge's diagonals and not cashmere's fringe.
	var ink := Color("c4a46a") if burning else Color("140e0a")
	var thin := maxf(1.0, inset.size.x * 0.035)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.24, y0 + h * 0.40), Vector2(x0 + w * 0.76, y0 + h * 0.40), ink, thin)
	draw_line(Vector2(x0 + w * 0.24, y0 + h * 0.52), Vector2(x0 + w * 0.76, y0 + h * 0.52), ink, thin)
	draw_line(Vector2(x0 + w * 0.24, y0 + h * 0.64), Vector2(x0 + w * 0.76, y0 + h * 0.64), ink, thin)


func _draw_serge_cloth(inset: Rect2, burning: bool) -> void:
	# Steep cavalry twill. The step leaves it dark. A successful leave flips it.
	draw_rect(inset, Color("e7e2d6") if burning else Color("1a221c"))


func _draw_serge_cavalry(inset: Rect2, burning: bool) -> void:
	# A steep diagonal, not cashmere's fringe and not alpaca's lock.
	var ink := Color("9aaa78") if burning else Color("10160f")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.28, y0 + h * 0.72), Vector2(x0 + w * 0.48, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.46, y0 + h * 0.72), Vector2(x0 + w * 0.66, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.64, y0 + h * 0.72), Vector2(x0 + w * 0.84, y0 + h * 0.28), ink, thin)


func _draw_cashmere_cloth(inset: Rect2, burning: bool) -> void:
	# Soft pashmina. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("f6f1e8") if burning else Color("241c16"))


func _draw_cashmere_pashmina(inset: Rect2, burning: bool) -> void:
	# A shawl fringe, not alpaca's lock and not delaine's ticks.
	var ink := Color("c8b48e") if burning else Color("14100c")
	var thin := maxf(1.0, inset.size.x * 0.04)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.26, y0 + h * 0.38), Vector2(x0 + w * 0.74, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.34, y0 + h * 0.38), Vector2(x0 + w * 0.34, y0 + h * 0.68), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.38), Vector2(x0 + w * 0.50, y0 + h * 0.72), ink, thin)
	draw_line(Vector2(x0 + w * 0.66, y0 + h * 0.38), Vector2(x0 + w * 0.66, y0 + h * 0.66), ink, thin)


func _draw_alpaca_cloth(inset: Rect2, burning: bool) -> void:
	# Long suri. The step leaves it dark. A successful leave toggles it.
	draw_rect(inset, Color("f3efe6") if burning else Color("231c14"))


func _draw_alpaca_suri(inset: Rect2, burning: bool) -> void:
	# A loose lock, not delaine's fleece ticks and not marocain's pebbles.
	var ink := Color("c4ae86") if burning else Color("16120e")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.28, y0 + h * 0.68), Vector2(x0 + w * 0.42, y0 + h * 0.36), ink, thin)
	draw_line(Vector2(x0 + w * 0.42, y0 + h * 0.36), Vector2(x0 + w * 0.58, y0 + h * 0.62), ink, thin)
	draw_line(Vector2(x0 + w * 0.58, y0 + h * 0.62), Vector2(x0 + w * 0.74, y0 + h * 0.34), ink, thin)


func _draw_delaine_cloth(inset: Rect2, burning: bool) -> void:
	# Light fleece. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("f4efe4") if burning else Color("221910"))


func _draw_delaine_fleece(inset: Rect2, burning: bool) -> void:
	# Short fleece ticks, not marocain's pebbles and not peau's diagonals.
	var ink := Color("c2b08a") if burning else Color("14100c")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.30, y0 + h * 0.62), Vector2(x0 + w * 0.42, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.46, y0 + h * 0.66), Vector2(x0 + w * 0.56, y0 + h * 0.36), ink, thin)
	draw_line(Vector2(x0 + w * 0.62, y0 + h * 0.60), Vector2(x0 + w * 0.72, y0 + h * 0.40), ink, thin)


func _draw_marocain_cloth(inset: Rect2, burning: bool) -> void:
	# Pebbled crepe. The step leaves it dark. A successful leave lights a dark cloth.
	draw_rect(inset, Color("efe4cf") if burning else Color("1c140e"))


func _draw_marocain_pebble(inset: Rect2, burning: bool) -> void:
	# Four pebbles, not peau's diagonals and not radzimir's ribs.
	var ink := Color("9a7040") if burning else Color("120c08")
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_circle(Vector2(x0 + w * 0.34, y0 + h * 0.38), maxf(1.2, w * 0.07), ink)
	draw_circle(Vector2(x0 + w * 0.58, y0 + h * 0.46), maxf(1.2, w * 0.05), ink)
	draw_circle(Vector2(x0 + w * 0.70, y0 + h * 0.32), maxf(1.2, w * 0.055), ink)
	draw_circle(Vector2(x0 + w * 0.46, y0 + h * 0.64), maxf(1.2, w * 0.045), ink)


func _draw_peau_cloth(inset: Rect2, burning: bool) -> void:
	# Fine soie. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("f7f1e4") if burning else Color("181410"))


func _draw_peau_soie(inset: Rect2, burning: bool) -> void:
	# Two satin diagonals, not radzimir's ribs and not tussah's diamond.
	var ink := Color("b89868") if burning else Color("120e08")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.72), Vector2(x0 + w * 0.78, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.36, y0 + h * 0.78), Vector2(x0 + w * 0.84, y0 + h * 0.40), ink, thin)


func _draw_radzimir_cloth(inset: Rect2, burning: bool) -> void:
	# Evening silk. The step leaves it dark. A successful leave lights a dark cloth.
	draw_rect(inset, Color("e8dcc8") if burning else Color("1a1418"))


func _draw_radzimir_evening(inset: Rect2, burning: bool) -> void:
	# Three fine ribs, not tussah's diamond and not bombazine's pair.
	var ink := Color("8a6848") if burning else Color("120e0c")
	var thin := maxf(1.0, inset.size.x * 0.04)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.26, y0 + h * 0.38), Vector2(x0 + w * 0.74, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.26, y0 + h * 0.50), Vector2(x0 + w * 0.74, y0 + h * 0.50), ink, thin)
	draw_line(Vector2(x0 + w * 0.26, y0 + h * 0.62), Vector2(x0 + w * 0.74, y0 + h * 0.62), ink, thin)


func _draw_tussah_cloth(inset: Rect2, burning: bool) -> void:
	# Golden cocoon. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("f3d48a") if burning else Color("24180c"))


func _draw_tussah_cocoon(inset: Rect2, burning: bool) -> void:
	# A small diamond cocoon, not bombazine's ribs and not dupioni's ticks.
	var ink := Color("a87828") if burning else Color("160e06")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.32, y0 + h * 0.50), Vector2(x0 + w * 0.50, y0 + h * 0.34), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.34), Vector2(x0 + w * 0.68, y0 + h * 0.50), ink, thin)
	draw_line(Vector2(x0 + w * 0.32, y0 + h * 0.50), Vector2(x0 + w * 0.50, y0 + h * 0.66), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.66), Vector2(x0 + w * 0.68, y0 + h * 0.50), ink, thin)


func _draw_bombazine_cloth(inset: Rect2, burning: bool) -> void:
	# Mourning cloth. The step leaves it dark. A successful leave lights a dark cloth.
	draw_rect(inset, Color("f2e4ea") if burning else Color("181014"))


func _draw_bombazine_mourning(inset: Rect2, burning: bool) -> void:
	# Two short parallel ribs, not dupioni's ticks and not the twill's herringbone.
	var ink := Color("8a6078") if burning else Color("10080c")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.28, y0 + h * 0.62), Vector2(x0 + w * 0.48, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.48, y0 + h * 0.68), Vector2(x0 + w * 0.68, y0 + h * 0.44), ink, thin)


func _draw_dupioni_cloth(inset: Rect2, burning: bool) -> void:
	# Lustrous silk. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("f7f0dc") if burning else Color("1c1610"))


func _draw_dupioni_lustre(inset: Rect2, burning: bool) -> void:
	# A shallow pair of ticks, not shantung's dashes and not pongee's upright threads.
	var ink := Color("9a7848") if burning else Color("12100c")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.30, y0 + h * 0.58), Vector2(x0 + w * 0.48, y0 + h * 0.40), ink, thin)
	draw_line(Vector2(x0 + w * 0.52, y0 + h * 0.40), Vector2(x0 + w * 0.70, y0 + h * 0.58), ink, thin)


func _draw_shantung_cloth(inset: Rect2, burning: bool) -> void:
	# Honan silk. The step leaves it dark. A successful leave lights a dark cloth.
	draw_rect(inset, Color("f3e6c4") if burning else Color("201810"))


func _draw_shantung_honan(inset: Rect2, burning: bool) -> void:
	# Two offset dashes, not pongee's upright threads and not a foulard print.
	var ink := Color("c4a060") if burning else Color("161208")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.38), Vector2(x0 + w * 0.48, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.52, y0 + h * 0.62), Vector2(x0 + w * 0.80, y0 + h * 0.62), ink, thin)


func _draw_pongee_cloth(inset: Rect2, burning: bool) -> void:
	# Nubby silk. The step lights it. A successful leave puts it dark.
	draw_rect(inset, Color("e6d7b0") if burning else Color("1a140c"))


func _draw_pongee_nub(inset: Rect2, burning: bool) -> void:
	# Three short upright threads, not a foulard mark and not a surah diagonal.
	var ink := Color("a08048") if burning else Color("141008")
	var thin := maxf(1.0, inset.size.x * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.32, y0 + h * 0.30), Vector2(x0 + w * 0.32, y0 + h * 0.48), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.52), Vector2(x0 + w * 0.50, y0 + h * 0.70), ink, thin)
	draw_line(Vector2(x0 + w * 0.68, y0 + h * 0.34), Vector2(x0 + w * 0.68, y0 + h * 0.52), ink, thin)


func _draw_foulard_cloth(inset: Rect2, burning: bool) -> void:
	# Printed scarf. The step leaves it dark. A successful leave toggles the cloth.
	draw_rect(inset, Color("f4e6ea") if burning else Color("241418"))


func _draw_foulard_print(inset: Rect2, burning: bool) -> void:
	# Four small marks, not a surah diagonal and not a habotai plain.
	var ink := Color("b07080") if burning else Color("12080c")
	var thin := maxf(1.0, inset.size.y * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.32, y0 + h * 0.32), Vector2(x0 + w * 0.42, y0 + h * 0.32), ink, thin)
	draw_line(Vector2(x0 + w * 0.58, y0 + h * 0.32), Vector2(x0 + w * 0.68, y0 + h * 0.32), ink, thin)
	draw_line(Vector2(x0 + w * 0.32, y0 + h * 0.68), Vector2(x0 + w * 0.42, y0 + h * 0.68), ink, thin)
	draw_line(Vector2(x0 + w * 0.58, y0 + h * 0.68), Vector2(x0 + w * 0.68, y0 + h * 0.68), ink, thin)


func _draw_surah_cloth(inset: Rect2, burning: bool) -> void:
	# Bias silk. The step lights it. A successful leave puts the cloth dark.
	draw_rect(inset, Color("f3ead8") if burning else Color("241c14"))


func _draw_surah_bias(inset: Rect2, burning: bool) -> void:
	# Two diagonal lines, not a habotai plain and not a crepon ripple.
	var ink := Color("a88860") if burning else Color("14100c")
	var thin := maxf(1.0, inset.size.y * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.72), Vector2(x0 + w * 0.78, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.88), Vector2(x0 + w * 0.88, y0 + h * 0.22), ink, thin)


func _draw_habotai_cloth(inset: Rect2, burning: bool) -> void:
	# Plain silk. The step leaves it dark. A successful leave toggles the cloth.
	draw_rect(inset, Color("f7f1e6") if burning else Color("221e18"))


func _draw_habotai_plain(inset: Rect2, burning: bool) -> void:
	# Two quiet lines, not a crepon ripple and not a tulle net.
	var ink := Color("b0a898") if burning else Color("12100e")
	var thin := maxf(1.0, inset.size.y * 0.045)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.40), Vector2(x0 + w * 0.82, y0 + h * 0.40), ink, thin)
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.62), Vector2(x0 + w * 0.82, y0 + h * 0.62), ink, thin)


func _draw_crepon_cloth(inset: Rect2, burning: bool) -> void:
	# Rippled crepe. The step lights it. A successful leave puts the cloth dark.
	draw_rect(inset, Color("efe4d2") if burning else Color("2a2218"))


func _draw_crepon_wave(inset: Rect2, burning: bool) -> void:
	# A ripple, not a tulle net and not a charmeuse sheen.
	var ink := Color("b09060") if burning else Color("161008")
	var thin := maxf(1.0, inset.size.y * 0.04)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.16, y0 + h * 0.38), Vector2(x0 + w * 0.42, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.42, y0 + h * 0.28), Vector2(x0 + w * 0.70, y0 + h * 0.46), ink, thin)
	draw_line(Vector2(x0 + w * 0.70, y0 + h * 0.46), Vector2(x0 + w * 0.86, y0 + h * 0.34), ink, thin)
	draw_line(Vector2(x0 + w * 0.16, y0 + h * 0.68), Vector2(x0 + w * 0.42, y0 + h * 0.58), ink, thin)
	draw_line(Vector2(x0 + w * 0.42, y0 + h * 0.58), Vector2(x0 + w * 0.70, y0 + h * 0.76), ink, thin)
	draw_line(Vector2(x0 + w * 0.70, y0 + h * 0.76), Vector2(x0 + w * 0.86, y0 + h * 0.64), ink, thin)


func _draw_tulle_cloth(inset: Rect2, burning: bool) -> void:
	# Fine tulle. The step leaves it dark. A successful leave toggles the cloth.
	draw_rect(inset, Color("f7e6ee") if burning else Color("22141c"))


func _draw_tulle_net(inset: Rect2, burning: bool) -> void:
	# A fine net, not a charmeuse sheen and not a ninon mesh.
	var ink := Color("d090a8") if burning else Color("140810")
	var thin := maxf(1.0, inset.size.y * 0.03)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.22), Vector2(x0 + w * 0.78, y0 + h * 0.78), ink, thin)
	draw_line(Vector2(x0 + w * 0.78, y0 + h * 0.22), Vector2(x0 + w * 0.22, y0 + h * 0.78), ink, thin)
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.50), Vector2(x0 + w * 0.82, y0 + h * 0.50), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.18), Vector2(x0 + w * 0.50, y0 + h * 0.82), ink, thin)


func _draw_charmeuse_cloth(inset: Rect2, burning: bool) -> void:
	# Liquid satin. The step lights it. A successful leave puts the cloth dark.
	draw_rect(inset, Color("f6e2b0") if burning else Color("2a1c0c"))


func _draw_charmeuse_sheen(inset: Rect2, burning: bool) -> void:
	# A satin face, not a ninon mesh and not a georgette crinkle.
	var ink := Color("b8883a") if burning else Color("120e06")
	var thin := maxf(1.0, inset.size.y * 0.04)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.72), Vector2(x0 + w * 0.46, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.40, y0 + h * 0.78), Vector2(x0 + w * 0.72, y0 + h * 0.24), ink, thin)
	draw_line(Vector2(x0 + w * 0.62, y0 + h * 0.76), Vector2(x0 + w * 0.88, y0 + h * 0.32), ink, thin)


func _draw_ninon_cloth(inset: Rect2, burning: bool) -> void:
	# Open ninon. The step leaves it dark. A successful leave toggles the cloth.
	draw_rect(inset, Color("e6f4ff") if burning else Color("101820"))


func _draw_ninon_mesh(inset: Rect2, burning: bool) -> void:
	# A small open mesh, not a georgette crinkle and not an organza cross.
	var ink := Color("6aa0c8") if burning else Color("081018")
	var thin := maxf(1.0, inset.size.y * 0.035)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.28), Vector2(x0 + w * 0.22, y0 + h * 0.72), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.22), Vector2(x0 + w * 0.50, y0 + h * 0.78), ink, thin)
	draw_line(Vector2(x0 + w * 0.78, y0 + h * 0.28), Vector2(x0 + w * 0.78, y0 + h * 0.72), ink, thin)
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.38), Vector2(x0 + w * 0.78, y0 + h * 0.38), ink, thin)
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.62), Vector2(x0 + w * 0.82, y0 + h * 0.62), ink, thin)


func _draw_georgette_cloth(inset: Rect2, burning: bool) -> void:
	# Crinkled georgette. The step lights it. A successful leave puts the cloth dark.
	draw_rect(inset, Color("d4f0e0") if burning else Color("122018"))


func _draw_georgette_crinkle(inset: Rect2, burning: bool) -> void:
	# Three short crinkles, not a chiffon fold and not an organza cross.
	var ink := Color("3d8f68") if burning else Color("0c1610")
	var thin := maxf(1.0, inset.size.y * 0.035)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.16, y0 + h * 0.34), Vector2(x0 + w * 0.50, y0 + h * 0.28), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.28), Vector2(x0 + w * 0.84, y0 + h * 0.36), ink, thin)
	draw_line(Vector2(x0 + w * 0.16, y0 + h * 0.52), Vector2(x0 + w * 0.50, y0 + h * 0.46), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.46), Vector2(x0 + w * 0.84, y0 + h * 0.54), ink, thin)
	draw_line(Vector2(x0 + w * 0.16, y0 + h * 0.70), Vector2(x0 + w * 0.50, y0 + h * 0.64), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.64), Vector2(x0 + w * 0.84, y0 + h * 0.72), ink, thin)


func _draw_chiffon_cloth(inset: Rect2, burning: bool) -> void:
	# Soft chiffon. The step leaves it dark. A successful leave toggles the cloth.
	draw_rect(inset, Color("f8e4ec") if burning else Color("24141c"))


func _draw_chiffon_fold(inset: Rect2, burning: bool) -> void:
	# One soft fold, not an organza cross and not a taffeta sheen.
	var ink := Color("c46a88") if burning else Color("160810")
	var thin := maxf(1.0, inset.size.y * 0.04)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.16, y0 + h * 0.62), Vector2(x0 + w * 0.50, y0 + h * 0.36), ink, thin)
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.36), Vector2(x0 + w * 0.84, y0 + h * 0.66), ink, thin)


func _draw_organza_cloth(inset: Rect2, burning: bool) -> void:
	# Sheer organza. The step lights it. A successful leave puts the cloth dark.
	draw_rect(inset, Color("e4f1f4") if burning else Color("101820"))


func _draw_organza_sheer(inset: Rect2, burning: bool) -> void:
	# One open cross, not a taffeta's diagonal sheen.
	var ink := Color("3d8b9a") if burning else Color("081418")
	var thin := maxf(1.0, inset.size.y * 0.035)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.50, y0 + h * 0.18), Vector2(x0 + w * 0.50, y0 + h * 0.82), ink, thin)
	draw_line(Vector2(x0 + w * 0.18, y0 + h * 0.50), Vector2(x0 + w * 0.82, y0 + h * 0.50), ink, thin)


func _draw_taffeta_cloth(inset: Rect2, burning: bool) -> void:
	# Smooth taffeta. The step lights it. A successful leave toggles the cloth.
	draw_rect(inset, Color("f3e6c4") if burning else Color("2a2414"))


func _draw_taffeta_sheen(inset: Rect2, burning: bool) -> void:
	# One diagonal sheen, not a grosgrain's two cords and not a sateen diamond.
	var ink := Color("b8923a") if burning else Color("141008")
	var thick := maxf(2.0, inset.size.y * 0.08)
	var thin := maxf(1.0, inset.size.y * 0.04)
	var x0 := inset.position.x
	var y0 := inset.position.y
	var w := inset.size.x
	var h := inset.size.y
	draw_line(Vector2(x0 + w * 0.22, y0 + h * 0.74), Vector2(x0 + w * 0.78, y0 + h * 0.26), ink, thick)
	draw_line(Vector2(x0 + w * 0.30, y0 + h * 0.86), Vector2(x0 + w * 0.86, y0 + h * 0.38), ink, thin)


func _draw_grosgrain_cloth(inset: Rect2, burning: bool) -> void:
	# Corded grosgrain. The step lights it. A failed leave lights a dark cloth.
	draw_rect(inset, Color("e6d8f2") if burning else Color("221828"))


func _draw_grosgrain_ribs(inset: Rect2, burning: bool) -> void:
	# Two heavy cords, not a faille's single cord and not a poplin's three ribs.
	var ink := Color("7a4e96") if burning else Color("120c18")
	var thick := maxf(2.0, inset.size.y * 0.14)
	var left := inset.position.x + inset.size.x * 0.16
	var right := inset.position.x + inset.size.x * 0.84
	var upper := inset.position.y + inset.size.y * 0.38
	var lower := inset.position.y + inset.size.y * 0.62
	draw_line(Vector2(left, upper), Vector2(right, upper), ink, thick)
	draw_line(Vector2(left, lower), Vector2(right, lower), ink, thick)


func _draw_faille_cloth(inset: Rect2, burning: bool) -> void:
	# Crosswise faille. The step lights it. A failed leave puts a lit cloth dark.
	draw_rect(inset, Color("f4e6d4") if burning else Color("241c14"))


func _draw_faille_rib(inset: Rect2, burning: bool) -> void:
	# One heavy crosswise cord, not a poplin's three ribs and not a sateen diamond.
	var ink := Color("a86830") if burning else Color("120e08")
	var thick := maxf(2.0, inset.size.y * 0.16)
	var thin := maxf(1.0, inset.size.y * 0.05)
	var left := inset.position.x + inset.size.x * 0.18
	var right := inset.position.x + inset.size.x * 0.82
	var cord := inset.position.y + inset.size.y * 0.56
	var hair := inset.position.y + inset.size.y * 0.34
	draw_line(Vector2(left, cord), Vector2(right, cord), ink, thick)
	draw_line(Vector2(left, hair), Vector2(right, hair), ink, thin)


func _draw_sateen_cloth(inset: Rect2, burning: bool) -> void:
	# Lustrous sateen. The step lights it. A failed leave leaves the cloth as it is.
	draw_rect(inset, Color("e8eef6") if burning else Color("1a2030"))


func _draw_sateen_sheen(inset: Rect2, burning: bool) -> void:
	# A diamond of sheen, not a poplin rib and not a zephyr stroke.
	var ink := Color("c5d4ea") if burning else Color("0c1018")
	var thick := maxf(1.0, inset.size.y * 0.07)
	var x0 := inset.position.x + inset.size.x * 0.28
	var x1 := inset.position.x + inset.size.x * 0.72
	var y0 := inset.position.y + inset.size.y * 0.28
	var y1 := inset.position.y + inset.size.y * 0.72
	var mid_x := inset.position.x + inset.size.x * 0.50
	var mid_y := inset.position.y + inset.size.y * 0.50
	draw_line(Vector2(mid_x, y0), Vector2(x1, mid_y), ink, thick)
	draw_line(Vector2(x1, mid_y), Vector2(mid_x, y1), ink, thick)
	draw_line(Vector2(mid_x, y1), Vector2(x0, mid_y), ink, thick)
	draw_line(Vector2(x0, mid_y), Vector2(mid_x, y0), ink, thick)


func _draw_poplin_cloth(inset: Rect2, burning: bool) -> void:
	# Ribbed poplin. The step lights it. A dark leave lights it. A lit leave darkens it.
	draw_rect(inset, Color("f3e4e0") if burning else Color("2c181c"))


func _draw_poplin_rib(inset: Rect2, burning: bool) -> void:
	# Three horizontal ribs, not a zephyr stroke and not a shirting thread.
	var ink := Color("8a4a55") if burning else Color("16080c")
	var thick := maxf(1.0, inset.size.y * 0.06)
	var left := inset.position.x + inset.size.x * 0.22
	var right := inset.position.x + inset.size.x * 0.78
	var y0 := inset.position.y + inset.size.y * 0.30
	var y1 := inset.position.y + inset.size.y * 0.50
	var y2 := inset.position.y + inset.size.y * 0.70
	draw_line(Vector2(left, y0), Vector2(right, y0), ink, thick)
	draw_line(Vector2(left, y1), Vector2(right, y1), ink, thick)
	draw_line(Vector2(left, y2), Vector2(right, y2), ink, thick)


func _draw_zephyr_cloth(inset: Rect2, burning: bool) -> void:
	# Airy zephyr. The step lights it. The failed leave lights it.
	draw_rect(inset, Color("e7f6f2") if burning else Color("142824"))


func _draw_zephyr_breeze(inset: Rect2, burning: bool) -> void:
	# Two short rising strokes, not a shirting thread and not a gingham check.
	var ink := Color("3d8f86") if burning else Color("0c1816")
	var thick := maxf(1.0, inset.size.x * 0.06)
	var y0 := inset.position.y + inset.size.y * 0.62
	var y1 := inset.position.y + inset.size.y * 0.34
	var x0 := inset.position.x + inset.size.x * 0.28
	var x1 := inset.position.x + inset.size.x * 0.46
	var x2 := inset.position.x + inset.size.x * 0.54
	var x3 := inset.position.x + inset.size.x * 0.72
	draw_line(Vector2(x0, y0), Vector2(x1, y1), ink, thick)
	draw_line(Vector2(x2, y0), Vector2(x3, y1), ink, thick)


func _draw_shirting_cloth(inset: Rect2, burning: bool) -> void:
	# Even shirting. The step lights it. The leaving step lights it.
	draw_rect(inset, Color("f4efe6") if burning else Color("2a241c"))


func _draw_shirting_weave(inset: Rect2, burning: bool) -> void:
	# Three fine threads, not a gingham check and not a seersucker pucker.
	var ink := Color("7d6844") if burning else Color("16120c")
	var thick := maxf(1.0, inset.size.x * 0.05)
	var top := inset.position.y + inset.size.y * 0.22
	var bottom := inset.position.y + inset.size.y * 0.78
	var x0 := inset.position.x + inset.size.x * 0.30
	var x1 := inset.position.x + inset.size.x * 0.50
	var x2 := inset.position.x + inset.size.x * 0.70
	draw_line(Vector2(x0, top), Vector2(x0, bottom), ink, thick)
	draw_line(Vector2(x1, top), Vector2(x1, bottom), ink, thick)
	draw_line(Vector2(x2, top), Vector2(x2, bottom), ink, thick)


func _draw_gingham_cloth(inset: Rect2, burning: bool) -> void:
	# Checked gingham. The step leaves it dark. The leaving step lights it.
	draw_rect(inset, Color("d6e4f2") if burning else Color("15202c"))


func _draw_gingham_check(inset: Rect2, burning: bool) -> void:
	# Two opposite checks, not a seersucker pucker and not a chambray cross.
	var ink := Color("2f5f8a") if burning else Color("0a1420")
	var half := Vector2(inset.size.x * 0.5, inset.size.y * 0.5)
	draw_rect(Rect2(inset.position, half), ink)
	draw_rect(Rect2(inset.position + half, half), ink)


func _draw_huck_cloth(inset: Rect2, burning: bool) -> void:
	# Honeycomb huck. The early step fails, and the player stays on the dark cloth.
	draw_rect(inset, Color("d7e2d4") if burning else Color("24362e"))


func _draw_huck_comb(inset: Rect2, burning: bool) -> void:
	# Small honeycomb cells, not linsey's weft and not duck's ribs.
	var ink := Color("6e8a74") if burning else Color("101814")
	var thick := maxf(1.4, tile * 0.03)
	var origin := inset.position + inset.size * 0.5
	var w := inset.size.x * 0.16
	var h := inset.size.y * 0.14
	for center in [origin + Vector2(-w, 0), origin + Vector2(w, 0), origin + Vector2(0, -h * 1.2), origin + Vector2(0, h * 1.2)]:
		var pts: PackedVector2Array = PackedVector2Array([
			center + Vector2(0, -h * 0.55),
			center + Vector2(w * 0.5, 0),
			center + Vector2(0, h * 0.55),
			center + Vector2(-w * 0.5, 0),
		])
		draw_polyline(pts + PackedVector2Array([pts[0]]), ink, thick)


func _draw_linsey_cloth(inset: Rect2, burning: bool) -> void:
	# Mixed wool linsey. The step succeeds and the cloth stays dark.
	draw_rect(inset, Color("d2c4a8") if burning else Color("4a4338"))


func _draw_linsey_weft(inset: Rect2, burning: bool) -> void:
	# Broken weft, not ticking's full stripes and not nankeen's slubs.
	var ink := Color("6d5b3e") if burning else Color("1c1812")
	var thick := maxf(1.6, tile * 0.04)
	for i in 4:
		var y := inset.position.y + inset.size.y * (0.22 + i * 0.16)
		var x := inset.position.x + inset.size.x * (0.16 + (i % 2) * 0.28)
		draw_line(Vector2(x, y), Vector2(x + inset.size.x * 0.34, y), ink, thick)


func _draw_jean_cloth(inset: Rect2, burning: bool) -> void:
	# Faded blue jean. Stepping on lights it, and the player stays.
	draw_rect(inset, Color("8fafc9") if burning else Color("2e3d4f"))


func _draw_jean_rivet(inset: Rect2, burning: bool) -> void:
	# A center seam and one copper rivet, not denim's diagonals.
	var seam := Color("e7f1f8") if burning else Color("17202b")
	var x := inset.position.x + inset.size.x * 0.5
	draw_line(Vector2(x, inset.position.y + inset.size.y * 0.12), Vector2(x, inset.position.y + inset.size.y * 0.88), seam, maxf(1.6, tile * 0.04))
	var rivet := inset.position + inset.size * Vector2(0.72, 0.28)
	draw_circle(rivet, maxf(2.2, tile * 0.07), Color("c47a3a") if burning else Color("6a3e16"))


func _draw_nankeen_cloth(inset: Rect2, burning: bool) -> void:
	# Yellow nankeen. The step succeeds and the cloth stays dark.
	draw_rect(inset, Color("e6c36a") if burning else Color("5c4e2a"))


func _draw_nankeen_slub(inset: Rect2, burning: bool) -> void:
	# Short vertical slubs, not duck's ribs and not twill's herringbone.
	var ink := Color("8a6230") if burning else Color("241c10")
	var thick := maxf(1.6, tile * 0.04)
	for i in 4:
		var x := inset.position.x + inset.size.x * (0.22 + i * 0.18)
		var y := inset.position.y + inset.size.y * (0.22 + (i % 2) * 0.08)
		draw_line(Vector2(x, y), Vector2(x, y + inset.size.y * 0.42), ink, thick)


func _draw_duck_cloth(inset: Rect2, burning: bool) -> void:
	# Oatmeal duck. It stays dark; the leaving step fails.
	draw_rect(inset, Color("efe6d2") if burning else Color("6b6458"))


func _draw_duck_rib(inset: Rect2, burning: bool) -> void:
	# Wide horizontal ribs, not twill's herringbone and not canvas's grid.
	var ink := Color("8a7352") if burning else Color("2a2620")
	var thick := maxf(2.2, tile * 0.06)
	for i in 2:
		var y := inset.position.y + inset.size.y * (0.36 + i * 0.28)
		draw_line(Vector2(inset.position.x + inset.size.x * 0.1, y), Vector2(inset.position.x + inset.size.x * 0.9, y), ink, thick)


func _draw_twill_cloth(inset: Rect2, burning: bool) -> void:
	# Pale herringbone. It starts dark; the step that leaves lights it.
	draw_rect(inset, Color("d8c3a0") if burning else Color("3a332c"))


func _draw_twill_bone(inset: Rect2, burning: bool) -> void:
	# A broken herringbone, not drill's steep twill and not canvas's grid.
	var ink := Color("6a4e32") if burning else Color("1c1814")
	var thick := maxf(1.4, tile * 0.03)
	for i in 3:
		var y := inset.position.y + inset.size.y * (0.28 + i * 0.22)
		var mid := inset.position.x + inset.size.x * 0.5
		draw_line(Vector2(inset.position.x + inset.size.x * 0.14, y + inset.size.y * 0.1), Vector2(mid, y), ink, thick)
		draw_line(Vector2(mid, y), Vector2(inset.position.x + inset.size.x * 0.86, y + inset.size.y * 0.1), ink, thick)


func _draw_drill_cloth(inset: Rect2, burning: bool) -> void:
	# Khaki drill. The steep twill is drawn after the lamp diamond.
	# A step that puts the drill out leaves the cloth dark.
	draw_rect(inset, Color("c4a36a") if burning else Color("5a4a32"))


func _draw_drill_twill(inset: Rect2, burning: bool) -> void:
	# Steep twill the other way from denim, not canvas's plain weave.
	var ink := Color("3d2a16") if burning else Color("24180e")
	var thick := maxf(1.5, tile * 0.04)
	for i in 4:
		var start := inset.position + Vector2(inset.size.x * (0.88 - i * 0.22), inset.size.y * 0.9)
		draw_line(start, start + Vector2(-inset.size.x * 0.16, -inset.size.y * 0.74), ink, thick)


func _draw_canvas_cloth(inset: Rect2, burning: bool) -> void:
	# Unbleached plain cloth. The coarse weave is drawn after the lamp diamond.
	# A step that puts the canvas out leaves the cloth dark.
	draw_rect(inset, Color("e4d2b0") if burning else Color("5c5142"))


func _draw_canvas_weave(inset: Rect2, burning: bool) -> void:
	# A coarse plain weave, not denim's diagonals and not ticking's stripes.
	var ink := Color("8a6233") if burning else Color("2c261e")
	var thick := maxf(1.4, tile * 0.03)
	for i in 3:
		var y := inset.position.y + inset.size.y * (0.28 + i * 0.22)
		draw_line(Vector2(inset.position.x + inset.size.x * 0.12, y), Vector2(inset.position.x + inset.size.x * 0.88, y), ink, thick)
		var x := inset.position.x + inset.size.x * (0.28 + i * 0.22)
		draw_line(Vector2(x, inset.position.y + inset.size.y * 0.12), Vector2(x, inset.position.y + inset.size.y * 0.88), ink, thick)


func _draw_denim_cloth(inset: Rect2) -> void:
	# Indigo twill. The diagonal is drawn after the lamp diamond.
	draw_rect(inset, Color("35527a"))


func _draw_denim_twill(inset: Rect2) -> void:
	# Long diagonals, not ticking's vertical stripes and not buckram's short ribs.
	var ink := Color("d5e2f2")
	var thick := maxf(1.5, tile * 0.035)
	for i in 4:
		var start := inset.position + Vector2(inset.size.x * (0.08 + i * 0.24), inset.size.y * 0.92)
		draw_line(start, start + Vector2(inset.size.x * 0.22, -inset.size.y * 0.72), ink, thick)


func _draw_ticking_cloth(inset: Rect2) -> void:
	# Cream ground. The close stripes are drawn after the lamp diamond.
	draw_rect(inset, Color("efe6d4"))


func _draw_ticking_stripes(inset: Rect2) -> void:
	# Full-height stripes, closer than a buckram's short ribs and not holland's horizontals.
	var ink := Color("243044")
	var thick := maxf(1.6, tile * 0.045)
	for i in 4:
		var x := inset.position.x + inset.size.x * (0.18 + i * 0.2)
		draw_line(Vector2(x, inset.position.y + inset.size.y * 0.08), Vector2(x, inset.position.y + inset.size.y * 0.92), ink, thick)


func _draw_buckram_cloth(inset: Rect2) -> void:
	# Stiff linen. The close ribs are drawn after the lamp diamond.
	draw_rect(inset, Color("c8b48a"))


func _draw_buckram_rib(inset: Rect2) -> void:
	# Short vertical ribs. They do not span the tile, and they are not holland's horizontal ribs.
	var ink := Color("5c4630")
	var thick := maxf(1.4, tile * 0.03)
	var ribs: Array[Vector2] = [Vector2(0.28, 0.14), Vector2(0.46, 0.40), Vector2(0.68, 0.18), Vector2(0.34, 0.52)]
	for mark in ribs:
		var top := inset.position + Vector2(inset.size.x * mark.x, inset.size.y * mark.y)
		draw_line(top, top + Vector2(0, inset.size.y * 0.22), ink, thick)


func _draw_holland_cloth(inset: Rect2) -> void:
	# Warm linen. The short ribs are drawn after the lamp diamond.
	draw_rect(inset, Color("e7dcc8"))


func _draw_holland_rib(inset: Rect2) -> void:
	# Short horizontal ribs. They do not span the tile, and they are not a cross weave.
	var ink := Color("6b5b45")
	var thick := maxf(1.4, tile * 0.03)
	var ribs: Array[Vector2] = [Vector2(0.14, 0.28), Vector2(0.40, 0.46), Vector2(0.18, 0.68), Vector2(0.52, 0.34)]
	for mark in ribs:
		var left := inset.position + Vector2(inset.size.x * mark.x, inset.size.y * mark.y)
		draw_line(left, left + Vector2(inset.size.x * 0.22, 0), ink, thick)


func _draw_cambric_cloth(inset: Rect2) -> void:
	# Pale cloth. The short cross weave is drawn after the lamp diamond.
	draw_rect(inset, Color("d5dde8"))


func _draw_cambric_weave(inset: Rect2) -> void:
	# Short diagonals in both directions. They do not span the tile.
	var ink := Color("3e5166")
	var thick := maxf(1.4, tile * 0.03)
	var down: Array[Vector2] = [Vector2(0.16, 0.28), Vector2(0.48, 0.58), Vector2(0.22, 0.70), Vector2(0.58, 0.22)]
	for mark in down:
		var start := inset.position + Vector2(inset.size.x * mark.x, inset.size.y * mark.y)
		draw_line(start, start + Vector2(inset.size.x * 0.16, inset.size.y * 0.16), ink, thick)
	var up: Array[Vector2] = [Vector2(0.30, 0.22), Vector2(0.62, 0.48)]
	for mark in up:
		var start := inset.position + Vector2(inset.size.x * mark.x, inset.size.y * mark.y)
		draw_line(start, start + Vector2(inset.size.x * 0.16, -inset.size.y * 0.16), ink, thick)


func _draw_muslin_cloth(inset: Rect2) -> void:
	# Cream cloth. The loose threads are drawn after the lamp diamond.
	draw_rect(inset, Color("efe6d6"))


func _draw_muslin_threads(inset: Rect2) -> void:
	# A few short threads. They do not span the tile, and they are not a grid or a hem.
	var ink := Color("b7a48a")
	var thick := maxf(1.4, tile * 0.03)
	var across: Array[Vector2] = [Vector2(0.18, 0.34), Vector2(0.46, 0.62)]
	var down: Array[Vector2] = [Vector2(0.38, 0.16), Vector2(0.70, 0.42)]
	for mark in across:
		var left := inset.position + Vector2(inset.size.x * mark.x, inset.size.y * mark.y)
		draw_line(left, left + Vector2(inset.size.x * 0.22, 0), ink, thick)
	for mark in down:
		var top := inset.position + Vector2(inset.size.x * mark.x, inset.size.y * mark.y)
		draw_line(top, top + Vector2(0, inset.size.y * 0.24), ink, thick)


func _draw_lawn_field(inset: Rect2) -> void:
	# Green field. The short blades are drawn after the lamp diamond.
	draw_rect(inset, Color("3d7a4e"))


func _draw_lawn_blades(inset: Rect2) -> void:
	# A few short vertical strokes. They do not span the tile, and they are not a hem or a grid.
	var ink := Color("d7e2c8")
	var thick := maxf(1.4, tile * 0.035)
	var marks: Array[Vector2] = [
		Vector2(0.18, 0.30),
		Vector2(0.34, 0.20),
		Vector2(0.52, 0.38),
		Vector2(0.70, 0.24),
		Vector2(0.84, 0.42),
	]
	var lengths: Array[float] = [0.32, 0.26, 0.34, 0.28, 0.24]
	for i in marks.size():
		var top := inset.position + Vector2(inset.size.x * marks[i].x, inset.size.y * marks[i].y)
		var bot := top + Vector2(0, inset.size.y * lengths[i])
		draw_line(top, bot, ink, thick)


func _draw_voile_cloth(inset: Rect2) -> void:
	# Pale sheer. The broken slant is drawn after the lamp diamond.
	draw_rect(inset, Color("f7f4ef"))


func _draw_voile_slant(inset: Rect2) -> void:
	# Two short slants. They do not meet, and they do not cross the tile.
	var ink := Color("8d8478")
	var thick := maxf(1.4, tile * 0.03)
	var a := inset.position + Vector2(inset.size.x * 0.14, inset.size.y * 0.64)
	var b := inset.position + Vector2(inset.size.x * 0.40, inset.size.y * 0.40)
	var c := inset.position + Vector2(inset.size.x * 0.56, inset.size.y * 0.70)
	var d := inset.position + Vector2(inset.size.x * 0.82, inset.size.y * 0.46)
	draw_line(a, b, ink, thick)
	draw_line(c, d, ink, thick)


func _draw_gauze_cloth(inset: Rect2) -> void:
	# Pale sheer cloth. The open stitches are drawn after the lamp diamond.
	draw_rect(inset, Color("f4f7f2"))


func _draw_gauze_stitches(inset: Rect2) -> void:
	# Short offset stitches. They do not span the tile and do not form a grid.
	var stitch := Color("5c6b62")
	var thick := maxf(1.4, tile * 0.03)
	var spans := [
		[0.08, 0.28, 0.32],
		[0.46, 0.48, 0.26],
		[0.16, 0.70, 0.30],
	]
	for span in spans:
		var x := inset.position.x + inset.size.x * float(span[0])
		var y := inset.position.y + inset.size.y * float(span[1]) - thick * 0.5
		var w := inset.size.x * float(span[2])
		draw_rect(Rect2(Vector2(x, y), Vector2(w, thick)), stitch)


func _draw_scrim_cloth(inset: Rect2) -> void:
	# Pale gold cloth. The dark thread is drawn after the lamp diamond.
	draw_rect(inset, Color("f3e6c4"))


func _draw_scrim_thread(inset: Rect2) -> void:
	# One dark horizontal thread. Not a hem, not a ring, and not a cross.
	var thread := maxf(1.5, tile * 0.045)
	var y := inset.position.y + inset.size.y * 0.5 - thread * 0.5
	draw_rect(Rect2(Vector2(inset.position.x, y), Vector2(inset.size.x, thread)), Color("2c2416"))


func _draw_baize(inset: Rect2) -> void:
	# Deep green cloth, with a thin pale hem. Not the mica ring and not the glaze cross.
	draw_rect(inset, Color("1b4332"))
	var hem := maxf(1.5, tile * 0.045)
	var pale := Color("d7e2c8")
	draw_rect(Rect2(inset.position, Vector2(inset.size.x, hem)), pale)
	draw_rect(Rect2(Vector2(inset.position.x, inset.end.y - hem), Vector2(inset.size.x, hem)), pale)
	draw_rect(Rect2(inset.position, Vector2(hem, inset.size.y)), pale)
	draw_rect(Rect2(Vector2(inset.end.x - hem, inset.position.y), Vector2(hem, inset.size.y)), pale)


func _draw_mica(inset: Rect2) -> void:
	# Pale gray, with a thin dark ring. Not the glaze cross, the screen lattice,
	# the pane gleam, or the shade louver.
	draw_rect(inset, Color("c8c6c2"))
	var center := inset.position + inset.size * 0.5
	var radius := minf(inset.size.x, inset.size.y) * 0.28
	draw_arc(center, radius, 0.0, TAU, 40, Color("2a2826"), maxf(1.6, tile * 0.035), true)


func _draw_glaze_sheet(inset: Rect2) -> void:
	# Ivory, not the pane's blue sheet and not the screen's bone lattice.
	draw_rect(inset, Color("e7f3ea"))


func _draw_glaze_cross(inset: Rect2) -> void:
	var bright := Color("fff6a8")
	var arm := maxf(1.6, tile * 0.03)
	var cx := inset.position.x + inset.size.x * 0.5
	var cy := inset.position.y + inset.size.y * 0.5
	draw_rect(Rect2(Vector2(inset.position.x + inset.size.x * 0.06, cy - arm * 0.5), Vector2(inset.size.x * 0.88, arm)), bright)
	draw_rect(Rect2(Vector2(cx - arm * 0.5, inset.position.y + inset.size.y * 0.06), Vector2(arm, inset.size.y * 0.88)), bright)


func _draw_screen(inset: Rect2) -> void:
	var bone := Color("f4efe4")
	var pale := Color("e6d8c4")
	var joint := Color("fbf6ee")
	var frame := maxf(2.0, tile * 0.05)
	draw_rect(Rect2(inset.position, Vector2(inset.size.x, frame)), bone)
	draw_rect(Rect2(Vector2(inset.position.x, inset.end.y - frame), Vector2(inset.size.x, frame)), bone)
	draw_rect(Rect2(inset.position, Vector2(frame, inset.size.y)), bone)
	draw_rect(Rect2(Vector2(inset.end.x - frame, inset.position.y), Vector2(frame, inset.size.y)), bone)
	var bar := maxf(1.8, tile * 0.04)
	for i in [1, 2]:
		var x := inset.position.x + inset.size.x * float(i) / 3.0 - bar * 0.5
		var y := inset.position.y + inset.size.y * float(i) / 3.0 - bar * 0.5
		draw_rect(Rect2(Vector2(x, inset.position.y), Vector2(bar, inset.size.y)), pale)
		draw_rect(Rect2(Vector2(inset.position.x, y), Vector2(inset.size.x, bar)), pale)
	for ix in [1, 2]:
		for iy in [1, 2]:
			var cx := inset.position.x + inset.size.x * float(ix) / 3.0
			var cy := inset.position.y + inset.size.y * float(iy) / 3.0
			draw_rect(Rect2(Vector2(cx - bar, cy - bar), Vector2(bar * 2.0, bar * 2.0)), joint)


func _draw_shade(inset: Rect2) -> void:
	var field := Color("0c0a09")
	var blade := Color("322c26")
	var lip := Color("9a8d7c")
	var shadow := Color("161310")
	draw_rect(inset, field)
	var count := 4
	for i in count:
		var top := inset.position.y + inset.size.y * (0.1 + float(i) * 0.22)
		var height := maxf(4.0, inset.size.y * 0.1)
		var lean := inset.size.y * 0.05
		var left := inset.position.x + inset.size.x * 0.07
		var right := inset.end.x - inset.size.x * 0.07
		draw_colored_polygon(PackedVector2Array([
			Vector2(left, top),
			Vector2(right, top + lean),
			Vector2(right, top + lean + height),
			Vector2(left, top + height * 0.42),
		]), blade)
		draw_line(Vector2(left, top), Vector2(right, top + lean), lip, maxf(1.2, tile * 0.028))
		draw_line(Vector2(left, top + height * 0.42), Vector2(right, top + lean + height), shadow, maxf(1.0, tile * 0.02))


func _draw_curtain(inset: Rect2) -> void:
	var cloth := Color("2c1420")
	var deep := Color("14080e")
	var wine := Color("6a3050")
	var hem := Color("8a4870")
	draw_rect(inset, cloth)
	var bands := 3
	for i in bands:
		var band_w := inset.size.x * 0.16
		var x := inset.position.x + inset.size.x * (float(i) + 0.55) / float(bands) - band_w * 0.5
		draw_rect(Rect2(Vector2(x, inset.position.y), Vector2(band_w, inset.size.y)), deep if i % 2 == 0 else wine)
	var sag := inset.position.y + inset.size.y * 0.72
	draw_colored_polygon(PackedVector2Array([
		Vector2(inset.position.x, sag),
		Vector2(inset.position.x + inset.size.x * 0.28, inset.end.y),
		Vector2(inset.position.x + inset.size.x * 0.5, sag + inset.size.y * 0.1),
		Vector2(inset.position.x + inset.size.x * 0.74, inset.end.y),
		Vector2(inset.end.x, sag),
		inset.end,
		Vector2(inset.position.x, inset.end.y),
	]), hem)
	draw_line(
		Vector2(inset.position.x + inset.size.x * 0.08, inset.position.y + inset.size.y * 0.18),
		Vector2(inset.end.x - inset.size.x * 0.08, inset.position.y + inset.size.y * 0.18),
		wine,
		maxf(2.0, tile * 0.04)
	)


func _draw_pane(inset: Rect2) -> void:
	var glass := Color("d7e6ee")
	var edge := Color("7f9aab")
	var sheen := Color("f7fbfd")
	draw_rect(inset, glass)
	draw_rect(inset, edge, false, maxf(2.0, tile * 0.04))
	var gleam := Rect2(
		inset.position + Vector2(inset.size.x * 0.18, inset.size.y * 0.12),
		Vector2(maxf(3.0, inset.size.x * 0.14), inset.size.y * 0.76)
	)
	draw_rect(gleam, sheen)


func _draw_sill(inset: Rect2) -> void:
	var stone := Color("b7a48c")
	var dark := Color("6d5e4e")
	var lip := Color("efe2d0")
	var mortar := Color("2a241c")
	var slab := Rect2(inset.position + Vector2(inset.size.x * 0.06, inset.size.y * 0.28), Vector2(inset.size.x * 0.88, inset.size.y * 0.44))
	draw_rect(slab, stone)
	var lip_h := maxf(3.0, tile * 0.08)
	draw_rect(Rect2(slab.position, Vector2(slab.size.x, lip_h)), lip)
	var base_h := maxf(3.0, tile * 0.07)
	draw_rect(Rect2(Vector2(slab.position.x, slab.position.y + slab.size.y - base_h), Vector2(slab.size.x, base_h)), dark)
	var joint_x := slab.position.x + slab.size.x * 0.5
	draw_line(Vector2(joint_x, slab.position.y + 2.0), Vector2(joint_x, slab.position.y + slab.size.y - 2.0), mortar, maxf(1.5, tile * 0.03))


func _draw_grate(inset: Rect2) -> void:
	var iron := Color("5c6770")
	var shine := Color("d5dee6")
	var gap := Color("07080a")
	var inner := Rect2(inset.position + inset.size * 0.12, inset.size * 0.76)
	draw_rect(inner, gap)
	var rail := maxf(2.0, tile * 0.045)
	draw_rect(Rect2(inner.position, Vector2(inner.size.x, rail)), iron)
	draw_rect(Rect2(Vector2(inner.position.x, inner.position.y + inner.size.y - rail), Vector2(inner.size.x, rail)), iron)
	var bars := 5
	var bar_w := maxf(2.0, tile * 0.055)
	for i in bars:
		var x := inner.position.x + inner.size.x * (float(i) + 0.5) / float(bars) - bar_w * 0.5
		draw_rect(Rect2(Vector2(x, inner.position.y), Vector2(bar_w, inner.size.y)), iron)
		draw_line(
			Vector2(x + bar_w * 0.32, inner.position.y + rail),
			Vector2(x + bar_w * 0.32, inner.position.y + inner.size.y - rail),
			shine,
			1.0
		)


func _draw_bell(center: Vector2) -> void:
	var iron := Color("6a727c")
	var iron_dark := Color("23272c")
	var iron_lip := Color("d5dee6")
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-tile * 0.24, -tile * 0.16),
		center + Vector2(tile * 0.24, -tile * 0.16),
		center + Vector2(tile * 0.13, tile * 0.16),
		center + Vector2(-tile * 0.13, tile * 0.16),
	]), iron)
	draw_rect(Rect2(center + Vector2(-tile * 0.16, tile * 0.14), Vector2(tile * 0.32, tile * 0.055)), iron_dark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-tile * 0.16, -tile * 0.16),
		center + Vector2(tile * 0.16, -tile * 0.16),
		center + Vector2(tile * 0.10, -tile * 0.04),
		center + Vector2(-tile * 0.10, -tile * 0.04),
	]), iron_dark)
	draw_line(
		center + Vector2(-tile * 0.24, -tile * 0.16),
		center + Vector2(tile * 0.24, -tile * 0.16),
		iron_lip,
		maxf(2.0, tile * 0.045)
	)
	draw_line(center + Vector2(0, -tile * 0.04), center + Vector2(0, tile * 0.04), iron_dark, maxf(1.2, tile * 0.03))
	draw_circle(center + Vector2(0, tile * 0.07), tile * 0.04, iron_dark)
	draw_circle(center + Vector2(-tile * 0.08, -tile * 0.02), tile * 0.02, Color("9aa6b1"))


func _draw_lamp(lamp: Dictionary) -> void:
	var center := _center(Vector2i(lamp["x"], lamp["y"]))
	draw_circle(center, tile * 0.16, Color("1a140c"))
	draw_circle(center, tile * 0.12, BRASS if lamp["lit"] else Color("5c5346"))
	if lamp["lit"]:
		var flame := PackedVector2Array([
			center + Vector2(0, -tile * 0.2),
			center + Vector2(tile * 0.07, -tile * 0.02),
			center + Vector2(-tile * 0.07, -tile * 0.02),
		])
		draw_colored_polygon(flame, FLAME)
		draw_circle(center + Vector2(0, -tile * 0.08), tile * 0.035, Color("fff1c9"))


func _draw_guard(guard: Dictionary, index: int) -> void:
	var center := _center(Vector2i(guard["x"], guard["y"]))
	var coat := Color("8d2e2e") if index % 2 == 0 else Color("2c3f55")
	draw_rect(Rect2(center + Vector2(-tile * 0.16, -tile * 0.02), Vector2(tile * 0.32, tile * 0.28)), coat)
	draw_circle(center + Vector2(0, -tile * 0.12), tile * 0.1, Color("e4cbb3"))
	draw_rect(Rect2(center + Vector2(-tile * 0.11, -tile * 0.16), Vector2(tile * 0.22, tile * 0.05)), Color("1b1a17"))


func _draw_player(player: Dictionary) -> void:
	var center := _center(Vector2i(player["x"], player["y"]))
	draw_circle(center, tile * 0.16, PLAYER_COLOR)
	draw_circle(center, tile * 0.16, Color("2a2118"), false, 2.0)
	var facing := Vector2(player["fx"], player["fy"])
	if facing.length() > 0.0:
		draw_line(center, center + facing.normalized() * tile * 0.28, Color("2a2118"), maxf(2.0, tile * 0.06))


func _center(cell: Vector2i) -> Vector2:
	return origin + Vector2(cell) * tile + Vector2(tile, tile) * 0.5


func _diamond(center: Vector2, rx: float, ry: float) -> PackedVector2Array:
	return PackedVector2Array([
		center + Vector2(0, -ry),
		center + Vector2(rx, 0),
		center + Vector2(0, ry),
		center + Vector2(-rx, 0),
	])


func _diamond_loop(center: Vector2, rx: float, ry: float) -> PackedVector2Array:
	var pts := _diamond(center, rx, ry)
	pts.append(pts[0])
	return pts


func _arrow(from: Vector2, to: Vector2, color: Color) -> void:
	draw_line(from, to, color, maxf(2.0, tile * 0.045), true)
	var delta := to - from
	if delta.length() < 1.0:
		return
	var dir := delta.normalized()
	var side := Vector2(-dir.y, dir.x)
	var wing := tile * 0.16
	draw_colored_polygon(PackedVector2Array([
		to,
		to - dir * wing + side * wing * 0.55,
		to - dir * wing - side * wing * 0.55,
	]), color)
