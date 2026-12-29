extends Node2D

# Pointer paints the flats. The keyboard moves a cursor and picks a mark.
# Workers are drawn from the sim; nothing in this scene selects one.

const Sim = preload("res://scripts/sim.gd")

const CELL := 42.0
const MAP_ORIGIN := Vector2(20, 58)
const PANEL_POS := Vector2(4435, 12)
const PANEL_SIZE := Vector2(4267, 3035)

const SAND := Color("f3e4c4")
const SHORE := Color("e7d3a4")
const INK := Color("243038")
const PAPER := Color("f4efe6")
const GOLD := Color("f0c14a")

var sim = null
var font: Font = null
var current_mode: int = Sim.RAKE
var painting := false
var cursor := Vector2i(8, 5)
var accum := 0.0

var rain_label: Label
var detail_label: Label
var covered_label: Label
var salt_label: Label
var ants_label: Label
var mode_label: Label
var season_label: Label
var cursor_label: Label
var status_label: Label
var summary_label: Label
var mode_buttons: Array = []


func _ready() -> void:
	font = ThemeDB.fallback_font
	sim = Sim.new()
	_build_hud()
	_refresh()


func _process(delta: float) -> void:
	if sim == null:
		return
	if not sim.is_over():
		accum += delta
		var step := 1.0 / float(Sim.TICK_HZ)
		var guard := 0
		while accum >= step and not sim.is_over() and guard < 30:
			accum -= step
			sim.tick()
			guard += 1
		if accum > step * 5.0:
			accum = 0.0
	else:
		accum = 0.0
	_refresh()
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if sim == null:
		return
	if event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		if button.button_index == MOUSE_BUTTON_LEFT:
			painting = button.pressed
			if button.pressed:
				_paint_at_mouse(current_mode)
		elif button.button_index == MOUSE_BUTTON_RIGHT and button.pressed:
			_paint_at_mouse(Sim.EMPTY)
		_refresh()
		queue_redraw()
		return
	if event is InputEventMouseMotion and painting:
		_paint_at_mouse(current_mode)
		_refresh()
		queue_redraw()
		return
	if event is InputEventKey:
		var key := event as InputEventKey
		if not key.pressed:
			return
		if key.echo and not _is_move_key(key.keycode):
			return
		_on_key(key.keycode)
		_refresh()
		queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(1600, 1520)), Color("e7dcc4"))
	if sim == null:
		return
	_draw_bars()
	for y in range(Sim.GRID_NORTH, Sim.GRID_H):
		for x in Sim.GRID_W:
			_draw_cell(x, y)
	_draw_coast_label()
	_draw_ants()
	_draw_hill_tag()
	_draw_cursor()
	var ticks_left := int(sim.get_ticks_until_rain()) if sim != null else 0
	var beat := int(sim.get_beat()) if sim != null else Sim.WET
	var opening := false
	if sim != null and beat == Sim.DRY and not sim.is_over():
		opening = ticks_left > Sim.DRY_TICK - Sim.TICK_HZ * 3
	# The cart beat is clear weather. Rain shows for the season changes and the end.
	if sim != null and beat != Sim.CART and beat != Sim.SHIPPING and beat != Sim.MARKET and beat != Sim.YARDING and beat != Sim.BUNKING and beat != Sim.LOFTING and beat != Sim.GATING and beat != Sim.WAGING and beat != Sim.RELIEVING and beat != Sim.WATCHING and beat != Sim.LAMPING and beat != Sim.BELLING and beat != Sim.HORNING and beat != Sim.FLAGGING and beat != Sim.BANNERING and beat != Sim.PENNANTING and beat != Sim.STANDARDING and beat != Sim.JACKING and beat != Sim.ENSIGNING and beat != Sim.BURGEEING and beat != Sim.CORNETING and beat != Sim.GUIDONING and beat != Sim.FANIONING and beat != Sim.PENNONING and beat != Sim.GONFALONING and beat != Sim.CHASTELING and beat != Sim.CHARITYING and beat != Sim.CHAPLETING and beat != Sim.CHAUSSEING and beat != Sim.CHAPÉING and beat != Sim.CHAMPAGNEING and beat != Sim.ENDORSING and beat != Sim.HUMETTYING and beat != Sim.COTTISEING and beat != Sim.MASCLEING and beat != Sim.FUSILING and beat != Sim.GUSSETING and beat != Sim.GOREING and beat != Sim.FLANCHING and beat != Sim.BORDUREING and beat != Sim.FLAUNCHING and beat != Sim.TRESSUREING and beat != Sim.ORLEING and beat != Sim.SALTIREING and beat != Sim.CHIEFING and beat != Sim.FESSING and beat != Sim.PILEING and beat != Sim.GYRONING and beat != Sim.PENNONCELING and beat != Sim.SWALLOWTAILING and beat != Sim.BANDEROLEING and beat != Sim.PAVILIONING and beat != Sim.BANNERETING and beat != Sim.COLOURING and beat != Sim.GONFANONING and beat != Sim.ANCIENTING and beat != Sim.WHEFTING and beat != Sim.PENDANTING and beat != Sim.BANNEROLING and beat != Sim.STREAMERING and beat != Sim.SIGNUMING and beat != Sim.LABARUMING and beat != Sim.VEXILLUMING and beat != Sim.ORIFLAMMING and (sim.is_over() or ticks_left < Sim.TICK_HZ * 3 or opening):
		_draw_rain(sim.is_over() or opening)


func _draw_bars() -> void:
	if sim == null:
		return
	var width := Sim.GRID_W * CELL - 2.0
	var beat := int(sim.get_beat())
	var span := Sim.RAIN_TICK
	var rain_color := Color("2f7590")
	if beat == Sim.CHASTELING:
		span = Sim.CHASTEL_TICK
		rain_color = Color("3a4a6a")
	elif beat == Sim.CHARITYING:
		span = Sim.CHARITY_TICK
		rain_color = Color("6a2a4a")
	elif beat == Sim.CHAPLETING:
		span = Sim.CHAPLET_TICK
		rain_color = Color("6a3d2a")
	elif beat == Sim.CHAUSSEING:
		span = Sim.CHAUSSE_TICK
		rain_color = Color("3d4a8a")
	elif beat == Sim.CHAPÉING:
		span = Sim.CHAPÉ_TICK
		rain_color = Color("1e6e5a")
	elif beat == Sim.CHAMPAGNEING:
		span = Sim.CHAMPAGNE_TICK
		rain_color = Color("6e4a1e")
	elif beat == Sim.ENDORSING:
		span = Sim.ENDORS_TICK
		rain_color = Color("4a2a6a")
	elif beat == Sim.HUMETTYING:
		span = Sim.HUMETTY_TICK
		rain_color = Color("3d4a22")
	elif beat == Sim.COTTISEING:
		span = Sim.COTTISE_TICK
		rain_color = Color("1a4a5c")
	elif beat == Sim.MASCLEING:
		span = Sim.MASCLE_TICK
		rain_color = Color("6b2d5b")
	elif beat == Sim.FUSILING:
		span = Sim.FUSIL_TICK
		rain_color = Color("0e6b5c")
	elif beat == Sim.GUSSETING:
		span = Sim.GUSSET_TICK
		rain_color = Color("1f4e79")
	elif beat == Sim.GOREING:
		span = Sim.GORE_TICK
		rain_color = Color("8a4b1f")
	elif beat == Sim.FLANCHING:
		span = Sim.FLANCH_TICK
		rain_color = Color("2e6a4f")
	elif beat == Sim.BORDUREING:
		span = Sim.BORDURE_TICK
		rain_color = Color("6e3a5a")
	elif beat == Sim.FLAUNCHING:
		span = Sim.FLAUNCH_TICK
		rain_color = Color("3a5a6e")
	elif beat == Sim.TRESSUREING:
		span = Sim.TRESSURE_TICK
		rain_color = Color("6b3f2a")
	elif beat == Sim.ORLEING:
		span = Sim.ORLE_TICK
		rain_color = Color("5a3d6e")
	elif beat == Sim.SALTIREING:
		span = Sim.SALTIRE_TICK
		rain_color = Color("1f6b4a")
	elif beat == Sim.CHIEFING:
		span = Sim.CHIEF_TICK
		rain_color = Color("7a2e24")
	elif beat == Sim.FESSING:
		span = Sim.FESS_TICK
		rain_color = Color("1f4d6e")
	elif beat == Sim.PILEING:
		span = Sim.PILE_TICK
		rain_color = Color("4a3f28")
	elif beat == Sim.GYRONING:
		span = Sim.GYRON_TICK
		rain_color = Color("6b3a4a")
	elif beat == Sim.PENNONCELING:
		span = Sim.PENNONCEL_TICK
		rain_color = Color("3d5a80")
	elif beat == Sim.SWALLOWTAILING:
		span = Sim.SWALLOWTAIL_TICK
		rain_color = Color("245c48")
	elif beat == Sim.BANDEROLEING:
		span = Sim.BANDEROLE_TICK
		rain_color = Color("6a3048")
	elif beat == Sim.PAVILIONING:
		span = Sim.PAVILION_TICK
		rain_color = Color("16324a")
	elif beat == Sim.BANNERETING:
		span = Sim.BANNERET_TICK
		rain_color = Color("1f4a3a")
	elif beat == Sim.COLOURING:
		span = Sim.COLOUR_TICK
		rain_color = Color("4a3a1f")
	elif beat == Sim.GONFANONING:
		span = Sim.GONFANON_TICK
		rain_color = Color("3f2f5a")
	elif beat == Sim.ANCIENTING:
		span = Sim.ANCIENT_TICK
		rain_color = Color("4a2f3a")
	elif beat == Sim.WHEFTING:
		span = Sim.WHEFT_TICK
		rain_color = Color("3d5a40")
	elif beat == Sim.PENDANTING:
		span = Sim.PENDANT_TICK
		rain_color = Color("2f4a6e")
	elif beat == Sim.BANNEROLING:
		span = Sim.BANNEROL_TICK
		rain_color = Color("6e2f4a")
	elif beat == Sim.STREAMERING:
		span = Sim.STREAMER_TICK
		rain_color = Color("1f6f78")
	elif beat == Sim.SIGNUMING:
		span = Sim.SIGNUM_TICK
		rain_color = Color("8a5a2b")
	elif beat == Sim.LABARUMING:
		span = Sim.LABARUM_TICK
		rain_color = Color("5b3a6e")
	elif beat == Sim.VEXILLUMING:
		span = Sim.VEXILLUM_TICK
		rain_color = Color("8a4e32")
	elif beat == Sim.ORIFLAMMING:
		span = Sim.ORIFLAMME_TICK
		rain_color = Color("c4a36a")
	elif beat == Sim.GONFALONING:
		span = Sim.GONFALON_TICK
		rain_color = Color("7a6848")
	elif beat == Sim.PENNONING:
		span = Sim.PENNON_TICK
		rain_color = Color("8d7350")
	elif beat == Sim.FANIONING:
		span = Sim.FANION_TICK
		rain_color = Color("a89068")
	elif beat == Sim.GUIDONING:
		span = Sim.GUIDON_TICK
		rain_color = Color("b9a36e")
	elif beat == Sim.CORNETING:
		span = Sim.CORNET_TICK
		rain_color = Color("cbb892")
	elif beat == Sim.BURGEEING:
		span = Sim.BURGEE_TICK
		rain_color = Color("8d6a3a")
	elif beat == Sim.ENSIGNING:
		span = Sim.ENSIGN_TICK
		rain_color = Color("c4b89a")
	elif beat == Sim.JACKING:
		span = Sim.JACK_TICK
		rain_color = Color("2c2824")
	elif beat == Sim.STANDARDING:
		span = Sim.STANDARD_TICK
		rain_color = Color("5c564c")
	elif beat == Sim.PENNANTING:
		span = Sim.PENNANT_TICK
		rain_color = Color("8a3b22")
	elif beat == Sim.BANNERING:
		span = Sim.BANNER_TICK
		rain_color = Color("1e3f73")
	elif beat == Sim.FLAGGING:
		span = Sim.FLAG_TICK
		rain_color = Color("8e2a32")
	elif beat == Sim.HORNING:
		span = Sim.HORN_TICK
		rain_color = Color("8c3b2a")
	elif beat == Sim.BELLING:
		span = Sim.BELL_TICK
		rain_color = Color("b8860b")
	elif beat == Sim.LAMPING:
		span = Sim.LAMP_TICK
		rain_color = Color("c47a2a")
	elif beat == Sim.WATCHING:
		span = Sim.WATCH_TICK
		rain_color = Color("2c3a6e")
	elif beat == Sim.RELIEVING:
		span = Sim.RELIEF_TICK
		rain_color = Color("2f6f78")
	elif beat == Sim.WAGING:
		span = Sim.WAGE_TICK
		rain_color = Color("8a6a2f")
	elif beat == Sim.GATING:
		span = Sim.GATE_TICK
		rain_color = Color("3e4c59")
	elif beat == Sim.LOFTING:
		span = Sim.LOFT_TICK
		rain_color = Color("4a3b2a")
	elif beat == Sim.BUNKING:
		span = Sim.BUNK_TICK
		rain_color = Color("5c3b2e")
	elif beat == Sim.YARDING:
		span = Sim.YARD_TICK
		rain_color = Color("2f6b45")
	elif beat == Sim.MARKET:
		span = Sim.MARKET_TICK
		rain_color = Color("9c3d3d")
	elif beat == Sim.SHIPPING:
		span = Sim.SHIP_TICK
		rain_color = Color("2f5f73")
	elif beat == Sim.CART:
		span = Sim.CART_TICK
		rain_color = Color("8a5a2b")
	elif beat == Sim.DRY:
		span = Sim.DRY_TICK
		rain_color = Color("c47a3a")
	var rain_frac := clampf(float(sim.get_ticks_until_rain()) / float(maxi(span, 1)), 0.0, 1.0)
	var quota_frac := clampf(float(sim.get_stored_salt()) / float(Sim.QUOTA), 0.0, 1.0)
	if beat == Sim.CHASTELING:
		var room := mini(int(sim.get_charity_bevillied()), int(Sim.CHASTEL_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_chastel_angled()) / float(room), 0.0, 1.0)
	elif beat == Sim.CHARITYING:
		var room := mini(int(sim.get_chaplet_rayonnyed()), int(Sim.CHARITY_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_charity_bevillied()) / float(room), 0.0, 1.0)
	elif beat == Sim.CHAPLETING:
		var room := mini(int(sim.get_chausse_nowyed()), int(Sim.CHAPLET_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_chaplet_rayonnyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.CHAUSSEING:
		var room := mini(int(sim.get_chapé_floryed()), int(Sim.CHAUSSE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_chausse_nowyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.CHAPÉING:
		var room := mini(int(sim.get_champagne_potentyed()), int(Sim.CHAPÉ_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_chapé_floryed()) / float(room), 0.0, 1.0)
	elif beat == Sim.CHAMPAGNEING:
		var room := mini(int(sim.get_endors_ragulyed()), int(Sim.CHAMPAGNE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_champagne_potentyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.ENDORSING:
		var room := mini(int(sim.get_humetty_invecteded()), int(Sim.ENDORS_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_endors_ragulyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.HUMETTYING:
		var room := mini(int(sim.get_cottise_nebulyed()), int(Sim.HUMETTY_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_humetty_invecteded()) / float(room), 0.0, 1.0)
	elif beat == Sim.COTTISEING:
		var room := mini(int(sim.get_mascle_wavyed()), int(Sim.COTTISE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_cottise_nebulyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.MASCLEING:
		var room := mini(int(sim.get_fusil_dancettyed()), int(Sim.MASCLE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_mascle_wavyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.FUSILING:
		var room := mini(int(sim.get_gusset_embattled()), int(Sim.FUSIL_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_fusil_dancettyed()) / float(room), 0.0, 1.0)
	elif beat == Sim.GUSSETING:
		var room := mini(int(sim.get_gore_gemeled()), int(Sim.GUSSET_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_gusset_embattled()) / float(room), 0.0, 1.0)
	elif beat == Sim.GOREING:
		var room := mini(int(sim.get_flanch_cotised()), int(Sim.GORE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_gore_gemeled()) / float(room), 0.0, 1.0)
	elif beat == Sim.FLANCHING:
		var room := mini(int(sim.get_bordure_mantled()), int(Sim.FLANCH_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_flanch_cotised()) / float(room), 0.0, 1.0)
	elif beat == Sim.BORDUREING:
		var room := mini(int(sim.get_flaunch_charged()), int(Sim.BORDURE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_bordure_mantled()) / float(room), 0.0, 1.0)
	elif beat == Sim.FLAUNCHING:
		var room := mini(int(sim.get_tressure_fimbriated()), int(Sim.FLAUNCH_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_flaunch_charged()) / float(room), 0.0, 1.0)
	elif beat == Sim.TRESSUREING:
		var room := mini(int(sim.get_orle_wreathed()), int(Sim.TRESSURE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_tressure_fimbriated()) / float(room), 0.0, 1.0)
	elif beat == Sim.ORLEING:
		var room := mini(int(sim.get_saltire_edged()), int(Sim.ORLE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_orle_wreathed()) / float(room), 0.0, 1.0)
	elif beat == Sim.SALTIREING:
		var room := mini(int(sim.get_chief_banded()), int(Sim.SALTIRE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_saltire_edged()) / float(room), 0.0, 1.0)
	elif beat == Sim.CHIEFING:
		var room := mini(int(sim.get_fess_tipped()), int(Sim.CHIEF_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_chief_banded()) / float(room), 0.0, 1.0)
	elif beat == Sim.FESSING:
		var room := mini(int(sim.get_pile_crowned()), int(Sim.FESS_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_fess_tipped()) / float(room), 0.0, 1.0)
	elif beat == Sim.PILEING:
		var room := mini(int(sim.get_gyron_plumed()), int(Sim.PILE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_pile_crowned()) / float(room), 0.0, 1.0)
	elif beat == Sim.GYRONING:
		var room := mini(int(sim.get_pennoncel_crested()), int(Sim.GYRON_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_gyron_plumed()) / float(room), 0.0, 1.0)
	elif beat == Sim.PENNONCELING:
		var room := mini(int(sim.get_swallowtail_braided()), int(Sim.PENNONCEL_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_pennoncel_crested()) / float(room), 0.0, 1.0)
	elif beat == Sim.SWALLOWTAILING:
		var room := mini(int(sim.get_banderole_corded()), int(Sim.SWALLOWTAIL_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_swallowtail_braided()) / float(room), 0.0, 1.0)
	elif beat == Sim.BANDEROLEING:
		var room := mini(int(sim.get_pavilion_tufted()), int(Sim.BANDEROLE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_banderole_corded()) / float(room), 0.0, 1.0)
	elif beat == Sim.PAVILIONING:
		var room := mini(int(sim.get_banneret_tasseled()), int(Sim.PAVILION_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_pavilion_tufted()) / float(room), 0.0, 1.0)
	elif beat == Sim.BANNERETING:
		var room := mini(int(sim.get_colour_fringed()), int(Sim.BANNERET_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_banneret_tasseled()) / float(room), 0.0, 1.0)
	elif beat == Sim.COLOURING:
		var room := mini(int(sim.get_gonfanon_hemmed()), int(Sim.COLOUR_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_colour_fringed()) / float(room), 0.0, 1.0)
	elif beat == Sim.GONFANONING:
		var room := mini(int(sim.get_ancient_tailed()), int(Sim.GONFANON_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_gonfanon_hemmed()) / float(room), 0.0, 1.0)
	elif beat == Sim.ANCIENTING:
		var room := mini(int(sim.get_wheft_laced()), int(Sim.ANCIENT_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_ancient_tailed()) / float(room), 0.0, 1.0)
	elif beat == Sim.WHEFTING:
		var room := mini(int(sim.get_pendant_stopped()), int(Sim.WHEFT_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_wheft_laced()) / float(room), 0.0, 1.0)
	elif beat == Sim.PENDANTING:
		var room := mini(int(sim.get_bannerol_bent()), int(Sim.PENDANT_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_pendant_stopped()) / float(room), 0.0, 1.0)
	elif beat == Sim.BANNEROLING:
		var room := mini(int(sim.get_streamer_rolled()), int(Sim.BANNEROL_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_bannerol_bent()) / float(room), 0.0, 1.0)
	elif beat == Sim.STREAMERING:
		var room := mini(int(sim.get_signum_sleeved()), int(Sim.STREAMER_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_streamer_rolled()) / float(room), 0.0, 1.0)
	elif beat == Sim.SIGNUMING:
		var room := mini(int(sim.get_labarum_cased()), int(Sim.SIGNUM_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_signum_sleeved()) / float(room), 0.0, 1.0)
	elif beat == Sim.LABARUMING:
		var room := mini(int(sim.get_vexillum_housed()), int(Sim.LABARUM_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_labarum_cased()) / float(room), 0.0, 1.0)
	elif beat == Sim.VEXILLUMING:
		var room := mini(int(sim.get_oriflamme_lowered()), int(Sim.VEXILLUM_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_vexillum_housed()) / float(room), 0.0, 1.0)
	elif beat == Sim.ORIFLAMMING:
		var room := mini(int(sim.get_gonfalon_dipped()), int(Sim.ORIFLAMME_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_oriflamme_lowered()) / float(room), 0.0, 1.0)
	elif beat == Sim.GONFALONING:
		var room := mini(int(sim.get_furled()), int(Sim.GONFALON_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_gonfalon_dipped()) / float(room), 0.0, 1.0)
	elif beat == Sim.PENNONING:
		var room := mini(int(sim.get_presented()), int(Sim.PENNON_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_furled()) / float(room), 0.0, 1.0)
	elif beat == Sim.FANIONING:
		var room := mini(int(sim.get_saluted()), int(Sim.FANION_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_presented()) / float(room), 0.0, 1.0)
	elif beat == Sim.GUIDONING:
		var room := mini(int(sim.get_dipped()), int(Sim.GUIDON_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_saluted()) / float(room), 0.0, 1.0)
	elif beat == Sim.CORNETING:
		var room := mini(int(sim.get_struck()), int(Sim.CORNET_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_dipped()) / float(room), 0.0, 1.0)
	elif beat == Sim.BURGEEING:
		var room := mini(int(sim.get_broken()), int(Sim.BURGEE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_struck()) / float(room), 0.0, 1.0)
	elif beat == Sim.ENSIGNING:
		var room := mini(int(sim.get_shown()), int(Sim.ENSIGN_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_broken()) / float(room), 0.0, 1.0)
	elif beat == Sim.JACKING:
		var room := mini(int(sim.get_carried()), int(Sim.JACK_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_shown()) / float(room), 0.0, 1.0)
	elif beat == Sim.STANDARDING:
		var room := mini(int(sim.get_flown()), int(Sim.STANDARD_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_carried()) / float(room), 0.0, 1.0)
	elif beat == Sim.PENNANTING:
		var room := mini(int(sim.get_hoisted()), int(Sim.PENNANT_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_flown()) / float(room), 0.0, 1.0)
	elif beat == Sim.BANNERING:
		var room := mini(int(sim.get_raised()), int(Sim.BANNER_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_hoisted()) / float(room), 0.0, 1.0)
	elif beat == Sim.FLAGGING:
		var room := mini(int(sim.get_sounded()), int(Sim.FLAG_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_raised()) / float(room), 0.0, 1.0)
	elif beat == Sim.HORNING:
		var room := mini(int(sim.get_rung()), int(Sim.HORN_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_sounded()) / float(room), 0.0, 1.0)
	elif beat == Sim.BELLING:
		var room := mini(int(sim.get_lit()), int(Sim.BELL_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_rung()) / float(room), 0.0, 1.0)
	elif beat == Sim.LAMPING:
		var room := mini(int(sim.get_stood()), int(Sim.LAMP_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_lit()) / float(room), 0.0, 1.0)
	elif beat == Sim.WATCHING:
		var room := mini(int(sim.get_posted()), int(Sim.WATCH_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_stood()) / float(room), 0.0, 1.0)
	elif beat == Sim.RELIEVING:
		var room := mini(int(sim.get_paid()), int(Sim.RELIEF_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_posted()) / float(room), 0.0, 1.0)
	elif beat == Sim.WAGING:
		var owed := int(sim.get_gated())
		quota_frac = 0.0 if owed <= 0 else clampf(float(sim.get_paid()) / float(owed), 0.0, 1.0)
	elif beat == Sim.GATING:
		var room := mini(int(sim.get_lofted()), int(Sim.GATE_CAP))
		quota_frac = 0.0 if room <= 0 else clampf(float(sim.get_gated()) / float(room), 0.0, 1.0)
	elif beat == Sim.LOFTING:
		var crew := int(sim.get_hired())
		quota_frac = 0.0 if crew <= 0 else clampf(float(sim.get_lofted()) / float(crew), 0.0, 1.0)
	elif beat == Sim.BUNKING:
		var spendable := int(sim.get_banked()) - (int(sim.get_banked()) % int(Sim.HIRE_COST))
		quota_frac = 0.0 if spendable <= 0 else clampf(float(int(sim.get_hired()) * int(Sim.HIRE_COST)) / float(spendable), 0.0, 1.0)
	elif beat == Sim.YARDING:
		var purse_whole := int(sim.get_banked()) + int(sim.get_purse())
		quota_frac = 0.0 if purse_whole <= 0 else clampf(float(sim.get_banked()) / float(purse_whole), 0.0, 1.0)
	elif beat == Sim.MARKET:
		var cargo := int(sim.get_coins()) + int(sim.get_ship_salt())
		quota_frac = 0.0 if cargo <= 0 else clampf(float(sim.get_coins()) / float(cargo), 0.0, 1.0)
	elif beat == Sim.SHIPPING:
		var ship_whole := int(sim.get_shipped()) + int(sim.get_crib_salt())
		quota_frac = 0.0 if ship_whole <= 0 else clampf(float(sim.get_shipped()) / float(ship_whole), 0.0, 1.0)
	elif beat == Sim.CART:
		var whole := int(sim.get_carted()) + int(sim.get_bank_left())
		quota_frac = 0.0 if whole <= 0 else clampf(float(sim.get_carted()) / float(whole), 0.0, 1.0)
	var bar_y := MAP_ORIGIN.y - 16.0
	draw_rect(Rect2(Vector2(MAP_ORIGIN.x, bar_y), Vector2(width, 6)), Color("c8b894"))
	draw_rect(Rect2(Vector2(MAP_ORIGIN.x, bar_y), Vector2(width * rain_frac, 6)), rain_color)
	draw_rect(Rect2(Vector2(MAP_ORIGIN.x, bar_y + 8), Vector2(width, 4)), Color("d9cbb0"))
	draw_rect(Rect2(Vector2(MAP_ORIGIN.x, bar_y + 8), Vector2(width * quota_frac, 4)), GOLD)


func _draw_cell(x: int, y: int) -> void:
	var dry: bool = sim.get_season() == Sim.DRY
	var rect := _cell_rect(x, y)
	if x == Sim.COAST_X:
		_draw_coast(rect, dry)
		return
	var base := SHORE if x == Sim.COAST_X + 1 else SAND
	draw_rect(rect, base)
	if x == Sim.COAST_X + 1 and not dry:
		draw_rect(Rect2(rect.position, Vector2(5, rect.size.y)), Color("7eb4c6"))
	var paint := int(sim.get_paint(x, y))
	match paint:
		Sim.RAKE:
			_draw_rake(rect, dry)
		Sim.STACK:
			_draw_stack_mark(rect)
		Sim.COVER:
			_draw_cover_mark(rect)
		Sim.TRAIL:
			_draw_trail(rect)
		Sim.PAN:
			_draw_pan(rect)
		Sim.CRIB:
			_draw_crib(rect, sim.get_beat() >= Sim.CART)
		Sim.SHIP:
			_draw_ship(rect, sim.get_beat() >= Sim.SHIPPING)
		Sim.STALL:
			_draw_stall(rect, sim.get_beat() >= Sim.MARKET)
		Sim.YARD:
			_draw_yard(rect, sim.get_beat() >= Sim.YARDING)
		Sim.BUNK:
			_draw_bunk(rect, sim.get_beat() >= Sim.BUNKING)
		Sim.LOFT:
			_draw_loft(rect, sim.get_beat() >= Sim.LOFTING)
		Sim.GATE:
			_draw_gate(rect, sim.get_beat() >= Sim.GATING)
		Sim.WAGE:
			_draw_wage(rect, sim.get_beat() >= Sim.WAGING)
		Sim.RELIEF:
			_draw_relief(rect, sim.get_beat() >= Sim.RELIEVING)
		Sim.WATCH:
			_draw_watch(rect, sim.get_beat() >= Sim.WATCHING)
		Sim.LAMP:
			_draw_lamp(rect, sim.get_beat() >= Sim.LAMPING)
		Sim.BELL:
			_draw_bell(rect, sim.get_beat() >= Sim.BELLING)
		Sim.HORN:
			_draw_horn(rect, sim.get_beat() >= Sim.HORNING)
		Sim.FLAG:
			_draw_flag(rect, sim.get_beat() >= Sim.FLAGGING)
		Sim.BANNER:
			_draw_banner(rect, sim.get_beat() >= Sim.BANNERING)
		Sim.PENNANT:
			_draw_pennant(rect, sim.get_beat() >= Sim.PENNANTING)
		Sim.STANDARD:
			_draw_standard(rect, sim.get_beat() >= Sim.STANDARDING)
		Sim.JACK:
			_draw_jack(rect, sim.get_beat() >= Sim.JACKING)
		Sim.ENSIGN:
			_draw_ensign(rect, sim.get_beat() >= Sim.ENSIGNING)
		Sim.BURGEE:
			_draw_burgee(rect, sim.get_beat() >= Sim.BURGEEING)
		Sim.CORNET:
			_draw_cornet(rect, sim.get_beat() >= Sim.CORNETING)
		Sim.GUIDON:
			_draw_guidon(rect, sim.get_beat() >= Sim.GUIDONING)
		Sim.FANION:
			_draw_fanion(rect, sim.get_beat() >= Sim.FANIONING)
		Sim.PENNON:
			_draw_pennon(rect, sim.get_beat() >= Sim.PENNONING)
		Sim.GONFALON:
			_draw_gonfalon(rect, sim.get_beat() >= Sim.GONFALONING)
		Sim.CHASTEL:
			_draw_chastel(rect, sim.get_beat() >= Sim.CHASTELING)
		Sim.CHARITY:
			_draw_charity(rect, sim.get_beat() >= Sim.CHARITYING)
		Sim.CHAPLET:
			_draw_chaplet(rect, sim.get_beat() >= Sim.CHAPLETING)
		Sim.CHAUSSE:
			_draw_chausse(rect, sim.get_beat() >= Sim.CHAUSSEING)
		Sim.CHAPÉ:
			_draw_chapé(rect, sim.get_beat() >= Sim.CHAPÉING)
		Sim.CHAMPAGNE:
			_draw_champagne(rect, sim.get_beat() >= Sim.CHAMPAGNEING)
		Sim.ENDORS:
			_draw_endors(rect, sim.get_beat() >= Sim.ENDORSING)
		Sim.HUMETTY:
			_draw_humetty(rect, sim.get_beat() >= Sim.HUMETTYING)
		Sim.COTTISE:
			_draw_cottise(rect, sim.get_beat() >= Sim.COTTISEING)
		Sim.MASCLE:
			_draw_mascle(rect, sim.get_beat() >= Sim.MASCLEING)
		Sim.FUSIL:
			_draw_fusil(rect, sim.get_beat() >= Sim.FUSILING)
		Sim.GUSSET:
			_draw_gusset(rect, sim.get_beat() >= Sim.GUSSETING)
		Sim.GORE:
			_draw_gore(rect, sim.get_beat() >= Sim.GOREING)
		Sim.FLANCH:
			_draw_flanch(rect, sim.get_beat() >= Sim.FLANCHING)
		Sim.BORDURE:
			_draw_bordure(rect, sim.get_beat() >= Sim.BORDUREING)
		Sim.FLAUNCH:
			_draw_flaunch(rect, sim.get_beat() >= Sim.FLAUNCHING)
		Sim.TRESSURE:
			_draw_tressure(rect, sim.get_beat() >= Sim.TRESSUREING)
		Sim.ORLE:
			_draw_orle(rect, sim.get_beat() >= Sim.ORLEING)
		Sim.SALTIRE:
			_draw_saltire(rect, sim.get_beat() >= Sim.SALTIREING)
		Sim.CHIEF:
			_draw_chief(rect, sim.get_beat() >= Sim.CHIEFING)
		Sim.FESS:
			_draw_fess(rect, sim.get_beat() >= Sim.FESSING)
		Sim.PILE:
			_draw_pile(rect, sim.get_beat() >= Sim.PILEING)
		Sim.GYRON:
			_draw_gyron(rect, sim.get_beat() >= Sim.GYRONING)
		Sim.PENNONCEL:
			_draw_pennoncel(rect, sim.get_beat() >= Sim.PENNONCELING)
		Sim.SWALLOWTAIL:
			_draw_swallowtail(rect, sim.get_beat() >= Sim.SWALLOWTAILING)
		Sim.BANDEROLE:
			_draw_banderole(rect, sim.get_beat() >= Sim.BANDEROLEING)
		Sim.PAVILION:
			_draw_pavilion(rect, sim.get_beat() >= Sim.PAVILIONING)
		Sim.BANNERET:
			_draw_banneret(rect, sim.get_beat() >= Sim.BANNERETING)
		Sim.COLOUR:
			_draw_colour(rect, sim.get_beat() >= Sim.COLOURING)
		Sim.GONFANON:
			_draw_gonfanon(rect, sim.get_beat() >= Sim.GONFANONING)
		Sim.ANCIENT:
			_draw_ancient(rect, sim.get_beat() >= Sim.ANCIENTING)
		Sim.WHEFT:
			_draw_wheft(rect, sim.get_beat() >= Sim.WHEFTING)
		Sim.PENDANT:
			_draw_pendant(rect, sim.get_beat() >= Sim.PENDANTING)
		Sim.BANNEROL:
			_draw_bannerol(rect, sim.get_beat() >= Sim.BANNEROLING)
		Sim.STREAMER:
			_draw_streamer(rect, sim.get_beat() >= Sim.STREAMERING)
		Sim.SIGNUM:
			_draw_signum(rect, sim.get_beat() >= Sim.SIGNUMING)
		Sim.LABARUM:
			_draw_labarum(rect, sim.get_beat() >= Sim.LABARUMING)
		Sim.VEXILLUM:
			_draw_vexillum(rect, sim.get_beat() >= Sim.VEXILLUMING)
		Sim.ORIFLAMME:
			_draw_oriflamme(rect, sim.get_beat() >= Sim.ORIFLAMMING)
	if Vector2i(x, y) == Sim.ANTHILL:
		_draw_anthill(rect)
	var salt: Dictionary = sim.get_cell_salt(x, y)
	_draw_salt(rect, int(salt["loose"]), int(salt["stacked"]), int(salt["covered"]), int(salt["crib"]), int(salt["ship"]), int(salt["stall"]), int(salt["yard"]), int(salt["bunk"]), int(salt["loft"]), int(salt["gate"]), int(salt["wage"]), int(salt["relief"]), int(salt["watch"]), int(salt["lamp"]), int(salt["bell"]), int(salt["horn"]), int(salt["flag"]), int(salt["banner"]), int(salt["pennant"]), int(salt["standard"]), int(salt["jack"]), int(salt["ensign"]), int(salt["burgee"]), int(salt["cornet"]), int(salt["guidon"]), int(salt["fanion"]), int(salt["pennon"]), int(salt["gonfalon"]), int(salt["oriflamme"]), int(salt["vexillum"]), int(salt["labarum"]), int(salt["signum"]), int(salt["streamer"]), int(salt["bannerol"]), int(salt["pendant"]), int(salt["wheft"]), int(salt["ancient"]), int(salt["gonfanon"]), int(salt["colour"]), int(salt["banneret"]), int(salt["pavilion"]), int(salt["banderole"]), int(salt["swallowtail"]), int(salt["pennoncel"]), int(salt["gyron"]), int(salt["pile"]), int(salt["fess"]), int(salt["chief"]), int(salt["saltire"]), int(salt["orle"]), int(salt["tressure"]), int(salt["flaunch"]), int(salt["bordure"]), int(salt["flanch"]), int(salt["gore"]), int(salt["gusset"]), int(salt["fusil"]), int(salt["mascle"]), int(salt["cottise"]), int(salt["humetty"]), int(salt["endors"]), int(salt["champagne"]), int(salt["chapé"]), int(salt["chausse"]))


func _draw_coast(rect: Rect2, dry: bool) -> void:
	if dry:
		draw_rect(rect, Color("cbb892"))
		draw_rect(Rect2(rect.position, Vector2(rect.size.x, 8)), Color("e7d7b4"))
		var water_h := rect.size.y * 0.22
		draw_rect(Rect2(Vector2(rect.position.x, rect.end.y - water_h), Vector2(rect.size.x, water_h)), Color("2c6f88"))
		return
	draw_rect(rect, Color("2c6f88"))
	draw_rect(Rect2(rect.position, Vector2(6, rect.size.y)), Color("3e8eaa"))
	var y_line := rect.position.y + 8.0
	while y_line < rect.end.y - 3.0:
		draw_line(Vector2(rect.position.x + 8, y_line), Vector2(rect.end.x - 4, y_line), Color(1, 1, 1, 0.28), 1.0)
		y_line += 14.0


func _draw_rake(rect: Rect2, idle: bool) -> void:
	var wash := Color(0.55, 0.5, 0.42, 0.28) if idle else Color(0.86, 0.58, 0.28, 0.38)
	var line := Color("8d8274") if idle else Color("8a4e22")
	draw_rect(rect, wash)
	for i in 4:
		var y_line := rect.position.y + 8.0 + float(i) * 8.0
		draw_line(Vector2(rect.position.x + 5, y_line), Vector2(rect.end.x - 5, y_line), line, 1.5)


func _draw_crib(rect: Rect2, open: bool) -> void:
	var wall := Color("a56b3c") if open else Color("b7a48a")
	var slat := Color("6b3e24") if open else Color("8d7764")
	draw_rect(rect, Color(0.72, 0.55, 0.32, 0.28 if open else 0.16))
	var bin := Rect2(rect.position + Vector2(8, 14), rect.size - Vector2(16, 20))
	draw_rect(bin, wall)
	for i in 3:
		var y_line := bin.position.y + 4.0 + float(i) * (bin.size.y / 3.0)
		draw_line(Vector2(bin.position.x + 2, y_line), Vector2(bin.end.x - 2, y_line), slat, 2.0)
	draw_rect(Rect2(bin.position, Vector2(3, bin.size.y)), slat)
	draw_rect(Rect2(Vector2(bin.end.x - 3, bin.position.y), Vector2(3, bin.size.y)), slat)


func _draw_ship(rect: Rect2, open: bool) -> void:
	var hull := Color("2f5f73") if open else Color("8aa0a8")
	var sail := Color("f7f4ee") if open else Color("d5d0c6")
	var wash := Color(0.18, 0.42, 0.52, 0.28) if open else Color(0.18, 0.42, 0.52, 0.12)
	draw_rect(rect, wash)
	var deck := PackedVector2Array([
		rect.position + Vector2(6, rect.size.y - 14),
		rect.position + Vector2(rect.size.x - 6, rect.size.y - 14),
		rect.position + Vector2(rect.size.x - 14, rect.size.y - 24),
		rect.position + Vector2(14, rect.size.y - 24),
	])
	draw_colored_polygon(deck, hull)
	var mast_x := rect.position.x + rect.size.x * 0.5
	draw_line(Vector2(mast_x, rect.position.y + 8), Vector2(mast_x, rect.position.y + rect.size.y - 22), hull, 2.0)
	var cloth := PackedVector2Array([
		Vector2(mast_x, rect.position.y + 10),
		Vector2(mast_x + 14, rect.position.y + 20),
		Vector2(mast_x, rect.position.y + 26),
	])
	draw_colored_polygon(cloth, sail)


func _draw_stall(rect: Rect2, open: bool) -> void:
	var cloth := Color("9c3d3d") if open else Color("b7a4a4")
	var pole := Color("6b3e24") if open else Color("8d7764")
	var wash := Color(0.62, 0.24, 0.24, 0.28) if open else Color(0.62, 0.24, 0.24, 0.12)
	draw_rect(rect, wash)
	var awning := PackedVector2Array([
		rect.position + Vector2(4, 16),
		rect.position + Vector2(rect.size.x - 4, 16),
		rect.position + Vector2(rect.size.x - 8, 8),
		rect.position + Vector2(8, 8),
	])
	draw_colored_polygon(awning, cloth)
	var stripe := rect.position.x + rect.size.x * 0.5
	draw_line(Vector2(stripe, rect.position.y + 8), Vector2(stripe, rect.position.y + 16), Color("f4efe6"), 2.0)
	draw_line(rect.position + Vector2(10, 18), rect.position + Vector2(10, rect.size.y - 8), pole, 2.0)
	draw_line(rect.position + Vector2(rect.size.x - 10, 18), rect.position + Vector2(rect.size.x - 10, rect.size.y - 8), pole, 2.0)
	var counter := Rect2(rect.position + Vector2(8, rect.size.y - 16), Vector2(rect.size.x - 16, 6))
	draw_rect(counter, Color("e0c08a") if open else Color("c8c2b6"))


func _draw_yard(rect: Rect2, open: bool) -> void:
	var wall := Color("2f6b45") if open else Color("9aab9f")
	var coin := Color("f0c14a") if open else Color("c8c2b6")
	var wash := Color(0.18, 0.4, 0.28, 0.28) if open else Color(0.18, 0.4, 0.28, 0.12)
	draw_rect(rect, wash)
	var box := Rect2(rect.position + Vector2(8, 12), rect.size - Vector2(16, 18))
	draw_rect(box, wall)
	draw_rect(Rect2(box.position + Vector2(4, 4), box.size - Vector2(8, 8)), coin)
	var mid_x := box.position.x + box.size.x * 0.5
	var mid_y := box.position.y + box.size.y * 0.5
	draw_line(Vector2(mid_x, box.position.y + 2), Vector2(mid_x, box.end.y - 2), wall, 2.0)
	draw_line(Vector2(box.position.x + 2, mid_y), Vector2(box.end.x - 2, mid_y), wall, 2.0)


func _draw_bunk(rect: Rect2, open: bool) -> void:
	var timber := Color("5c3b2e") if open else Color("b7a48a")
	var blanket := Color("e7d3a4") if open else Color("d5cec0")
	var wash := Color(0.36, 0.23, 0.16, 0.28) if open else Color(0.36, 0.23, 0.16, 0.12)
	draw_rect(rect, wash)
	var roof := PackedVector2Array([
		rect.position + Vector2(4, 18),
		rect.position + Vector2(rect.size.x * 0.5, 6),
		rect.position + Vector2(rect.size.x - 4, 18),
	])
	draw_colored_polygon(roof, timber)
	var room := Rect2(rect.position + Vector2(8, 18), Vector2(rect.size.x - 16, rect.size.y - 26))
	draw_rect(room, timber)
	var bed := Rect2(room.position + Vector2(3, room.size.y * 0.35), Vector2(room.size.x - 6, room.size.y * 0.45))
	draw_rect(bed, blanket)
	draw_rect(Rect2(room.position + Vector2(room.size.x * 0.38, room.size.y * 0.15), Vector2(room.size.x * 0.24, room.size.y * 0.28)), Color("f4efe6") if open else Color("c8c2b6"))


func _draw_loft(rect: Rect2, open: bool) -> void:
	var timber := Color("4a3b2a") if open else Color("b7a48a")
	var floor := Color("e7d3a4") if open else Color("d5cec0")
	var wash := Color(0.29, 0.23, 0.16, 0.28) if open else Color(0.29, 0.23, 0.16, 0.12)
	draw_rect(rect, wash)
	var platform := Rect2(rect.position + Vector2(6, 8), Vector2(rect.size.x - 12, 8))
	draw_rect(platform, timber)
	draw_rect(Rect2(platform.position + Vector2(2, 2), Vector2(platform.size.x - 4, 4)), floor)
	var post_h := rect.size.y - 22.0
	draw_rect(Rect2(rect.position + Vector2(8, 16), Vector2(3, post_h)), timber)
	draw_rect(Rect2(rect.position + Vector2(rect.size.x - 11, 16), Vector2(3, post_h)), timber)
	var ladder_x := rect.position.x + rect.size.x * 0.5
	draw_line(Vector2(ladder_x - 4, rect.position.y + 18), Vector2(ladder_x - 4, rect.end.y - 6), timber, 2.0)
	draw_line(Vector2(ladder_x + 4, rect.position.y + 18), Vector2(ladder_x + 4, rect.end.y - 6), timber, 2.0)
	for i in 3:
		var y_line := rect.position.y + 24.0 + float(i) * 6.0
		draw_line(Vector2(ladder_x - 4, y_line), Vector2(ladder_x + 4, y_line), floor, 1.5)


func _draw_gate(rect: Rect2, open: bool) -> void:
	var iron := Color("3e4c59") if open else Color("b7a48a")
	var bar := Color("d7e3ea") if open else Color("d5cec0")
	var wash := Color(0.24, 0.32, 0.38, 0.28) if open else Color(0.24, 0.32, 0.38, 0.12)
	draw_rect(rect, wash)
	draw_rect(Rect2(rect.position + Vector2(8, 10), Vector2(4, rect.size.y - 18)), iron)
	draw_rect(Rect2(rect.position + Vector2(rect.size.x - 12, 10), Vector2(4, rect.size.y - 18)), iron)
	draw_rect(Rect2(rect.position + Vector2(8, 10), Vector2(rect.size.x - 16, 4)), iron)
	draw_line(rect.position + Vector2(12, 22), rect.position + Vector2(rect.size.x - 12, rect.size.y - 12), bar, 2.0)
	draw_line(rect.position + Vector2(rect.size.x - 12, 22), rect.position + Vector2(12, rect.size.y - 12), bar, 2.0)


func _draw_wage(rect: Rect2, open: bool) -> void:
	var wood := Color("8a6a2f") if open else Color("b7a48a")
	var coin := Color("f0c14a") if open else Color("d5cec0")
	var wash := Color(0.54, 0.42, 0.18, 0.28) if open else Color(0.54, 0.42, 0.18, 0.12)
	draw_rect(rect, wash)
	var table := Rect2(rect.position + Vector2(6, rect.size.y - 16), Vector2(rect.size.x - 12, 8))
	draw_rect(table, wood)
	draw_rect(Rect2(rect.position + Vector2(10, rect.size.y - 28), Vector2(4, 12)), wood)
	draw_rect(Rect2(rect.position + Vector2(rect.size.x - 14, rect.size.y - 28), Vector2(4, 12)), wood)
	var purse := rect.position + Vector2(rect.size.x * 0.5, 16)
	draw_circle(purse, 8, coin)
	draw_circle(purse, 8, wood, false, 2.0)


func _draw_relief(rect: Rect2, open: bool) -> void:
	var post := Color("2f6f78") if open else Color("b7a48a")
	var board := Color("d7e8ea") if open else Color("d5cec0")
	var wash := Color(0.18, 0.42, 0.46, 0.28) if open else Color(0.18, 0.42, 0.46, 0.12)
	draw_rect(rect, wash)
	draw_rect(Rect2(rect.position + Vector2(10, 16), Vector2(4, rect.size.y - 22)), post)
	draw_rect(Rect2(rect.position + Vector2(rect.size.x - 14, 16), Vector2(4, rect.size.y - 22)), post)
	var sign := Rect2(rect.position + Vector2(8, 8), Vector2(rect.size.x - 16, 14))
	draw_rect(sign, board)
	draw_rect(sign, post, false, 2.0)
	draw_line(sign.position + Vector2(sign.size.x * 0.5, 3), sign.position + Vector2(sign.size.x * 0.5, sign.size.y - 3), post, 2.0)
	draw_line(sign.position + Vector2(sign.size.x * 0.5 - 4, 7), sign.position + Vector2(sign.size.x * 0.5 + 4, 7), post, 2.0)


func _draw_watch(rect: Rect2, open: bool) -> void:
	var post := Color("2c3a6e") if open else Color("b7a48a")
	var lamp := Color("f4e3a1") if open else Color("d5cec0")
	var wash := Color(0.18, 0.22, 0.42, 0.28) if open else Color(0.18, 0.22, 0.42, 0.12)
	draw_rect(rect, wash)
	draw_rect(Rect2(rect.position + Vector2(rect.size.x * 0.5 - 2.0, 18), Vector2(4, rect.size.y - 24)), post)
	draw_rect(Rect2(rect.position + Vector2(10, 16), Vector2(rect.size.x - 20, 4)), post)
	var lamp_at := rect.position + Vector2(rect.size.x * 0.5, 11)
	draw_circle(lamp_at, 6.0, lamp)
	draw_circle(lamp_at, 6.0, post, false, 2.0)
	if open:
		draw_line(lamp_at + Vector2(-10, -2), lamp_at + Vector2(-6, 0), lamp, 1.5)
		draw_line(lamp_at + Vector2(10, -2), lamp_at + Vector2(6, 0), lamp, 1.5)
		draw_line(lamp_at + Vector2(0, -10), lamp_at + Vector2(0, -6), lamp, 1.5)


func _draw_lamp(rect: Rect2, open: bool) -> void:
	var iron := Color("3a2a18") if open else Color("b7a48a")
	var glass := Color("f6e2a4") if open else Color("d5cec0")
	var flame := Color("e07a2f") if open else Color("c8c2b6")
	var wash := Color(0.85, 0.55, 0.16, 0.32) if open else Color(0.55, 0.42, 0.22, 0.12)
	draw_rect(rect, wash)
	var pole := Rect2(rect.position + Vector2(rect.size.x * 0.5 - 2.0, 22), Vector2(4, rect.size.y - 28))
	draw_rect(pole, iron)
	var cap := Rect2(rect.position + Vector2(rect.size.x * 0.5 - 10, 6), Vector2(20, 4))
	draw_rect(cap, iron)
	var body := Rect2(rect.position + Vector2(rect.size.x * 0.5 - 8, 10), Vector2(16, 14))
	draw_rect(body, glass)
	draw_rect(body, iron, false, 2.0)
	draw_line(body.position + Vector2(body.size.x * 0.5, 1), body.position + Vector2(body.size.x * 0.5, body.size.y - 1), iron, 1.5)
	var flame_tip := body.position + Vector2(body.size.x * 0.5, 2)
	draw_colored_polygon(PackedVector2Array([
		flame_tip + Vector2(0, 1),
		flame_tip + Vector2(-4, 9),
		flame_tip + Vector2(4, 9),
	]), flame)
	if open:
		draw_line(body.position + Vector2(-6, 2), body.position + Vector2(-2, 4), flame, 1.5)
		draw_line(body.position + Vector2(body.size.x + 6, 2), body.position + Vector2(body.size.x + 2, 4), flame, 1.5)
		draw_line(body.position + Vector2(body.size.x * 0.5, -8), cap.position + Vector2(cap.size.x * 0.5, 0), flame, 1.5)


func _draw_bell(rect: Rect2, open: bool) -> void:
	var iron := Color("3a2a18") if open else Color("b7a48a")
	var brass := Color("e0b03a") if open else Color("d5cec0")
	var clapper := Color("6b3e24") if open else Color("c8c2b6")
	var wash := Color(0.78, 0.55, 0.12, 0.30) if open else Color(0.55, 0.42, 0.22, 0.12)
	draw_rect(rect, wash)
	var mid := rect.position.x + rect.size.x * 0.5
	var top := rect.position.y
	draw_rect(Rect2(Vector2(mid - 8.0, top + 5.0), Vector2(16, 4)), iron)
	draw_line(Vector2(mid, top + 9.0), Vector2(mid, top + 14.0), iron, 2.0)
	var body := PackedVector2Array([
		Vector2(mid - 6.0, top + 14.0),
		Vector2(mid + 6.0, top + 14.0),
		Vector2(mid + 14.0, top + 31.0),
		Vector2(mid + 12.0, top + 34.0),
		Vector2(mid - 12.0, top + 34.0),
		Vector2(mid - 14.0, top + 31.0),
	])
	draw_colored_polygon(body, brass)
	var outline := PackedVector2Array([
		Vector2(mid - 6.0, top + 14.0),
		Vector2(mid + 6.0, top + 14.0),
		Vector2(mid + 14.0, top + 31.0),
		Vector2(mid + 12.0, top + 34.0),
		Vector2(mid - 12.0, top + 34.0),
		Vector2(mid - 14.0, top + 31.0),
		Vector2(mid - 6.0, top + 14.0),
	])
	draw_polyline(outline, iron, 2.0)
	draw_circle(Vector2(mid, top + 27.0), 3.0, clapper)
	if open:
		draw_line(Vector2(mid + 12.0, top + 18.0), Vector2(mid + 18.0, top + 14.0), brass, 1.5)
		draw_line(Vector2(mid + 12.0, top + 24.0), Vector2(mid + 18.0, top + 24.0), brass, 1.5)
		draw_line(Vector2(mid + 12.0, top + 30.0), Vector2(mid + 18.0, top + 33.0), brass, 1.5)


func _draw_horn(rect: Rect2, open: bool) -> void:
	var rim := Color("6b2e22") if open else Color("b7a48a")
	var bone := Color("f4e4c8") if open else Color("d5cec0")
	var mouth := Color("8c3b2a") if open else Color("c8c2b6")
	var wash := Color(0.55, 0.28, 0.18, 0.34) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	var curve := PackedVector2Array([
		Vector2(left + 8.0, top + 30.0),
		Vector2(left + 14.0, top + 24.0),
		Vector2(left + 22.0, top + 16.0),
		Vector2(left + 30.0, top + 12.0),
	])
	draw_polyline(curve, bone, 7.0)
	draw_polyline(curve, rim, 2.0)
	var flare := PackedVector2Array([
		Vector2(left + 28.0, top + 8.0),
		Vector2(left + 40.0, top + 4.0),
		Vector2(left + 40.0, top + 22.0),
		Vector2(left + 28.0, top + 16.0),
	])
	draw_colored_polygon(flare, bone)
	draw_polyline(PackedVector2Array([
		flare[0], flare[1], flare[2], flare[3], flare[0],
	]), rim, 2.0)
	draw_circle(Vector2(left + 8.0, top + 30.0), 3.5, mouth)
	draw_rect(Rect2(Vector2(left + 5.0, top + 27.0), Vector2(6.0, 6.0)), rim, false, 1.5)
	if open:
		draw_arc(Vector2(left + 40.0, top + 13.0), 6.0, -0.9, 0.9, 8, bone, 1.5)
		draw_arc(Vector2(left + 40.0, top + 13.0), 10.0, -0.7, 0.7, 8, bone, 1.5)


func _draw_flag(rect: Rect2, open: bool) -> void:
	var pole := Color("3a2e24") if open else Color("b7a48a")
	var cloth := Color("c4453c") if open else Color("d5cec0")
	var fold := Color("8e2e2a") if open else Color("c8c2b6")
	var wash := Color(0.62, 0.18, 0.16, 0.30) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	draw_rect(Rect2(Vector2(left + 10.0, top + 6.0), Vector2(4.0, rect.size.y - 12.0)), pole)
	draw_circle(Vector2(left + 12.0, top + 5.0), 3.2, pole)
	var fly := PackedVector2Array([
		Vector2(left + 14.0, top + 8.0),
		Vector2(left + 36.0, top + 11.0),
		Vector2(left + 33.0, top + 20.0),
		Vector2(left + 14.0, top + 18.0),
	])
	draw_colored_polygon(fly, cloth)
	var hem := PackedVector2Array([
		Vector2(left + 14.0, top + 18.0),
		Vector2(left + 33.0, top + 20.0),
		Vector2(left + 36.0, top + 30.0),
		Vector2(left + 14.0, top + 28.0),
	])
	draw_colored_polygon(hem, fold)
	draw_polyline(PackedVector2Array([
		fly[0], fly[1], fly[2], hem[2], hem[3], fly[0],
	]), pole, 1.5)
	draw_line(Vector2(left + 20.0, top + 12.0), Vector2(left + 22.0, top + 26.0), Color(1, 1, 1, 0.35 if open else 0.15), 1.5)


func _draw_banner(rect: Rect2, open: bool) -> void:
	var bar := Color("efe4c8") if open else Color("d5cec0")
	var iron := Color("2a3148") if open else Color("b7a48a")
	var cloth := Color("2f4f86") if open else Color("d5cec0")
	var hem := Color("1d355e") if open else Color("c8c2b6")
	var wash := Color(0.16, 0.28, 0.5, 0.32) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	var width := rect.size.x
	# A crossbar and a cloth wider than the flag's fly. No pole.
	draw_rect(Rect2(Vector2(left + 2.0, top + 14.0), Vector2(width - 4.0, 4.0)), iron)
	draw_rect(Rect2(Vector2(left + 3.0, top + 15.0), Vector2(width - 6.0, 2.0)), bar)
	draw_line(Vector2(left + 7.0, top + 18.0), Vector2(left + 6.0, top + 22.0), iron, 1.5)
	draw_line(Vector2(left + width - 7.0, top + 18.0), Vector2(left + width - 6.0, top + 22.0), iron, 1.5)
	var fly := PackedVector2Array([
		Vector2(left + 3.0, top + 22.0),
		Vector2(left + width - 3.0, top + 22.0),
		Vector2(left + width - 5.0, top + 32.0),
		Vector2(left + 5.0, top + 32.0),
	])
	draw_colored_polygon(fly, cloth)
	var fold := PackedVector2Array([
		Vector2(left + 5.0, top + 32.0),
		Vector2(left + width - 5.0, top + 32.0),
		Vector2(left + width * 0.64, top + 38.0),
		Vector2(left + width * 0.36, top + 38.0),
	])
	draw_colored_polygon(fold, hem)
	draw_polyline(PackedVector2Array([
		fly[0], fly[1], fly[2], fold[1], fold[2], fold[3], fold[0], fly[3], fly[0],
	]), iron, 1.5)


func _draw_pennant(rect: Rect2, open: bool) -> void:
	var staff := Color("5c3317") if open else Color("b7a48a")
	var fly := Color("b5522a") if open else Color("d5cec0")
	var edge := Color("6e3018") if open else Color("c8c2b6")
	var wash := Color(0.62, 0.28, 0.14, 0.32) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff and a small triangular fly. Not a crossbar, not a wide cloth, not a rectangle.
	draw_rect(Rect2(Vector2(left + 14.0, top + 18.0), Vector2(3.0, 16.0)), staff)
	var triangle := PackedVector2Array([
		Vector2(left + 17.0, top + 16.0),
		Vector2(left + 32.0, top + 22.0),
		Vector2(left + 17.0, top + 28.0),
	])
	draw_colored_polygon(triangle, fly)
	draw_polyline(PackedVector2Array([
		triangle[0], triangle[1], triangle[2], triangle[0],
	]), edge, 1.5)


func _draw_standard(rect: Rect2, open: bool) -> void:
	var staff := Color("f3efe4") if open else Color("d5cec0")
	var cloth := Color("2a2622") if open else Color("b7a48a")
	var edge := Color("1c1916") if open else Color("c8c2b6")
	var wash := Color(0.78, 0.74, 0.64, 0.34) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A tall pale staff and a small dark cloth. Not the pennant's short staff
	# and rust triangle, not the banner's crossbar and wide cloth, and not the
	# flag's red rectangle.
	draw_rect(Rect2(Vector2(left + 12.0, top + 3.0), Vector2(3.0, rect.size.y - 6.0)), staff)
	draw_circle(Vector2(left + 13.5, top + 3.0), 2.4, staff)
	var fly := PackedVector2Array([
		Vector2(left + 15.0, top + 6.0),
		Vector2(left + 28.0, top + 8.0),
		Vector2(left + 26.0, top + 16.0),
		Vector2(left + 15.0, top + 14.0),
	])
	draw_colored_polygon(fly, cloth)
	draw_polyline(PackedVector2Array([
		fly[0], fly[1], fly[2], fly[3], fly[0],
	]), edge, 1.5)


func _draw_jack(rect: Rect2, open: bool) -> void:
	var hoist := Color("f6f1e6") if open else Color("efe6d2")
	var cloth := Color("1a1714") if open else Color("3a342c")
	var edge := Color("0e0c0a") if open else Color("241f1a")
	var wash := Color(0.22, 0.2, 0.16, 0.34) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A small dark flag on a short pale hoist. Two convex halves, so the
	# swallowtail notch still fills. Not the standard's tall pale staff and
	# small dark cloth, not the pennant's short staff and rust triangle, not
	# the banner's crossbar and wide blue cloth, and not the flag's red rectangle.
	draw_rect(Rect2(Vector2(left + 14.0, top + 16.0), Vector2(3.0, 16.0)), hoist)
	draw_circle(Vector2(left + 15.5, top + 16.0), 2.2, hoist)
	var upper := PackedVector2Array([
		Vector2(left + 17.0, top + 14.0),
		Vector2(left + 34.0, top + 15.0),
		Vector2(left + 21.0, top + 20.0),
	])
	var lower := PackedVector2Array([
		Vector2(left + 17.0, top + 26.0),
		Vector2(left + 34.0, top + 25.0),
		Vector2(left + 21.0, top + 20.0),
	])
	draw_colored_polygon(upper, cloth)
	draw_colored_polygon(lower, cloth)
	draw_polyline(PackedVector2Array([
		upper[0], upper[1], upper[2], lower[1], lower[0], upper[0],
	]), edge, 1.5)


func _draw_chastel(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3a4a6a") if open else Color("b7a48a")
	var edge := Color("c8d4f0") if open else Color("8a8178")
	var wash := Color(0.23, 0.29, 0.42, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A small castle tower. Not the charity's standing figure.
	var cx := left + rect.size.x * 0.5
	draw_rect(Rect2(Vector2(cx - 8.0, top + 16.0), Vector2(16.0, 18.0)), cloth)
	draw_rect(Rect2(Vector2(cx - 10.0, top + 10.0), Vector2(5.0, 8.0)), edge)
	draw_rect(Rect2(Vector2(cx + 5.0, top + 10.0), Vector2(5.0, 8.0)), edge)
	draw_rect(Rect2(Vector2(cx - 2.0, top + 22.0), Vector2(4.0, 12.0)), wood)


func _draw_charity(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6a2a4a") if open else Color("b7a48a")
	var edge := Color("f0c8dc") if open else Color("8a8178")
	var wash := Color(0.42, 0.16, 0.29, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A standing figure with a child. Not the chaplet's wreath of leaves.
	var cx := left + rect.size.x * 0.46
	draw_circle(Vector2(cx, top + 12.0), 4.0, edge)
	draw_rect(Rect2(Vector2(cx - 5.0, top + 17.0), Vector2(10.0, 16.0)), cloth)
	draw_circle(Vector2(cx + 8.0, top + 22.0), 3.0, edge)
	draw_rect(Rect2(Vector2(left + 4.0, top + 8.0), Vector2(4.0, 4.0)), wood)


func _draw_chaplet(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6a3d2a") if open else Color("b7a48a")
	var edge := Color("f0d2b8") if open else Color("8a8178")
	var wash := Color(0.42, 0.24, 0.16, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A small wreath of leaves. Not the chausse's triangle from the lower corners.
	var cx := left + rect.size.x * 0.5
	var cy := top + rect.size.y * 0.52
	draw_arc(Vector2(cx, cy), 12.0, 0.0, TAU, 24, cloth, 3.0)
	for i in 6:
		var ang := float(i) * TAU / 6.0
		var leaf := Vector2(cx + cos(ang) * 12.0, cy + sin(ang) * 12.0)
		draw_circle(leaf, 3.0, edge)
	draw_rect(Rect2(Vector2(left + 4.0, top + 8.0), Vector2(4.0, 4.0)), wood)


func _draw_chausse(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3d4a8a") if open else Color("b7a48a")
	var edge := Color("d5d8f4") if open else Color("8a8178")
	var wash := Color(0.24, 0.29, 0.54, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A triangle from the lower corners meeting toward the top. Not the
	# chapé's triangle from the upper corners.
	var tip := Vector2(left + rect.size.x * 0.5, top + 8.0)
	var points := PackedVector2Array([
		Vector2(left + 6.0, top + 34.0),
		Vector2(left + rect.size.x - 6.0, top + 34.0),
		tip,
	])
	draw_colored_polygon(points, cloth)
	draw_polyline(PackedVector2Array([points[0], points[1], points[2], points[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 4.0, top + 8.0), Vector2(4.0, 4.0)), wood)


func _draw_chapé(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1e6e5a") if open else Color("b7a48a")
	var edge := Color("d4f4ea") if open else Color("8a8178")
	var wash := Color(0.12, 0.43, 0.35, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A triangle from the upper corners meeting toward the base. Not the
	# champagne's low horizontal band.
	var tip := Vector2(left + rect.size.x * 0.5, top + 34.0)
	var points := PackedVector2Array([
		Vector2(left + 6.0, top + 6.0),
		Vector2(left + rect.size.x - 6.0, top + 6.0),
		tip,
	])
	draw_colored_polygon(points, cloth)
	draw_polyline(PackedVector2Array([points[0], points[1], points[2], points[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 4.0, top + 8.0), Vector2(4.0, 4.0)), wood)


func _draw_champagne(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6e4a1e") if open else Color("b7a48a")
	var edge := Color("f6e4c2") if open else Color("8a8178")
	var wash := Color(0.43, 0.29, 0.12, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A low horizontal band along the base. Not the endors's narrow vertical
	# stripe, and not the humetty's short horizontal bar.
	var bar := Rect2(Vector2(left + 6.0, top + 30.0), Vector2(32.0, 6.0))
	draw_rect(bar, cloth)
	draw_polyline(PackedVector2Array([
		bar.position,
		bar.position + Vector2(bar.size.x, 0.0),
		bar.position + bar.size,
		bar.position + Vector2(0.0, bar.size.y),
		bar.position,
	]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 4.0, top + 8.0), Vector2(4.0, 4.0)), wood)


func _draw_endors(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("4a2a6a") if open else Color("b7a48a")
	var edge := Color("e8d4f4") if open else Color("8a8178")
	var wash := Color(0.29, 0.16, 0.40, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A narrow vertical stripe. Not the humetty's short horizontal bar, and
	# not the cottise's diagonal band.
	var bar := Rect2(Vector2(left + 21.0, top + 8.0), Vector2(6.0, 28.0))
	draw_rect(bar, cloth)
	draw_polyline(PackedVector2Array([
		bar.position,
		bar.position + Vector2(bar.size.x, 0.0),
		bar.position + bar.size,
		bar.position + Vector2(0.0, bar.size.y),
		bar.position,
	]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 8.0, top + 36.0), Vector2(4.0, 4.0)), wood)


func _draw_humetty(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3d4a22") if open else Color("b7a48a")
	var edge := Color("e4f0c8") if open else Color("8a8178")
	var wash := Color(0.24, 0.29, 0.13, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short horizontal bar that stops before the sides. Not the cottise's
	# diagonal band, and not the mascle's voided lozenge.
	var bar := Rect2(Vector2(left + 12.0, top + 16.0), Vector2(18.0, 8.0))
	draw_rect(bar, cloth)
	draw_polyline(PackedVector2Array([
		bar.position,
		bar.position + Vector2(bar.size.x, 0.0),
		bar.position + bar.size,
		bar.position + Vector2(0.0, bar.size.y),
		bar.position,
	]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 36.0, top + 36.0), Vector2(4.0, 4.0)), wood)


func _draw_cottise(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1a4a5c") if open else Color("b7a48a")
	var edge := Color("d0eef3") if open else Color("8a8178")
	var wash := Color(0.10, 0.29, 0.36, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A narrow diagonal band, the cottise. Not the mascle's voided lozenge,
	# not the fusil's solid lozenge, and not the gusset's corner triangle.
	var piece := PackedVector2Array([
		Vector2(left + 6.0, top + 8.0),
		Vector2(left + 14.0, top + 8.0),
		Vector2(left + 36.0, top + 34.0),
		Vector2(left + 28.0, top + 34.0),
	])
	draw_colored_polygon(piece, cloth)
	draw_polyline(PackedVector2Array([piece[0], piece[1], piece[2], piece[3], piece[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 4.0, top + 36.0), Vector2(4.0, 4.0)), wood)


func _draw_mascle(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6b2d5b") if open else Color("b7a48a")
	var edge := Color("f3d0e4") if open else Color("8a8178")
	var wash := Color(0.42, 0.18, 0.36, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A voided lozenge, a diamond with an open center.
	# Not the fusil's solid lozenge, not the gusset's corner triangle,
	# not the gore's two side triangles, and not the flanch's straight side pieces.
	var piece := PackedVector2Array([
		Vector2(left + 21.0, top + 3.0),
		Vector2(left + 33.0, top + 21.0),
		Vector2(left + 21.0, top + 39.0),
		Vector2(left + 9.0, top + 21.0),
	])
	var hole := PackedVector2Array([
		Vector2(left + 21.0, top + 12.0),
		Vector2(left + 27.0, top + 21.0),
		Vector2(left + 21.0, top + 30.0),
		Vector2(left + 15.0, top + 21.0),
	])
	draw_colored_polygon(piece, cloth)
	draw_colored_polygon(hole, wash)
	draw_polyline(PackedVector2Array([piece[0], piece[1], piece[2], piece[3], piece[0]]), edge, 1.5)
	draw_polyline(PackedVector2Array([hole[0], hole[1], hole[2], hole[3], hole[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 2.0, top + 30.0), Vector2(4.0, 4.0)), wood)


func _draw_fusil(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("0e6b5c") if open else Color("b7a48a")
	var edge := Color("c8f3ea") if open else Color("8a8178")
	var wash := Color(0.08, 0.42, 0.36, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A slender vertical lozenge. Not the gusset's corner triangle,
	# not the gore's two side triangles, not the flanch's straight side pieces,
	# not the bordure's outer border, not the flaunch's curved flanks,
	# not the tressure's double inner border, and not the orle's single inner border.
	var piece := PackedVector2Array([
		Vector2(left + 21.0, top + 4.0),
		Vector2(left + 30.0, top + 21.0),
		Vector2(left + 21.0, top + 38.0),
		Vector2(left + 12.0, top + 21.0),
	])
	draw_colored_polygon(piece, cloth)
	draw_polyline(PackedVector2Array([piece[0], piece[1], piece[2], piece[3], piece[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 4.0, top + 4.0), Vector2(5.0, 5.0)), wood)


func _draw_gusset(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1f4e79") if open else Color("b7a48a")
	var edge := Color("c5d8f0") if open else Color("8a8178")
	var wash := Color(0.12, 0.31, 0.47, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# One triangle cut from the lower hoist corner.
	# Not the gore's two side triangles, not the flanch's straight side pieces,
	# not the bordure's outer border, not the flaunch's curved flanks,
	# not the tressure's double inner border, not the orle's single inner border,
	# not the saltire's diagonal cross, not the chief's top band,
	# not the fess's middle band, not the pile's triangular heap,
	# and not the gyron's wedge.
	var piece := PackedVector2Array([
		Vector2(left + 4.0, top + 18.0),
		Vector2(left + 4.0, top + 36.0),
		Vector2(left + 24.0, top + 36.0),
	])
	draw_colored_polygon(piece, cloth)
	draw_polyline(PackedVector2Array([piece[0], piece[1], piece[2], piece[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 28.0, top + 8.0), Vector2(6.0, 6.0)), wood)


func _draw_gore(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("8a4b1f") if open else Color("b7a48a")
	var edge := Color("f6d7b8") if open else Color("8a8178")
	var wash := Color(0.54, 0.29, 0.12, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# Two side triangles, one cut from each flank toward the base.
	# Not the flanch's straight side pieces, not the bordure's outer border,
	# not the flaunch's curved flanks, not the tressure's double inner border,
	# not the orle's single inner border, not the saltire's diagonal cross,
	# not the chief's top band, not the fess's middle band, not the pile's
	# triangular heap, and not the gyron's wedge.
	var hoist := PackedVector2Array([
		Vector2(left + 4.0, top + 8.0),
		Vector2(left + 4.0, top + 34.0),
		Vector2(left + 16.0, top + 34.0),
	])
	var fly := PackedVector2Array([
		Vector2(left + 38.0, top + 8.0),
		Vector2(left + 38.0, top + 34.0),
		Vector2(left + 26.0, top + 34.0),
	])
	draw_colored_polygon(hoist, cloth)
	draw_colored_polygon(fly, cloth)
	draw_polyline(PackedVector2Array([hoist[0], hoist[1], hoist[2], hoist[0]]), edge, 1.5)
	draw_polyline(PackedVector2Array([fly[0], fly[1], fly[2], fly[0]]), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_flanch(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("2e6a4f") if open else Color("b7a48a")
	var edge := Color("d4f0e2") if open else Color("8a8178")
	var wash := Color(0.18, 0.42, 0.31, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# Two straight side pieces, one on each flank of the shield.
	# Not the bordure's outer border, not the flaunch's curved flanks,
	# not the tressure's double inner border, not the orle's single inner border,
	# not the saltire's diagonal cross, not the chief's top band, not the fess's
	# middle band, not the pile's triangular heap, and not the gyron's wedge.
	draw_rect(Rect2(Vector2(left + 3.0, top + 6.0), Vector2(7.0, 30.0)), cloth)
	draw_rect(Rect2(Vector2(left + 32.0, top + 6.0), Vector2(7.0, 30.0)), cloth)
	draw_rect(Rect2(Vector2(left + 3.0, top + 6.0), Vector2(7.0, 30.0)), edge, false, 1.5)
	draw_rect(Rect2(Vector2(left + 32.0, top + 6.0), Vector2(7.0, 30.0)), edge, false, 1.5)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_bordure(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6e3a5a") if open else Color("b7a48a")
	var edge := Color("f0d5e4") if open else Color("8a8178")
	var wash := Color(0.43, 0.23, 0.35, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# An outer border at the cell edge.
	# Not the flaunch's curved flanks, not the tressure's double inner border,
	# not the orle's single inner border, not the saltire's diagonal cross,
	# not the chief's top band, not the fess's middle band, not the pile's
	# triangular heap, and not the gyron's wedge.
	var frame := Rect2(Vector2(left + 1.0, top + 1.0), Vector2(40.0, 40.0))
	draw_rect(frame, cloth, false, 3.0)
	draw_rect(frame.grow(-3.0), edge, false, 1.5)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_flaunch(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3a5a6e") if open else Color("b7a48a")
	var edge := Color("d5e4ee") if open else Color("8a8178")
	var wash := Color(0.23, 0.35, 0.43, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A pair of curved flanks, one on each side of the shield.
	# Not the tressure's double inner border, not the orle's single inner border,
	# not the saltire's diagonal cross, not the chief's top band, not the fess's
	# middle band, not the pile's triangular heap, and not the gyron's wedge.
	var flank_l := PackedVector2Array([
		Vector2(left + 4.0, top + 4.0),
		Vector2(left + 16.0, top + 21.0),
		Vector2(left + 4.0, top + 38.0),
	])
	var flank_r := PackedVector2Array([
		Vector2(left + 38.0, top + 4.0),
		Vector2(left + 26.0, top + 21.0),
		Vector2(left + 38.0, top + 38.0),
	])
	draw_polyline(flank_l, cloth, 3.0, true)
	draw_polyline(flank_r, edge, 2.5, true)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_tressure(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6b3f2a") if open else Color("b7a48a")
	var edge := Color("f0dcc8") if open else Color("8a8178")
	var wash := Color(0.42, 0.25, 0.16, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A narrow double inner border, two frames inset from the shield edge.
	# Not the orle's single inner border, not the saltire's diagonal cross,
	# not the chief's top band, not the fess's middle band, not the pile's
	# triangular heap, and not the gyron's wedge.
	var outer := Rect2(Vector2(left + 5.0, top + 5.0), Vector2(32.0, 32.0))
	var inner := Rect2(Vector2(left + 11.0, top + 11.0), Vector2(20.0, 20.0))
	draw_rect(outer, cloth, false, 2.0)
	draw_rect(inner, edge, false, 1.5)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_orle(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("5a3d6e") if open else Color("b7a48a")
	var edge := Color("ead6f2") if open else Color("8a8178")
	var wash := Color(0.35, 0.24, 0.43, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# An inner border following the shield edge. Not the saltire's diagonal
	# cross, not the chief's top band, not the fess's middle band, not the
	# pile's triangular heap, and not the gyron's wedge.
	var frame := Rect2(Vector2(left + 8.0, top + 8.0), Vector2(26.0, 26.0))
	draw_rect(frame, cloth, false, 3.0)
	draw_rect(frame.grow(-3.0), edge, false, 1.5)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_saltire(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1f6b4a") if open else Color("b7a48a")
	var edge := Color("d7f5e4") if open else Color("8a8178")
	var wash := Color(0.12, 0.42, 0.29, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A diagonal cross. Not the chief's top band, not the fess's middle band,
	# not the pile's triangular heap, and not the gyron's wedge.
	draw_line(Vector2(left + 6.0, top + 6.0), Vector2(left + 36.0, top + 36.0), cloth, 4.0)
	draw_line(Vector2(left + 36.0, top + 6.0), Vector2(left + 6.0, top + 36.0), cloth, 4.0)
	draw_line(Vector2(left + 6.0, top + 6.0), Vector2(left + 36.0, top + 36.0), edge, 1.5)
	draw_line(Vector2(left + 36.0, top + 6.0), Vector2(left + 6.0, top + 36.0), edge, 1.5)
	draw_rect(Rect2(Vector2(left + 18.0, top + 18.0), Vector2(6.0, 6.0)), wood)


func _draw_chief(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("7a2e24") if open else Color("b7a48a")
	var edge := Color("f3d6c4") if open else Color("8a8178")
	var wash := Color(0.48, 0.18, 0.14, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A horizontal heraldic band across the top of the shield.
	# Not the fess's middle band, not the pile's triangular heap, and not the gyron's wedge.
	var band := Rect2(Vector2(left + 4.0, top + 3.0), Vector2(34.0, 8.0))
	draw_rect(band, cloth)
	draw_rect(band, wood, false, 1.5)
	draw_line(Vector2(left + 4.0, top + 7.0), Vector2(left + 38.0, top + 7.0), edge, 1.5)


func _draw_fess(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1f4d6e") if open else Color("b7a48a")
	var tip := Color("e8f4ff") if open else Color("8a8178")
	var wash := Color(0.12, 0.30, 0.43, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A horizontal heraldic band across the middle, with a small point at its center.
	# Not the pile's triangular heap, not the gyron's wedge, and not the pennoncel's lance pennon.
	var band := Rect2(Vector2(left + 6.0, top + 16.0), Vector2(30.0, 10.0))
	draw_rect(band, cloth)
	draw_rect(band, wood, false, 1.5)
	var point := PackedVector2Array([
		Vector2(left + 18.0, top + 12.0),
		Vector2(left + 24.0, top + 21.0),
		Vector2(left + 18.0, top + 30.0),
	])
	draw_colored_polygon(point, tip)
	draw_polyline(PackedVector2Array([point[0], point[1], point[2], point[0]]), wood, 1.5)


func _draw_pile(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("4a3f28") if open else Color("b7a48a")
	var crown := Color("f2d36b") if open else Color("8a8178")
	var wash := Color(0.29, 0.25, 0.16, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A downward triangular heap with a small crown on the peak. Not the gyron's
	# wedge, not the pennoncel's lance pennon, and not the swallowtail's forked fly.
	var heap := PackedVector2Array([
		Vector2(left + 8.0, top + 14.0),
		Vector2(left + 34.0, top + 14.0),
		Vector2(left + 21.0, top + 32.0),
	])
	draw_colored_polygon(heap, cloth)
	draw_polyline(PackedVector2Array([
		heap[0], heap[1], heap[2], heap[0],
	]), wood, 1.5)
	draw_line(Vector2(left + 16.0, top + 14.0), Vector2(left + 16.0, top + 8.0), crown, 1.5)
	draw_line(Vector2(left + 21.0, top + 14.0), Vector2(left + 21.0, top + 6.0), crown, 1.5)
	draw_line(Vector2(left + 26.0, top + 14.0), Vector2(left + 26.0, top + 8.0), crown, 1.5)
	draw_line(Vector2(left + 16.0, top + 8.0), Vector2(left + 26.0, top + 8.0), crown, 1.5)


func _draw_gyron(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6b3a4a") if open else Color("b7a48a")
	var plume := Color("f4e1a8") if open else Color("8a8178")
	var wash := Color(0.42, 0.22, 0.28, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A triangular heraldic wedge with a plume at the hoist. Not the pennoncel's
	# lance pennon, not the swallowtail's forked fly, and not the burgee's two dark tails.
	draw_rect(Rect2(Vector2(left + 8.0, top + 8.0), Vector2(3.0, 24.0)), wood)
	var wedge := PackedVector2Array([
		Vector2(left + 11.0, top + 10.0),
		Vector2(left + 34.0, top + 20.0),
		Vector2(left + 11.0, top + 30.0),
	])
	draw_colored_polygon(wedge, cloth)
	draw_line(Vector2(left + 9.0, top + 4.0), Vector2(left + 9.0, top + 10.0), plume, 1.5)
	draw_circle(Vector2(left + 9.0, top + 4.0), 2.2, plume)


func _draw_pennoncel(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3d5a80") if open else Color("b7a48a")
	var crest := Color("e6b35a") if open else Color("8a8178")
	var wash := Color(0.18, 0.28, 0.40, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A narrow lance pennon with a crest on the hoist. Not the swallowtail's
	# forked fly, not the burgee's two dark tails, and not the banderole's ribbon.
	draw_rect(Rect2(Vector2(left + 8.0, top + 8.0), Vector2(3.0, 24.0)), wood)
	var fly := PackedVector2Array([
		Vector2(left + 11.0, top + 10.0),
		Vector2(left + 30.0, top + 14.0),
		Vector2(left + 34.0, top + 17.0),
		Vector2(left + 30.0, top + 20.0),
		Vector2(left + 11.0, top + 24.0),
	])
	draw_colored_polygon(fly, cloth)
	draw_line(Vector2(left + 9.0, top + 6.0), Vector2(left + 9.0, top + 10.0), crest, 1.5)
	draw_line(Vector2(left + 6.0, top + 7.0), Vector2(left + 12.0, top + 7.0), crest, 1.5)
	draw_circle(Vector2(left + 9.0, top + 6.0), 1.8, crest)


func _draw_swallowtail(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("245c48") if open else Color("b7a48a")
	var braid := Color("f0d48a") if open else Color("8a8178")
	var wash := Color(0.14, 0.36, 0.28, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A forked fly with a braid on the hoist. Not the burgee's two dark tails
	# on a pale cloth, and not the banderole's long ribbon.
	draw_rect(Rect2(Vector2(left + 7.0, top + 6.0), Vector2(3.0, 26.0)), wood)
	var fly := PackedVector2Array([
		Vector2(left + 10.0, top + 8.0),
		Vector2(left + 28.0, top + 8.0),
		Vector2(left + 34.0, top + 12.0),
		Vector2(left + 24.0, top + 16.0),
		Vector2(left + 34.0, top + 22.0),
		Vector2(left + 28.0, top + 26.0),
		Vector2(left + 10.0, top + 26.0),
	])
	draw_colored_polygon(fly, cloth)
	draw_line(Vector2(left + 8.0, top + 10.0), Vector2(left + 14.0, top + 18.0), braid, 1.5)
	draw_line(Vector2(left + 8.0, top + 18.0), Vector2(left + 14.0, top + 10.0), braid, 1.5)
	draw_circle(Vector2(left + 8.0, top + 8.0), 1.6, braid)


func _draw_banderole(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6a3048") if open else Color("b7a48a")
	var cord := Color("f4e6c8") if open else Color("8a8178")
	var wash := Color(0.42, 0.19, 0.28, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A long narrow ribbon on one staff, with a cord wrapped around the hoist.
	# No peaked canopy, no tuft cluster, no fly-corner tassel, and no row of loose threads.
	draw_rect(Rect2(Vector2(left + 8.0, top + 4.0), Vector2(3.0, 28.0)), wood)
	draw_rect(Rect2(Vector2(left + 11.0, top + 8.0), Vector2(22.0, 5.0)), cloth)
	draw_line(Vector2(left + 8.0, top + 10.0), Vector2(left + 14.0, top + 16.0), cord, 1.5)
	draw_line(Vector2(left + 8.0, top + 16.0), Vector2(left + 14.0, top + 10.0), cord, 1.5)
	draw_circle(Vector2(left + 8.0, top + 6.0), 1.8, cord)


func _draw_pavilion(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("16324a") if open else Color("b7a48a")
	var tuft := Color("e0a070") if open else Color("8a8178")
	var wash := Color(0.09, 0.20, 0.29, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A peaked canopy on two short poles, with a tuft at the peak.
	# No fly-corner tassel, no crossbar, and no row of loose threads. Distinct from the banneret and from the colour.
	draw_rect(Rect2(Vector2(left + 8.0, top + 16.0), Vector2(3.0, 16.0)), wood)
	draw_rect(Rect2(Vector2(left + 28.0, top + 16.0), Vector2(3.0, 16.0)), wood)
	var canopy := PackedVector2Array([
		Vector2(left + 6.0, top + 18.0),
		Vector2(left + 19.5, top + 6.0),
		Vector2(left + 33.0, top + 18.0),
	])
	draw_colored_polygon(canopy, cloth)
	draw_line(Vector2(left + 19.5, top + 6.0), Vector2(left + 19.5, top + 2.0), tuft, 1.5)
	draw_circle(Vector2(left + 17.5, top + 2.5), 1.6, tuft)
	draw_circle(Vector2(left + 21.5, top + 2.5), 1.6, tuft)
	draw_circle(Vector2(left + 19.5, top + 1.2), 1.6, tuft)


func _draw_banneret(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1f4a3a") if open else Color("b7a48a")
	var tassel := Color("d07050") if open else Color("8a8178")
	var wash := Color(0.12, 0.29, 0.23, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff, one cloth, and a single tassel at the fly corner.
	# No crossbar, no second cloth, and no row of loose threads. Distinct from the colour and from the gonfanon.
	draw_rect(Rect2(Vector2(left + 8.0, top + 8.0), Vector2(3.0, 22.0)), wood)
	draw_rect(Rect2(Vector2(left + 11.0, top + 10.0), Vector2(18.0, 12.0)), cloth)
	draw_line(Vector2(left + 29.0, top + 22.0), Vector2(left + 29.0, top + 28.0), tassel, 1.5)
	draw_circle(Vector2(left + 29.0, top + 30.0), 2.2, tassel)


func _draw_colour(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("4a3a1f") if open else Color("b7a48a")
	var thread := Color("e0c070") if open else Color("8a8178")
	var wash := Color(0.29, 0.23, 0.12, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff and one cloth with loose threads along the lower edge.
	# No crossbar and no second cloth. Distinct from the gonfanon and from the vexillum's square.
	draw_rect(Rect2(Vector2(left + 8.0, top + 8.0), Vector2(3.0, 24.0)), wood)
	draw_rect(Rect2(Vector2(left + 11.0, top + 10.0), Vector2(20.0, 14.0)), cloth)
	for i in 5:
		var x := left + 13.0 + float(i) * 3.5
		draw_line(Vector2(x, top + 24.0), Vector2(x, top + 29.0), thread, 1.5)


func _draw_gonfanon(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3f2f5a") if open else Color("b7a48a")
	var hem := Color("f4efe6") if open else Color("8a8178")
	var wash := Color(0.25, 0.18, 0.35, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff, a crossbar, and two short cloths hanging from it.
	# No trailing tail and no crossed cords. Distinct from the ancient.
	draw_rect(Rect2(Vector2(left + 18.0, top + 10.0), Vector2(3.0, 18.0)), wood)
	draw_rect(Rect2(Vector2(left + 8.0, top + 12.0), Vector2(24.0, 3.0)), wood)
	draw_rect(Rect2(Vector2(left + 9.0, top + 15.0), Vector2(9.0, 12.0)), cloth)
	draw_rect(Rect2(Vector2(left + 20.0, top + 15.0), Vector2(9.0, 12.0)), cloth)
	draw_line(Vector2(left + 10.0, top + 27.0), Vector2(left + 17.0, top + 27.0), hem, 1.5)
	draw_line(Vector2(left + 21.0, top + 27.0), Vector2(left + 28.0, top + 27.0), hem, 1.5)


func _draw_ancient(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("4a2f3a") if open else Color("b7a48a")
	var tail := Color("f4efe6") if open else Color("8a8178")
	var wash := Color(0.29, 0.18, 0.23, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff and a small cloth with a long trailing tail.
	# No crossed cords and no gathered hem. Distinct from the wheft's laced
	# cloth, the pendant's stopped cloth, the bannerol's bent cloth, and the
	# streamer's rolled cloth.
	draw_rect(Rect2(Vector2(left + 16.0, top + 12.0), Vector2(3.0, 16.0)), wood)
	draw_rect(Rect2(Vector2(left + 10.0, top + 16.0), Vector2(12.0, 8.0)), cloth)
	draw_line(Vector2(left + 22.0, top + 20.0), Vector2(left + 34.0, top + 32.0), tail, 1.5)


func _draw_wheft(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("3d5a40") if open else Color("b7a48a")
	var lace := Color("f4efe6") if open else Color("8a8178")
	var wash := Color(0.24, 0.35, 0.25, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff and a small cloth laced shut with crossed cords.
	# No gathered hem and no bent angle. Distinct from the pendant's stopped
	# cloth, the bannerol's bent cloth, the streamer's rolled cloth, the
	# signum's discs and spear, the cornet's long tapering fly, the labarum's
	# purple cloth, the vexillum's fringed square, the oriflamme's flame, the
	# gonfalon's hanging cloth, the pennon's taper, the fanion's square, and
	# the guidon's fork.
	draw_rect(Rect2(Vector2(left + 18.0, top + 14.0), Vector2(3.0, 18.0)), wood)
	draw_rect(Rect2(Vector2(left + 11.0, top + 22.0), Vector2(16.0, 12.0)), cloth)
	draw_line(Vector2(left + 12.0, top + 23.0), Vector2(left + 26.0, top + 33.0), lace, 1.5)
	draw_line(Vector2(left + 26.0, top + 23.0), Vector2(left + 12.0, top + 33.0), lace, 1.5)


func _draw_pendant(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("2f4a6e") if open else Color("b7a48a")
	var cord := Color("f4efe6") if open else Color("8a8178")
	var wash := Color(0.18, 0.29, 0.43, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff and a small cloth stopped with a cord so it cannot fly.
	# No roll and no bent angle. Distinct from the bannerol's bent cloth, the
	# streamer's rolled cloth, the signum's discs and spear, the cornet's long
	# tapering fly, the labarum's purple cloth, the vexillum's fringed square,
	# the oriflamme's flame, the gonfalon's hanging cloth, the pennon's taper,
	# the fanion's square, and the guidon's fork.
	draw_rect(Rect2(Vector2(left + 18.0, top + 16.0), Vector2(3.0, 16.0)), wood)
	draw_rect(Rect2(Vector2(left + 12.0, top + 30.0), Vector2(15.0, 8.0)), cloth)
	draw_line(Vector2(left + 12.0, top + 30.0), Vector2(left + 27.0, top + 30.0), cord, 1.5)
	draw_circle(Vector2(left + 19.5, top + 36.0), 2.4, cord)


func _draw_bannerol(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6e2f4a") if open else Color("b7a48a")
	var edge := Color("f4efe6") if open else Color("8a8178")
	var wash := Color(0.43, 0.18, 0.29, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A short staff and a cloth bent once at a sharp angle. No roll, no discs,
	# and no hanging fly. Distinct from the streamer's rolled cloth, the
	# signum's discs and spear, the cornet's long tapering fly, the labarum's
	# purple cloth, the vexillum's fringed square, the oriflamme's flame, the
	# gonfalon's hanging cloth, the pennon's taper, the fanion's square, and
	# the guidon's fork.
	draw_rect(Rect2(Vector2(left + 8.0, top + 30.0), Vector2(3.0, 8.0)), wood)
	var cloth_bend := PackedVector2Array([
		Vector2(left + 11.0, top + 32.0),
		Vector2(left + 24.0, top + 18.0),
		Vector2(left + 36.0, top + 32.0),
		Vector2(left + 32.0, top + 34.0),
		Vector2(left + 24.0, top + 24.0),
		Vector2(left + 15.0, top + 34.0),
	])
	draw_colored_polygon(cloth_bend, cloth)
	draw_polyline(PackedVector2Array([
		cloth_bend[0], cloth_bend[1], cloth_bend[2], cloth_bend[3], cloth_bend[4], cloth_bend[5], cloth_bend[0],
	]), edge, 1.5)


func _draw_streamer(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("1f6f78") if open else Color("b7a48a")
	var end := Color("f4efe6") if open else Color("8a8178")
	var wash := Color(0.12, 0.44, 0.47, 0.22) if open else Color(0.35, 0.32, 0.28, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A cloth rolled around a short staff. No discs, no spear, and no hanging
	# fly. Distinct from the signum's staff and discs, the labarum's purple
	# cloth, the vexillum's fringed square, the cornet's long tapering fly,
	# the oriflamme's flame, the gonfalon's hanging cloth, the pennon's taper,
	# the fanion's square, and the guidon's fork.
	draw_rect(Rect2(Vector2(left + 6.0, top + 28.0), Vector2(3.0, 10.0)), wood)
	draw_rect(Rect2(Vector2(left + 9.0, top + 22.0), Vector2(22.0, 12.0)), cloth)
	draw_circle(Vector2(left + 10.0, top + 28.0), 6.0, cloth)
	draw_circle(Vector2(left + 30.0, top + 28.0), 6.0, cloth)
	draw_circle(Vector2(left + 10.0, top + 28.0), 2.2, end)
	draw_circle(Vector2(left + 30.0, top + 28.0), 2.2, end)
	draw_rect(Rect2(Vector2(left + 14.0, top + 26.0), Vector2(12.0, 2.0)), end)


func _draw_signum(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var bronze := Color("c47a2a") if open else Color("b7a48a")
	var tip := Color("f0c14a") if open else Color("8a8178")
	var wash := Color(0.72, 0.48, 0.22, 0.22) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A staff with three discs and a spear tip. No cloth and no crossbar.
	# Distinct from the labarum's purple cloth and wreath, the vexillum's
	# fringed square, the oriflamme's flame, the gonfalon's hanging cloth,
	# the pennon's taper, the fanion's square, and the guidon's fork.
	var spear := PackedVector2Array([
		Vector2(left + 20.5, top + 6.0),
		Vector2(left + 25.0, top + 14.0),
		Vector2(left + 16.0, top + 14.0),
	])
	draw_colored_polygon(spear, tip)
	draw_rect(Rect2(Vector2(left + 19.0, top + 14.0), Vector2(3.0, 24.0)), wood)
	for dy in [18.0, 26.0, 34.0]:
		draw_circle(Vector2(left + 20.5, top + dy), 4.4, bronze)
		draw_circle(Vector2(left + 20.5, top + dy), 2.0, wood)


func _draw_labarum(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("6e3a6e") if open else Color("c4b0c8")
	var wreath := Color("c4a36a") if open else Color("8a8178")
	var wash := Color(0.45, 0.28, 0.55, 0.28) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A tall purple cloth hung from a long crossbar, with a gold wreath where the
	# staff meets the bar and the staff continuing down the cloth. Not the
	# vexillum's fringed square, not the oriflamme's flame, not the gonfalon's
	# hanging cloth, not the pennon's taper, not the fanion's square, and not the
	# guidon's fork.
	draw_circle(Vector2(left + 20.5, top + 8.0), 4.2, wreath)
	draw_circle(Vector2(left + 20.5, top + 8.0), 2.2, wash)
	draw_rect(Rect2(Vector2(left + 7.0, top + 14.0), Vector2(28.0, 3.0)), wood)
	draw_rect(Rect2(Vector2(left + 12.0, top + 17.0), Vector2(18.0, 20.0)), cloth)
	draw_rect(Rect2(Vector2(left + 12.0, top + 17.0), Vector2(18.0, 20.0)), wood, false, 1.5)
	draw_rect(Rect2(Vector2(left + 19.0, top + 12.0), Vector2(3.0, 25.0)), wood)


func _draw_vexillum(rect: Rect2, open: bool) -> void:
	var wood := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("f6ead4") if open else Color("e4ddd0")
	var fringe := Color("6e3a28") if open else Color("8a8178")
	var wash := Color(0.93, 0.84, 0.68, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A square cloth with a fringe, hung from a short crossbar. The staff
	# continues above the bar. Drawn low so the countdown does not cover the
	# north row. Not the oriflamme's flame, not the gonfalon's hanging cloth,
	# not the pennon's taper, not the fanion's square on a staff, and not the
	# guidon's fork.
	draw_rect(Rect2(Vector2(left + 19.0, top + 8.0), Vector2(3.0, 10.0)), wood)
	draw_rect(Rect2(Vector2(left + 11.0, top + 16.0), Vector2(20.0, 3.0)), wood)
	draw_rect(Rect2(Vector2(left + 13.0, top + 19.0), Vector2(16.0, 14.0)), cloth)
	draw_rect(Rect2(Vector2(left + 13.0, top + 19.0), Vector2(16.0, 14.0)), wood, false, 1.5)
	for i in 5:
		var fx := left + 14.0 + float(i) * 3.2
		draw_line(Vector2(fx, top + 33.0), Vector2(fx, top + 38.0), fringe, 1.4)


func _draw_oriflamme(rect: Rect2, open: bool) -> void:
	var edge := Color("6e5430") if open else Color("8a8178")
	var cloth := Color("f8f1dc") if open else Color("e4ddd0")
	var wash := Color(0.98, 0.93, 0.78, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A long pale flame-shaped cloth. Drawn low so the countdown does not cover
	# the north row. Not the gonfalon's hanging cloth on a crossbar, not the
	# pennon's tapering fly, not the fanion's square, and not the guidon's fork.
	var flame := PackedVector2Array([
		Vector2(left + 20.0, top + 14.0),
		Vector2(left + 30.0, top + 24.0),
		Vector2(left + 25.0, top + 30.0),
		Vector2(left + 28.0, top + 36.0),
		Vector2(left + 20.0, top + 32.0),
		Vector2(left + 12.0, top + 36.0),
		Vector2(left + 15.0, top + 30.0),
		Vector2(left + 10.0, top + 24.0),
	])
	draw_colored_polygon(flame, cloth)
	draw_polyline(PackedVector2Array([
		flame[0], flame[1], flame[2], flame[3], flame[4], flame[5], flame[6], flame[7], flame[0],
	]), edge, 1.5)


func _draw_gonfalon(rect: Rect2, open: bool) -> void:
	var bar := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("f7f1df") if open else Color("e4ddd0")
	var wash := Color(0.96, 0.92, 0.82, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A long pale cloth hanging from a short crossbar. Drawn low so the countdown
	# does not cover the north row. Not the pennon's tapering fly, not the
	# fanion's square, and not the guidon's fork.
	draw_rect(Rect2(Vector2(left + 8.0, top + 16.0), Vector2(20.0, 3.0)), bar)
	draw_rect(Rect2(Vector2(left + 12.0, top + 19.0), Vector2(12.0, 18.0)), cloth)
	draw_rect(Rect2(Vector2(left + 12.0, top + 19.0), Vector2(12.0, 18.0)), bar, false, 1.5)


func _draw_pennon(rect: Rect2, open: bool) -> void:
	var staff := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("f7f3e6") if open else Color("e4ddd0")
	var stripe := Color("6e5430") if open else Color("8a8178")
	var wash := Color(0.95, 0.9, 0.74, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A long narrow pale fly that tapers to one point, on a short dark staff.
	# Drawn low so the countdown does not cover the north row. Not the fanion's
	# square cloth, not the guidon's fork, not the cornet's streamer, not the
	# burgee's swallowtail, and not the pennant's small rust triangle.
	draw_rect(Rect2(Vector2(left + 6.0, top + 22.0), Vector2(3.0, 12.0)), staff)
	var fly := PackedVector2Array([
		Vector2(left + 9.0, top + 22.0),
		Vector2(left + 9.0, top + 32.0),
		Vector2(left + 36.0, top + 27.0),
	])
	draw_colored_polygon(fly, cloth)
	draw_polyline(PackedVector2Array([
		fly[0], fly[1], fly[2], fly[0],
	]), staff, 1.5)
	draw_line(Vector2(left + 9.0, top + 27.0), Vector2(left + 34.0, top + 27.0), stripe, 1.5)


func _draw_fanion(rect: Rect2, open: bool) -> void:
	var staff := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("f6f1e4") if open else Color("e4ddd0")
	var wash := Color(0.97, 0.94, 0.86, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A small square pale cloth on a short dark staff. Drawn low so the
	# countdown does not cover the north row. Not the guidon's forked pale
	# cloth, not the cornet's long pale streamer, not the burgee's swallowtail,
	# and not the pennant's triangle.
	draw_rect(Rect2(Vector2(left + 8.0, top + 20.0), Vector2(3.0, 14.0)), staff)
	draw_rect(Rect2(Vector2(left + 11.0, top + 20.0), Vector2(12.0, 12.0)), cloth)
	draw_rect(Rect2(Vector2(left + 11.0, top + 20.0), Vector2(12.0, 12.0)), staff, false, 1.5)


func _draw_guidon(rect: Rect2, open: bool) -> void:
	var head := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("f3ead6") if open else Color("e4ddd0")
	var wash := Color(0.96, 0.91, 0.78, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A forked pale cloth with a dark head. The fork ends short of the
	# cornet's long streamer. Drawn low so the countdown does not cover the
	# north row. Not the burgee's swallowtail, two dark tails on a pale cloth,
	# and not the cornet's single pale point on a dark hoist.
	draw_rect(Rect2(Vector2(left + 5.0, top + 20.0), Vector2(8.0, 14.0)), head)
	var fork := PackedVector2Array([
		Vector2(left + 13.0, top + 20.0),
		Vector2(left + 28.0, top + 18.0),
		Vector2(left + 20.0, top + 27.0),
		Vector2(left + 28.0, top + 36.0),
		Vector2(left + 13.0, top + 34.0),
	])
	draw_colored_polygon(fork, cloth)
	draw_polyline(PackedVector2Array([
		fork[0], fork[1], fork[2], fork[3], fork[4], fork[0],
	]), head, 1.5)


func _draw_cornet(rect: Rect2, open: bool) -> void:
	var hoist := Color("1a1612") if open else Color("8a8178")
	var cloth := Color("f7f1e2") if open else Color("e4ddd0")
	var wash := Color(0.97, 0.93, 0.84, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A long pale streamer with a dark hoist. The cloth runs across the cell
	# and tapers to a point. Drawn low so the countdown does not cover the
	# north row. Not the burgee's swallowtail, two dark tails on a pale cloth,
	# and not the ensign's small pale flag with a dark fly.
	draw_rect(Rect2(Vector2(left + 3.0, top + 20.0), Vector2(5.0, 16.0)), hoist)
	var streamer := PackedVector2Array([
		Vector2(left + 8.0, top + 22.0),
		Vector2(left + 38.0, top + 27.0),
		Vector2(left + 8.0, top + 34.0),
	])
	draw_colored_polygon(streamer, cloth)
	draw_polyline(PackedVector2Array([
		streamer[0], streamer[1], streamer[2], streamer[0],
	]), hoist, 1.5)


func _draw_burgee(rect: Rect2, open: bool) -> void:
	var staff := Color("3e3428") if open else Color("b7a48a")
	var cloth := Color("f4efe4") if open else Color("e4ddd0")
	var tail := Color("1a1612") if open else Color("8a8178")
	var wash := Color(0.95, 0.9, 0.78, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A swallowtail: pale cloth and two dark tails, with the notch left open.
	# Drawn low in the cell so the countdown does not cover the north row.
	# Not the ensign's small pale flag with one dark fly, and not the
	# pennant's single triangle.
	draw_rect(Rect2(Vector2(left + 6.0, top + 19.0), Vector2(3.0, 15.0)), staff)
	var body := PackedVector2Array([
		Vector2(left + 9.0, top + 19.0),
		Vector2(left + 22.0, top + 19.0),
		Vector2(left + 22.0, top + 33.0),
		Vector2(left + 9.0, top + 33.0),
	])
	draw_colored_polygon(body, cloth)
	var upper := PackedVector2Array([
		Vector2(left + 22.0, top + 19.0),
		Vector2(left + 37.0, top + 16.0),
		Vector2(left + 22.0, top + 24.0),
	])
	var lower := PackedVector2Array([
		Vector2(left + 22.0, top + 33.0),
		Vector2(left + 37.0, top + 36.0),
		Vector2(left + 22.0, top + 28.0),
	])
	draw_colored_polygon(upper, tail)
	draw_colored_polygon(lower, tail)
	draw_polyline(PackedVector2Array([
		body[0], body[1], upper[1], upper[2], lower[2], lower[1], lower[0], body[3], body[0],
	]), staff, 1.5)


func _draw_ensign(rect: Rect2, open: bool) -> void:
	var staff := Color("4a4034") if open else Color("b7a48a")
	var cloth := Color("f6f1e4") if open else Color("e4ddd0")
	var fly := Color("241f1a") if open else Color("8a8178")
	var wash := Color(0.93, 0.88, 0.74, 0.42) if open else Color(0.45, 0.32, 0.22, 0.12)
	draw_rect(rect, wash)
	var left := rect.position.x
	var top := rect.position.y
	# A small pale flag with a dark fly, low in the cell so the countdown does
	# not cover it. Not the jack's small dark flag and short pale hoist, not
	# the standard's tall pale staff and small dark cloth, not the pennant's
	# short staff and rust triangle, not the banner's crossbar and wider blue
	# cloth, and not the flag's red rectangle.
	draw_rect(Rect2(Vector2(left + 8.0, top + 20.0), Vector2(3.0, 14.0)), staff)
	var pale := PackedVector2Array([
		Vector2(left + 11.0, top + 18.0),
		Vector2(left + 26.0, top + 19.0),
		Vector2(left + 26.0, top + 28.0),
		Vector2(left + 11.0, top + 27.0),
	])
	draw_colored_polygon(pale, cloth)
	var dark := PackedVector2Array([
		Vector2(left + 26.0, top + 19.0),
		Vector2(left + 34.0, top + 21.0),
		Vector2(left + 33.0, top + 30.0),
		Vector2(left + 26.0, top + 28.0),
	])
	draw_colored_polygon(dark, fly)
	draw_polyline(PackedVector2Array([
		pale[0], pale[1], dark[1], dark[2], dark[3], pale[3], pale[0],
	]), staff, 1.5)


func _draw_pan(rect: Rect2) -> void:
	draw_rect(rect, Color(0.62, 0.74, 0.76, 0.42))
	var basin := Rect2(rect.position + Vector2(7, 12), rect.size - Vector2(14, 18))
	draw_rect(basin, Color("d5ecee"))
	draw_rect(basin, Color("3f7f88"), false, 2.0)
	draw_line(basin.position + Vector2(4, basin.size.y * 0.55), basin.end + Vector2(-4, -basin.size.y * 0.2), Color("f7f8f4"), 1.5)


func _draw_stack_mark(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(4, 4), rect.size - Vector2(8, 8)), Color("f7f4ee"))
	for i in 3:
		var x_pos := rect.position.x + 10.0 + float(i) * 8.0
		draw_rect(Rect2(Vector2(x_pos, rect.position.y + 16), Vector2(4, 16)), Color("d5cec0"))


func _draw_cover_mark(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(4, 18), Vector2(rect.size.x - 8, rect.size.y - 24)), Color("3f6b4e"))
	var roof := PackedVector2Array([
		rect.position + Vector2(3, 20),
		rect.position + Vector2(rect.size.x * 0.5, 4),
		rect.position + Vector2(rect.size.x - 3, 20),
	])
	draw_colored_polygon(roof, Color("2c4d3a"))


func _draw_trail(rect: Rect2) -> void:
	draw_rect(rect, Color("a56b3c"))
	var mid := rect.position.x + rect.size.x * 0.5
	draw_line(Vector2(mid, rect.position.y + 2), Vector2(mid, rect.end.y - 2), Color("e6c48a"), 3.0)


func _draw_anthill(rect: Rect2) -> void:
	var center := rect.position + rect.size * 0.5
	draw_circle(center + Vector2(0, 6), 13, Color("6a4030"))
	draw_circle(center + Vector2(-6, 3), 9, Color("7d4b36"))
	draw_circle(center + Vector2(7, 4), 7.5, Color("5b3424"))
	draw_circle(center + Vector2(1, 5), 3.0, Color("1a100c"))


func _draw_salt(rect: Rect2, loose: int, stacked: int, covered: int, crib: int, ship: int, stall: int, yard: int, bunk: int, loft: int, gate: int, wage: int, relief: int, watch: int, lamp: int, bell: int, horn: int, flag: int, banner: int, pennant: int, standard: int, jack: int, ensign: int, burgee: int, cornet: int, guidon: int, fanion: int, pennon: int, gonfalon: int, oriflamme: int, vexillum: int, labarum: int, signum: int, streamer: int, bannerol: int, pendant: int, wheft: int, ancient: int, gonfanon: int, colour: int, banneret: int, pavilion: int, banderole: int, swallowtail: int, pennoncel: int, gyron: int, pile: int, fess: int, chief: int, saltire: int, orle: int, tressure: int, flaunch: int, bordure: int, flanch: int, gore: int, gusset: int, fusil: int, mascle: int, cottise: int, humetty: int, endors: int, champagne: int, chapé: int, chausse: int) -> void:
	for i in mini(loose, 4):
		var col := i % 2
		var row := int(i / 2)
		_diamond(rect.position + Vector2(14 + col * 12, 24 + row * 10), 3.0, Color("f7f8f4"))
	for i in mini(stacked, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.5, Color("f4f7fb"))
	for i in mini(covered, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f4f7fb"))
	for i in mini(crib, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("fff8e8"))
	for i in mini(ship, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("ffe6a8"))
	for i in mini(stall, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f0c14a"))
	for i in mini(yard, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("fff1b8"))
	for i in mini(bunk, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f4efe6"))
	for i in mini(loft, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("efe4d4"))
	for i in mini(gate, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("d7e3ea"))
	for i in mini(wage, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f6e2a8"))
	for i in mini(relief, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("d7e8ea"))
	for i in mini(watch, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("d5d8f0"))
	for i in mini(lamp, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f6c15a"))
	for i in mini(bell, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f2d48a"))
	for i in mini(horn, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e8a48a"))
	for i in mini(flag, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e07070"))
	for i in mini(banner, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("8eb0e8"))
	for i in mini(pennant, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e09060"))
	for i in mini(standard, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f4efe6"))
	for i in mini(jack, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("2a2622"))
	for i in mini(ensign, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f6f1e4"))
	for i in mini(burgee, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("1a1612"))
	for i in mini(cornet, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f7f1e2"))
	for i in mini(guidon, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("efe4c2"))
	for i in mini(fanion, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f4e7b0"))
	for i in mini(pennon, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e7d59a"))
	for i in mini(gonfalon, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f6e7c4"))
	for i in mini(oriflamme, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("f8e7a8"))
	for i in mini(vexillum, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e8c56a"))
	for i in mini(labarum, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("d4b0e8"))
	for i in mini(signum, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e0a060"))
	for i in mini(streamer, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("7ec8c3"))
	for i in mini(bannerol, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e090a8"))
	for i in mini(pendant, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("90a8e0"))
	for i in mini(wheft, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("a8c490"))
	for i in mini(ancient, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("c48aa0"))
	for i in mini(gonfanon, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("a08ac4"))
	for i in mini(colour, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e0c070"))
	for i in mini(banneret, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("50c090"))
	for i in mini(pavilion, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("70a0e0"))
	for i in mini(banderole, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("e0b070"))
	for i in mini(swallowtail, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("c8b060"))
	for i in mini(gyron, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("d4a0b0"))
	for i in mini(pile, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("b7a06a"))
	for i in mini(fess, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("3e7ca8"))
	for i in mini(chief, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("c47868"))
	for i in mini(saltire, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("5eae86"))
	for i in mini(orle, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("b48ac4"))
	for i in mini(tressure, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("c4896a"))
	for i in mini(flaunch, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("7aa0b8"))
	for i in mini(bordure, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("b87aa0"))
	for i in mini(flanch, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("4c9a72"))
	for i in mini(gore, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("d4894a"))
	for i in mini(gusset, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("5b7fbf"))
	for i in mini(fusil, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("3d9e8c"))
	for i in mini(mascle, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("9a4a78"))
	for i in mini(cottise, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("4a7a9a"))
	for i in mini(humetty, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("6a8a3a"))
	for i in mini(endors, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("5e3a82"))
	for i in mini(champagne, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("8d6230"))
	for i in mini(chapé, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("1e6e5a"))
	for i in mini(chausse, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("3d4a8a"))
	for i in mini(pennoncel, 3):
		_diamond(rect.position + Vector2(12 + i * 10, rect.size.y - 12), 4.2, Color("8eb4d4"))
	var total := loose + stacked + covered + crib + ship + stall + yard + bunk + loft + gate + wage + relief + watch + lamp + bell + horn + flag + banner + pennant + standard + jack + ensign + burgee + cornet + guidon + fanion + pennon + gonfalon + oriflamme + vexillum + labarum + signum + streamer + bannerol + pendant + wheft + ancient + gonfanon + colour + banneret + pavilion + banderole + swallowtail + pennoncel + gyron + pile + fess + chief + saltire + orle + tressure + flaunch + bordure + flanch + gore + gusset + fusil + mascle + cottise + humetty + endors + champagne + chapé + chausse
	if total > 0:
		var digits := str(total)
		var badge := Rect2(rect.position + Vector2(2, 2), Vector2(6.0 + 7.0 * digits.length(), 13))
		draw_rect(badge, Color(1, 1, 1, 0.88))
		_draw_text(rect.position + Vector2(4, 12), digits, 12, Color("2a241c"))


func _draw_ants() -> void:
	for ant in sim.get_ant_draw_positions():
		var rect := _cell_rect(int(ant["x"]), int(ant["y"]))
		var slot := int(ant["id"]) % 9
		var offset := Vector2((slot % 3) - 1, int(slot / 3) - 1) * 11.0
		var at := rect.position + rect.size * 0.5 + offset
		_draw_ant(at, int(ant["job"]))


func _draw_ant(at: Vector2, job: int) -> void:
	var color := Color("1a120e")
	if job == Sim.JOB_GATHER:
		color = Color("5c2e1e")
	elif job == Sim.JOB_COVER:
		color = Color("1a3d2a")
	var halo := Color("f7f1e4")
	draw_line(at + Vector2(-8, 2), at + Vector2(-2, 0), color, 1.6)
	draw_line(at + Vector2(8, 2), at + Vector2(2, 0), color, 1.6)
	draw_line(at + Vector2(-7, -3), at + Vector2(-2, -1), color, 1.6)
	draw_line(at + Vector2(7, -3), at + Vector2(2, -1), color, 1.6)
	draw_circle(at, 5.4, halo)
	draw_circle(at + Vector2(4.4, -1.8), 3.1, halo)
	draw_circle(at, 3.6, color)
	draw_circle(at + Vector2(4.4, -1.8), 2.0, color)


func _draw_hill_tag() -> void:
	var rect := _cell_rect(Sim.ANTHILL.x, Sim.ANTHILL.y)
	draw_rect(Rect2(rect.position + Vector2(3, 2), Vector2(30, 12)), Color("f3e4c4"))
	_draw_text(rect.position + Vector2(6, 12), "hill", 11, Color("3a2618"))


func _draw_cursor() -> void:
	var rect := _cell_rect(cursor.x, cursor.y)
	draw_rect(rect, Color(1, 1, 1, 0.16))
	draw_rect(rect, _mode_color(current_mode), false, 3.0)


func _draw_rain(heavy: bool) -> void:
	var streaks := 80 if heavy else 28
	var tint := Color(0.75, 0.88, 0.96, 0.62 if heavy else 0.35)
	var span_x := int(Sim.GRID_W * CELL)
	var span_y := int((Sim.GRID_H - Sim.GRID_NORTH) * CELL)
	for i in streaks:
		var x := float((i * 53) % span_x)
		var y := float((i * 29) % span_y)
		draw_line(MAP_ORIGIN + Vector2(x, y), MAP_ORIGIN + Vector2(x + 6, y + 20), tint, 1.6)
	if heavy:
		draw_rect(Rect2(MAP_ORIGIN, Vector2(span_x, span_y)), Color(0.35, 0.55, 0.7, 0.2))


func _draw_coast_label() -> void:
	var dry: bool = sim != null and sim.get_season() == Sim.DRY
	var letters := "BRINE"
	var color := Color("2a2116") if dry else Color("e7f4f8")
	for i in letters.length():
		_draw_text(MAP_ORIGIN + Vector2(12, 20 + i * 16), letters.substr(i, 1), 14, color)


func _draw_text(at: Vector2, text: String, size: int, color: Color) -> void:
	if font == null:
		return
	draw_string(font, at, text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)


func _diamond(center: Vector2, radius: float, color: Color) -> void:
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(0, -radius),
		center + Vector2(radius, 0),
		center + Vector2(0, radius),
		center + Vector2(-radius, 0),
	]), color)


func _build_hud() -> void:
	var hud := CanvasLayer.new()
	hud.name = "Hud"
	hud.layer = 10
	add_child(hud)

	detail_label = _make_label("", 15, INK)
	detail_label.position = Vector2(20, 10)
	detail_label.size = Vector2(740, 22)
	hud.add_child(detail_label)

	rain_label = _make_label("", 28, Color("1d4e63"))
	rain_label.name = "RainCountdown"
	rain_label.position = Vector2(20, 34)
	rain_label.size = Vector2(740, 40)
	hud.add_child(rain_label)

	var hint_a := _make_label("Drag to paint. Right-click erases. Arrows or WASD move the cursor.", 14, INK)
	hint_a.position = Vector2(20, 3000)
	hint_a.size = Vector2(748, 22)
	hud.add_child(hint_a)
	# Font size and autowrap are set before the text. Otherwise the label caches
	# the unwrapped width at the default font size and will not shrink back to
	# this box, which pushes the last line under the side panel.
	var hint_b := Label.new()
	hint_b.name = "HintLine"
	hint_b.position = Vector2(20, 3066)
	hint_b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hint_b.add_theme_font_size_override("font_size", 14)
	hint_b.add_theme_color_override("font_color", INK)
	hint_b.clip_text = true
	hint_b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint_b.custom_minimum_size = Vector2(4237, 88)
	hint_b.text = "1 rake, 2 stack, 3 cover, 4 trail, 5 pan, 6 crib, 7 ship,\n8 stall, 9 yard, 0 bunk, B loft, C gate, E wage, F relief,\nG watch, H lamp, I bell, J horn, K flag, L banner,\nM pennant, N standard, O jack, P ensign, Q burgee, T cornet, U guidon, V fanion, X pennon, Y gonfalon, Z oriflamme, ; vexillum, ' labarum, , signum, . streamer, / bannerol, \\ pendant, [ wheft, ] ancient, { gonfanon, } colour, ` banneret, | pavilion, ~ banderole, ¥ swallowtail, § pennoncel, Esc gyron, Tab pile, Backtab fess, Backspace chief, Insert saltire, Delete orle, Pause tressure, Print flaunch, SysReq bordure, Clear flanch, Home gore, End gusset, PageUp fusil, PageDown mascle, CapsLock cottise, NumLock humetty, ScrollLock endors, F1 champagne, F2 chapé, F3 chausse, F4 chaplet, F5 charity, F6 chastel. Space paints. R restarts."
	hint_b.size = Vector2(4237, 100)
	hint_b.clip_contents = true
	hud.add_child(hint_b)
	hint_b.size = Vector2(4237, 100)

	var panel := PanelContainer.new()
	panel.name = "Panel"
	panel.position = PANEL_POS
	panel.size = PANEL_SIZE
	panel.custom_minimum_size = PANEL_SIZE
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = INK
	panel_style.set_corner_radius_all(8)
	panel_style.content_margin_left = 14
	panel_style.content_margin_right = 14
	panel_style.content_margin_top = 12
	panel_style.content_margin_bottom = 12
	panel.add_theme_stylebox_override("panel", panel_style)
	hud.add_child(panel)

	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 4)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.add_child(box)

	box.add_child(_make_label("BRINE MARK", 26, PAPER))
	box.add_child(_make_label("Salt Coast", 16, GOLD))
	var rules := _make_label("Paint the flats. Workers follow the mark under their feet and are not selectable.\nWet season: rake the shore, stack the loose salt, cover the stacks. The first rain banks covered salt and pulls the brine back. Dry season: shore rakes go idle. Paint pans and workers crystallize salt until the second rain. Then paint a crib. Workers move the banked salt into it. Then paint a ship. Workers load that crib onto it. Then paint a stall. Workers sell that cargo, one coin a unit. Then paint a yard. Workers bank those coins, one at a time. Then paint a bunk. Workers hire from those coins, one hundred a hire. Then paint a loft. Workers move those hires into it, one at a time. Then paint a gate. Workers let ten of those hires through, one at a time. Then paint a wage. Workers pay those hires from the yard, four coins a hire. Then paint a relief. Workers post six of the hires who were already paid, one at a time. Then paint a watch. Workers stand four of the hires who were already posted, one at a time. Then paint a lamp. Workers light three of the hires who were already stood, one at a time. Then paint a bell. Workers ring two of the hires who were already lit, one at a time. Then paint a horn. Workers sound one of the hires who were already rung, one at a time. Then paint a flag. Workers raise one of the hires who were already sounded, one at a time. Then paint a banner. Workers hoist one of the hires who were already raised, one at a time. Then paint a pennant. Workers fly one of the hires who were already hoisted, one at a time. Then paint a standard. Workers carry one of the hires who were already flown, one at a time. Then paint a jack. Workers show one of the hires who were already carried, one at a time. Then paint an ensign. Workers break one of the hires who were already shown, one at a time. Then paint a burgee. Workers strike one of the hires who were already broken, one at a time. Then paint a cornet. Workers dip one of the hires who were already struck, one at a time. Then paint a guidon. Workers salute one of the hires who were already dipped, one at a time. Then paint a fanion. Workers present one of the hires who were already saluted, one at a time. Then paint a pennon. Workers furl one of the hires who were already presented, one at a time. Then paint a gonfalon. Workers dip one of the hires who were already furled, one at a time. Then paint an oriflamme. Workers lower one of the hires who were already dipped, one at a time. Then paint a vexillum. Workers house one of the hires who were already lowered, one at a time. Then paint a labarum. Workers case one of the hires who were already housed, one at a time. Then paint a signum. Workers sleeve one of the hires who were already cased, one at a time. Then paint a streamer. Workers roll one of the hires who were already sleeved, one at a time. Then paint a bannerol. Workers bend one of the hires who were already rolled, one at a time. Then paint a pendant. Workers stop one of the hires who were already bent, one at a time. Then paint a wheft. Workers lace one of the hires who were already stopped, one at a time. Then paint an ancient. Workers tail one of the hires who were already laced, one at a time. Then paint a gonfanon. Workers hem one of the hires who were already tailed, one at a time. Then paint a colour. Workers fringe one of the hires who were already hemmed, one at a time. Then paint a banneret. Workers tassel one of the hires who were already fringed, one at a time. Then paint a pavilion. Workers tuft one of the hires who were already tasseled, one at a time. Then paint a banderole. Workers cord one of the hires who were already tufted, one at a time. Then paint a swallowtail. Workers braid one of the hires who were already corded, one at a time. Then paint a pennoncel. Workers crest one of the hires who were already braided, one at a time. Then paint a gyron. Workers plume one of the hires who were already crested, one at a time. Then paint a pile. Workers crown one of the hires who were already plumed, one at a time. Then paint a fess. Workers tip one of the hires who were already crowned, one at a time. Then paint a chief. Workers band one of the hires who were already tipped, one at a time. Then paint a saltire. Workers edge one of the hires who were already banded, one at a time. Then paint an orle. Workers wreathe one of the hires who were already edged, one at a time. Then paint a tressure. Workers fimbriate one of the hires who were already wreathed, one at a time. Then paint a flaunch. Workers charge one of the hires who were already fimbriated, one at a time. Then paint a bordure. Workers mantle one of the hires who were already charged, one at a time. Then paint a flanch. Workers cotise one of the hires who were already mantled, one at a time. Then paint a gore. Workers gemel one of the hires who were already cotised, one at a time. Then paint a gusset. Workers embattle one of the hires who were already gemeled, one at a time. Then paint a fusil. Workers dancetty one of the hires who were already embattled, one at a time. Then paint a mascle. Workers wavy one of the hires who were already dancettyed, one at a time. Then paint a cottise. Workers nebuly one of the hires who were already wavyed, one at a time. Then paint a humetty. Workers invected one of the hires who were already nebulyed, one at a time. Then paint an endors. Workers raguly one of the hires who were already invecteded, one at a time. Then paint a champagne. Workers potenty one of the hires who were already ragulyed, one at a time. Then paint a chapé. Workers flory one of the hires who were already potentyed, one at a time. Then paint a chausse. Workers nowy one of the hires who were already floryed, one at a time. Then paint a chaplet. Workers rayonny one of the hires who were already nowyed, one at a time. Then paint a charity. Workers bevilly one of the hires who were already rayonnyed, one at a time. Then paint a chastel. Workers angle one of the hires who were already bevillied, one at a time. Trail is how they cross.", 13, PAPER)
	rules.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rules.custom_minimum_size = Vector2(430, 560)
	rules.name = "RulesNote"
	box.add_child(rules)

	covered_label = _make_label("", 18, PAPER)
	salt_label = _make_label("", 15, PAPER)
	ants_label = _make_label("", 15, PAPER)
	mode_label = _make_label("", 15, GOLD)
	season_label = _make_label("", 14, Color("d5ecee"))
	season_label.name = "SeasonNote"
	season_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	season_label.custom_minimum_size = Vector2(430, 40)
	box.add_child(covered_label)
	box.add_child(salt_label)
	box.add_child(ants_label)
	box.add_child(mode_label)
	box.add_child(season_label)

	box.add_child(_button_row([
		["1  Rake", Sim.RAKE, Color("e39a45")],
		["2  Stack", Sim.STACK, Color("f3efe4")],
		["3  Cover", Sim.COVER, Color("4e8a62")],
	]))
	box.add_child(_button_row([
		["4  Trail", Sim.TRAIL, Color("c4844a")],
		["5  Pan", Sim.PAN, Color("b7d4d2")],
		["6  Crib", Sim.CRIB, Color("e0c08a")],
		["7  Ship", Sim.SHIP, Color("b7c9d4")],
	]))
	box.add_child(_button_row([
		["8  Stall", Sim.STALL, Color("c4553a")],
		["9  Yard", Sim.YARD, Color("7dcea0")],
		["0  Bunk", Sim.BUNK, Color("c4a484")],
		["B  Loft", Sim.LOFT, Color("d7c4a3")],
		["C  Gate", Sim.GATE, Color("8aa0a8")],
	]))
	box.add_child(_button_row([
		["E  Wage", Sim.WAGE, Color("e0b84a")],
		["F  Relief", Sim.RELIEF, Color("8ec9c6")],
		["G  Watch", Sim.WATCH, Color("9aa6d6")],
		["H  Lamp", Sim.LAMP, Color("e8b15a")],
	]))
	box.add_child(_button_row([
		["I  Bell", Sim.BELL, Color("e0b03a")],
		["J  Horn", Sim.HORN, Color("c47a5a")],
		["K  Flag", Sim.FLAG, Color("c4453c")],
		["Erase", Sim.EMPTY, Color("c8c2b6")],
	]))
	box.add_child(_button_row([
		["L  Banner", Sim.BANNER, Color("2f4f86")],
		["M  Pennant", Sim.PENNANT, Color("b5522a")],
		["N  Standard", Sim.STANDARD, Color("e7e2d4")],
		["O  Jack", Sim.JACK, Color("d7d1c4")],
		["P  Ensign", Sim.ENSIGN, Color("f6f1e4")],
		["Q  Burgee", Sim.BURGEE, Color("efe6d4")],
		["T  Cornet", Sim.CORNET, Color("f7f1e2")],
		["U  Guidon", Sim.GUIDON, Color("f3ead6")],
		["V  Fanion", Sim.FANION, Color("efe6c8")],
		["X  Pennon", Sim.PENNON, Color("e7dcc0")],
		["Y  Gonfalon", Sim.GONFALON, Color("f4ead4")],
		["Z  Oriflamme", Sim.ORIFLAMME, Color("f8f0dc")],
		[";  Vexillum", Sim.VEXILLUM, Color("f3e0c4")],
		["'  Labarum", Sim.LABARUM, Color("e6d4f2")],
		[",  Signum", Sim.SIGNUM, Color("f3d2b4")],
		[".  Streamer", Sim.STREAMER, Color("c5ebe4")],
		["/  Bannerol", Sim.BANNEROL, Color("f3d0dc")],
		["\\  Pendant", Sim.PENDANT, Color("d0dcf3")],
		["[  Wheft", Sim.WHEFT, Color("d7e6c8")],
		["]  Ancient", Sim.ANCIENT, Color("ead4dc")],
		["{  Gonfanon", Sim.GONFANON, Color("dcd4ea")],
		["}  Colour", Sim.COLOUR, Color("f0e2c4")],
		["`  Banneret", Sim.BANNERET, Color("c4e2d4")],
		["|  Pavilion", Sim.PAVILION, Color("c4d6ea")],
		["~  Banderole", Sim.BANDEROLE, Color("f0d8c8")],
		["¥  Swallowtail", Sim.SWALLOWTAIL, Color("d7ead4")],
		["§  Pennoncel", Sim.PENNONCEL, Color("d7e6f0")],
		["Esc  Gyron", Sim.GYRON, Color("f0d6de")],
		["Tab  Pile", Sim.PILE, Color("efe2c0")],
		["Backtab  Fess", Sim.FESS, Color("d5e6f2")],
		["Backspace  Chief", Sim.CHIEF, Color("f0d2c8")],
		["Insert  Saltire", Sim.SALTIRE, Color("d3efe2")],
		["Delete  Orle", Sim.ORLE, Color("e4d4f0")],
		["Pause  Tressure", Sim.TRESSURE, Color("e7d2c2")],
		["Print  Flaunch", Sim.FLAUNCH, Color("c9dde8")],
		["SysReq  Bordure", Sim.BORDURE, Color("e8c9dd")],
		["Clear  Flanch", Sim.FLANCH, Color("c6e8d6")],
		["Home  Gore", Sim.GORE, Color("e8c4a2")],
		["End  Gusset", Sim.GUSSET, Color("b7cbe6")],
		["PageUp  Fusil", Sim.FUSIL, Color("b7e6dc")],
		["PageDown  Mascle", Sim.MASCLE, Color("e8c0d4")],
		["CapsLock  Cottise", Sim.COTTISE, Color("c0dde8")],
		["NumLock  Humetty", Sim.HUMETTY, Color("d0e4a8")],
		["ScrollLock  Endors", Sim.ENDORS, Color("d4c0e8")],
		["F1  Champagne", Sim.CHAMPAGNE, Color("e6d2a8")],
		["F2  Chapé", Sim.CHAPÉ, Color("b7e6d4")],
		["F3  Chausse", Sim.CHAUSSE, Color("c9c4e8")],
		["F4  Chaplet", Sim.CHAPLET, Color("e8c8b0")],
		["F5  Charity", Sim.CHARITY, Color("e8b0c8")],
		["F6  Chastel", Sim.CHASTEL, Color("b0c0e8")],
	]))

	cursor_label = _make_label("", 14, PAPER)
	status_label = _make_label("", 14, Color("f0c14a"))
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_label.custom_minimum_size = Vector2(430, 36)
	summary_label = _make_label("", 18, PAPER)
	summary_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	summary_label.custom_minimum_size = Vector2(430, 72)
	box.add_child(cursor_label)
	box.add_child(status_label)
	box.add_child(summary_label)

	var restart := Button.new()
	restart.name = "RestartScenario"
	restart.text = "Restart scenario"
	restart.focus_mode = Control.FOCUS_NONE
	restart.custom_minimum_size = Vector2(0, 42)
	var restart_style := StyleBoxFlat.new()
	restart_style.bg_color = Color("c4553a")
	restart_style.set_corner_radius_all(4)
	restart.add_theme_stylebox_override("normal", restart_style)
	restart.add_theme_stylebox_override("hover", restart_style)
	restart.add_theme_stylebox_override("pressed", restart_style)
	for color_name in ["font_color", "font_hover_color", "font_pressed_color"]:
		restart.add_theme_color_override(color_name, PAPER)
	restart.add_theme_font_size_override("font_size", 16)
	restart.pressed.connect(_restart)
	box.add_child(restart)
	_style_mode_buttons()


func _button_row(specs: Array) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for spec in specs:
		var button := Button.new()
		button.text = spec[0]
		button.focus_mode = Control.FOCUS_NONE
		var label := String(spec[0])
		var min_w := 0 if label.contains("Champagne") or label.contains("Endors") or label.contains("Humetty") or label.contains("Cottise") or label.contains("Mascle") or label.contains("Fusil") or label.contains("Gusset") or label.contains("Gore") or label.contains("Flanch") or label.contains("Bordure") or label.contains("Flaunch") or label.contains("Tressure") or label.contains("Orle") or label.contains("Saltire") or label.contains("Chief") or label.contains("Fess") or label.contains("Pile") or label.contains("Gyron") or label.contains("Pennoncel") or label.contains("Swallowtail") or label.contains("Banderole") or label.contains("Pavilion") or label.contains("Banneret") or label.contains("Colour") or label.contains("Gonfanon") or label.contains("Ancient") or label.contains("Wheft") or label.contains("Pendant") or label.contains("Bannerol") or label.contains("Streamer") or label.contains("Signum") or label.contains("Labarum") or label.contains("Vexillum") or label.contains("Oriflamme") else 98 if label.contains("Gonfalon") else 88 if label.contains("Guidon") or label.contains("Fanion") or label.contains("Pennon") else 0
		button.custom_minimum_size = Vector2(min_w, 36)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var mode := int(spec[1])
		button.pressed.connect(_set_mode.bind(mode))
		row.add_child(button)
		mode_buttons.append({"button": button, "mode": mode, "color": spec[2]})
	return row


func _make_label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _style_mode_buttons() -> void:
	for entry in mode_buttons:
		var button: Button = entry["button"]
		var active: bool = int(entry["mode"]) == current_mode
		var style := StyleBoxFlat.new()
		style.bg_color = entry["color"]
		style.set_corner_radius_all(4)
		style.content_margin_left = 6
		style.content_margin_right = 6
		style.content_margin_top = 2
		style.content_margin_bottom = 2
		if active:
			style.set_border_width_all(3)
			style.border_color = GOLD
		button.add_theme_stylebox_override("normal", style)
		button.add_theme_stylebox_override("hover", style)
		button.add_theme_stylebox_override("pressed", style)
		var ink := Color("1d1a16")
		for color_name in ["font_color", "font_hover_color", "font_pressed_color"]:
			button.add_theme_color_override(color_name, ink)
		button.add_theme_font_size_override("font_size", 14)


func _refresh() -> void:
	if sim == null:
		return
	var seconds := 0.0
	if sim.is_over():
		if int(sim.get_chausse_nowyed()) > 0:
			rain_label.text = "The crew has nowyed the chausse"
			rain_label.add_theme_color_override("font_color", Color("3d4a8a"))
		elif int(sim.get_chapé_floryed()) > 0:
			rain_label.text = "The crew has floryed the chapé"
			rain_label.add_theme_color_override("font_color", Color("1e6e5a"))
		elif int(sim.get_champagne_potentyed()) > 0:
			rain_label.text = "The crew has potentyed the champagne"
			rain_label.add_theme_color_override("font_color", Color("6e4a1e"))
		elif int(sim.get_endors_ragulyed()) > 0:
			rain_label.text = "The crew has ragulyed the endors"
			rain_label.add_theme_color_override("font_color", Color("4a2a6a"))
		elif int(sim.get_humetty_invecteded()) > 0:
			rain_label.text = "The crew has invecteded the humetty"
			rain_label.add_theme_color_override("font_color", Color("3d4a22"))
		elif int(sim.get_cottise_nebulyed()) > 0:
			rain_label.text = "The crew has nebulyed the cottise"
			rain_label.add_theme_color_override("font_color", Color("1a4a5c"))
		elif int(sim.get_mascle_wavyed()) > 0:
			rain_label.text = "The crew has wavyed the mascle"
			rain_label.add_theme_color_override("font_color", Color("6b2d5b"))
		elif int(sim.get_fusil_dancettyed()) > 0:
			rain_label.text = "The crew has dancettyed the fusil"
			rain_label.add_theme_color_override("font_color", Color("0e6b5c"))
		elif int(sim.get_gusset_embattled()) > 0:
			rain_label.text = "The crew has embattled the gusset"
			rain_label.add_theme_color_override("font_color", Color("1f4e79"))
		elif int(sim.get_gore_gemeled()) > 0:
			rain_label.text = "The crew has gemeled the gore"
			rain_label.add_theme_color_override("font_color", Color("8a4b1f"))
		elif int(sim.get_flanch_cotised()) > 0:
			rain_label.text = "The crew has cotised the flanch"
			rain_label.add_theme_color_override("font_color", Color("2e6a4f"))
		elif int(sim.get_bordure_mantled()) > 0:
			rain_label.text = "The crew has mantled the bordure"
			rain_label.add_theme_color_override("font_color", Color("6e3a5a"))
		elif int(sim.get_flaunch_charged()) > 0:
			rain_label.text = "The crew has charged the flaunch"
			rain_label.add_theme_color_override("font_color", Color("3a5a6e"))
		elif int(sim.get_tressure_fimbriated()) > 0:
			rain_label.text = "The crew has fimbriated the tressure"
			rain_label.add_theme_color_override("font_color", Color("6b3f2a"))
		elif int(sim.get_orle_wreathed()) > 0:
			rain_label.text = "The crew has wreathed the orle"
			rain_label.add_theme_color_override("font_color", Color("5a3d6e"))
		elif int(sim.get_saltire_edged()) > 0:
			rain_label.text = "The crew has edged the saltire"
			rain_label.add_theme_color_override("font_color", Color("1f6b4a"))
		elif int(sim.get_chief_banded()) > 0:
			rain_label.text = "The crew has banded the chief"
			rain_label.add_theme_color_override("font_color", Color("7a2e24"))
		elif int(sim.get_fess_tipped()) > 0:
			rain_label.text = "The crew has tipped the fess"
			rain_label.add_theme_color_override("font_color", Color("1f4d6e"))
		elif int(sim.get_pile_crowned()) > 0:
			rain_label.text = "The crew has crowned the pile"
			rain_label.add_theme_color_override("font_color", Color("4a3f28"))
		elif int(sim.get_gyron_plumed()) > 0:
			rain_label.text = "The crew has plumed the gyron"
			rain_label.add_theme_color_override("font_color", Color("6b3a4a"))
		elif int(sim.get_pennoncel_crested()) > 0:
			rain_label.text = "The crew has crested the pennoncel"
			rain_label.add_theme_color_override("font_color", Color("3d5a80"))
		elif int(sim.get_swallowtail_braided()) > 0:
			rain_label.text = "The crew has braided the swallowtail"
			rain_label.add_theme_color_override("font_color", Color("245c48"))
		elif int(sim.get_banderole_corded()) > 0:
			rain_label.text = "The crew has corded the banderole"
			rain_label.add_theme_color_override("font_color", Color("6a3048"))
		elif int(sim.get_pavilion_tufted()) > 0:
			rain_label.text = "The crew has tufted the pavilion"
			rain_label.add_theme_color_override("font_color", Color("16324a"))
		elif int(sim.get_banneret_tasseled()) > 0:
			rain_label.text = "The crew has tasseled the banneret"
			rain_label.add_theme_color_override("font_color", Color("1f4a3a"))
		elif int(sim.get_colour_fringed()) > 0:
			rain_label.text = "The crew has fringed the colour"
			rain_label.add_theme_color_override("font_color", Color("4a3a1f"))
		elif int(sim.get_gonfanon_hemmed()) > 0:
			rain_label.text = "The crew has hemmed the gonfanon"
			rain_label.add_theme_color_override("font_color", Color("3f2f5a"))
		elif int(sim.get_ancient_tailed()) > 0:
			rain_label.text = "The crew has tailed the ancient"
			rain_label.add_theme_color_override("font_color", Color("4a2f3a"))
		elif int(sim.get_wheft_laced()) > 0:
			rain_label.text = "The crew has laced the wheft"
			rain_label.add_theme_color_override("font_color", Color("3d5a40"))
		elif int(sim.get_pendant_stopped()) > 0:
			rain_label.text = "The crew has stopped the pendant"
			rain_label.add_theme_color_override("font_color", Color("2f4a6e"))
		elif int(sim.get_bannerol_bent()) > 0:
			rain_label.text = "The crew has bent the bannerol"
			rain_label.add_theme_color_override("font_color", Color("6e2f4a"))
		elif int(sim.get_streamer_rolled()) > 0:
			rain_label.text = "The crew has rolled the streamer"
			rain_label.add_theme_color_override("font_color", Color("1f6f78"))
		elif int(sim.get_signum_sleeved()) > 0:
			rain_label.text = "The crew has sleeved the signum"
			rain_label.add_theme_color_override("font_color", Color("8a5a2b"))
		elif int(sim.get_labarum_cased()) > 0:
			rain_label.text = "The crew has cased the labarum"
			rain_label.add_theme_color_override("font_color", Color("5b3a6e"))
		elif int(sim.get_vexillum_housed()) > 0:
			rain_label.text = "The crew has housed the vexillum"
			rain_label.add_theme_color_override("font_color", Color("6e3a28"))
		elif int(sim.get_oriflamme_lowered()) > 0:
			rain_label.text = "The crew has lowered the oriflamme"
			rain_label.add_theme_color_override("font_color", Color("6e5430"))
		elif int(sim.get_gonfalon_dipped()) > 0:
			rain_label.text = "The crew has dipped the gonfalon"
			rain_label.add_theme_color_override("font_color", Color("6a5430"))
		elif int(sim.get_furled()) > 0:
			rain_label.text = "The crew has furled the pennon"
			rain_label.add_theme_color_override("font_color", Color("6a5430"))
		elif int(sim.get_presented()) > 0:
			rain_label.text = "The crew has presented the fanion"
			rain_label.add_theme_color_override("font_color", Color("6a5430"))
		elif int(sim.get_saluted()) > 0:
			rain_label.text = "The crew has saluted the guidon"
			rain_label.add_theme_color_override("font_color", Color("6e5830"))
		elif int(sim.get_dipped()) > 0:
			rain_label.text = "The crew has dipped the cornet"
			rain_label.add_theme_color_override("font_color", Color("6e5c38"))
		elif int(sim.get_struck()) > 0:
			rain_label.text = "The crew has struck the burgee"
			rain_label.add_theme_color_override("font_color", Color("3e3428"))
		elif int(sim.get_broken()) > 0:
			rain_label.text = "The crew has broken the ensign"
			rain_label.add_theme_color_override("font_color", Color("5c5648"))
		elif int(sim.get_shown()) > 0:
			rain_label.text = "The crew has shown the jack"
			rain_label.add_theme_color_override("font_color", Color("2c2824"))
		elif int(sim.get_carried()) > 0:
			rain_label.text = "The crew has carried the standard"
			rain_label.add_theme_color_override("font_color", Color("5c564c"))
		elif int(sim.get_flown()) > 0:
			rain_label.text = "The crew has flown the pennant"
			rain_label.add_theme_color_override("font_color", Color("8a3b22"))
		elif int(sim.get_hoisted()) > 0:
			rain_label.text = "The crew has hoisted the banner"
			rain_label.add_theme_color_override("font_color", Color("1e3f73"))
		elif int(sim.get_raised()) > 0:
			rain_label.text = "The crew has raised the flag"
			rain_label.add_theme_color_override("font_color", Color("8e2a32"))
		elif int(sim.get_sounded()) > 0:
			rain_label.text = "The crew has sounded the horn"
			rain_label.add_theme_color_override("font_color", Color("6e3b2a"))
		elif int(sim.get_rung()) > 0:
			rain_label.text = "The crew has rung the bell"
			rain_label.add_theme_color_override("font_color", Color("8a5a12"))
		elif int(sim.get_lit()) > 0:
			rain_label.text = "The crew has lit the lamp"
			rain_label.add_theme_color_override("font_color", Color("8a5a12"))
		elif int(sim.get_stood()) > 0:
			rain_label.text = "The crew has stood the watch"
			rain_label.add_theme_color_override("font_color", Color("2c3a6e"))
		elif int(sim.get_posted()) > 0:
			rain_label.text = "The crew has been posted"
			rain_label.add_theme_color_override("font_color", Color("2f6f78"))
		elif int(sim.get_paid()) > 0:
			rain_label.text = "The crew has been paid"
			rain_label.add_theme_color_override("font_color", Color("8a6a2f"))
		elif int(sim.get_gated()) > 0:
			rain_label.text = "The crew passed the gate"
			rain_label.add_theme_color_override("font_color", Color("3e4c59"))
		elif int(sim.get_lofted()) > 0:
			rain_label.text = "The crew is in the loft"
			rain_label.add_theme_color_override("font_color", Color("4a3b2a"))
		elif int(sim.get_hired()) > 0:
			rain_label.text = "The bunk has hired"
			rain_label.add_theme_color_override("font_color", Color("5c3b2e"))
		elif int(sim.get_banked()) > 0:
			rain_label.text = "The coins are in the yard"
			rain_label.add_theme_color_override("font_color", Color("2f6b45"))
		elif int(sim.get_coins()) > 0:
			rain_label.text = "The cargo has sold"
			rain_label.add_theme_color_override("font_color", Color("9c3d3d"))
		elif int(sim.get_shipped()) > 0:
			rain_label.text = "The crib has shipped"
			rain_label.add_theme_color_override("font_color", Color("1d4e63"))
		elif int(sim.get_carted()) > 0:
			rain_label.text = "The bank is in the crib"
			rain_label.add_theme_color_override("font_color", Color("6b3e24"))
		else:
			rain_label.text = "Rain has fallen"
			rain_label.add_theme_color_override("font_color", Color("8fb4c4"))
	else:
		seconds = float(sim.get_ticks_until_rain()) / float(Sim.TICK_HZ) - accum
		if seconds < 0.0:
			seconds = 0.0
		var urgent := seconds < 10.0
		if sim.get_beat() == Sim.CHASTELING:
			rain_label.text = "Angle the chastel. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3a4a6a"))
		elif sim.get_beat() == Sim.CHARITYING:
			rain_label.text = "Bevilly the charity. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6a2a4a"))
		elif sim.get_beat() == Sim.CHAPLETING:
			rain_label.text = "Rayonny the chaplet. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6a3d2a"))
		elif sim.get_beat() == Sim.CHAUSSEING:
			rain_label.text = "Nowy the chausse. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3d4a8a"))
		elif sim.get_beat() == Sim.CHAPÉING:
			rain_label.text = "Flory the chapé. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1e6e5a"))
		elif sim.get_beat() == Sim.CHAMPAGNEING:
			rain_label.text = "Potenty the champagne. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e4a1e"))
		elif sim.get_beat() == Sim.ENDORSING:
			rain_label.text = "Raguly the endors. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("4a2a6a"))
		elif sim.get_beat() == Sim.HUMETTYING:
			rain_label.text = "Invected the humetty. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3d4a22"))
		elif sim.get_beat() == Sim.COTTISEING:
			rain_label.text = "Nebuly the cottise. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1a4a5c"))
		elif sim.get_beat() == Sim.MASCLEING:
			rain_label.text = "Wavy the mascle. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6b2d5b"))
		elif sim.get_beat() == Sim.FUSILING:
			rain_label.text = "Dancetty the fusil. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("0e6b5c"))
		elif sim.get_beat() == Sim.GUSSETING:
			rain_label.text = "Embattle the gusset. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1f4e79"))
		elif sim.get_beat() == Sim.GOREING:
			rain_label.text = "Gemel the gore. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a4b1f"))
		elif sim.get_beat() == Sim.FLANCHING:
			rain_label.text = "Cotise the flanch. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("2e6a4f"))
		elif sim.get_beat() == Sim.BORDUREING:
			rain_label.text = "Mantle the bordure. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e3a5a"))
		elif sim.get_beat() == Sim.FLAUNCHING:
			rain_label.text = "Charge the flaunch. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3a5a6e"))
		elif sim.get_beat() == Sim.TRESSUREING:
			rain_label.text = "Fimbriate the tressure. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6b3f2a"))
		elif sim.get_beat() == Sim.ORLEING:
			rain_label.text = "Wreathe the orle. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("5a3d6e"))
		elif sim.get_beat() == Sim.SALTIREING:
			rain_label.text = "Edge the saltire. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1f6b4a"))
		elif sim.get_beat() == Sim.CHIEFING:
			rain_label.text = "Band the chief. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("7a2e24"))
		elif sim.get_beat() == Sim.FESSING:
			rain_label.text = "Tip the fess. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1f4d6e"))
		elif sim.get_beat() == Sim.PILEING:
			rain_label.text = "Crown the pile. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("4a3f28"))
		elif sim.get_beat() == Sim.GYRONING:
			rain_label.text = "Plume the gyron. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6b3a4a"))
		elif sim.get_beat() == Sim.PENNONCELING:
			rain_label.text = "Crest the pennoncel. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3d5a80"))
		elif sim.get_beat() == Sim.SWALLOWTAILING:
			rain_label.text = "Braid the swallowtail. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("245c48"))
		elif sim.get_beat() == Sim.BANDEROLEING:
			rain_label.text = "Cord the banderole. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6a3048"))
		elif sim.get_beat() == Sim.PAVILIONING:
			rain_label.text = "Tuft the pavilion. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("16324a"))
		elif sim.get_beat() == Sim.BANNERETING:
			rain_label.text = "Tassel the banneret. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1f4a3a"))
		elif sim.get_beat() == Sim.COLOURING:
			rain_label.text = "Fringe the colour. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("4a3a1f"))
		elif sim.get_beat() == Sim.GONFANONING:
			rain_label.text = "Hem the gonfanon. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3f2f5a"))
		elif sim.get_beat() == Sim.ANCIENTING:
			rain_label.text = "Tail the ancient. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("4a2f3a"))
		elif sim.get_beat() == Sim.WHEFTING:
			rain_label.text = "Lace the wheft. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3d5a40"))
		elif sim.get_beat() == Sim.PENDANTING:
			rain_label.text = "Stop the pendant. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("2f4a6e"))
		elif sim.get_beat() == Sim.BANNEROLING:
			rain_label.text = "Bend the bannerol. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e2f4a"))
		elif sim.get_beat() == Sim.STREAMERING:
			rain_label.text = "Roll the streamer. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1f6f78"))
		elif sim.get_beat() == Sim.SIGNUMING:
			rain_label.text = "Sleeve the signum. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a5a2b"))
		elif sim.get_beat() == Sim.LABARUMING:
			rain_label.text = "Case the labarum. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("5b3a6e"))
		elif sim.get_beat() == Sim.VEXILLUMING:
			rain_label.text = "House the vexillum. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e3a28"))
		elif sim.get_beat() == Sim.ORIFLAMMING:
			rain_label.text = "Lower the oriflamme. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e5430"))
		elif sim.get_beat() == Sim.GONFALONING:
			rain_label.text = "Dip the gonfalon. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("5c4e34"))
		elif sim.get_beat() == Sim.PENNONING:
			rain_label.text = "Furl the pennon. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6a5430"))
		elif sim.get_beat() == Sim.FANIONING:
			rain_label.text = "Present the fanion. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6a5430"))
		elif sim.get_beat() == Sim.GUIDONING:
			rain_label.text = "Salute the guidon. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e5830"))
		elif sim.get_beat() == Sim.CORNETING:
			rain_label.text = "Dip the cornet. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e5c38"))
		elif sim.get_beat() == Sim.BURGEEING:
			rain_label.text = "Strike the burgee. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3e3428"))
		elif sim.get_beat() == Sim.ENSIGNING:
			rain_label.text = "Break the ensign. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("5c5648"))
		elif sim.get_beat() == Sim.JACKING:
			rain_label.text = "Show the jack. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("2c2824"))
		elif sim.get_beat() == Sim.STANDARDING:
			rain_label.text = "Carry the standard. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("5c564c"))
		elif sim.get_beat() == Sim.PENNANTING:
			rain_label.text = "Fly the pennant. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a3b22"))
		elif sim.get_beat() == Sim.BANNERING:
			rain_label.text = "Hoist the banner. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1e3f73"))
		elif sim.get_beat() == Sim.FLAGGING:
			rain_label.text = "Raise the flag. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8e2a32"))
		elif sim.get_beat() == Sim.HORNING:
			rain_label.text = "Sound the horn. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6e3b2a"))
		elif sim.get_beat() == Sim.BELLING:
			rain_label.text = "Ring the bell. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a5a12"))
		elif sim.get_beat() == Sim.LAMPING:
			rain_label.text = "Light the lamp. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a5a12"))
		elif sim.get_beat() == Sim.WATCHING:
			rain_label.text = "Stand the watch. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("2c3a6e"))
		elif sim.get_beat() == Sim.RELIEVING:
			rain_label.text = "Post the relief. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("2f6f78"))
		elif sim.get_beat() == Sim.WAGING:
			rain_label.text = "Pay the wage. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a6a2f"))
		elif sim.get_beat() == Sim.GATING:
			rain_label.text = "Open the gate. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("3e4c59"))
		elif sim.get_beat() == Sim.LOFTING:
			rain_label.text = "Loft the crew. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("4a3b2a"))
		elif sim.get_beat() == Sim.BUNKING:
			rain_label.text = "Hire the bunk. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("5c3b2e"))
		elif sim.get_beat() == Sim.YARDING:
			rain_label.text = "Yard the coins. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("2f6b45"))
		elif sim.get_beat() == Sim.MARKET:
			rain_label.text = "Sell the cargo. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("9c3d3d"))
		elif sim.get_beat() == Sim.SHIPPING:
			rain_label.text = "Ship the crib. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1d4e63"))
		elif sim.get_beat() == Sim.CART:
			rain_label.text = "Cart the bank. %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("6b3e24"))
		elif sim.get_season() == Sim.DRY:
			rain_label.text = "Dry season. Rain in %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("8a4b12"))
		else:
			rain_label.text = "Wet season. Rain in %.1fs" % seconds
			rain_label.add_theme_color_override("font_color", Color("a33b2b") if urgent else Color("1d4e63"))
	var season_name := "wet"
	if sim.is_over():
		season_name = "settled"
	elif sim.get_beat() == Sim.CHASTELING:
		season_name = "chastel"
	elif sim.get_beat() == Sim.CHARITYING:
		season_name = "charity"
	elif sim.get_beat() == Sim.CHAPLETING:
		season_name = "chaplet"
	elif sim.get_beat() == Sim.CHAUSSEING:
		season_name = "chausse"
	elif sim.get_beat() == Sim.CHAPÉING:
		season_name = "chapé"
	elif sim.get_beat() == Sim.CHAMPAGNEING:
		season_name = "champagne"
	elif sim.get_beat() == Sim.ENDORSING:
		season_name = "endors"
	elif sim.get_beat() == Sim.HUMETTYING:
		season_name = "humetty"
	elif sim.get_beat() == Sim.COTTISEING:
		season_name = "cottise"
	elif sim.get_beat() == Sim.MASCLEING:
		season_name = "mascle"
	elif sim.get_beat() == Sim.FUSILING:
		season_name = "fusil"
	elif sim.get_beat() == Sim.GUSSETING:
		season_name = "gusset"
	elif sim.get_beat() == Sim.GOREING:
		season_name = "gore"
	elif sim.get_beat() == Sim.FLANCHING:
		season_name = "flanch"
	elif sim.get_beat() == Sim.BORDUREING:
		season_name = "bordure"
	elif sim.get_beat() == Sim.FLAUNCHING:
		season_name = "flaunch"
	elif sim.get_beat() == Sim.TRESSUREING:
		season_name = "tressure"
	elif sim.get_beat() == Sim.ORLEING:
		season_name = "orle"
	elif sim.get_beat() == Sim.SALTIREING:
		season_name = "saltire"
	elif sim.get_beat() == Sim.CHIEFING:
		season_name = "chief"
	elif sim.get_beat() == Sim.FESSING:
		season_name = "fess"
	elif sim.get_beat() == Sim.PILEING:
		season_name = "pile"
	elif sim.get_beat() == Sim.GYRONING:
		season_name = "gyron"
	elif sim.get_beat() == Sim.PENNONCELING:
		season_name = "pennoncel"
	elif sim.get_beat() == Sim.SWALLOWTAILING:
		season_name = "swallowtail"
	elif sim.get_beat() == Sim.BANDEROLEING:
		season_name = "banderole"
	elif sim.get_beat() == Sim.PAVILIONING:
		season_name = "pavilion"
	elif sim.get_beat() == Sim.BANNERETING:
		season_name = "banneret"
	elif sim.get_beat() == Sim.COLOURING:
		season_name = "colour"
	elif sim.get_beat() == Sim.GONFANONING:
		season_name = "gonfanon"
	elif sim.get_beat() == Sim.ANCIENTING:
		season_name = "ancient"
	elif sim.get_beat() == Sim.WHEFTING:
		season_name = "wheft"
	elif sim.get_beat() == Sim.PENDANTING:
		season_name = "pendant"
	elif sim.get_beat() == Sim.BANNEROLING:
		season_name = "bannerol"
	elif sim.get_beat() == Sim.STREAMERING:
		season_name = "streamer"
	elif sim.get_beat() == Sim.SIGNUMING:
		season_name = "signum"
	elif sim.get_beat() == Sim.LABARUMING:
		season_name = "labarum"
	elif sim.get_beat() == Sim.VEXILLUMING:
		season_name = "vexillum"
	elif sim.get_beat() == Sim.ORIFLAMMING:
		season_name = "oriflamme"
	elif sim.get_beat() == Sim.GONFALONING:
		season_name = "gonfalon"
	elif sim.get_beat() == Sim.PENNONING:
		season_name = "pennon"
	elif sim.get_beat() == Sim.FANIONING:
		season_name = "fanion"
	elif sim.get_beat() == Sim.GUIDONING:
		season_name = "guidon"
	elif sim.get_beat() == Sim.CORNETING:
		season_name = "cornet"
	elif sim.get_beat() == Sim.BURGEEING:
		season_name = "burgee"
	elif sim.get_beat() == Sim.ENSIGNING:
		season_name = "ensign"
	elif sim.get_beat() == Sim.JACKING:
		season_name = "jack"
	elif sim.get_beat() == Sim.STANDARDING:
		season_name = "standard"
	elif sim.get_beat() == Sim.PENNANTING:
		season_name = "pennant"
	elif sim.get_beat() == Sim.BANNERING:
		season_name = "banner"
	elif sim.get_beat() == Sim.FLAGGING:
		season_name = "flag"
	elif sim.get_beat() == Sim.HORNING:
		season_name = "horn"
	elif sim.get_beat() == Sim.BELLING:
		season_name = "bell"
	elif sim.get_beat() == Sim.LAMPING:
		season_name = "lamp"
	elif sim.get_beat() == Sim.WATCHING:
		season_name = "watch"
	elif sim.get_beat() == Sim.RELIEVING:
		season_name = "relief"
	elif sim.get_beat() == Sim.WAGING:
		season_name = "wage"
	elif sim.get_beat() == Sim.GATING:
		season_name = "gate"
	elif sim.get_beat() == Sim.LOFTING:
		season_name = "loft"
	elif sim.get_beat() == Sim.BUNKING:
		season_name = "bunk"
	elif sim.get_beat() == Sim.YARDING:
		season_name = "yard"
	elif sim.get_beat() == Sim.MARKET:
		season_name = "market"
	elif sim.get_beat() == Sim.SHIPPING:
		season_name = "ship"
	elif sim.get_beat() == Sim.CART:
		season_name = "cart"
	elif sim.get_season() == Sim.DRY:
		season_name = "dry"
	detail_label.text = "Salt Coast    %s    covered %d/%d    ants %d/%d" % [
		season_name, sim.get_stored_salt(), Sim.QUOTA, sim.get_population(), Sim.POP_CAP,
	]
	covered_label.text = "Covered salt  %d / %d" % [sim.get_stored_salt(), Sim.QUOTA]
	if sim.get_beat() == Sim.CHASTELING or (sim.is_over() and int(sim.get_chastel_angled()) > 0):
		salt_label.text = "Loose %d    stacked %d    charity %d    angled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_charity_left(), sim.get_chastel_angled(),
		]
	elif sim.get_beat() == Sim.CHARITYING or (sim.is_over() and int(sim.get_charity_bevillied()) > 0):
		salt_label.text = "Loose %d    stacked %d    chaplet %d    bevillied %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_chaplet_left(), sim.get_charity_bevillied(),
		]
	elif sim.get_beat() == Sim.CHAPLETING or (sim.is_over() and int(sim.get_chaplet_rayonnyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    chausse %d    rayonnyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_chausse_left(), sim.get_chaplet_rayonnyed(),
		]
	elif sim.get_beat() == Sim.CHAUSSEING or (sim.is_over() and int(sim.get_chausse_nowyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    chapé %d    nowyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_chapé_left(), sim.get_chausse_nowyed(),
		]
	elif sim.get_beat() == Sim.CHAPÉING or (sim.is_over() and int(sim.get_chapé_floryed()) > 0):
		salt_label.text = "Loose %d    stacked %d    champagne %d    floryed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_champagne_left(), sim.get_chapé_floryed(),
		]
	elif sim.get_beat() == Sim.CHAMPAGNEING or (sim.is_over() and int(sim.get_champagne_potentyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    endors %d    potentyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_endors_left(), sim.get_champagne_potentyed(),
		]
	elif sim.get_beat() == Sim.ENDORSING or (sim.is_over() and int(sim.get_endors_ragulyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    humetty %d    ragulyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_humetty_left(), sim.get_endors_ragulyed(),
		]
	elif sim.get_beat() == Sim.HUMETTYING or (sim.is_over() and int(sim.get_humetty_invecteded()) > 0):
		salt_label.text = "Loose %d    stacked %d    cottise %d    invecteded %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_cottise_left(), sim.get_humetty_invecteded(),
		]
	elif sim.get_beat() == Sim.COTTISEING or (sim.is_over() and int(sim.get_cottise_nebulyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    mascle %d    nebulyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_mascle_left(), sim.get_cottise_nebulyed(),
		]
	elif sim.get_beat() == Sim.MASCLEING or (sim.is_over() and int(sim.get_mascle_wavyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    fusil %d    wavyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_fusil_left(), sim.get_mascle_wavyed(),
		]
	elif sim.get_beat() == Sim.FUSILING or (sim.is_over() and int(sim.get_fusil_dancettyed()) > 0):
		salt_label.text = "Loose %d    stacked %d    gusset %d    dancettyed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_gusset_left(), sim.get_fusil_dancettyed(),
		]
	elif sim.get_beat() == Sim.GUSSETING or (sim.is_over() and int(sim.get_gusset_embattled()) > 0):
		salt_label.text = "Loose %d    stacked %d    gore %d    embattled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_gore_left(), sim.get_gusset_embattled(),
		]
	elif sim.get_beat() == Sim.GOREING or (sim.is_over() and int(sim.get_gore_gemeled()) > 0):
		salt_label.text = "Loose %d    stacked %d    flanch %d    gemeled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_flanch_left(), sim.get_gore_gemeled(),
		]
	elif sim.get_beat() == Sim.FLANCHING or (sim.is_over() and int(sim.get_flanch_cotised()) > 0):
		salt_label.text = "Loose %d    stacked %d    bordure %d    cotised %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_bordure_left(), sim.get_flanch_cotised(),
		]
	elif sim.get_beat() == Sim.BORDUREING or (sim.is_over() and int(sim.get_bordure_mantled()) > 0):
		salt_label.text = "Loose %d    stacked %d    flaunch %d    mantled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_flaunch_left(), sim.get_bordure_mantled(),
		]
	elif sim.get_beat() == Sim.FLAUNCHING or (sim.is_over() and int(sim.get_flaunch_charged()) > 0):
		salt_label.text = "Loose %d    stacked %d    tressure %d    charged %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_tressure_left(), sim.get_flaunch_charged(),
		]
	elif sim.get_beat() == Sim.TRESSUREING or (sim.is_over() and int(sim.get_tressure_fimbriated()) > 0):
		salt_label.text = "Loose %d    stacked %d    orle %d    fimbriated %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_orle_left(), sim.get_tressure_fimbriated(),
		]
	elif sim.get_beat() == Sim.ORLEING or (sim.is_over() and int(sim.get_orle_wreathed()) > 0):
		salt_label.text = "Loose %d    stacked %d    saltire %d    wreathed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_saltire_left(), sim.get_orle_wreathed(),
		]
	elif sim.get_beat() == Sim.SALTIREING or (sim.is_over() and int(sim.get_saltire_edged()) > 0):
		salt_label.text = "Loose %d    stacked %d    chief %d    edged %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_chief_left(), sim.get_saltire_edged(),
		]
	elif sim.get_beat() == Sim.CHIEFING or (sim.is_over() and int(sim.get_chief_banded()) > 0):
		salt_label.text = "Loose %d    stacked %d    fess %d    banded %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_fess_left(), sim.get_chief_banded(),
		]
	elif sim.get_beat() == Sim.FESSING or (sim.is_over() and int(sim.get_fess_tipped()) > 0):
		salt_label.text = "Loose %d    stacked %d    pile %d    tipped %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_pile_left(), sim.get_fess_tipped(),
		]
	elif sim.get_beat() == Sim.PILEING or (sim.is_over() and int(sim.get_pile_crowned()) > 0):
		salt_label.text = "Loose %d    stacked %d    gyron %d    crowned %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_gyron_left(), sim.get_pile_crowned(),
		]
	elif sim.get_beat() == Sim.GYRONING or (sim.is_over() and int(sim.get_gyron_plumed()) > 0):
		salt_label.text = "Loose %d    stacked %d    pennoncel %d    plumed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_pennoncel_left(), sim.get_gyron_plumed(),
		]
	elif sim.get_beat() == Sim.PENNONCELING or (sim.is_over() and int(sim.get_pennoncel_crested()) > 0):
		salt_label.text = "Loose %d    stacked %d    swallowtail %d    crested %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_swallowtail_left(), sim.get_pennoncel_crested(),
		]
	elif sim.get_beat() == Sim.SWALLOWTAILING or (sim.is_over() and int(sim.get_swallowtail_braided()) > 0):
		salt_label.text = "Loose %d    stacked %d    banderole %d    braided %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_banderole_left(), sim.get_swallowtail_braided(),
		]
	elif sim.get_beat() == Sim.BANDEROLEING or (sim.is_over() and int(sim.get_banderole_corded()) > 0):
		salt_label.text = "Loose %d    stacked %d    pavilion %d    corded %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_pavilion_left(), sim.get_banderole_corded(),
		]
	elif sim.get_beat() == Sim.PAVILIONING or (sim.is_over() and int(sim.get_pavilion_tufted()) > 0):
		salt_label.text = "Loose %d    stacked %d    banneret %d    tufted %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_banneret_left(), sim.get_pavilion_tufted(),
		]
	elif sim.get_beat() == Sim.BANNERETING or (sim.is_over() and int(sim.get_banneret_tasseled()) > 0):
		salt_label.text = "Loose %d    stacked %d    colour %d    tasseled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_colour_left(), sim.get_banneret_tasseled(),
		]
	elif sim.get_beat() == Sim.COLOURING or (sim.is_over() and int(sim.get_colour_fringed()) > 0):
		salt_label.text = "Loose %d    stacked %d    gonfanon %d    fringed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_gonfanon_left(), sim.get_colour_fringed(),
		]
	elif sim.get_beat() == Sim.GONFANONING or (sim.is_over() and int(sim.get_gonfanon_hemmed()) > 0):
		salt_label.text = "Loose %d    stacked %d    ancient %d    hemmed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_ancient_left(), sim.get_gonfanon_hemmed(),
		]
	elif sim.get_beat() == Sim.ANCIENTING or (sim.is_over() and int(sim.get_ancient_tailed()) > 0):
		salt_label.text = "Loose %d    stacked %d    wheft %d    tailed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_wheft_left(), sim.get_ancient_tailed(),
		]
	elif sim.get_beat() == Sim.WHEFTING or (sim.is_over() and int(sim.get_wheft_laced()) > 0):
		salt_label.text = "Loose %d    stacked %d    pendant %d    laced %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_pendant_left(), sim.get_wheft_laced(),
		]
	elif sim.get_beat() == Sim.PENDANTING or (sim.is_over() and int(sim.get_pendant_stopped()) > 0):
		salt_label.text = "Loose %d    stacked %d    bannerol %d    stopped %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_bannerol_left(), sim.get_pendant_stopped(),
		]
	elif sim.get_beat() == Sim.BANNEROLING or (sim.is_over() and int(sim.get_bannerol_bent()) > 0):
		salt_label.text = "Loose %d    stacked %d    streamer %d    bent %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_streamer_left(), sim.get_bannerol_bent(),
		]
	elif sim.get_beat() == Sim.STREAMERING or (sim.is_over() and int(sim.get_streamer_rolled()) > 0):
		salt_label.text = "Loose %d    stacked %d    signum %d    rolled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_signum_left(), sim.get_streamer_rolled(),
		]
	elif sim.get_beat() == Sim.SIGNUMING or (sim.is_over() and int(sim.get_signum_sleeved()) > 0):
		salt_label.text = "Loose %d    stacked %d    labarum %d    sleeved %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_labarum_left(), sim.get_signum_sleeved(),
		]
	elif sim.get_beat() == Sim.LABARUMING or (sim.is_over() and int(sim.get_labarum_cased()) > 0):
		salt_label.text = "Loose %d    stacked %d    vexillum %d    cased %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_vexillum_left(), sim.get_labarum_cased(),
		]
	elif sim.get_beat() == Sim.VEXILLUMING or (sim.is_over() and int(sim.get_vexillum_housed()) > 0):
		salt_label.text = "Loose %d    stacked %d    oriflamme %d    housed %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_oriflamme_left(), sim.get_vexillum_housed(),
		]
	elif sim.get_beat() == Sim.ORIFLAMMING or (sim.is_over() and int(sim.get_oriflamme_lowered()) > 0):
		salt_label.text = "Loose %d    stacked %d    gonfalon %d    lowered %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_gonfalon_left(), sim.get_oriflamme_lowered(),
		]
	elif sim.get_beat() == Sim.GONFALONING or (sim.is_over() and int(sim.get_gonfalon_dipped()) > 0):
		salt_label.text = "Loose %d    stacked %d    pennon %d    dipped %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_pennon_left(), sim.get_gonfalon_dipped(),
		]
	elif sim.get_beat() == Sim.PENNONING or (sim.is_over() and int(sim.get_furled()) > 0):
		salt_label.text = "Loose %d    stacked %d    fanion %d    furled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_fanion_left(), sim.get_furled(),
		]
	elif sim.get_beat() == Sim.FANIONING or (sim.is_over() and int(sim.get_presented()) > 0):
		salt_label.text = "Loose %d    stacked %d    guidon %d    presented %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_guidon_left(), sim.get_presented(),
		]
	elif sim.get_beat() == Sim.GUIDONING or (sim.is_over() and int(sim.get_saluted()) > 0):
		salt_label.text = "Loose %d    stacked %d    cornet %d    saluted %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_cornet_left(), sim.get_saluted(),
		]
	elif sim.get_beat() == Sim.CORNETING or (sim.is_over() and int(sim.get_dipped()) > 0):
		salt_label.text = "Loose %d    stacked %d    burgee %d    dipped %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_burgee_left(), sim.get_dipped(),
		]
	elif sim.get_beat() == Sim.BURGEEING or (sim.is_over() and int(sim.get_struck()) > 0):
		salt_label.text = "Loose %d    stacked %d    ensign %d    struck %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_ensign_left(), sim.get_struck(),
		]
	elif sim.get_beat() == Sim.ENSIGNING or (sim.is_over() and int(sim.get_broken()) > 0):
		salt_label.text = "Loose %d    stacked %d    jack %d    broken %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_jack_left(), sim.get_broken(),
		]
	elif sim.get_beat() == Sim.JACKING or (sim.is_over() and int(sim.get_shown()) > 0):
		salt_label.text = "Loose %d    stacked %d    standard %d    shown %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_standard_left(), sim.get_shown(),
		]
	elif sim.get_beat() == Sim.STANDARDING or (sim.is_over() and int(sim.get_carried()) > 0):
		salt_label.text = "Loose %d    stacked %d    pennant %d    carried %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_pennant_left(), sim.get_carried(),
		]
	elif sim.get_beat() == Sim.PENNANTING or (sim.is_over() and int(sim.get_flown()) > 0):
		salt_label.text = "Loose %d    stacked %d    banner %d    flown %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_banner_left(), sim.get_flown(),
		]
	elif sim.get_beat() == Sim.BANNERING or (sim.is_over() and int(sim.get_hoisted()) > 0):
		salt_label.text = "Loose %d    stacked %d    flag %d    hoisted %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_flag_left(), sim.get_hoisted(),
		]
	elif sim.get_beat() == Sim.FLAGGING or (sim.is_over() and int(sim.get_raised()) > 0):
		salt_label.text = "Loose %d    stacked %d    horn %d    raised %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_horn_left(), sim.get_raised(),
		]
	elif sim.get_beat() == Sim.HORNING or (sim.is_over() and int(sim.get_sounded()) > 0):
		salt_label.text = "Loose %d    stacked %d    bell %d    sounded %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_bell_left(), sim.get_sounded(),
		]
	elif sim.get_beat() == Sim.BELLING or (sim.is_over() and int(sim.get_rung()) > 0):
		salt_label.text = "Loose %d    stacked %d    lamp %d    rung %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_lamp_left(), sim.get_rung(),
		]
	elif sim.get_beat() == Sim.LAMPING or (sim.is_over() and int(sim.get_lit()) > 0):
		salt_label.text = "Loose %d    stacked %d    watch %d    lit %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_watch_left(), sim.get_lit(),
		]
	elif sim.get_beat() == Sim.WATCHING or (sim.is_over() and int(sim.get_stood()) > 0):
		salt_label.text = "Loose %d    stacked %d    relief %d    stood %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_relief_left(), sim.get_stood(),
		]
	elif sim.get_beat() == Sim.RELIEVING or (sim.is_over() and int(sim.get_posted()) > 0):
		salt_label.text = "Loose %d    stacked %d    wage %d    posted %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_wage_left(), sim.get_posted(),
		]
	elif sim.get_beat() == Sim.WAGING or (sim.is_over() and int(sim.get_paid()) > 0):
		salt_label.text = "Loose %d    stacked %d    unpaid %d    paid %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_gate_left(), sim.get_paid(),
		]
	elif sim.get_beat() == Sim.GATING or (sim.is_over() and int(sim.get_gated()) > 0):
		salt_label.text = "Loose %d    stacked %d    loft %d    gated %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_loft_left(), sim.get_gated(),
		]
	elif sim.get_beat() == Sim.LOFTING or (sim.is_over() and int(sim.get_lofted()) > 0):
		salt_label.text = "Loose %d    stacked %d    bunk %d    lofted %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_bunk_left(), sim.get_lofted(),
		]
	elif sim.get_beat() == Sim.BUNKING or (sim.is_over() and int(sim.get_hired()) > 0):
		salt_label.text = "Loose %d    stacked %d    hired %d    yard %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_hired(), sim.get_yard_left(),
		]
	elif sim.get_beat() == Sim.YARDING or (sim.is_over() and int(sim.get_banked()) > 0):
		salt_label.text = "Loose %d    stacked %d    coins %d    banked %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_coins(), sim.get_banked(),
		]
	elif sim.get_beat() == Sim.MARKET or (sim.is_over() and int(sim.get_coins()) > 0):
		salt_label.text = "Loose %d    stacked %d    ship %d    coins %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_ship_salt(), sim.get_coins(),
		]
	elif sim.get_beat() == Sim.SHIPPING or (sim.is_over() and int(sim.get_shipped()) > 0):
		salt_label.text = "Loose %d    stacked %d    crib %d    shipped %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_crib_salt(), sim.get_shipped(),
		]
	elif sim.get_beat() == Sim.CART or sim.is_over():
		salt_label.text = "Loose %d    stacked %d    bank %d    carted %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_bank_left(), sim.get_carted(),
		]
	else:
		salt_label.text = "Loose %d    stacked %d    hauled %d" % [
			sim.get_loose_salt(), sim.get_stacked_salt(), sim.get_wet_haul(),
		]
	ants_label.text = "Ants %d / %d" % [sim.get_population(), Sim.POP_CAP]
	mode_label.text = "Mark: %s" % _mode_name(current_mode)
	if sim.get_beat() == Sim.CHASTELING and not sim.is_over():
		season_label.text = "Charity %d. Angled %d. Paint a chastel and workers angle the hires." % [
			sim.get_charity_left(), sim.get_chastel_angled(),
		]
	elif sim.is_over() and int(sim.get_chastel_angled()) > 0:
		season_label.text = "Angled %d on the chastel. Left %d on the charity." % [
			sim.get_chastel_angled(), sim.get_charity_left(),
		]
	elif sim.get_beat() == Sim.CHARITYING and not sim.is_over():
		season_label.text = "Chaplet %d. Bevillied %d. Paint a charity and workers bevilly the hires." % [
			sim.get_chaplet_left(), sim.get_charity_bevillied(),
		]
	elif sim.is_over() and int(sim.get_charity_bevillied()) > 0:
		season_label.text = "Bevillied %d on the charity. Left %d on the chaplet." % [
			sim.get_charity_bevillied(), sim.get_chaplet_left(),
		]
	elif sim.get_beat() == Sim.CHAPLETING and not sim.is_over():
		season_label.text = "Chausse %d. Rayonnyed %d. Paint a chaplet and workers rayonny the hires." % [
			sim.get_chausse_left(), sim.get_chaplet_rayonnyed(),
		]
	elif sim.is_over() and int(sim.get_chaplet_rayonnyed()) > 0:
		season_label.text = "Rayonnyed %d on the chaplet. Left %d on the chausse." % [
			sim.get_chaplet_rayonnyed(), sim.get_chausse_left(),
		]
	elif sim.get_beat() == Sim.CHAUSSEING and not sim.is_over():
		season_label.text = "Chapé %d. Nowyed %d. Paint a chausse and workers nowy the hires." % [
			sim.get_chapé_left(), sim.get_chausse_nowyed(),
		]
	elif sim.is_over() and int(sim.get_chausse_nowyed()) > 0:
		season_label.text = "Nowyed %d on the chausse. Left %d on the chapé." % [
			sim.get_chausse_nowyed(), sim.get_chapé_left(),
		]
	elif sim.get_beat() == Sim.CHAPÉING and not sim.is_over():
		season_label.text = "Champagne %d. Floryed %d. Paint a chapé and workers flory the hires." % [
			sim.get_champagne_left(), sim.get_chapé_floryed(),
		]
	elif sim.is_over() and int(sim.get_chapé_floryed()) > 0:
		season_label.text = "The crew was not nowyed. A chausse is where workers nowy them."
	elif sim.get_beat() == Sim.CHAMPAGNEING and not sim.is_over():
		season_label.text = "Endors %d. Potentyed %d. Paint a champagne and workers potenty the hires." % [
			sim.get_endors_left(), sim.get_champagne_potentyed(),
		]
	elif sim.is_over() and int(sim.get_champagne_potentyed()) > 0:
		season_label.text = "The crew was not floryed. A chapé is where workers flory them."
	elif sim.get_beat() == Sim.ENDORSING and not sim.is_over():
		season_label.text = "Humetty %d. Ragulyed %d. Paint an endors and workers raguly the hires." % [
			sim.get_humetty_left(), sim.get_endors_ragulyed(),
		]
	elif sim.is_over() and int(sim.get_endors_ragulyed()) > 0:
		season_label.text = "The crew was not potentyed. A champagne is where workers potenty them."
	elif sim.get_beat() == Sim.HUMETTYING and not sim.is_over():
		season_label.text = "Cottise %d. Invecteded %d. Paint a humetty and workers invected the hires." % [
			sim.get_cottise_left(), sim.get_humetty_invecteded(),
		]
	elif sim.is_over() and int(sim.get_humetty_invecteded()) > 0:
		season_label.text = "The crew was not ragulyed. An endors is where workers raguly them."
	elif sim.get_beat() == Sim.COTTISEING and not sim.is_over():
		season_label.text = "Mascle %d. Nebulyed %d. Paint a cottise and workers nebuly the hires." % [
			sim.get_mascle_left(), sim.get_cottise_nebulyed(),
		]
	elif sim.is_over() and int(sim.get_cottise_nebulyed()) > 0:
		season_label.text = "The crew was not invecteded. A humetty is where workers invected them."
	elif sim.get_beat() == Sim.MASCLEING and not sim.is_over():
		season_label.text = "Fusil %d. Wavyed %d. Paint a mascle and workers wavy the hires." % [
			sim.get_fusil_left(), sim.get_mascle_wavyed(),
		]
	elif sim.is_over() and int(sim.get_mascle_wavyed()) > 0:
		season_label.text = "The crew was not nebulyed. A cottise is where workers nebuly them."
	elif sim.get_beat() == Sim.FUSILING and not sim.is_over():
		season_label.text = "Gusset %d. Dancettyed %d. Paint a fusil and workers dancetty the hires." % [
			sim.get_gusset_left(), sim.get_fusil_dancettyed(),
		]
	elif sim.is_over() and int(sim.get_fusil_dancettyed()) > 0:
		season_label.text = "The crew was not wavyed. A mascle is where workers wavy them."
	elif sim.get_beat() == Sim.GUSSETING and not sim.is_over():
		season_label.text = "Gore %d. Embattled %d. Paint a gusset and workers embattle the hires." % [
			sim.get_gore_left(), sim.get_gusset_embattled(),
		]
	elif sim.is_over() and int(sim.get_gusset_embattled()) > 0:
		season_label.text = "The crew was not dancettyed. A fusil is where workers dancetty them."
	elif sim.get_beat() == Sim.GOREING and not sim.is_over():
		season_label.text = "Flanch %d. Gemeled %d. Paint a gore and workers gemel the hires." % [
			sim.get_flanch_left(), sim.get_gore_gemeled(),
		]
	elif sim.is_over() and int(sim.get_gore_gemeled()) > 0:
		season_label.text = "The crew was not embattled. A gusset is where workers embattle them."
	elif sim.get_beat() == Sim.FLANCHING and not sim.is_over():
		season_label.text = "Bordure %d. Cotised %d. Paint a flanch and workers cotise the hires." % [
			sim.get_bordure_left(), sim.get_flanch_cotised(),
		]
	elif sim.is_over() and int(sim.get_flanch_cotised()) > 0:
		season_label.text = "The crew was not gemeled. A gore is where workers gemel them."
	elif sim.get_beat() == Sim.BORDUREING and not sim.is_over():
		season_label.text = "Flaunch %d. Mantled %d. Paint a bordure and workers mantle the hires." % [
			sim.get_flaunch_left(), sim.get_bordure_mantled(),
		]
	elif sim.is_over() and int(sim.get_bordure_mantled()) > 0:
		season_label.text = "The crew was not cotised. A flanch is where workers cotise them."
	elif sim.get_beat() == Sim.FLAUNCHING and not sim.is_over():
		season_label.text = "Tressure %d. Charged %d. Paint a flaunch and workers charge the hires." % [
			sim.get_tressure_left(), sim.get_flaunch_charged(),
		]
	elif sim.is_over() and int(sim.get_flaunch_charged()) > 0:
		season_label.text = "The crew was not mantled. A bordure is where workers mantle them."
	elif sim.get_beat() == Sim.TRESSUREING and not sim.is_over():
		season_label.text = "Orle %d. Fimbriated %d. Paint a tressure and workers fimbriate the hires." % [
			sim.get_orle_left(), sim.get_tressure_fimbriated(),
		]
	elif sim.is_over() and int(sim.get_tressure_fimbriated()) > 0:
		season_label.text = "The crew was not charged. A flaunch is where workers charge them."
	elif sim.get_beat() == Sim.ORLEING and not sim.is_over():
		season_label.text = "Saltire %d. Wreathed %d. Paint an orle and workers wreathe the hires." % [
			sim.get_saltire_left(), sim.get_orle_wreathed(),
		]
	elif sim.is_over() and int(sim.get_orle_wreathed()) > 0:
		season_label.text = "The crew was not fimbriated. A tressure is where workers fimbriate them."
	elif sim.get_beat() == Sim.SALTIREING and not sim.is_over():
		season_label.text = "Chief %d. Edged %d. Paint a saltire and workers edge the hires." % [
			sim.get_chief_left(), sim.get_saltire_edged(),
		]
	elif sim.is_over() and int(sim.get_saltire_edged()) > 0:
		season_label.text = "The crew was not wreathed. An orle is where workers wreathe them."
	elif sim.get_beat() == Sim.CHIEFING and not sim.is_over():
		season_label.text = "Fess %d. Banded %d. Paint a chief and workers band the hires." % [
			sim.get_fess_left(), sim.get_chief_banded(),
		]
	elif sim.is_over() and int(sim.get_chief_banded()) > 0:
		season_label.text = "The crew was not edged. A saltire is where workers edge them."
	elif sim.get_beat() == Sim.FESSING and not sim.is_over():
		season_label.text = "Pile %d. Tipped %d. Paint a fess and workers tip the hires." % [
			sim.get_pile_left(), sim.get_fess_tipped(),
		]
	elif sim.is_over() and int(sim.get_fess_tipped()) > 0:
		season_label.text = "The crew was not banded. A chief is where workers band them."
	elif sim.get_beat() == Sim.PILEING and not sim.is_over():
		season_label.text = "Gyron %d. Crowned %d. Paint a pile and workers crown the hires." % [
			sim.get_gyron_left(), sim.get_pile_crowned(),
		]
	elif sim.is_over() and int(sim.get_pile_crowned()) > 0:
		season_label.text = "The crew was not tipped. A fess is where workers tip them."
	elif sim.get_beat() == Sim.GYRONING and not sim.is_over():
		season_label.text = "Pennoncel %d. Plumed %d. Paint a gyron and workers plume the hires." % [
			sim.get_pennoncel_left(), sim.get_gyron_plumed(),
		]
	elif sim.is_over() and int(sim.get_gyron_plumed()) > 0:
		season_label.text = "The crew was not crowned. A pile is where workers crown them."
	elif sim.get_beat() == Sim.PENNONCELING and not sim.is_over():
		season_label.text = "Swallowtail %d. Crested %d. Paint a pennoncel and workers crest the hires." % [
			sim.get_swallowtail_left(), sim.get_pennoncel_crested(),
		]
	elif sim.is_over() and int(sim.get_pennoncel_crested()) > 0:
		season_label.text = "The crew was not plumed. A gyron is where workers plume them."
	elif sim.get_beat() == Sim.SWALLOWTAILING and not sim.is_over():
		season_label.text = "Banderole %d. Braided %d. Paint a swallowtail and workers braid the hires." % [
			sim.get_banderole_left(), sim.get_swallowtail_braided(),
		]
	elif sim.is_over() and int(sim.get_swallowtail_braided()) > 0:
		season_label.text = "The crew was not crested. A pennoncel is where workers crest them."
	elif sim.get_beat() == Sim.BANDEROLEING and not sim.is_over():
		season_label.text = "Pavilion %d. Corded %d. Paint a banderole and workers cord the hires." % [
			sim.get_pavilion_left(), sim.get_banderole_corded(),
		]
	elif sim.is_over() and int(sim.get_banderole_corded()) > 0:
		season_label.text = "The crew was not braided. A swallowtail is where workers braid them."
	elif sim.get_beat() == Sim.PAVILIONING and not sim.is_over():
		season_label.text = "Banneret %d. Tufted %d. Paint a pavilion and workers tuft the hires." % [
			sim.get_banneret_left(), sim.get_pavilion_tufted(),
		]
	elif sim.is_over() and int(sim.get_pavilion_tufted()) > 0:
		season_label.text = "The crew was not corded. A banderole is where workers cord them."
	elif sim.get_beat() == Sim.BANNERETING and not sim.is_over():
		season_label.text = "Colour %d. Tasseled %d. Paint a banneret and workers tassel the hires." % [
			sim.get_colour_left(), sim.get_banneret_tasseled(),
		]
	elif sim.is_over() and int(sim.get_banneret_tasseled()) > 0:
		season_label.text = "The crew was not tufted. A pavilion is where workers tuft them."
	elif sim.get_beat() == Sim.COLOURING and not sim.is_over():
		season_label.text = "Gonfanon %d. Fringed %d. Paint a colour and workers fringe the hires." % [
			sim.get_gonfanon_left(), sim.get_colour_fringed(),
		]
	elif sim.is_over() and int(sim.get_colour_fringed()) > 0:
		season_label.text = "The crew was not tasseled. A banneret is where workers tassel them."
	elif sim.get_beat() == Sim.GONFANONING and not sim.is_over():
		season_label.text = "Ancient %d. Hemmed %d. Paint a gonfanon and workers hem the hires." % [
			sim.get_ancient_left(), sim.get_gonfanon_hemmed(),
		]
	elif sim.is_over() and int(sim.get_gonfanon_hemmed()) > 0:
		season_label.text = "The crew was not fringed. A colour is where workers fringe them."
	elif sim.get_beat() == Sim.ANCIENTING and not sim.is_over():
		season_label.text = "Wheft %d. Tailed %d. Paint an ancient and workers tail the hires." % [
			sim.get_wheft_left(), sim.get_ancient_tailed(),
		]
	elif sim.is_over() and int(sim.get_ancient_tailed()) > 0:
		season_label.text = "The crew was not hemmed. A gonfanon is where workers hem them."
	elif sim.get_beat() == Sim.WHEFTING and not sim.is_over():
		season_label.text = "Pendant %d. Laced %d. Paint a wheft and workers lace the hires." % [
			sim.get_pendant_left(), sim.get_wheft_laced(),
		]
	elif sim.is_over() and int(sim.get_wheft_laced()) > 0:
		season_label.text = "The crew was not tailed. An ancient is where workers tail them."
	elif sim.get_beat() == Sim.PENDANTING and not sim.is_over():
		season_label.text = "Bannerol %d. Stopped %d. Paint a pendant and workers stop the hires." % [
			sim.get_bannerol_left(), sim.get_pendant_stopped(),
		]
	elif sim.is_over() and int(sim.get_pendant_stopped()) > 0:
		season_label.text = "The crew was not laced. A wheft is where workers lace them."
	elif sim.get_beat() == Sim.BANNEROLING and not sim.is_over():
		season_label.text = "Streamer %d. Bent %d. Paint a bannerol and workers bend the hires." % [
			sim.get_streamer_left(), sim.get_bannerol_bent(),
		]
	elif sim.is_over() and int(sim.get_bannerol_bent()) > 0:
		season_label.text = "The crew was not stopped. A pendant is where workers stop them."
	elif sim.get_beat() == Sim.STREAMERING and not sim.is_over():
		season_label.text = "Signum %d. Rolled %d. Paint a streamer and workers roll the hires." % [
			sim.get_signum_left(), sim.get_streamer_rolled(),
		]
	elif sim.is_over() and int(sim.get_streamer_rolled()) > 0:
		season_label.text = "The crew was not bent. A bannerol is where workers bend them."
	elif sim.get_beat() == Sim.SIGNUMING and not sim.is_over():
		season_label.text = "Labarum %d. Sleeved %d. Paint a signum and workers sleeve the hires." % [
			sim.get_labarum_left(), sim.get_signum_sleeved(),
		]
	elif sim.is_over() and int(sim.get_signum_sleeved()) > 0:
		season_label.text = "The crew was not rolled. A streamer is where workers roll them."
	elif sim.get_beat() == Sim.LABARUMING and not sim.is_over():
		season_label.text = "Vexillum %d. Cased %d. Paint a labarum and workers case the hires." % [
			sim.get_vexillum_left(), sim.get_labarum_cased(),
		]
	elif sim.is_over() and int(sim.get_labarum_cased()) > 0:
		season_label.text = "The crew was not sleeved. A signum is where workers sleeve them."
	elif sim.get_beat() == Sim.VEXILLUMING and not sim.is_over():
		season_label.text = "Oriflamme %d. Housed %d. Paint a vexillum and workers house the hires." % [
			sim.get_oriflamme_left(), sim.get_vexillum_housed(),
		]
	elif sim.is_over() and int(sim.get_vexillum_housed()) > 0:
		season_label.text = "The crew was not cased. A labarum is where workers case them."
	elif sim.get_beat() == Sim.ORIFLAMMING and not sim.is_over():
		season_label.text = "Gonfalon %d. Lowered %d. Paint an oriflamme and workers lower the hires." % [
			sim.get_gonfalon_left(), sim.get_oriflamme_lowered(),
		]
	elif sim.is_over() and int(sim.get_oriflamme_lowered()) > 0:
		season_label.text = "The crew was not housed. A vexillum is where workers house them."
	elif sim.get_beat() == Sim.GONFALONING and not sim.is_over():
		season_label.text = "Pennon %d. Dipped %d. Paint a gonfalon and workers dip the hires." % [
			sim.get_pennon_left(), sim.get_gonfalon_dipped(),
		]
	elif sim.is_over() and int(sim.get_gonfalon_dipped()) > 0:
		season_label.text = "The crew was not lowered. An oriflamme is where workers lower them."
	elif sim.get_beat() == Sim.PENNONING and not sim.is_over():
		season_label.text = "Fanion %d. Furled %d. Paint a pennon and workers furl the hires." % [
			sim.get_fanion_left(), sim.get_furled(),
		]
	elif sim.is_over() and int(sim.get_furled()) > 0:
		season_label.text = "The crew was not dipped. A gonfalon is where workers dip them."
	elif sim.get_beat() == Sim.FANIONING and not sim.is_over():
		season_label.text = "Guidon %d. Presented %d. Paint a fanion and workers present the hires." % [
			sim.get_guidon_left(), sim.get_presented(),
		]
	elif sim.is_over() and int(sim.get_presented()) > 0:
		season_label.text = "The crew was not furled. A pennon is where workers furl them."
	elif sim.get_beat() == Sim.GUIDONING and not sim.is_over():
		season_label.text = "Cornet %d. Saluted %d. Paint a guidon and workers salute the hires." % [
			sim.get_cornet_left(), sim.get_saluted(),
		]
	elif sim.is_over() and int(sim.get_saluted()) > 0:
		season_label.text = "The crew was not presented. A fanion is where workers present them."
	elif sim.get_beat() == Sim.CORNETING and not sim.is_over():
		season_label.text = "Burgee %d. Dipped %d. Paint a cornet and workers dip the hires." % [
			sim.get_burgee_left(), sim.get_dipped(),
		]
	elif sim.is_over() and int(sim.get_dipped()) > 0:
		season_label.text = "The crew was not saluted. A guidon is where workers salute them."
	elif sim.get_beat() == Sim.BURGEEING and not sim.is_over():
		season_label.text = "Ensign %d. Struck %d. Paint a burgee and workers strike the hires." % [
			sim.get_ensign_left(), sim.get_struck(),
		]
	elif sim.is_over() and int(sim.get_struck()) > 0:
		season_label.text = "The crew was not dipped. A cornet is where workers dip them."
	elif sim.get_beat() == Sim.ENSIGNING and not sim.is_over():
		season_label.text = "Jack %d. Broken %d. Paint an ensign and workers break the hires." % [
			sim.get_jack_left(), sim.get_broken(),
		]
	elif sim.is_over() and int(sim.get_broken()) > 0:
		season_label.text = "The crew was not struck. A burgee is where workers strike them."
	elif sim.get_beat() == Sim.JACKING and not sim.is_over():
		season_label.text = "Standard %d. Shown %d. Paint a jack and workers show the hires." % [
			sim.get_standard_left(), sim.get_shown(),
		]
	elif sim.is_over() and int(sim.get_shown()) > 0:
		season_label.text = "The crew was not broken. An ensign is where workers break them."
	elif sim.get_beat() == Sim.STANDARDING and not sim.is_over():
		season_label.text = "Pennant %d. Carried %d. Paint a standard and workers carry the hires." % [
			sim.get_pennant_left(), sim.get_carried(),
		]
	elif sim.is_over() and int(sim.get_carried()) > 0:
		season_label.text = "The crew was not shown. A jack is where workers show them."
	elif sim.get_beat() == Sim.PENNANTING and not sim.is_over():
		season_label.text = "Banner %d. Flown %d. Paint a pennant and workers fly the hires." % [
			sim.get_banner_left(), sim.get_flown(),
		]
	elif sim.is_over() and int(sim.get_flown()) > 0:
		season_label.text = "The crew was not carried. A standard is where workers carry them."
	elif sim.get_beat() == Sim.BANNERING and not sim.is_over():
		season_label.text = "Flag %d. Hoisted %d. Paint a banner and workers hoist the hires." % [
			sim.get_flag_left(), sim.get_hoisted(),
		]
	elif sim.is_over() and int(sim.get_hoisted()) > 0:
		season_label.text = "The crew was not flown. A pennant is where workers fly them."
	elif sim.get_beat() == Sim.FLAGGING and not sim.is_over():
		season_label.text = "Horn %d. Raised %d. Paint a flag and workers raise the hires." % [
			sim.get_horn_left(), sim.get_raised(),
		]
	elif sim.is_over() and int(sim.get_raised()) > 0:
		season_label.text = "The crew was not hoisted. A banner is where workers hoist them."
	elif sim.get_beat() == Sim.HORNING and not sim.is_over():
		season_label.text = "Bell %d. Sounded %d. Paint a horn and workers sound the hires." % [
			sim.get_bell_left(), sim.get_sounded(),
		]
	elif sim.is_over() and int(sim.get_sounded()) > 0:
		season_label.text = "The crew was not raised. A flag is where workers raise them."
	elif sim.get_beat() == Sim.BELLING and not sim.is_over():
		season_label.text = "Lamp %d. Rung %d. Paint a bell and workers ring the hires." % [
			sim.get_lamp_left(), sim.get_rung(),
		]
	elif sim.is_over() and int(sim.get_rung()) > 0:
		season_label.text = "The crew was not sounded. A horn is where workers sound them."
	elif sim.get_beat() == Sim.LAMPING and not sim.is_over():
		season_label.text = "Watch %d. Lit %d. Paint a lamp and workers light the hires." % [
			sim.get_watch_left(), sim.get_lit(),
		]
	elif sim.is_over() and int(sim.get_lit()) > 0:
		season_label.text = "The crew was not rung. A bell is where workers ring them."
	elif sim.get_beat() == Sim.WATCHING and not sim.is_over():
		season_label.text = "Relief %d. Stood %d. Paint a watch and workers stand the hires." % [
			sim.get_relief_left(), sim.get_stood(),
		]
	elif sim.is_over() and int(sim.get_stood()) > 0:
		season_label.text = "The crew was not lit. A lamp is where workers light them."
	elif sim.get_beat() == Sim.RELIEVING and not sim.is_over():
		season_label.text = "Wage %d. Posted %d. Paint a relief and workers post the hires." % [
			sim.get_wage_left(), sim.get_posted(),
		]
	elif sim.is_over() and int(sim.get_posted()) > 0:
		season_label.text = "The crew was not stood. A watch is where workers stand them."
	elif sim.get_beat() == Sim.WAGING and not sim.is_over():
		season_label.text = "Through %d. Paid %d. Paint a wage and workers pay the hires." % [
			sim.get_gate_left(), sim.get_paid(),
		]
	elif sim.is_over() and int(sim.get_paid()) > 0:
		season_label.text = "The crew was not posted. A relief is where workers post them."
	elif sim.get_beat() == Sim.GATING and not sim.is_over():
		season_label.text = "Loft %d. Through %d. Paint a gate and workers let the hires through." % [
			sim.get_loft_left(), sim.get_gated(),
		]
	elif sim.is_over() and int(sim.get_gated()) > 0:
		season_label.text = "The crew was not paid. A wage is where workers pay them."
	elif sim.get_beat() == Sim.LOFTING and not sim.is_over():
		season_label.text = "Bunk %d. Lofted %d. Paint a loft and workers move the hires." % [
			sim.get_bunk_left(), sim.get_lofted(),
		]
	elif sim.is_over() and int(sim.get_lofted()) > 0:
		season_label.text = "The crew was not gated. A gate is where workers let them through."
	elif sim.get_beat() == Sim.BUNKING and not sim.is_over():
		season_label.text = "Yard %d. Hired %d. Paint a bunk and workers hire from the coins." % [
			sim.get_yard_left(), sim.get_hired(),
		]
	elif sim.is_over() and int(sim.get_hired()) > 0:
		season_label.text = "The hires were not lofted. A loft is where workers move them."
	elif sim.get_beat() == Sim.YARDING and not sim.is_over():
		season_label.text = "Coins %d. Banked %d. Paint a yard and workers bank the purse." % [
			sim.get_coins(), sim.get_banked(),
		]
	elif sim.is_over() and int(sim.get_banked()) > 0:
		season_label.text = "The purse was not hired. A bunk is where workers take it."
	elif sim.get_beat() == Sim.MARKET and not sim.is_over():
		season_label.text = "Ship %d. Coins %d. Paint a stall and workers sell the cargo." % [
			sim.get_ship_salt(), sim.get_coins(),
		]
	elif sim.is_over() and int(sim.get_coins()) > 0:
		season_label.text = "The purse was not banked. A yard is where workers take it."
	elif sim.get_beat() == Sim.SHIPPING and not sim.is_over():
		season_label.text = "Crib %d. Shipped %d. Paint a ship and workers load the crib." % [
			sim.get_crib_salt(), sim.get_shipped(),
		]
	elif sim.is_over() and int(sim.get_shipped()) > 0:
		season_label.text = "The ship was not sold. A stall is where workers sell it."
	elif sim.get_beat() == Sim.CART and not sim.is_over():
		season_label.text = "Bank %d. Carted %d. Paint a crib and workers move the bank." % [
			sim.get_bank_left(), sim.get_carted(),
		]
	elif sim.is_over() and int(sim.get_carted()) > 0:
		season_label.text = "The crib was not shipped. A ship is where workers send it."
	elif sim.is_over() and int(sim.get_stored_salt()) >= Sim.QUOTA and int(sim.get_carted()) == 0:
		season_label.text = "The bank was not carted. A crib is where workers move it."
	elif sim.get_season() == Sim.DRY or sim.is_over():
		var dry_held := int(sim.get_stored_salt()) - int(sim.get_wet_haul())
		season_label.text = "Hauled %d. Dry covers %d. Shore rakes are idle; pans crystallize." % [
			sim.get_wet_haul(), dry_held,
		]
	else:
		season_label.text = "Wet season. Pans wait until the brine pulls back."
	cursor_label.text = "Cursor %d, %d" % [cursor.x, cursor.y]
	if sim.is_over():
		summary_label.text = sim.get_summary()
		var won: bool = sim.get_stored_salt() >= Sim.QUOTA
		summary_label.add_theme_color_override("font_color", Color("b7e2c2") if won else Color("ffb4a8"))
		status_label.text = "Restart scenario to mark the flats again."
	elif sim.get_beat() == Sim.CHASTELING:
		summary_label.text = "The charity beat has ended. Paint a chastel. Workers angle the hires who were already bevillied."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CHARITYING:
		summary_label.text = "The chaplet beat has ended. Paint a charity. Workers bevilly the hires who were already rayonnyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CHAPLETING:
		summary_label.text = "The chausse beat has ended. Paint a chaplet. Workers rayonny the hires who were already nowyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CHAUSSEING:
		summary_label.text = "The chapé beat has ended. Paint a chausse. Workers nowy the hires who were already floryed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CHAPÉING:
		summary_label.text = "The champagne beat has ended. Paint a chapé. Workers flory the hires who were already potentyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CHAMPAGNEING:
		summary_label.text = "The endors beat has ended. Paint a champagne. Workers potenty the hires who were already ragulyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.ENDORSING:
		summary_label.text = "The humetty beat has ended. Paint an endors. Workers raguly the hires who were already invecteded."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.HUMETTYING:
		summary_label.text = "The cottise beat has ended. Paint a humetty. Workers invected the hires who were already nebulyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.COTTISEING:
		summary_label.text = "The mascle beat has ended. Paint a cottise. Workers nebuly the hires who were already wavyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.MASCLEING:
		summary_label.text = "The fusil beat has ended. Paint a mascle. Workers wavy the hires who were already dancettyed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.FUSILING:
		summary_label.text = "The gusset beat has ended. Paint a fusil. Workers dancetty the hires who were already embattled."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GUSSETING:
		summary_label.text = "The gore beat has ended. Paint a gusset. Workers embattle the hires who were already gemeled."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GOREING:
		summary_label.text = "The flanch beat has ended. Paint a gore. Workers gemel the hires who were already cotised."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.FLANCHING:
		summary_label.text = "The bordure beat has ended. Paint a flanch. Workers cotise the hires who were already mantled."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BORDUREING:
		summary_label.text = "The flaunch beat has ended. Paint a bordure. Workers mantle the hires who were already charged."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.FLAUNCHING:
		summary_label.text = "The tressure beat has ended. Paint a flaunch. Workers charge the hires who were already fimbriated."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.TRESSUREING:
		summary_label.text = "The orle beat has ended. Paint a tressure. Workers fimbriate the hires who were already wreathed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.ORLEING:
		summary_label.text = "The saltire beat has ended. Paint an orle. Workers wreathe the hires who were already edged."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.SALTIREING:
		summary_label.text = "The chief beat has ended. Paint a saltire. Workers edge the hires who were already banded."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CHIEFING:
		summary_label.text = "The fess beat has ended. Paint a chief. Workers band the hires who were already tipped."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.FESSING:
		summary_label.text = "The pile beat has ended. Paint a fess. Workers tip the hires who were already crowned."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.PILEING:
		summary_label.text = "The gyron beat has ended. Paint a pile. Workers crown the hires who were already plumed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GYRONING:
		summary_label.text = "The pennoncel beat has ended. Paint a gyron. Workers plume the hires who were already crested."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.PENNONCELING:
		summary_label.text = "The swallowtail beat has ended. Paint a pennoncel. Workers crest the hires who were already braided."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.SWALLOWTAILING:
		summary_label.text = "The banderole beat has ended. Paint a swallowtail. Workers braid the hires who were already corded."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BANDEROLEING:
		summary_label.text = "The pavilion beat has ended. Paint a banderole. Workers cord the hires who were already tufted."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.PAVILIONING:
		summary_label.text = "The banneret beat has ended. Paint a pavilion. Workers tuft the hires who were already tasseled."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BANNERETING:
		summary_label.text = "The colour beat has ended. Paint a banneret. Workers tassel the hires who were already fringed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.COLOURING:
		summary_label.text = "The gonfanon beat has ended. Paint a colour. Workers fringe the hires who were already hemmed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GONFANONING:
		summary_label.text = "The ancient beat has ended. Paint a gonfanon. Workers hem the hires who were already tailed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.ANCIENTING:
		summary_label.text = "The wheft beat has ended. Paint an ancient. Workers tail the hires who were already laced."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.WHEFTING:
		summary_label.text = "The pendant beat has ended. Paint a wheft. Workers lace the hires who were already stopped."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.PENDANTING:
		summary_label.text = "The bannerol beat has ended. Paint a pendant. Workers stop the hires who were already bent."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BANNEROLING:
		summary_label.text = "The streamer beat has ended. Paint a bannerol. Workers bend the hires who were already rolled."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.STREAMERING:
		summary_label.text = "The signum beat has ended. Paint a streamer. Workers roll the hires who were already sleeved."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.SIGNUMING:
		summary_label.text = "The labarum beat has ended. Paint a signum. Workers sleeve the hires who were already cased."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.LABARUMING:
		summary_label.text = "The vexillum beat has ended. Paint a labarum. Workers case the hires who were already housed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.VEXILLUMING:
		summary_label.text = "The oriflamme beat has ended. Paint a vexillum. Workers house the hires who were already lowered."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.ORIFLAMMING:
		summary_label.text = "The gonfalon beat has ended. Paint an oriflamme. Workers lower the hires who were already dipped."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GONFALONING:
		summary_label.text = "The pennon beat has ended. Paint a gonfalon. Workers dip the hires who were already furled."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.PENNONING:
		summary_label.text = "The fanion beat has ended. Paint a pennon. Workers furl the hires who were already presented."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.FANIONING:
		summary_label.text = "The guidon beat has ended. Paint a fanion. Workers present the hires who were already saluted."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GUIDONING:
		summary_label.text = "The cornet beat has ended. Paint a guidon. Workers salute the hires who were already dipped."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CORNETING:
		summary_label.text = "The burgee beat has ended. Paint a cornet. Workers dip the hires who were already struck."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BURGEEING:
		summary_label.text = "The ensign beat has ended. Paint a burgee. Workers strike the hires who were already broken."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.ENSIGNING:
		summary_label.text = "The jack beat has ended. Paint an ensign. Workers break the hires who were already shown."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.JACKING:
		summary_label.text = "The standard beat has ended. Paint a jack. Workers show the hires who were already carried."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.STANDARDING:
		summary_label.text = "The pennant beat has ended. Paint a standard. Workers carry the hires who were already flown."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.PENNANTING:
		summary_label.text = "The banner beat has ended. Paint a pennant. Workers fly the hires who were already hoisted."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BANNERING:
		summary_label.text = "The flag beat has ended. Paint a banner. Workers hoist the hires who were already raised."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.FLAGGING:
		summary_label.text = "The horn beat has ended. Paint a flag. Workers raise the hires who were already sounded."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.HORNING:
		summary_label.text = "The bell beat has ended. Paint a horn. Workers sound the hires who were already rung."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BELLING:
		summary_label.text = "The lamp beat has ended. Paint a bell. Workers ring the hires who were already lit."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.LAMPING:
		summary_label.text = "The watch beat has ended. Paint a lamp. Workers light the hires who were already stood."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.WATCHING:
		summary_label.text = "The relief beat has ended. Paint a watch. Workers stand the hires who were already posted."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.RELIEVING:
		summary_label.text = "The wage beat has ended. Paint a relief. Workers post the hires who were already paid."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.WAGING:
		summary_label.text = "The gate beat has ended. Paint a wage. Workers pay the hires who already passed."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.GATING:
		summary_label.text = "The loft beat has ended. Paint a gate. Workers let the hires already recorded through."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.LOFTING:
		summary_label.text = "The bunk beat has ended. Paint a loft. Workers move the hires already recorded."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.BUNKING:
		summary_label.text = "The yard beat has ended. Paint a bunk. Workers hire from the coins already banked."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.YARDING:
		summary_label.text = "The market beat has ended. Paint a yard. Workers bank the coins already earned."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.MARKET:
		summary_label.text = "The ship beat has ended. Paint a stall. Workers sell the salt on the ship."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.SHIPPING:
		summary_label.text = "The cart beat has ended. Paint a ship. Workers load the crib onto it."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_beat() == Sim.CART:
		summary_label.text = "The second rain has fallen. Paint a crib. Workers move the banked salt into it."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	elif sim.get_season() == Sim.DRY:
		summary_label.text = "The brine has pulled back and the first haul is banked. Paint pans before the second rain."
		summary_label.add_theme_color_override("font_color", Color("f0d7b0"))
	else:
		summary_label.text = "Result appears when the rains have passed."
		summary_label.add_theme_color_override("font_color", Color("c5d0d6"))


func _paint_at_mouse(mode: int) -> void:
	var local := get_global_mouse_position() - MAP_ORIGIN
	var cell := Vector2i(floori(local.x / CELL), floori(local.y / CELL) + Sim.GRID_NORTH)
	if cell.x < 0 or cell.y < Sim.GRID_NORTH or cell.x >= Sim.GRID_W or cell.y >= Sim.GRID_H:
		return
	cursor = cell
	_paint_cell(cell.x, cell.y, mode)


func _paint_cell(x: int, y: int, mode: int) -> void:
	if sim.is_over():
		status_label.text = "The rain has fallen. Restart scenario to paint again."
		return
	if sim.paint_cell(x, y, mode):
		status_label.text = ""
	else:
		status_label.text = "The brine and the anthill stay fixed."


func _restart() -> void:
	sim.restart()
	accum = 0.0
	status_label.text = "Scenario restarted."
	_refresh()
	queue_redraw()


func _set_mode(mode: int) -> void:
	current_mode = mode
	_style_mode_buttons()
	_refresh()


func _on_key(keycode: Key) -> void:
	match keycode:
		KEY_UP, KEY_W:
			_move_cursor(0, -1)
		KEY_DOWN, KEY_S:
			_move_cursor(0, 1)
		KEY_LEFT, KEY_A:
			_move_cursor(-1, 0)
		KEY_RIGHT, KEY_D:
			_move_cursor(1, 0)
		KEY_1, KEY_KP_1:
			_set_mode(Sim.RAKE)
		KEY_2, KEY_KP_2:
			_set_mode(Sim.STACK)
		KEY_3, KEY_KP_3:
			_set_mode(Sim.COVER)
		KEY_4, KEY_KP_4:
			_set_mode(Sim.TRAIL)
		KEY_5, KEY_KP_5:
			_set_mode(Sim.PAN)
		KEY_6, KEY_KP_6:
			_set_mode(Sim.CRIB)
		KEY_7, KEY_KP_7:
			_set_mode(Sim.SHIP)
		KEY_8, KEY_KP_8:
			_set_mode(Sim.STALL)
		KEY_9, KEY_KP_9:
			_set_mode(Sim.YARD)
		KEY_0, KEY_KP_0:
			_set_mode(Sim.BUNK)
		KEY_B:
			_set_mode(Sim.LOFT)
		KEY_C:
			_set_mode(Sim.GATE)
		KEY_E:
			_set_mode(Sim.WAGE)
		KEY_F:
			_set_mode(Sim.RELIEF)
		KEY_G:
			_set_mode(Sim.WATCH)
		KEY_H:
			_set_mode(Sim.LAMP)
		KEY_I:
			_set_mode(Sim.BELL)
		KEY_J:
			_set_mode(Sim.HORN)
		KEY_K:
			_set_mode(Sim.FLAG)
		KEY_L:
			_set_mode(Sim.BANNER)
		KEY_M:
			_set_mode(Sim.PENNANT)
		KEY_N:
			_set_mode(Sim.STANDARD)
		KEY_O:
			_set_mode(Sim.JACK)
		KEY_P:
			_set_mode(Sim.ENSIGN)
		KEY_Q:
			_set_mode(Sim.BURGEE)
		KEY_T:
			_set_mode(Sim.CORNET)
		KEY_U:
			_set_mode(Sim.GUIDON)
		KEY_V:
			_set_mode(Sim.FANION)
		KEY_X:
			_set_mode(Sim.PENNON)
		KEY_Y:
			_set_mode(Sim.GONFALON)
		KEY_Z:
			_set_mode(Sim.ORIFLAMME)
		KEY_SEMICOLON:
			_set_mode(Sim.VEXILLUM)
		KEY_APOSTROPHE:
			_set_mode(Sim.LABARUM)
		KEY_COMMA:
			_set_mode(Sim.SIGNUM)
		KEY_PERIOD:
			_set_mode(Sim.STREAMER)
		KEY_SLASH:
			_set_mode(Sim.BANNEROL)
		KEY_BACKSLASH:
			_set_mode(Sim.PENDANT)
		KEY_BRACKETLEFT:
			_set_mode(Sim.WHEFT)
		KEY_BRACKETRIGHT:
			_set_mode(Sim.ANCIENT)
		KEY_BRACELEFT:
			_set_mode(Sim.GONFANON)
		KEY_BRACERIGHT:
			_set_mode(Sim.COLOUR)
		KEY_QUOTELEFT:
			_set_mode(Sim.BANNERET)
		KEY_BAR:
			_set_mode(Sim.PAVILION)
		KEY_ASCIITILDE:
			_set_mode(Sim.BANDEROLE)
		KEY_YEN:
			_set_mode(Sim.SWALLOWTAIL)
		KEY_SECTION:
			_set_mode(Sim.PENNONCEL)
		KEY_ESCAPE:
			_set_mode(Sim.GYRON)
		KEY_TAB:
			_set_mode(Sim.PILE)
		KEY_BACKTAB:
			_set_mode(Sim.FESS)
		KEY_BACKSPACE:
			_set_mode(Sim.CHIEF)
		KEY_INSERT:
			_set_mode(Sim.SALTIRE)
		KEY_DELETE:
			_set_mode(Sim.ORLE)
		KEY_PAUSE:
			_set_mode(Sim.TRESSURE)
		KEY_PRINT:
			_set_mode(Sim.FLAUNCH)
		KEY_SYSREQ:
			_set_mode(Sim.BORDURE)
		KEY_CLEAR:
			_set_mode(Sim.FLANCH)
		KEY_HOME:
			_set_mode(Sim.GORE)
		KEY_END:
			_set_mode(Sim.GUSSET)
		KEY_PAGEUP:
			_set_mode(Sim.FUSIL)
		KEY_PAGEDOWN:
			_set_mode(Sim.MASCLE)
		KEY_CAPSLOCK:
			_set_mode(Sim.COTTISE)
		KEY_NUMLOCK:
			_set_mode(Sim.HUMETTY)
		KEY_SCROLLLOCK:
			_set_mode(Sim.ENDORS)
		KEY_F1:
			_set_mode(Sim.CHAMPAGNE)
		KEY_F2:
			_set_mode(Sim.CHAPÉ)
		KEY_F3:
			_set_mode(Sim.CHAUSSE)
		KEY_F4:
			_set_mode(Sim.CHAPLET)
		KEY_F5:
			_set_mode(Sim.CHARITY)
		KEY_F6:
			_set_mode(Sim.CHASTEL)
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER:
			_paint_cell(cursor.x, cursor.y, current_mode)
		KEY_R:
			_restart()


func _move_cursor(dx: int, dy: int) -> void:
	cursor.x = clampi(cursor.x + dx, 0, Sim.GRID_W - 1)
	cursor.y = clampi(cursor.y + dy, Sim.GRID_NORTH, Sim.GRID_H - 1)


func _is_move_key(keycode: Key) -> bool:
	return keycode == KEY_UP or keycode == KEY_DOWN or keycode == KEY_LEFT or keycode == KEY_RIGHT or keycode == KEY_W or keycode == KEY_A or keycode == KEY_S or keycode == KEY_D


func _cell_rect(x: int, y: int) -> Rect2:
	var row := y - Sim.GRID_NORTH
	return Rect2(MAP_ORIGIN + Vector2(x * CELL, row * CELL), Vector2(CELL - 2.0, CELL - 2.0))


func _mode_color(mode: int) -> Color:
	match mode:
		Sim.RAKE:
			return Color("e39a45")
		Sim.STACK:
			return Color("f7f4ee")
		Sim.COVER:
			return Color("2f6b45")
		Sim.TRAIL:
			return Color("8a4e22")
		Sim.PAN:
			return Color("3f7f88")
		Sim.CRIB:
			return Color("a56b3c")
		Sim.SHIP:
			return Color("2f5f73")
		Sim.STALL:
			return Color("9c3d3d")
		Sim.YARD:
			return Color("2f6b45")
		Sim.BUNK:
			return Color("5c3b2e")
		Sim.LOFT:
			return Color("4a3b2a")
		Sim.GATE:
			return Color("3e4c59")
		Sim.WAGE:
			return Color("8a6a2f")
		Sim.RELIEF:
			return Color("2f6f78")
		Sim.WATCH:
			return Color("2c3a6e")
		Sim.LAMP:
			return Color("c47a2a")
		Sim.BELL:
			return Color("b8860b")
		Sim.HORN:
			return Color("8c3b2a")
		Sim.FLAG:
			return Color("8e2a32")
		Sim.BANNER:
			return Color("1e3f73")
		Sim.PENNANT:
			return Color("8a3b22")
		Sim.STANDARD:
			return Color("5c564c")
		Sim.JACK:
			return Color("2c2824")
		Sim.ENSIGN:
			return Color("c4b89a")
		Sim.BURGEE:
			return Color("6e5430")
		Sim.CORNET:
			return Color("cbb892")
		Sim.GUIDON:
			return Color("b9a36e")
		Sim.FANION:
			return Color("a89068")
		Sim.PENNON:
			return Color("8d7350")
		Sim.GONFALON:
			return Color("7a6848")
		Sim.CHASTEL:
			return Color("3a4a6a")
		Sim.CHARITY:
			return Color("6a2a4a")
		Sim.CHAPLET:
			return Color("6a3d2a")
		Sim.CHAUSSE:
			return Color("3d4a8a")
		Sim.CHAPÉ:
			return Color("1e6e5a")
		Sim.CHAMPAGNE:
			return Color("6e4a1e")
		Sim.ENDORS:
			return Color("4a2a6a")
		Sim.HUMETTY:
			return Color("3d4a22")
		Sim.COTTISE:
			return Color("1a4a5c")
		Sim.MASCLE:
			return Color("6b2d5b")
		Sim.FUSIL:
			return Color("0e6b5c")
		Sim.GUSSET:
			return Color("1f4e79")
		Sim.GORE:
			return Color("8a4b1f")
		Sim.FLANCH:
			return Color("2e6a4f")
		Sim.BORDURE:
			return Color("6e3a5a")
		Sim.FLAUNCH:
			return Color("3a5a6e")
		Sim.TRESSURE:
			return Color("6b3f2a")
		Sim.ORLE:
			return Color("5a3d6e")
		Sim.SALTIRE:
			return Color("1f6b4a")
		Sim.CHIEF:
			return Color("7a2e24")
		Sim.FESS:
			return Color("1f4d6e")
		Sim.PILE:
			return Color("4a3f28")
		Sim.GYRON:
			return Color("6b3a4a")
		Sim.PENNONCEL:
			return Color("3d5a80")
		Sim.SWALLOWTAIL:
			return Color("245c48")
		Sim.BANDEROLE:
			return Color("6a3048")
		Sim.PAVILION:
			return Color("16324a")
		Sim.BANNERET:
			return Color("1f4a3a")
		Sim.COLOUR:
			return Color("4a3a1f")
		Sim.GONFANON:
			return Color("3f2f5a")
		Sim.ANCIENT:
			return Color("4a2f3a")
		Sim.WHEFT:
			return Color("3d5a40")
		Sim.PENDANT:
			return Color("2f4a6e")
		Sim.BANNEROL:
			return Color("6e2f4a")
		Sim.STREAMER:
			return Color("1f6f78")
		Sim.SIGNUM:
			return Color("8a5a2b")
		Sim.LABARUM:
			return Color("5b3a6e")
		Sim.VEXILLUM:
			return Color("8a4e32")
		Sim.ORIFLAMME:
			return Color("c4a36a")
		_:
			return Color("f4efe6")


func _mode_name(mode: int) -> String:
	match mode:
		Sim.RAKE:
			return "Rake"
		Sim.STACK:
			return "Stack"
		Sim.COVER:
			return "Cover"
		Sim.TRAIL:
			return "Trail"
		Sim.PAN:
			return "Pan"
		Sim.CRIB:
			return "Crib"
		Sim.SHIP:
			return "Ship"
		Sim.STALL:
			return "Stall"
		Sim.YARD:
			return "Yard"
		Sim.BUNK:
			return "Bunk"
		Sim.LOFT:
			return "Loft"
		Sim.GATE:
			return "Gate"
		Sim.WAGE:
			return "Wage"
		Sim.RELIEF:
			return "Relief"
		Sim.WATCH:
			return "Watch"
		Sim.LAMP:
			return "Lamp"
		Sim.BELL:
			return "Bell"
		Sim.HORN:
			return "Horn"
		Sim.FLAG:
			return "Flag"
		Sim.BANNER:
			return "Banner"
		Sim.PENNANT:
			return "Pennant"
		Sim.STANDARD:
			return "Standard"
		Sim.JACK:
			return "Jack"
		Sim.ENSIGN:
			return "Ensign"
		Sim.BURGEE:
			return "Burgee"
		Sim.CORNET:
			return "Cornet"
		Sim.GUIDON:
			return "Guidon"
		Sim.FANION:
			return "Fanion"
		Sim.PENNON:
			return "Pennon"
		Sim.GONFALON:
			return "Gonfalon"
		Sim.CHASTEL:
			return "Chastel"
		Sim.CHARITY:
			return "Charity"
		Sim.CHAPLET:
			return "Chaplet"
		Sim.CHAUSSE:
			return "Chausse"
		Sim.CHAPÉ:
			return "Chapé"
		Sim.CHAMPAGNE:
			return "Champagne"
		Sim.ENDORS:
			return "Endors"
		Sim.HUMETTY:
			return "Humetty"
		Sim.COTTISE:
			return "Cottise"
		Sim.MASCLE:
			return "Mascle"
		Sim.FUSIL:
			return "Fusil"
		Sim.GUSSET:
			return "Gusset"
		Sim.GORE:
			return "Gore"
		Sim.FLANCH:
			return "Flanch"
		Sim.BORDURE:
			return "Bordure"
		Sim.FLAUNCH:
			return "Flaunch"
		Sim.TRESSURE:
			return "Tressure"
		Sim.ORLE:
			return "Orle"
		Sim.SALTIRE:
			return "Saltire"
		Sim.CHIEF:
			return "Chief"
		Sim.FESS:
			return "Fess"
		Sim.PILE:
			return "Pile"
		Sim.GYRON:
			return "Gyron"
		Sim.PENNONCEL:
			return "Pennoncel"
		Sim.SWALLOWTAIL:
			return "Swallowtail"
		Sim.BANDEROLE:
			return "Banderole"
		Sim.PAVILION:
			return "Pavilion"
		Sim.BANNERET:
			return "Banneret"
		Sim.COLOUR:
			return "Colour"
		Sim.GONFANON:
			return "Gonfanon"
		Sim.ANCIENT:
			return "Ancient"
		Sim.WHEFT:
			return "Wheft"
		Sim.PENDANT:
			return "Pendant"
		Sim.BANNEROL:
			return "Bannerol"
		Sim.STREAMER:
			return "Streamer"
		Sim.SIGNUM:
			return "Signum"
		Sim.LABARUM:
			return "Labarum"
		Sim.VEXILLUM:
			return "Vexillum"
		Sim.ORIFLAMME:
			return "Oriflamme"
		_:
			return "Erase"
