extends Control

# South Lantern Quay, then North Glass Reach, then the Turning Basin, then the
# Painted Lock, then the West Return, then the Meeting Glass, then the Tide
# Mirror, then the Shutter, then the Stain, then the Vane, then the Well,
# then the Siphon, then the Sluice, then the Weir, then the Lintel,
# then the Mullion, then the Transom, then the Casement, then the Jamb,
# then the Astragal, then the Scotia, then the Torus, then the Ogee, then the Ovolo, then the Cavetto, then the Fillet, then the Corona, then the Bead, then the Quirk, then the Cyma, then the Fascia, then the Soffit, then the Drip, then the Beak, then the Hood, then the Throat, then the Larmier, then the Cill, then the Threshold, then the Impost, then the Architrave, then the Archivolt, then the Abacus, then the Rebate, then the Echinus, then the Annulet, then the Listel, then the Necking, then the Taenia, then the Baguette, then the Reglet, then the Billet, then the Reed, then the Staff, then the Thumb, then the Roll, then the Gutta, then the Dentil, then the Cymatium.
# Pieces turn in place; a loose piece may also move
# between the sockets authored for that chart. Lock Chart asks the beam tracer
# whether every dock has its color and every hull is dark.

const Charts := preload("res://scripts/charts.gd")
const Tracer := preload("res://scripts/beam_tracer.gd")
const Hints := preload("res://scripts/hint.gd")
const Palette := preload("res://scripts/palette.gd")
const HarborBoard := preload("res://scripts/board.gd")
const TideClock := preload("res://scripts/tide_clock.gd")

static var persist_progress := true

const SAVE_PATH := "user://south_lantern_quay.cfg"
const HINTS_PER_CHART := 3

var charts: Array = []
var chart: Dictionary = {}
var state: Dictionary = {}
var chart_index := 0
var unlocked: Array[bool] = []
var solved: Array[bool] = []
var selected_id := ""
var hint_highlight := ""
var hints_left := HINTS_PER_CHART
var board_locked := false
var _laying_out := false

var board: HarborBoard
var teach_label: Label
var title_label: Label
var status_label: Label
var held_label: Label
var selected_label: Label
var tide_readout: Label
var hint_button: Button
var raise_button: Button
var lower_button: Button
var win_layer: Control
var win_body: Label
var win_next: Button
var chart_buttons: Array[Button] = []
var quay_grid: GridContainer
var reach_grid: GridContainer
var basin_grid: GridContainer
var paint_grid: GridContainer
var west_grid: GridContainer
var meet_grid: GridContainer
var tide_grid: GridContainer
var shutter_grid: GridContainer
var stain_grid: GridContainer
var vane_grid: GridContainer
var well_grid: GridContainer
var siphon_grid: GridContainer
var sluice_grid: GridContainer
var weir_grid: GridContainer
var lintel_grid: GridContainer
var mullion_grid: GridContainer
var transom_grid: GridContainer
var casement_grid: GridContainer
var jamb_grid: GridContainer
var astragal_grid: GridContainer
var scotia_grid: GridContainer
var torus_grid: GridContainer
var ogee_grid: GridContainer
var ovolo_grid: GridContainer
var cavetto_grid: GridContainer
var fillet_grid: GridContainer
var corona_grid: GridContainer
var bead_grid: GridContainer
var quirk_grid: GridContainer
var cyma_grid: GridContainer
var fascia_grid: GridContainer
var soffit_grid: GridContainer
var drip_grid: GridContainer
var beak_grid: GridContainer
var hood_grid: GridContainer
var throat_grid: GridContainer
var larmier_grid: GridContainer
var cill_grid: GridContainer
var threshold_grid: GridContainer
var impost_grid: GridContainer
var architrave_grid: GridContainer
var archivolt_grid: GridContainer
var abacus_grid: GridContainer
var rebate_grid: GridContainer
var echinus_grid: GridContainer
var annulet_grid: GridContainer
var listel_grid: GridContainer
var necking_grid: GridContainer
var taenia_grid: GridContainer
var baguette_grid: GridContainer
var reglet_grid: GridContainer
var billet_grid: GridContainer
var reed_grid: GridContainer
var staff_grid: GridContainer
var thumb_grid: GridContainer
var roll_grid: GridContainer
var gutta_grid: GridContainer
var dentil_grid: GridContainer
var cymatium_grid: GridContainer
var regula_grid: GridContainer
var apophyge_grid: GridContainer
var plinth_grid: GridContainer
var mutule_grid: GridContainer
var modillion_grid: GridContainer
var triglyph_grid: GridContainer
var acroterion_grid: GridContainer
var antefix_grid: GridContainer
var metope_grid: GridContainer
var antepagment_grid: GridContainer
var diazoma_grid: GridContainer
var sima_grid: GridContainer
var chamfer_grid: GridContainer
var girdle_grid: GridContainer
var trochilus_grid: GridContainer
var talon_grid: GridContainer
var bellcast_grid: GridContainer
var bolection_grid: GridContainer
var nosing_grid: GridContainer
var embrasure_grid: GridContainer
var splay_grid: GridContainer
var reveal_grid: GridContainer
var arris_grid: GridContainer
var ingo_grid: GridContainer
var scontion_grid: GridContainer
var scoinson_grid: GridContainer
var lining_grid: GridContainer
var backband_grid: GridContainer
var nogging_grid: GridContainer
var chambranle_grid: GridContainer
var dwang_grid: GridContainer
var cripple_grid: GridContainer
var ashlar_grid: GridContainer
var quoin_grid: GridContainer
var perpend_grid: GridContainer
var closer_grid: GridContainer
var voussoir_grid: GridContainer
var kneeler_grid: GridContainer
var skewback_grid: GridContainer
var springer_grid: GridContainer
var intrados_grid: GridContainer
var extrados_grid: GridContainer
var keystone_grid: GridContainer
var dosseret_grid: GridContainer
var spandrel_grid: GridContainer
var tympanum_grid: GridContainer
var respond_grid: GridContainer
var cordon_grid: GridContainer
var corbel_grid: GridContainer
var cartouche_grid: GridContainer
var console_grid: GridContainer
var crossette_grid: GridContainer
var crocket_grid: GridContainer
var dart_grid: GridContainer
var egg_grid: GridContainer
var fleuron_grid: GridContainer
var fret_grid: GridContainer
var frieze_grid: GridContainer
var fusarole_grid: GridContainer
var gadroon_grid: GridContainer
var gargoyle_grid: GridContainer
var geison_grid: GridContainer
var godroon_grid: GridContainer
var gola_grid: GridContainer
var gorge_grid: GridContainer
var goutte_grid: GridContainer
var grecque_grid: GridContainer
var grille_grid: GridContainer
var groin_grid: GridContainer
var guilloche_grid: GridContainer
var helix_grid: GridContainer
var interlace_grid: GridContainer
var diaper_grid: GridContainer
var knotwork_grid: GridContainer
var strapwork_grid: GridContainer
var basketwork_grid: GridContainer
var pelta_grid: GridContainer
var rinceau_grid: GridContainer
var palmette_grid: GridContainer
var patera_grid: GridContainer
var rosette_grid: GridContainer
var roundel_grid: GridContainer
var boss_grid: GridContainer
var medallion_grid: GridContainer
var quatrefoil_grid: GridContainer
var cinquefoil_grid: GridContainer
var sexfoil_grid: GridContainer
var heptfoil_grid: GridContainer
var octofoil_grid: GridContainer
var multifoil_grid: GridContainer
var polyfoil_grid: GridContainer
var nonfoil_grid: GridContainer
var unifoil_grid: GridContainer
var foilwork_grid: GridContainer
var foilage_grid: GridContainer
var trefoil_grid: GridContainer
var bifoil_grid: GridContainer
var hexafoil_grid: GridContainer
var septfoil_grid: GridContainer
var octafoil_grid: GridContainer
var nonafoil_grid: GridContainer
var decafoil_grid: GridContainer
var hendecafoil_grid: GridContainer
var tridecafoil_grid: GridContainer
var hexadecafoil_grid: GridContainer
var icosafoil_grid: GridContainer
var icositetrafoil_grid: GridContainer
var icosiheptafoil_grid: GridContainer
var triacontafoil_grid: GridContainer
var quay_book_button: Button
var reach_book_button: Button
var basin_book_button: Button
var paint_book_button: Button
var west_book_button: Button
var meet_book_button: Button
var tide_book_button: Button
var shutter_book_button: Button
var stain_book_button: Button
var vane_book_button: Button
var well_book_button: Button
var siphon_book_button: Button
var sluice_book_button: Button
var weir_book_button: Button
var lintel_book_button: Button
var mullion_book_button: Button
var transom_book_button: Button
var casement_book_button: Button
var jamb_book_button: Button
var astragal_book_button: Button
var scotia_book_button: Button
var torus_book_button: Button
var ogee_book_button: Button
var ovolo_book_button: Button
var cavetto_book_button: Button
var fillet_book_button: Button
var corona_book_button: Button
var bead_book_button: Button
var quirk_book_button: Button
var cyma_book_button: Button
var fascia_book_button: Button
var soffit_book_button: Button
var drip_book_button: Button
var beak_book_button: Button
var hood_book_button: Button
var throat_book_button: Button
var larmier_book_button: Button
var cill_book_button: Button
var threshold_book_button: Button
var impost_book_button: Button
var architrave_book_button: Button
var archivolt_book_button: Button
var abacus_book_button: Button
var rebate_book_button: Button
var echinus_book_button: Button
var annulet_book_button: Button
var listel_book_button: Button
var necking_book_button: Button
var taenia_book_button: Button
var baguette_book_button: Button
var reglet_book_button: Button
var billet_book_button: Button
var reed_book_button: Button
var staff_book_button: Button
var thumb_book_button: Button
var roll_book_button: Button
var gutta_book_button: Button
var dentil_book_button: Button
var cymatium_book_button: Button
var regula_book_button: Button
var apophyge_book_button: Button
var plinth_book_button: Button
var mutule_book_button: Button
var modillion_book_button: Button
var triglyph_book_button: Button
var acroterion_book_button: Button
var antefix_book_button: Button
var metope_book_button: Button
var antepagment_book_button: Button
var diazoma_book_button: Button
var sima_book_button: Button
var chamfer_book_button: Button
var girdle_book_button: Button
var trochilus_book_button: Button
var talon_book_button: Button
var bellcast_book_button: Button
var bolection_book_button: Button
var nosing_book_button: Button
var embrasure_book_button: Button
var splay_book_button: Button
var reveal_book_button: Button
var arris_book_button: Button
var ingo_book_button: Button
var scontion_book_button: Button
var scoinson_book_button: Button
var lining_book_button: Button
var backband_book_button: Button
var nogging_book_button: Button
var chambranle_book_button: Button
var dwang_book_button: Button
var cripple_book_button: Button
var ashlar_book_button: Button
var quoin_book_button: Button
var perpend_book_button: Button
var closer_book_button: Button
var voussoir_book_button: Button
var kneeler_book_button: Button
var skewback_book_button: Button
var springer_book_button: Button
var intrados_book_button: Button
var extrados_book_button: Button
var keystone_book_button: Button
var dosseret_book_button: Button
var spandrel_book_button: Button
var tympanum_book_button: Button
var respond_book_button: Button
var cordon_book_button: Button
var corbel_book_button: Button
var cartouche_book_button: Button
var console_book_button: Button
var crossette_book_button: Button
var crocket_book_button: Button
var dart_book_button: Button
var egg_book_button: Button
var fleuron_book_button: Button
var fret_book_button: Button
var frieze_book_button: Button
var fusarole_book_button: Button
var gadroon_book_button: Button
var gargoyle_book_button: Button
var geison_book_button: Button
var godroon_book_button: Button
var gola_book_button: Button
var gorge_book_button: Button
var goutte_book_button: Button
var grecque_book_button: Button
var grille_book_button: Button
var groin_book_button: Button
var guilloche_book_button: Button
var helix_book_button: Button
var interlace_book_button: Button
var diaper_book_button: Button
var knotwork_book_button: Button
var strapwork_book_button: Button
var basketwork_book_button: Button
var pelta_book_button: Button
var rinceau_book_button: Button
var palmette_book_button: Button
var patera_book_button: Button
var rosette_book_button: Button
var roundel_book_button: Button
var boss_book_button: Button
var medallion_book_button: Button
var quatrefoil_book_button: Button
var cinquefoil_book_button: Button
var sexfoil_book_button: Button
var heptfoil_book_button: Button
var octofoil_book_button: Button
var multifoil_book_button: Button
var polyfoil_book_button: Button
var nonfoil_book_button: Button
var unifoil_book_button: Button
var foilwork_book_button: Button
var foilage_book_button: Button
var trefoil_book_button: Button
var bifoil_book_button: Button
var hexafoil_book_button: Button
var septfoil_book_button: Button
var octafoil_book_button: Button
var nonafoil_book_button: Button
var decafoil_book_button: Button
var hendecafoil_book_button: Button
var tridecafoil_book_button: Button
var hexadecafoil_book_button: Button
var icosafoil_book_button: Button
var icositetrafoil_book_button: Button
var icosiheptafoil_book_button: Button
var triacontafoil_book_button: Button
var harbor_label: Label
var _book_place: Array[int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
var tide_clock: TideClock
var _side: Panel

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	charts = Charts.all()
	unlocked.resize(charts.size())
	solved.resize(charts.size())
	unlocked[0] = true
	_build_ui()
	_load_progress()
	select_chart(0)
	resized.connect(_layout)
	_layout()

func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Palette.NIGHT
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	board = HarborBoard.new()
	board.z_index = 1
	add_child(board)

	_side = Panel.new()
	_side.z_index = 2
	_side.add_theme_stylebox_override("panel", _style(Palette.PANEL, Palette.PANEL_EDGE, 10))
	add_child(_side)

	var scroll := ScrollContainer.new()
	scroll.set_anchors_preset(Control.PRESET_FULL_RECT)
	scroll.offset_left = 14
	scroll.offset_top = 10
	scroll.offset_right = -12
	scroll.offset_bottom = -10
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	_side.add_child(scroll)

	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.add_theme_constant_override("separation", 3)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scroll.add_child(box)

	var harbor := _label("Harbor Glass", 26, Palette.LANTERN)
	harbor.autowrap_mode = TextServer.AUTOWRAP_OFF
	box.add_child(harbor)
	harbor_label = _label(Charts.HARBOR, 14, Palette.MUTED)
	harbor_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	box.add_child(harbor_label)

	var book_col := VBoxContainer.new()
	book_col.add_theme_constant_override("separation", 1)
	box.add_child(book_col)
	var book_row := HBoxContainer.new()
	book_row.add_theme_constant_override("separation", 6)
	var book_row_b := HBoxContainer.new()
	book_row_b.add_theme_constant_override("separation", 6)
	var book_row_c := HBoxContainer.new()
	book_row_c.add_theme_constant_override("separation", 6)
	var book_row_d := HBoxContainer.new()
	book_row_d.add_theme_constant_override("separation", 6)
	var book_row_e := HBoxContainer.new()
	book_row_e.add_theme_constant_override("separation", 6)
	var book_row_f := HBoxContainer.new()
	book_row_f.add_theme_constant_override("separation", 6)
	var book_row_g := HBoxContainer.new()
	book_row_g.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row)
	book_col.add_child(book_row_b)
	book_col.add_child(book_row_c)
	book_col.add_child(book_row_d)
	book_col.add_child(book_row_e)
	book_col.add_child(book_row_f)
	book_col.add_child(book_row_g)
	var book_row_h := HBoxContainer.new()
	book_row_h.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_h)
	var book_row_i := HBoxContainer.new()
	book_row_i.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_i)
	var book_row_j := HBoxContainer.new()
	book_row_j.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_j)
	var book_row_k := HBoxContainer.new()
	book_row_k.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_k)
	var book_row_l := HBoxContainer.new()
	book_row_l.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_l)
	var book_row_m := HBoxContainer.new()
	book_row_m.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_m)
	var book_row_n := HBoxContainer.new()
	book_row_n.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_n)
	var book_row_o := HBoxContainer.new()
	book_row_o.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_o)
	var book_row_p := HBoxContainer.new()
	book_row_p.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_p)
	var book_row_q := HBoxContainer.new()
	book_row_q.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_q)
	var book_row_r := HBoxContainer.new()
	book_row_r.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_r)
	var book_row_s := HBoxContainer.new()
	book_row_s.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_s)
	var book_row_t := HBoxContainer.new()
	book_row_t.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_t)
	var book_row_u := HBoxContainer.new()
	book_row_u.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_u)
	var book_row_v := HBoxContainer.new()
	book_row_v.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_v)
	var book_row_w := HBoxContainer.new()
	book_row_w.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_w)
	var book_row_x := HBoxContainer.new()
	book_row_x.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_x)
	var book_row_y := HBoxContainer.new()
	book_row_y.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_y)
	var book_row_z := HBoxContainer.new()
	book_row_z.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_z)
	var book_row_aa := HBoxContainer.new()
	book_row_aa.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_aa)
	var book_row_ab := HBoxContainer.new()
	book_row_ab.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ab)
	var book_row_ac := HBoxContainer.new()
	book_row_ac.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ac)
	var book_row_ad := HBoxContainer.new()
	book_row_ad.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ad)
	var book_row_ae := HBoxContainer.new()
	book_row_ae.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ae)
	var book_row_af := HBoxContainer.new()
	book_row_af.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_af)
	var book_row_ag := HBoxContainer.new()
	book_row_ag.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ag)
	var book_row_ah := HBoxContainer.new()
	book_row_ah.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ah)
	var book_row_ai := HBoxContainer.new()
	book_row_ai.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ai)
	var book_row_aj := HBoxContainer.new()
	book_row_aj.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_aj)
	var book_row_ak := HBoxContainer.new()
	book_row_ak.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ak)
	var book_row_al := HBoxContainer.new()
	book_row_al.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_al)
	var book_row_am := HBoxContainer.new()
	book_row_am.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_am)
	var book_row_an := HBoxContainer.new()
	book_row_an.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_an)
	var book_row_ao := HBoxContainer.new()
	book_row_ao.add_theme_constant_override("separation", 6)
	book_col.add_child(book_row_ao)
	quay_book_button = _button("Quay")
	quay_book_button.tooltip_text = Charts.HARBOR
	quay_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	quay_book_button.pressed.connect(_on_book_pressed.bind(0))
	reach_book_button = _button("Reach")
	reach_book_button.tooltip_text = Charts.REACH
	reach_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reach_book_button.pressed.connect(_on_book_pressed.bind(1))
	basin_book_button = _button("Basin")
	basin_book_button.tooltip_text = Charts.BASIN
	basin_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	basin_book_button.pressed.connect(_on_book_pressed.bind(2))
	paint_book_button = _button("Paint")
	paint_book_button.tooltip_text = Charts.PAINTED
	paint_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	paint_book_button.pressed.connect(_on_book_pressed.bind(3))
	west_book_button = _button("West")
	west_book_button.tooltip_text = Charts.WEST
	west_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	west_book_button.pressed.connect(_on_book_pressed.bind(4))
	meet_book_button = _button("Meet")
	meet_book_button.tooltip_text = Charts.MEET
	meet_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	meet_book_button.pressed.connect(_on_book_pressed.bind(5))
	tide_book_button = _button("Tide")
	tide_book_button.tooltip_text = Charts.TIDE
	tide_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tide_book_button.pressed.connect(_on_book_pressed.bind(6))
	shutter_book_button = _button("Shutter")
	shutter_book_button.tooltip_text = Charts.SHUTTER
	shutter_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	shutter_book_button.pressed.connect(_on_book_pressed.bind(7))
	stain_book_button = _button("Stain")
	stain_book_button.tooltip_text = Charts.STAIN
	stain_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stain_book_button.pressed.connect(_on_book_pressed.bind(8))
	vane_book_button = _button("Vane")
	vane_book_button.tooltip_text = Charts.VANE
	vane_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	vane_book_button.pressed.connect(_on_book_pressed.bind(9))
	well_book_button = _button("Well")
	well_book_button.tooltip_text = Charts.WELL
	well_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	well_book_button.pressed.connect(_on_book_pressed.bind(10))
	siphon_book_button = _button("Siphon")
	siphon_book_button.tooltip_text = Charts.SIPHON
	siphon_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	siphon_book_button.pressed.connect(_on_book_pressed.bind(11))
	sluice_book_button = _button("Sluice")
	sluice_book_button.tooltip_text = Charts.SLUICE
	sluice_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sluice_book_button.pressed.connect(_on_book_pressed.bind(12))
	weir_book_button = _button("Weir")
	weir_book_button.tooltip_text = Charts.WEIR
	weir_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	weir_book_button.pressed.connect(_on_book_pressed.bind(13))
	lintel_book_button = _button("Lintel")
	lintel_book_button.tooltip_text = Charts.LINTEL
	lintel_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lintel_book_button.pressed.connect(_on_book_pressed.bind(14))
	mullion_book_button = _button("Mullion")
	mullion_book_button.tooltip_text = Charts.MULLION
	mullion_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mullion_book_button.pressed.connect(_on_book_pressed.bind(15))
	transom_book_button = _button("Transom")
	transom_book_button.tooltip_text = Charts.TRANSOM
	transom_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	transom_book_button.pressed.connect(_on_book_pressed.bind(16))
	casement_book_button = _button("Casement")
	casement_book_button.tooltip_text = Charts.CASEMENT
	casement_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	casement_book_button.pressed.connect(_on_book_pressed.bind(17))
	jamb_book_button = _button("Jamb")
	jamb_book_button.tooltip_text = Charts.JAMB
	jamb_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	jamb_book_button.pressed.connect(_on_book_pressed.bind(18))
	astragal_book_button = _button("Astragal")
	astragal_book_button.tooltip_text = Charts.ASTRAGAL
	astragal_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	astragal_book_button.pressed.connect(_on_book_pressed.bind(19))
	scotia_book_button = _button("Scotia")
	scotia_book_button.tooltip_text = Charts.SCOTIA
	scotia_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scotia_book_button.pressed.connect(_on_book_pressed.bind(20))
	torus_book_button = _button("Torus")
	torus_book_button.tooltip_text = Charts.TORUS
	torus_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	torus_book_button.pressed.connect(_on_book_pressed.bind(21))
	ogee_book_button = _button("Ogee")
	ogee_book_button.tooltip_text = Charts.OGEE
	ogee_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ogee_book_button.pressed.connect(_on_book_pressed.bind(22))
	ovolo_book_button = _button("Ovolo")
	ovolo_book_button.tooltip_text = Charts.OVOLO
	ovolo_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ovolo_book_button.pressed.connect(_on_book_pressed.bind(23))
	cavetto_book_button = _button("Cavetto")
	cavetto_book_button.tooltip_text = Charts.CAVETTO
	cavetto_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cavetto_book_button.pressed.connect(_on_book_pressed.bind(24))
	fillet_book_button = _button("Fillet")
	fillet_book_button.tooltip_text = Charts.FILLET
	fillet_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fillet_book_button.pressed.connect(_on_book_pressed.bind(25))
	corona_book_button = _button("Corona")
	corona_book_button.tooltip_text = Charts.CORONA
	corona_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	corona_book_button.pressed.connect(_on_book_pressed.bind(26))
	bead_book_button = _button("Bead")
	bead_book_button.tooltip_text = Charts.BEAD
	bead_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bead_book_button.pressed.connect(_on_book_pressed.bind(27))
	quirk_book_button = _button("Quirk")
	quirk_book_button.tooltip_text = Charts.QUIRK
	quirk_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	quirk_book_button.pressed.connect(_on_book_pressed.bind(28))
	cyma_book_button = _button("Cyma")
	cyma_book_button.tooltip_text = Charts.CYMA
	cyma_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cyma_book_button.pressed.connect(_on_book_pressed.bind(29))
	fascia_book_button = _button("Fascia")
	fascia_book_button.tooltip_text = Charts.FASCIA
	fascia_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fascia_book_button.pressed.connect(_on_book_pressed.bind(30))
	soffit_book_button = _button("Soffit")
	soffit_book_button.tooltip_text = Charts.SOFFIT
	soffit_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	soffit_book_button.pressed.connect(_on_book_pressed.bind(31))
	drip_book_button = _button("Drip")
	drip_book_button.tooltip_text = Charts.DRIP
	drip_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	drip_book_button.pressed.connect(_on_book_pressed.bind(32))
	beak_book_button = _button("Beak")
	beak_book_button.tooltip_text = Charts.BEAK
	beak_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	beak_book_button.pressed.connect(_on_book_pressed.bind(33))
	hood_book_button = _button("Hood")
	hood_book_button.tooltip_text = Charts.HOOD
	hood_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hood_book_button.pressed.connect(_on_book_pressed.bind(34))
	throat_book_button = _button("Throat")
	throat_book_button.tooltip_text = Charts.THROAT
	throat_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	throat_book_button.pressed.connect(_on_book_pressed.bind(35))
	larmier_book_button = _button("Larmier")
	larmier_book_button.tooltip_text = Charts.LARMIER
	larmier_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	larmier_book_button.pressed.connect(_on_book_pressed.bind(36))
	cill_book_button = _button("Cill")
	cill_book_button.tooltip_text = Charts.CILL
	cill_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cill_book_button.pressed.connect(_on_book_pressed.bind(37))
	book_row.add_child(quay_book_button)
	book_row.add_child(reach_book_button)
	book_row.add_child(basin_book_button)
	book_row.add_child(paint_book_button)
	book_row_b.add_child(west_book_button)
	book_row_b.add_child(meet_book_button)
	book_row_b.add_child(tide_book_button)
	book_row_b.add_child(shutter_book_button)
	book_row_c.add_child(stain_book_button)
	book_row_c.add_child(vane_book_button)
	book_row_c.add_child(well_book_button)
	book_row_c.add_child(siphon_book_button)
	book_row_d.add_child(sluice_book_button)
	book_row_d.add_child(weir_book_button)
	book_row_d.add_child(lintel_book_button)
	book_row_d.add_child(mullion_book_button)
	book_row_d.add_child(transom_book_button)
	book_row_d.add_child(casement_book_button)
	book_row_e.add_child(jamb_book_button)
	book_row_e.add_child(astragal_book_button)
	book_row_e.add_child(scotia_book_button)
	book_row_e.add_child(torus_book_button)
	book_row_e.add_child(ogee_book_button)
	book_row_e.add_child(ovolo_book_button)
	book_row_f.add_child(cavetto_book_button)
	book_row_f.add_child(fillet_book_button)
	book_row_f.add_child(corona_book_button)
	grecque_book_button = _button("Grecque")
	grecque_book_button.tooltip_text = Charts.GRECQUE
	grecque_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grecque_book_button.pressed.connect(_on_book_pressed.bind(125))
	book_row_f.add_child(grecque_book_button)
	book_row_g.add_child(bead_book_button)
	book_row_g.add_child(quirk_book_button)
	book_row_g.add_child(cyma_book_button)
	book_row_g.add_child(fascia_book_button)
	book_row_h.add_child(soffit_book_button)
	book_row_h.add_child(drip_book_button)
	book_row_h.add_child(beak_book_button)
	goutte_book_button = _button("Goutte")
	goutte_book_button.tooltip_text = Charts.GOUTTE
	goutte_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	goutte_book_button.pressed.connect(_on_book_pressed.bind(124))
	book_row_h.add_child(goutte_book_button)
	book_row_i.add_child(hood_book_button)
	book_row_i.add_child(throat_book_button)
	book_row_i.add_child(larmier_book_button)
	book_row_i.add_child(cill_book_button)
	threshold_book_button = _button("Threshold")
	threshold_book_button.tooltip_text = Charts.THRESHOLD
	threshold_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	threshold_book_button.pressed.connect(_on_book_pressed.bind(38))
	book_row_j.add_child(threshold_book_button)
	impost_book_button = _button("Impost")
	impost_book_button.tooltip_text = Charts.IMPOST
	impost_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	impost_book_button.pressed.connect(_on_book_pressed.bind(39))
	book_row_j.add_child(impost_book_button)
	dwang_book_button = _button("Dwang")
	dwang_book_button.tooltip_text = Charts.DWANG
	dwang_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dwang_book_button.pressed.connect(_on_book_pressed.bind(89))
	book_row_j.add_child(dwang_book_button)
	helix_book_button = _button("Helix")
	helix_book_button.tooltip_text = Charts.HELIX
	helix_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	helix_book_button.pressed.connect(_on_book_pressed.bind(129))
	book_row_j.add_child(helix_book_button)
	architrave_book_button = _button("Architrave")
	architrave_book_button.tooltip_text = Charts.ARCHITRAVE
	architrave_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	architrave_book_button.pressed.connect(_on_book_pressed.bind(40))
	book_row_k.add_child(architrave_book_button)
	cripple_book_button = _button("Cripple")
	cripple_book_button.tooltip_text = Charts.CRIPPLE
	cripple_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cripple_book_button.pressed.connect(_on_book_pressed.bind(90))
	book_row_k.add_child(cripple_book_button)
	cartouche_book_button = _button("Cartouche")
	cartouche_book_button.tooltip_text = Charts.CARTOUCHE
	cartouche_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cartouche_book_button.pressed.connect(_on_book_pressed.bind(108))
	book_row_k.add_child(cartouche_book_button)
	archivolt_book_button = _button("Archivolt")
	archivolt_book_button.tooltip_text = Charts.ARCHIVOLT
	archivolt_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	archivolt_book_button.pressed.connect(_on_book_pressed.bind(41))
	book_row_l.add_child(archivolt_book_button)
	ashlar_book_button = _button("Ashlar")
	ashlar_book_button.tooltip_text = Charts.ASHLAR
	ashlar_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ashlar_book_button.pressed.connect(_on_book_pressed.bind(91))
	book_row_l.add_child(ashlar_book_button)
	console_book_button = _button("Console")
	console_book_button.tooltip_text = Charts.CONSOLE
	console_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	console_book_button.pressed.connect(_on_book_pressed.bind(109))
	book_row_l.add_child(console_book_button)
	abacus_book_button = _button("Abacus")
	abacus_book_button.tooltip_text = Charts.ABACUS
	abacus_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	abacus_book_button.pressed.connect(_on_book_pressed.bind(42))
	book_row_m.add_child(abacus_book_button)
	quoin_book_button = _button("Quoin")
	quoin_book_button.tooltip_text = Charts.QUOIN
	quoin_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	quoin_book_button.pressed.connect(_on_book_pressed.bind(92))
	book_row_m.add_child(quoin_book_button)
	crossette_book_button = _button("Crossette")
	crossette_book_button.tooltip_text = Charts.CROSSETTE
	crossette_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	crossette_book_button.pressed.connect(_on_book_pressed.bind(110))
	book_row_m.add_child(crossette_book_button)
	rebate_book_button = _button("Rebate")
	rebate_book_button.tooltip_text = Charts.REBATE
	rebate_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rebate_book_button.pressed.connect(_on_book_pressed.bind(43))
	book_row_n.add_child(rebate_book_button)
	perpend_book_button = _button("Perpend")
	perpend_book_button.tooltip_text = Charts.PERPEND
	perpend_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	perpend_book_button.pressed.connect(_on_book_pressed.bind(93))
	book_row_n.add_child(perpend_book_button)
	crocket_book_button = _button("Crocket")
	crocket_book_button.tooltip_text = Charts.CROCKET
	crocket_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	crocket_book_button.pressed.connect(_on_book_pressed.bind(111))
	book_row_n.add_child(crocket_book_button)
	echinus_book_button = _button("Echinus")
	echinus_book_button.tooltip_text = Charts.ECHINUS
	echinus_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	echinus_book_button.pressed.connect(_on_book_pressed.bind(44))
	book_row_o.add_child(echinus_book_button)
	closer_book_button = _button("Closer")
	closer_book_button.tooltip_text = Charts.CLOSER
	closer_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	closer_book_button.pressed.connect(_on_book_pressed.bind(94))
	book_row_o.add_child(closer_book_button)
	dart_book_button = _button("Dart")
	dart_book_button.tooltip_text = Charts.DART
	dart_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dart_book_button.pressed.connect(_on_book_pressed.bind(112))
	book_row_o.add_child(dart_book_button)
	grille_book_button = _button("Grille")
	grille_book_button.tooltip_text = Charts.GRILLE
	grille_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grille_book_button.pressed.connect(_on_book_pressed.bind(126))
	book_row_o.add_child(grille_book_button)
	annulet_book_button = _button("Annulet")
	annulet_book_button.tooltip_text = Charts.ANNULET
	annulet_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	annulet_book_button.pressed.connect(_on_book_pressed.bind(45))
	book_row_p.add_child(annulet_book_button)
	voussoir_book_button = _button("Voussoir")
	voussoir_book_button.tooltip_text = Charts.VOUSSOIR
	voussoir_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	voussoir_book_button.pressed.connect(_on_book_pressed.bind(95))
	book_row_p.add_child(voussoir_book_button)
	egg_book_button = _button("Egg")
	egg_book_button.tooltip_text = Charts.EGG
	egg_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	egg_book_button.pressed.connect(_on_book_pressed.bind(113))
	book_row_p.add_child(egg_book_button)
	diaper_book_button = _button("Diaper")
	diaper_book_button.tooltip_text = Charts.DIAPER
	diaper_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	diaper_book_button.pressed.connect(_on_book_pressed.bind(131))
	book_row_p.add_child(diaper_book_button)
	listel_book_button = _button("Listel")
	listel_book_button.tooltip_text = Charts.LISTEL
	listel_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	listel_book_button.pressed.connect(_on_book_pressed.bind(46))
	book_row_q.add_child(listel_book_button)
	kneeler_book_button = _button("Kneeler")
	kneeler_book_button.tooltip_text = Charts.KNEELER
	kneeler_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	kneeler_book_button.pressed.connect(_on_book_pressed.bind(96))
	book_row_q.add_child(kneeler_book_button)
	fleuron_book_button = _button("Fleuron")
	fleuron_book_button.tooltip_text = Charts.FLEURON
	fleuron_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fleuron_book_button.pressed.connect(_on_book_pressed.bind(114))
	book_row_q.add_child(fleuron_book_button)
	medallion_book_button = _button("Medallion")
	medallion_book_button.tooltip_text = Charts.MEDALLION
	medallion_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	medallion_book_button.pressed.connect(_on_book_pressed.bind(142))
	book_row_q.add_child(medallion_book_button)
	necking_book_button = _button("Necking")
	necking_book_button.tooltip_text = Charts.NECKING
	necking_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	necking_book_button.pressed.connect(_on_book_pressed.bind(47))
	book_row_r.add_child(necking_book_button)
	skewback_book_button = _button("Skewback")
	skewback_book_button.tooltip_text = Charts.SKEWBACK
	skewback_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	skewback_book_button.pressed.connect(_on_book_pressed.bind(97))
	book_row_r.add_child(skewback_book_button)
	fret_book_button = _button("Fret")
	fret_book_button.tooltip_text = Charts.FRET
	fret_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fret_book_button.pressed.connect(_on_book_pressed.bind(115))
	book_row_r.add_child(fret_book_button)
	quatrefoil_book_button = _button("Quatrefoil")
	quatrefoil_book_button.tooltip_text = Charts.QUATREFOIL
	quatrefoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	quatrefoil_book_button.pressed.connect(_on_book_pressed.bind(143))
	book_row_r.add_child(quatrefoil_book_button)
	taenia_book_button = _button("Taenia")
	taenia_book_button.tooltip_text = Charts.TAENIA
	taenia_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	taenia_book_button.pressed.connect(_on_book_pressed.bind(48))
	book_row_s.add_child(taenia_book_button)
	springer_book_button = _button("Springer")
	springer_book_button.tooltip_text = Charts.SPRINGER
	springer_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	springer_book_button.pressed.connect(_on_book_pressed.bind(98))
	book_row_s.add_child(springer_book_button)
	frieze_book_button = _button("Frieze")
	frieze_book_button.tooltip_text = Charts.FRIEZE
	frieze_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	frieze_book_button.pressed.connect(_on_book_pressed.bind(116))
	book_row_s.add_child(frieze_book_button)
	cinquefoil_book_button = _button("Cinquefoil")
	cinquefoil_book_button.tooltip_text = Charts.CINQUEFOIL
	cinquefoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cinquefoil_book_button.pressed.connect(_on_book_pressed.bind(144))
	book_row_s.add_child(cinquefoil_book_button)
	baguette_book_button = _button("Baguette")
	baguette_book_button.tooltip_text = Charts.BAGUETTE
	baguette_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	baguette_book_button.pressed.connect(_on_book_pressed.bind(49))
	book_row_t.add_child(baguette_book_button)
	intrados_book_button = _button("Intrados")
	intrados_book_button.tooltip_text = Charts.INTRADOS
	intrados_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	intrados_book_button.pressed.connect(_on_book_pressed.bind(99))
	book_row_t.add_child(intrados_book_button)
	fusarole_book_button = _button("Fusarole")
	fusarole_book_button.tooltip_text = Charts.FUSAROLE
	fusarole_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	fusarole_book_button.pressed.connect(_on_book_pressed.bind(117))
	book_row_t.add_child(fusarole_book_button)
	sexfoil_book_button = _button("Sexfoil")
	sexfoil_book_button.tooltip_text = Charts.SEXFOIL
	sexfoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sexfoil_book_button.pressed.connect(_on_book_pressed.bind(145))
	book_row_t.add_child(sexfoil_book_button)
	reglet_book_button = _button("Reglet")
	reglet_book_button.tooltip_text = Charts.REGLET
	reglet_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reglet_book_button.pressed.connect(_on_book_pressed.bind(50))
	book_row_u.add_child(reglet_book_button)
	extrados_book_button = _button("Extrados")
	extrados_book_button.tooltip_text = Charts.EXTRADOS
	extrados_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	extrados_book_button.pressed.connect(_on_book_pressed.bind(100))
	book_row_u.add_child(extrados_book_button)
	gadroon_book_button = _button("Gadroon")
	gadroon_book_button.tooltip_text = Charts.GADROON
	gadroon_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gadroon_book_button.pressed.connect(_on_book_pressed.bind(118))
	book_row_u.add_child(gadroon_book_button)
	heptfoil_book_button = _button("Heptfoil")
	heptfoil_book_button.tooltip_text = Charts.HEPTFOIL
	heptfoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heptfoil_book_button.pressed.connect(_on_book_pressed.bind(146))
	book_row_u.add_child(heptfoil_book_button)
	octofoil_book_button = _button("Octofoil")
	octofoil_book_button.tooltip_text = Charts.OCTOFOIL
	octofoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	octofoil_book_button.pressed.connect(_on_book_pressed.bind(147))
	book_row_al.add_child(octofoil_book_button)
	multifoil_book_button = _button("Multifoil")
	multifoil_book_button.tooltip_text = Charts.MULTIFOIL
	multifoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	multifoil_book_button.pressed.connect(_on_book_pressed.bind(148))
	book_row_al.add_child(multifoil_book_button)
	polyfoil_book_button = _button("Polyfoil")
	polyfoil_book_button.tooltip_text = Charts.POLYFOIL
	polyfoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	polyfoil_book_button.pressed.connect(_on_book_pressed.bind(149))
	book_row_al.add_child(polyfoil_book_button)
	nonfoil_book_button = _button("Nonfoil")
	nonfoil_book_button.tooltip_text = Charts.NONFOIL
	nonfoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nonfoil_book_button.pressed.connect(_on_book_pressed.bind(150))
	book_row_al.add_child(nonfoil_book_button)
	unifoil_book_button = _button("Unifoil")
	unifoil_book_button.tooltip_text = Charts.UNIFOIL
	unifoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	unifoil_book_button.pressed.connect(_on_book_pressed.bind(151))
	book_row_al.add_child(unifoil_book_button)
	foilwork_book_button = _button("Foilwork")
	foilwork_book_button.tooltip_text = Charts.FOILWORK
	foilwork_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foilwork_book_button.pressed.connect(_on_book_pressed.bind(152))
	book_row_al.add_child(foilwork_book_button)
	foilage_book_button = _button("Foilage")
	foilage_book_button.tooltip_text = Charts.FOILAGE
	foilage_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foilage_book_button.pressed.connect(_on_book_pressed.bind(153))
	book_row_am.add_child(foilage_book_button)
	trefoil_book_button = _button("Trefoil")
	trefoil_book_button.tooltip_text = Charts.TREFOIL
	trefoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	trefoil_book_button.pressed.connect(_on_book_pressed.bind(154))
	book_row_am.add_child(trefoil_book_button)
	bifoil_book_button = _button("Bifoil")
	bifoil_book_button.tooltip_text = Charts.BIFOIL
	bifoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bifoil_book_button.pressed.connect(_on_book_pressed.bind(155))
	book_row_am.add_child(bifoil_book_button)
	hexafoil_book_button = _button("Hexafoil")
	hexafoil_book_button.tooltip_text = Charts.HEXAFOIL
	hexafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hexafoil_book_button.pressed.connect(_on_book_pressed.bind(156))
	book_row_am.add_child(hexafoil_book_button)
	septfoil_book_button = _button("Septfoil")
	septfoil_book_button.tooltip_text = Charts.SEPTFOIL
	septfoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	septfoil_book_button.pressed.connect(_on_book_pressed.bind(157))
	book_row_am.add_child(septfoil_book_button)
	octafoil_book_button = _button("Octafoil")
	octafoil_book_button.tooltip_text = Charts.OCTAFOIL
	octafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	octafoil_book_button.pressed.connect(_on_book_pressed.bind(158))
	book_row_am.add_child(octafoil_book_button)
	nonafoil_book_button = _button("Nonafoil")
	nonafoil_book_button.tooltip_text = Charts.NONAFOIL
	nonafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nonafoil_book_button.pressed.connect(_on_book_pressed.bind(159))
	book_row_an.add_child(nonafoil_book_button)
	decafoil_book_button = _button("Decafoil")
	decafoil_book_button.tooltip_text = Charts.DECAFOIL
	decafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	decafoil_book_button.pressed.connect(_on_book_pressed.bind(160))
	book_row_ao.add_child(decafoil_book_button)
	hendecafoil_book_button = _button("Hendecafoil")
	hendecafoil_book_button.tooltip_text = Charts.HENDECAFOIL
	hendecafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hendecafoil_book_button.pressed.connect(_on_book_pressed.bind(161))
	book_row_ao.add_child(hendecafoil_book_button)
	tridecafoil_book_button = _button("Tridecafoil")
	tridecafoil_book_button.tooltip_text = Charts.TRIDECAFOIL
	tridecafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tridecafoil_book_button.pressed.connect(_on_book_pressed.bind(162))
	book_row_ao.add_child(tridecafoil_book_button)
	hexadecafoil_book_button = _button("Hexadecafoil")
	hexadecafoil_book_button.tooltip_text = Charts.HEXADECAFOIL
	hexadecafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hexadecafoil_book_button.pressed.connect(_on_book_pressed.bind(163))
	book_row_ao.add_child(hexadecafoil_book_button)
	icosafoil_book_button = _button("Icosafoil")
	icosafoil_book_button.tooltip_text = Charts.ICOSAFOIL
	icosafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	icosafoil_book_button.pressed.connect(_on_book_pressed.bind(164))
	book_row_an.add_child(icosafoil_book_button)
	icositetrafoil_book_button = _button("Icositetrafoil")
	icositetrafoil_book_button.tooltip_text = Charts.ICOSITETRAFOIL
	icositetrafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	icositetrafoil_book_button.pressed.connect(_on_book_pressed.bind(165))
	book_row_an.add_child(icositetrafoil_book_button)
	icosiheptafoil_book_button = _button("Icosiheptafoil")
	icosiheptafoil_book_button.tooltip_text = Charts.ICOSIHEPTAFOIL
	icosiheptafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	icosiheptafoil_book_button.pressed.connect(_on_book_pressed.bind(166))
	book_row_an.add_child(icosiheptafoil_book_button)
	triacontafoil_book_button = _button("Triacontafoil")
	triacontafoil_book_button.tooltip_text = Charts.TRIACONTAFOIL
	triacontafoil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	triacontafoil_book_button.pressed.connect(_on_book_pressed.bind(167))
	book_row_v.add_child(triacontafoil_book_button)
	billet_book_button = _button("Billet")
	billet_book_button.tooltip_text = Charts.BILLET
	billet_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	billet_book_button.pressed.connect(_on_book_pressed.bind(51))
	book_row_v.add_child(billet_book_button)
	keystone_book_button = _button("Keystone")
	keystone_book_button.tooltip_text = Charts.KEYSTONE
	keystone_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	keystone_book_button.pressed.connect(_on_book_pressed.bind(101))
	book_row_v.add_child(keystone_book_button)
	gargoyle_book_button = _button("Gargoyle")
	gargoyle_book_button.tooltip_text = Charts.GARGOYLE
	gargoyle_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gargoyle_book_button.pressed.connect(_on_book_pressed.bind(119))
	book_row_v.add_child(gargoyle_book_button)
	reed_book_button = _button("Reed")
	reed_book_button.tooltip_text = Charts.REED
	reed_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reed_book_button.pressed.connect(_on_book_pressed.bind(52))
	book_row_w.add_child(reed_book_button)
	dosseret_book_button = _button("Dosseret")
	dosseret_book_button.tooltip_text = Charts.DOSSERET
	dosseret_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dosseret_book_button.pressed.connect(_on_book_pressed.bind(102))
	book_row_w.add_child(dosseret_book_button)
	geison_book_button = _button("Geison")
	geison_book_button.tooltip_text = Charts.GEISON
	geison_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	geison_book_button.pressed.connect(_on_book_pressed.bind(120))
	book_row_w.add_child(geison_book_button)
	knotwork_book_button = _button("Knotwork")
	knotwork_book_button.tooltip_text = Charts.KNOTWORK
	knotwork_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	knotwork_book_button.pressed.connect(_on_book_pressed.bind(132))
	book_row_w.add_child(knotwork_book_button)
	staff_book_button = _button("Staff")
	staff_book_button.tooltip_text = Charts.STAFF
	staff_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	staff_book_button.pressed.connect(_on_book_pressed.bind(53))
	book_row_x.add_child(staff_book_button)
	spandrel_book_button = _button("Spandrel")
	spandrel_book_button.tooltip_text = Charts.SPANDREL
	spandrel_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	spandrel_book_button.pressed.connect(_on_book_pressed.bind(103))
	book_row_x.add_child(spandrel_book_button)
	godroon_book_button = _button("Godroon")
	godroon_book_button.tooltip_text = Charts.GODROON
	godroon_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	godroon_book_button.pressed.connect(_on_book_pressed.bind(121))
	book_row_x.add_child(godroon_book_button)
	basketwork_book_button = _button("Basketwork")
	basketwork_book_button.tooltip_text = Charts.BASKETWORK
	basketwork_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	basketwork_book_button.pressed.connect(_on_book_pressed.bind(134))
	book_row_x.add_child(basketwork_book_button)
	thumb_book_button = _button("Thumb")
	thumb_book_button.tooltip_text = Charts.THUMB
	thumb_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	thumb_book_button.pressed.connect(_on_book_pressed.bind(54))
	book_row_y.add_child(thumb_book_button)
	tympanum_book_button = _button("Tympanum")
	tympanum_book_button.tooltip_text = Charts.TYMPANUM
	tympanum_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tympanum_book_button.pressed.connect(_on_book_pressed.bind(104))
	book_row_y.add_child(tympanum_book_button)
	gola_book_button = _button("Gola")
	gola_book_button.tooltip_text = Charts.GOLA
	gola_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gola_book_button.pressed.connect(_on_book_pressed.bind(122))
	book_row_y.add_child(gola_book_button)
	interlace_book_button = _button("Interlace")
	interlace_book_button.tooltip_text = Charts.INTERLACE
	interlace_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	interlace_book_button.pressed.connect(_on_book_pressed.bind(130))
	book_row_y.add_child(interlace_book_button)
	roll_book_button = _button("Roll")
	roll_book_button.tooltip_text = Charts.ROLL
	roll_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	roll_book_button.pressed.connect(_on_book_pressed.bind(55))
	book_row_z.add_child(roll_book_button)
	respond_book_button = _button("Respond")
	respond_book_button.tooltip_text = Charts.RESPOND
	respond_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	respond_book_button.pressed.connect(_on_book_pressed.bind(105))
	book_row_z.add_child(respond_book_button)
	gorge_book_button = _button("Gorge")
	gorge_book_button.tooltip_text = Charts.GORGE
	gorge_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gorge_book_button.pressed.connect(_on_book_pressed.bind(123))
	book_row_z.add_child(gorge_book_button)
	guilloche_book_button = _button("Guilloche")
	guilloche_book_button.tooltip_text = Charts.GUILLOCHE
	guilloche_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	guilloche_book_button.pressed.connect(_on_book_pressed.bind(128))
	book_row_z.add_child(guilloche_book_button)
	gutta_book_button = _button("Gutta")
	gutta_book_button.tooltip_text = Charts.GUTTA
	gutta_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gutta_book_button.pressed.connect(_on_book_pressed.bind(56))
	book_row_aa.add_child(gutta_book_button)
	cordon_book_button = _button("Cordon")
	cordon_book_button.tooltip_text = Charts.CORDON
	cordon_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cordon_book_button.pressed.connect(_on_book_pressed.bind(106))
	book_row_aa.add_child(cordon_book_button)
	corbel_book_button = _button("Corbel")
	corbel_book_button.tooltip_text = Charts.CORBEL
	corbel_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	corbel_book_button.pressed.connect(_on_book_pressed.bind(107))
	book_row_aa.add_child(corbel_book_button)
	groin_book_button = _button("Groin")
	groin_book_button.tooltip_text = Charts.GROIN
	groin_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	groin_book_button.pressed.connect(_on_book_pressed.bind(127))
	book_row_aa.add_child(groin_book_button)
	dentil_book_button = _button("Dentil")
	dentil_book_button.tooltip_text = Charts.DENTIL
	dentil_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dentil_book_button.pressed.connect(_on_book_pressed.bind(57))
	book_row_ab.add_child(dentil_book_button)
	cymatium_book_button = _button("Cymatium")
	cymatium_book_button.tooltip_text = Charts.CYMATIUM
	cymatium_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cymatium_book_button.pressed.connect(_on_book_pressed.bind(58))
	book_row_ab.add_child(cymatium_book_button)
	regula_book_button = _button("Regula")
	regula_book_button.tooltip_text = Charts.REGULA
	regula_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	regula_book_button.pressed.connect(_on_book_pressed.bind(59))
	book_row_ab.add_child(regula_book_button)
	apophyge_book_button = _button("Apophyge")
	apophyge_book_button.tooltip_text = Charts.APOPHYGE
	apophyge_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	apophyge_book_button.pressed.connect(_on_book_pressed.bind(60))
	book_row_ab.add_child(apophyge_book_button)
	plinth_book_button = _button("Plinth")
	plinth_book_button.tooltip_text = Charts.PLINTH
	plinth_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	plinth_book_button.pressed.connect(_on_book_pressed.bind(61))
	book_row_ac.add_child(plinth_book_button)
	mutule_book_button = _button("Mutule")
	mutule_book_button.tooltip_text = Charts.MUTULE
	mutule_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mutule_book_button.pressed.connect(_on_book_pressed.bind(62))
	book_row_ac.add_child(mutule_book_button)
	embrasure_book_button = _button("Embrasure")
	embrasure_book_button.tooltip_text = Charts.EMBRASURE
	embrasure_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	embrasure_book_button.pressed.connect(_on_book_pressed.bind(78))
	book_row_ac.add_child(embrasure_book_button)
	patera_book_button = _button("Patera")
	patera_book_button.tooltip_text = Charts.PATERA
	patera_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	patera_book_button.pressed.connect(_on_book_pressed.bind(138))
	book_row_ac.add_child(patera_book_button)
	modillion_book_button = _button("Modillion")
	modillion_book_button.tooltip_text = Charts.MODILLION
	modillion_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	modillion_book_button.pressed.connect(_on_book_pressed.bind(63))
	book_row_ad.add_child(modillion_book_button)
	splay_book_button = _button("Splay")
	splay_book_button.tooltip_text = Charts.SPLAY
	splay_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	splay_book_button.pressed.connect(_on_book_pressed.bind(79))
	book_row_ad.add_child(splay_book_button)
	lining_book_button = _button("Lining")
	lining_book_button.tooltip_text = Charts.LINING
	lining_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lining_book_button.pressed.connect(_on_book_pressed.bind(85))
	book_row_ad.add_child(lining_book_button)
	pelta_book_button = _button("Pelta")
	pelta_book_button.tooltip_text = Charts.PELTA
	pelta_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	pelta_book_button.pressed.connect(_on_book_pressed.bind(135))
	book_row_ad.add_child(pelta_book_button)
	triglyph_book_button = _button("Triglyph")
	triglyph_book_button.tooltip_text = Charts.TRIGLYPH
	triglyph_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	triglyph_book_button.pressed.connect(_on_book_pressed.bind(64))
	book_row_ae.add_child(triglyph_book_button)
	reveal_book_button = _button("Reveal")
	reveal_book_button.tooltip_text = Charts.REVEAL
	reveal_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reveal_book_button.pressed.connect(_on_book_pressed.bind(80))
	book_row_ae.add_child(reveal_book_button)
	backband_book_button = _button("Backband")
	backband_book_button.tooltip_text = Charts.BACKBAND
	backband_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	backband_book_button.pressed.connect(_on_book_pressed.bind(86))
	book_row_ae.add_child(backband_book_button)
	rinceau_book_button = _button("Rinceau")
	rinceau_book_button.tooltip_text = Charts.RINCEAU
	rinceau_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rinceau_book_button.pressed.connect(_on_book_pressed.bind(136))
	book_row_ae.add_child(rinceau_book_button)
	acroterion_book_button = _button("Acroterion")
	acroterion_book_button.tooltip_text = Charts.ACROTERION
	acroterion_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	acroterion_book_button.pressed.connect(_on_book_pressed.bind(65))
	book_row_af.add_child(acroterion_book_button)
	arris_book_button = _button("Arris")
	arris_book_button.tooltip_text = Charts.ARRIS
	arris_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	arris_book_button.pressed.connect(_on_book_pressed.bind(81))
	book_row_af.add_child(arris_book_button)
	nogging_book_button = _button("Nogging")
	nogging_book_button.tooltip_text = Charts.NOGGING
	nogging_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nogging_book_button.pressed.connect(_on_book_pressed.bind(87))
	book_row_af.add_child(nogging_book_button)
	rosette_book_button = _button("Rosette")
	rosette_book_button.tooltip_text = Charts.ROSETTE
	rosette_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rosette_book_button.pressed.connect(_on_book_pressed.bind(139))
	book_row_af.add_child(rosette_book_button)
	chambranle_book_button = _button("Chambranle")
	chambranle_book_button.tooltip_text = Charts.CHAMBRANLE
	chambranle_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chambranle_book_button.pressed.connect(_on_book_pressed.bind(88))
	antefix_book_button = _button("Antefix")
	antefix_book_button.tooltip_text = Charts.ANTEFIX
	antefix_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	antefix_book_button.pressed.connect(_on_book_pressed.bind(66))
	book_row_ag.add_child(antefix_book_button)
	ingo_book_button = _button("Ingo")
	ingo_book_button.tooltip_text = Charts.INGO
	ingo_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ingo_book_button.pressed.connect(_on_book_pressed.bind(82))
	book_row_ag.add_child(ingo_book_button)
	book_row_ag.add_child(chambranle_book_button)
	roundel_book_button = _button("Roundel")
	roundel_book_button.tooltip_text = Charts.ROUNDEL
	roundel_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	roundel_book_button.pressed.connect(_on_book_pressed.bind(140))
	book_row_ag.add_child(roundel_book_button)
	metope_book_button = _button("Metope")
	metope_book_button.tooltip_text = Charts.METOPE
	metope_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	metope_book_button.pressed.connect(_on_book_pressed.bind(67))
	book_row_ah.add_child(metope_book_button)
	scontion_book_button = _button("Scontion")
	scontion_book_button.tooltip_text = Charts.SCONTION
	scontion_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scontion_book_button.pressed.connect(_on_book_pressed.bind(83))
	book_row_ah.add_child(scontion_book_button)
	scoinson_book_button = _button("Scoinson")
	scoinson_book_button.tooltip_text = Charts.SCOINSON
	scoinson_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scoinson_book_button.pressed.connect(_on_book_pressed.bind(84))
	book_row_ah.add_child(scoinson_book_button)
	palmette_book_button = _button("Palmette")
	palmette_book_button.tooltip_text = Charts.PALMETTE
	palmette_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	palmette_book_button.pressed.connect(_on_book_pressed.bind(137))
	book_row_ah.add_child(palmette_book_button)
	antepagment_book_button = _button("Antepagment")
	antepagment_book_button.tooltip_text = Charts.ANTEPAGMENT
	antepagment_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	antepagment_book_button.pressed.connect(_on_book_pressed.bind(68))
	book_row_ai.add_child(antepagment_book_button)
	bolection_book_button = _button("Bolection")
	bolection_book_button.tooltip_text = Charts.BOLECTION
	bolection_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bolection_book_button.pressed.connect(_on_book_pressed.bind(76))
	book_row_ai.add_child(bolection_book_button)
	nosing_book_button = _button("Nosing")
	nosing_book_button.tooltip_text = Charts.NOSING
	nosing_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nosing_book_button.pressed.connect(_on_book_pressed.bind(77))
	book_row_ai.add_child(nosing_book_button)
	boss_book_button = _button("Boss")
	boss_book_button.tooltip_text = Charts.BOSS
	boss_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	boss_book_button.pressed.connect(_on_book_pressed.bind(141))
	book_row_ai.add_child(boss_book_button)
	diazoma_book_button = _button("Diazoma")
	diazoma_book_button.tooltip_text = Charts.DIAZOMA
	diazoma_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	diazoma_book_button.pressed.connect(_on_book_pressed.bind(69))
	book_row_aj.add_child(diazoma_book_button)
	talon_book_button = _button("Talon")
	talon_book_button.tooltip_text = Charts.TALON
	talon_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	talon_book_button.pressed.connect(_on_book_pressed.bind(74))
	book_row_aj.add_child(talon_book_button)
	bellcast_book_button = _button("Bellcast")
	bellcast_book_button.tooltip_text = Charts.BELLCAST
	bellcast_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bellcast_book_button.pressed.connect(_on_book_pressed.bind(75))
	book_row_aj.add_child(bellcast_book_button)
	strapwork_book_button = _button("Strapwork")
	strapwork_book_button.tooltip_text = Charts.STRAPWORK
	strapwork_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	strapwork_book_button.pressed.connect(_on_book_pressed.bind(133))
	book_row_aj.add_child(strapwork_book_button)
	sima_book_button = _button("Sima")
	sima_book_button.tooltip_text = Charts.SIMA
	sima_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sima_book_button.pressed.connect(_on_book_pressed.bind(70))
	book_row_ak.add_child(sima_book_button)
	chamfer_book_button = _button("Chamfer")
	chamfer_book_button.tooltip_text = Charts.CHAMFER
	chamfer_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chamfer_book_button.pressed.connect(_on_book_pressed.bind(71))
	book_row_ak.add_child(chamfer_book_button)
	girdle_book_button = _button("Girdle")
	girdle_book_button.tooltip_text = Charts.GIRDLE
	girdle_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	girdle_book_button.pressed.connect(_on_book_pressed.bind(72))
	book_row_ak.add_child(girdle_book_button)
	trochilus_book_button = _button("Trochilus")
	trochilus_book_button.tooltip_text = Charts.TROCHILUS
	trochilus_book_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	trochilus_book_button.pressed.connect(_on_book_pressed.bind(73))
	book_row_ak.add_child(trochilus_book_button)
	for book_button in [quay_book_button, reach_book_button, basin_book_button, paint_book_button, west_book_button, meet_book_button, tide_book_button, shutter_book_button, stain_book_button, vane_book_button, well_book_button, siphon_book_button, sluice_book_button, weir_book_button, lintel_book_button, mullion_book_button, transom_book_button, casement_book_button, jamb_book_button, astragal_book_button, scotia_book_button, torus_book_button, ogee_book_button, ovolo_book_button, cavetto_book_button, fillet_book_button, corona_book_button, bead_book_button, quirk_book_button, cyma_book_button, fascia_book_button, soffit_book_button, drip_book_button, beak_book_button, hood_book_button, throat_book_button, larmier_book_button, cill_book_button, threshold_book_button, impost_book_button, architrave_book_button, archivolt_book_button, abacus_book_button, rebate_book_button, echinus_book_button, annulet_book_button, listel_book_button, necking_book_button, taenia_book_button, baguette_book_button, reglet_book_button, billet_book_button, reed_book_button, staff_book_button, thumb_book_button, roll_book_button, gutta_book_button, dentil_book_button, cymatium_book_button, regula_book_button, apophyge_book_button, plinth_book_button, mutule_book_button, modillion_book_button, triglyph_book_button, acroterion_book_button, antefix_book_button, metope_book_button, antepagment_book_button, diazoma_book_button, sima_book_button, chamfer_book_button, girdle_book_button, trochilus_book_button, talon_book_button, bellcast_book_button, bolection_book_button, nosing_book_button, embrasure_book_button, splay_book_button, reveal_book_button, arris_book_button, ingo_book_button, scontion_book_button, scoinson_book_button, lining_book_button, backband_book_button, nogging_book_button, chambranle_book_button, dwang_book_button, cripple_book_button, ashlar_book_button, quoin_book_button, perpend_book_button, closer_book_button, voussoir_book_button, kneeler_book_button, skewback_book_button, springer_book_button, intrados_book_button, extrados_book_button, keystone_book_button, dosseret_book_button, spandrel_book_button, tympanum_book_button, respond_book_button, cordon_book_button, corbel_book_button, cartouche_book_button, console_book_button, crossette_book_button, crocket_book_button, dart_book_button, egg_book_button, fleuron_book_button, fret_book_button, frieze_book_button, fusarole_book_button, gadroon_book_button, gargoyle_book_button, geison_book_button, godroon_book_button, gola_book_button, gorge_book_button, goutte_book_button, grecque_book_button, grille_book_button, groin_book_button, guilloche_book_button, helix_book_button, interlace_book_button, diaper_book_button, knotwork_book_button, strapwork_book_button, basketwork_book_button, pelta_book_button, rinceau_book_button, palmette_book_button, patera_book_button, rosette_book_button, roundel_book_button, boss_book_button, medallion_book_button, quatrefoil_book_button, cinquefoil_book_button, sexfoil_book_button, heptfoil_book_button, octofoil_book_button, multifoil_book_button, polyfoil_book_button, nonfoil_book_button, unifoil_book_button, foilwork_book_button, foilage_book_button, trefoil_book_button, bifoil_book_button, hexafoil_book_button, septfoil_book_button, octafoil_book_button, nonafoil_book_button, decafoil_book_button, hendecafoil_book_button, tridecafoil_book_button, hexadecafoil_book_button, icosafoil_book_button, icositetrafoil_book_button, icosiheptafoil_book_button, triacontafoil_book_button]:
		book_button.add_theme_font_size_override("font_size", 13)

	quay_grid = _chart_grid()
	reach_grid = _chart_grid()
	basin_grid = _chart_grid()
	paint_grid = _chart_grid()
	west_grid = _chart_grid()
	meet_grid = _chart_grid()
	tide_grid = _chart_grid()
	shutter_grid = _chart_grid()
	stain_grid = _chart_grid()
	vane_grid = _chart_grid()
	well_grid = _chart_grid()
	siphon_grid = _chart_grid()
	sluice_grid = _chart_grid()
	weir_grid = _chart_grid()
	lintel_grid = _chart_grid()
	mullion_grid = _chart_grid()
	transom_grid = _chart_grid()
	casement_grid = _chart_grid()
	jamb_grid = _chart_grid()
	astragal_grid = _chart_grid()
	scotia_grid = _chart_grid()
	torus_grid = _chart_grid()
	ogee_grid = _chart_grid()
	ovolo_grid = _chart_grid()
	cavetto_grid = _chart_grid()
	fillet_grid = _chart_grid()
	corona_grid = _chart_grid()
	bead_grid = _chart_grid()
	quirk_grid = _chart_grid()
	cyma_grid = _chart_grid()
	fascia_grid = _chart_grid()
	soffit_grid = _chart_grid()
	drip_grid = _chart_grid()
	beak_grid = _chart_grid()
	hood_grid = _chart_grid()
	throat_grid = _chart_grid()
	larmier_grid = _chart_grid()
	cill_grid = _chart_grid()
	reach_grid.visible = false
	basin_grid.visible = false
	paint_grid.visible = false
	west_grid.visible = false
	meet_grid.visible = false
	tide_grid.visible = false
	shutter_grid.visible = false
	stain_grid.visible = false
	vane_grid.visible = false
	well_grid.visible = false
	siphon_grid.visible = false
	sluice_grid.visible = false
	weir_grid.visible = false
	lintel_grid.visible = false
	mullion_grid.visible = false
	transom_grid.visible = false
	casement_grid.visible = false
	jamb_grid.visible = false
	astragal_grid.visible = false
	scotia_grid.visible = false
	torus_grid.visible = false
	ogee_grid.visible = false
	ovolo_grid.visible = false
	cavetto_grid.visible = false
	fillet_grid.visible = false
	corona_grid.visible = false
	bead_grid.visible = false
	quirk_grid.visible = false
	cyma_grid.visible = false
	fascia_grid.visible = false
	soffit_grid.visible = false
	drip_grid.visible = false
	beak_grid.visible = false
	hood_grid.visible = false
	throat_grid.visible = false
	larmier_grid.visible = false
	cill_grid.visible = false
	threshold_grid = _chart_grid()
	threshold_grid.visible = false
	impost_grid = _chart_grid()
	impost_grid.visible = false
	box.add_child(quay_grid)
	box.add_child(reach_grid)
	box.add_child(basin_grid)
	box.add_child(paint_grid)
	box.add_child(west_grid)
	box.add_child(meet_grid)
	box.add_child(tide_grid)
	box.add_child(shutter_grid)
	box.add_child(stain_grid)
	box.add_child(vane_grid)
	box.add_child(well_grid)
	box.add_child(siphon_grid)
	box.add_child(sluice_grid)
	box.add_child(weir_grid)
	box.add_child(lintel_grid)
	box.add_child(mullion_grid)
	box.add_child(transom_grid)
	box.add_child(casement_grid)
	box.add_child(jamb_grid)
	box.add_child(astragal_grid)
	box.add_child(scotia_grid)
	box.add_child(torus_grid)
	box.add_child(ogee_grid)
	box.add_child(ovolo_grid)
	box.add_child(cavetto_grid)
	box.add_child(fillet_grid)
	box.add_child(corona_grid)
	box.add_child(bead_grid)
	box.add_child(quirk_grid)
	box.add_child(cyma_grid)
	box.add_child(fascia_grid)
	box.add_child(soffit_grid)
	box.add_child(drip_grid)
	box.add_child(beak_grid)
	box.add_child(hood_grid)
	box.add_child(throat_grid)
	box.add_child(larmier_grid)
	box.add_child(cill_grid)
	box.add_child(threshold_grid)
	box.add_child(impost_grid)
	architrave_grid = _chart_grid()
	architrave_grid.visible = false
	box.add_child(architrave_grid)
	archivolt_grid = _chart_grid()
	archivolt_grid.visible = false
	box.add_child(archivolt_grid)
	abacus_grid = _chart_grid()
	abacus_grid.visible = false
	box.add_child(abacus_grid)
	rebate_grid = _chart_grid()
	rebate_grid.visible = false
	box.add_child(rebate_grid)
	echinus_grid = _chart_grid()
	echinus_grid.visible = false
	box.add_child(echinus_grid)
	annulet_grid = _chart_grid()
	annulet_grid.visible = false
	box.add_child(annulet_grid)
	listel_grid = _chart_grid()
	listel_grid.visible = false
	box.add_child(listel_grid)
	necking_grid = _chart_grid()
	necking_grid.visible = false
	box.add_child(necking_grid)
	taenia_grid = _chart_grid()
	taenia_grid.visible = false
	box.add_child(taenia_grid)
	baguette_grid = _chart_grid()
	baguette_grid.visible = false
	box.add_child(baguette_grid)
	reglet_grid = _chart_grid()
	reglet_grid.visible = false
	box.add_child(reglet_grid)
	billet_grid = _chart_grid()
	billet_grid.visible = false
	box.add_child(billet_grid)
	reed_grid = _chart_grid()
	reed_grid.visible = false
	box.add_child(reed_grid)
	staff_grid = _chart_grid()
	staff_grid.visible = false
	box.add_child(staff_grid)
	thumb_grid = _chart_grid()
	thumb_grid.visible = false
	box.add_child(thumb_grid)
	roll_grid = _chart_grid()
	roll_grid.visible = false
	box.add_child(roll_grid)
	gutta_grid = _chart_grid()
	gutta_grid.visible = false
	box.add_child(gutta_grid)
	dentil_grid = _chart_grid()
	dentil_grid.visible = false
	box.add_child(dentil_grid)
	cymatium_grid = _chart_grid()
	cymatium_grid.visible = false
	box.add_child(cymatium_grid)
	regula_grid = _chart_grid()
	regula_grid.visible = false
	box.add_child(regula_grid)
	apophyge_grid = _chart_grid()
	apophyge_grid.visible = false
	box.add_child(apophyge_grid)
	plinth_grid = _chart_grid()
	plinth_grid.visible = false
	box.add_child(plinth_grid)
	mutule_grid = _chart_grid()
	mutule_grid.visible = false
	box.add_child(mutule_grid)
	modillion_grid = _chart_grid()
	modillion_grid.visible = false
	box.add_child(modillion_grid)
	triglyph_grid = _chart_grid()
	triglyph_grid.visible = false
	box.add_child(triglyph_grid)
	acroterion_grid = _chart_grid()
	acroterion_grid.visible = false
	box.add_child(acroterion_grid)
	antefix_grid = _chart_grid()
	antefix_grid.visible = false
	box.add_child(antefix_grid)
	metope_grid = _chart_grid()
	metope_grid.visible = false
	box.add_child(metope_grid)
	antepagment_grid = _chart_grid()
	antepagment_grid.visible = false
	box.add_child(antepagment_grid)
	diazoma_grid = _chart_grid()
	diazoma_grid.visible = false
	box.add_child(diazoma_grid)
	sima_grid = _chart_grid()
	sima_grid.visible = false
	box.add_child(sima_grid)
	chamfer_grid = _chart_grid()
	chamfer_grid.visible = false
	box.add_child(chamfer_grid)
	girdle_grid = _chart_grid()
	girdle_grid.visible = false
	box.add_child(girdle_grid)
	trochilus_grid = _chart_grid()
	trochilus_grid.visible = false
	box.add_child(trochilus_grid)
	talon_grid = _chart_grid()
	talon_grid.visible = false
	box.add_child(talon_grid)
	bellcast_grid = _chart_grid()
	bellcast_grid.visible = false
	box.add_child(bellcast_grid)
	bolection_grid = _chart_grid()
	bolection_grid.visible = false
	box.add_child(bolection_grid)
	nosing_grid = _chart_grid()
	nosing_grid.visible = false
	box.add_child(nosing_grid)
	embrasure_grid = _chart_grid()
	embrasure_grid.visible = false
	box.add_child(embrasure_grid)
	splay_grid = _chart_grid()
	splay_grid.visible = false
	box.add_child(splay_grid)
	reveal_grid = _chart_grid()
	reveal_grid.visible = false
	box.add_child(reveal_grid)
	arris_grid = _chart_grid()
	arris_grid.visible = false
	box.add_child(arris_grid)
	ingo_grid = _chart_grid()
	ingo_grid.visible = false
	box.add_child(ingo_grid)
	scontion_grid = _chart_grid()
	scontion_grid.visible = false
	box.add_child(scontion_grid)
	scoinson_grid = _chart_grid()
	scoinson_grid.visible = false
	box.add_child(scoinson_grid)
	lining_grid = _chart_grid()
	lining_grid.visible = false
	box.add_child(lining_grid)
	backband_grid = _chart_grid()
	backband_grid.visible = false
	box.add_child(backband_grid)
	nogging_grid = _chart_grid()
	nogging_grid.visible = false
	box.add_child(nogging_grid)
	chambranle_grid = _chart_grid()
	chambranle_grid.visible = false
	box.add_child(chambranle_grid)
	dwang_grid = _chart_grid()
	dwang_grid.visible = false
	box.add_child(dwang_grid)
	cripple_grid = _chart_grid()
	cripple_grid.visible = false
	box.add_child(cripple_grid)
	ashlar_grid = _chart_grid()
	ashlar_grid.visible = false
	box.add_child(ashlar_grid)
	quoin_grid = _chart_grid()
	quoin_grid.visible = false
	box.add_child(quoin_grid)
	perpend_grid = _chart_grid()
	perpend_grid.visible = false
	box.add_child(perpend_grid)
	closer_grid = _chart_grid()
	closer_grid.visible = false
	box.add_child(closer_grid)
	voussoir_grid = _chart_grid()
	voussoir_grid.visible = false
	box.add_child(voussoir_grid)
	kneeler_grid = _chart_grid()
	kneeler_grid.visible = false
	box.add_child(kneeler_grid)
	skewback_grid = _chart_grid()
	skewback_grid.visible = false
	box.add_child(skewback_grid)
	springer_grid = _chart_grid()
	springer_grid.visible = false
	box.add_child(springer_grid)
	intrados_grid = _chart_grid()
	intrados_grid.visible = false
	box.add_child(intrados_grid)
	extrados_grid = _chart_grid()
	extrados_grid.visible = false
	box.add_child(extrados_grid)
	keystone_grid = _chart_grid()
	keystone_grid.visible = false
	box.add_child(keystone_grid)
	dosseret_grid = _chart_grid()
	dosseret_grid.visible = false
	box.add_child(dosseret_grid)
	spandrel_grid = _chart_grid()
	spandrel_grid.visible = false
	box.add_child(spandrel_grid)
	tympanum_grid = _chart_grid()
	tympanum_grid.visible = false
	box.add_child(tympanum_grid)
	respond_grid = _chart_grid()
	respond_grid.visible = false
	box.add_child(respond_grid)
	cordon_grid = _chart_grid()
	cordon_grid.visible = false
	box.add_child(cordon_grid)
	corbel_grid = _chart_grid()
	corbel_grid.visible = false
	box.add_child(corbel_grid)
	cartouche_grid = _chart_grid()
	cartouche_grid.visible = false
	box.add_child(cartouche_grid)
	console_grid = _chart_grid()
	console_grid.visible = false
	box.add_child(console_grid)
	crossette_grid = _chart_grid()
	crossette_grid.visible = false
	box.add_child(crossette_grid)
	crocket_grid = _chart_grid()
	crocket_grid.visible = false
	box.add_child(crocket_grid)
	dart_grid = _chart_grid()
	dart_grid.visible = false
	box.add_child(dart_grid)
	egg_grid = _chart_grid()
	egg_grid.visible = false
	box.add_child(egg_grid)
	fleuron_grid = _chart_grid()
	fleuron_grid.visible = false
	box.add_child(fleuron_grid)
	fret_grid = _chart_grid()
	fret_grid.visible = false
	box.add_child(fret_grid)
	frieze_grid = _chart_grid()
	frieze_grid.visible = false
	box.add_child(frieze_grid)
	fusarole_grid = _chart_grid()
	fusarole_grid.visible = false
	box.add_child(fusarole_grid)
	gadroon_grid = _chart_grid()
	gadroon_grid.visible = false
	box.add_child(gadroon_grid)
	gargoyle_grid = _chart_grid()
	gargoyle_grid.visible = false
	box.add_child(gargoyle_grid)
	geison_grid = _chart_grid()
	geison_grid.visible = false
	box.add_child(geison_grid)
	godroon_grid = _chart_grid()
	godroon_grid.visible = false
	box.add_child(godroon_grid)
	gola_grid = _chart_grid()
	gola_grid.visible = false
	box.add_child(gola_grid)
	gorge_grid = _chart_grid()
	gorge_grid.visible = false
	box.add_child(gorge_grid)
	goutte_grid = _chart_grid()
	goutte_grid.visible = false
	box.add_child(goutte_grid)
	grecque_grid = _chart_grid()
	grecque_grid.visible = false
	box.add_child(grecque_grid)
	grille_grid = _chart_grid()
	grille_grid.visible = false
	box.add_child(grille_grid)
	groin_grid = _chart_grid()
	groin_grid.visible = false
	box.add_child(groin_grid)
	guilloche_grid = _chart_grid()
	guilloche_grid.visible = false
	box.add_child(guilloche_grid)
	helix_grid = _chart_grid()
	helix_grid.visible = false
	box.add_child(helix_grid)
	interlace_grid = _chart_grid()
	interlace_grid.visible = false
	box.add_child(interlace_grid)
	diaper_grid = _chart_grid()
	diaper_grid.visible = false
	box.add_child(diaper_grid)
	knotwork_grid = _chart_grid()
	knotwork_grid.visible = false
	box.add_child(knotwork_grid)
	strapwork_grid = _chart_grid()
	strapwork_grid.visible = false
	box.add_child(strapwork_grid)
	basketwork_grid = _chart_grid()
	basketwork_grid.visible = false
	box.add_child(basketwork_grid)
	pelta_grid = _chart_grid()
	pelta_grid.visible = false
	box.add_child(pelta_grid)
	rinceau_grid = _chart_grid()
	rinceau_grid.visible = false
	box.add_child(rinceau_grid)
	palmette_grid = _chart_grid()
	palmette_grid.visible = false
	box.add_child(palmette_grid)
	patera_grid = _chart_grid()
	patera_grid.visible = false
	box.add_child(patera_grid)
	rosette_grid = _chart_grid()
	rosette_grid.visible = false
	box.add_child(rosette_grid)
	roundel_grid = _chart_grid()
	roundel_grid.visible = false
	box.add_child(roundel_grid)
	boss_grid = _chart_grid()
	boss_grid.visible = false
	box.add_child(boss_grid)
	medallion_grid = _chart_grid()
	medallion_grid.visible = false
	box.add_child(medallion_grid)
	quatrefoil_grid = _chart_grid()
	quatrefoil_grid.visible = false
	box.add_child(quatrefoil_grid)
	cinquefoil_grid = _chart_grid()
	cinquefoil_grid.visible = false
	box.add_child(cinquefoil_grid)
	sexfoil_grid = _chart_grid()
	sexfoil_grid.visible = false
	box.add_child(sexfoil_grid)
	heptfoil_grid = _chart_grid()
	heptfoil_grid.visible = false
	box.add_child(heptfoil_grid)
	octofoil_grid = _chart_grid()
	octofoil_grid.visible = false
	box.add_child(octofoil_grid)
	multifoil_grid = _chart_grid()
	multifoil_grid.visible = false
	box.add_child(multifoil_grid)
	polyfoil_grid = _chart_grid()
	polyfoil_grid.visible = false
	box.add_child(polyfoil_grid)
	nonfoil_grid = _chart_grid()
	nonfoil_grid.visible = false
	box.add_child(nonfoil_grid)
	unifoil_grid = _chart_grid()
	unifoil_grid.visible = false
	box.add_child(unifoil_grid)
	foilwork_grid = _chart_grid()
	foilwork_grid.visible = false
	box.add_child(foilwork_grid)
	foilage_grid = _chart_grid()
	foilage_grid.visible = false
	box.add_child(foilage_grid)
	trefoil_grid = _chart_grid()
	trefoil_grid.visible = false
	box.add_child(trefoil_grid)
	bifoil_grid = _chart_grid()
	bifoil_grid.visible = false
	box.add_child(bifoil_grid)
	hexafoil_grid = _chart_grid()
	hexafoil_grid.visible = false
	box.add_child(hexafoil_grid)
	septfoil_grid = _chart_grid()
	septfoil_grid.visible = false
	box.add_child(septfoil_grid)
	octafoil_grid = _chart_grid()
	octafoil_grid.visible = false
	box.add_child(octafoil_grid)
	nonafoil_grid = _chart_grid()
	nonafoil_grid.visible = false
	box.add_child(nonafoil_grid)
	decafoil_grid = _chart_grid()
	decafoil_grid.visible = false
	box.add_child(decafoil_grid)
	hendecafoil_grid = _chart_grid()
	hendecafoil_grid.visible = false
	box.add_child(hendecafoil_grid)
	tridecafoil_grid = _chart_grid()
	tridecafoil_grid.visible = false
	box.add_child(tridecafoil_grid)
	hexadecafoil_grid = _chart_grid()
	hexadecafoil_grid.visible = false
	box.add_child(hexadecafoil_grid)
	icosafoil_grid = _chart_grid()
	icosafoil_grid.visible = false
	box.add_child(icosafoil_grid)
	icositetrafoil_grid = _chart_grid()
	icositetrafoil_grid.visible = false
	box.add_child(icositetrafoil_grid)
	icosiheptafoil_grid = _chart_grid()
	icosiheptafoil_grid.visible = false
	box.add_child(icosiheptafoil_grid)
	triacontafoil_grid = _chart_grid()
	triacontafoil_grid.visible = false
	box.add_child(triacontafoil_grid)
	var bounds: Array = _book_bounds()
	for i in charts.size():
		var button := _button("Chart %d" % (i + 1))
		button.custom_minimum_size = Vector2(0, 26)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(_on_chart_pressed.bind(i))
		if i < int(bounds[1]):
			quay_grid.add_child(button)
		elif i < int(bounds[2]):
			reach_grid.add_child(button)
		elif i < int(bounds[3]):
			basin_grid.add_child(button)
		elif i < int(bounds[4]):
			paint_grid.add_child(button)
		elif i < int(bounds[5]):
			west_grid.add_child(button)
		elif i < int(bounds[6]):
			meet_grid.add_child(button)
		elif i < int(bounds[7]):
			tide_grid.add_child(button)
		elif i < int(bounds[8]):
			shutter_grid.add_child(button)
		elif i < int(bounds[9]):
			stain_grid.add_child(button)
		elif i < int(bounds[10]):
			vane_grid.add_child(button)
		elif i < int(bounds[11]):
			well_grid.add_child(button)
		elif i < int(bounds[12]):
			siphon_grid.add_child(button)
		elif i < int(bounds[13]):
			sluice_grid.add_child(button)
		elif i < int(bounds[14]):
			weir_grid.add_child(button)
		elif i < int(bounds[15]):
			lintel_grid.add_child(button)
		elif i < int(bounds[16]):
			mullion_grid.add_child(button)
		elif i < int(bounds[17]):
			transom_grid.add_child(button)
		elif i < int(bounds[18]):
			casement_grid.add_child(button)
		elif i < int(bounds[19]):
			jamb_grid.add_child(button)
		elif i < int(bounds[20]):
			astragal_grid.add_child(button)
		elif i < int(bounds[21]):
			scotia_grid.add_child(button)
		elif i < int(bounds[22]):
			torus_grid.add_child(button)
		elif i < int(bounds[23]):
			ogee_grid.add_child(button)
		elif i < int(bounds[24]):
			ovolo_grid.add_child(button)
		elif i < int(bounds[25]):
			cavetto_grid.add_child(button)
		elif i < int(bounds[26]):
			fillet_grid.add_child(button)
		elif i < int(bounds[27]):
			corona_grid.add_child(button)
		elif i < int(bounds[28]):
			bead_grid.add_child(button)
		elif i < int(bounds[29]):
			quirk_grid.add_child(button)
		elif i < int(bounds[30]):
			cyma_grid.add_child(button)
		elif i < int(bounds[31]):
			fascia_grid.add_child(button)
		elif i < int(bounds[32]):
			soffit_grid.add_child(button)
		elif i < int(bounds[33]):
			drip_grid.add_child(button)
		elif i < int(bounds[34]):
			beak_grid.add_child(button)
		elif i < int(bounds[35]):
			hood_grid.add_child(button)
		elif i < int(bounds[36]):
			throat_grid.add_child(button)
		elif i < int(bounds[37]):
			larmier_grid.add_child(button)
		elif i < int(bounds[38]):
			cill_grid.add_child(button)
		elif i < int(bounds[39]):
			threshold_grid.add_child(button)
		elif i < int(bounds[40]):
			impost_grid.add_child(button)
		elif i < int(bounds[41]):
			architrave_grid.add_child(button)
		elif i < int(bounds[42]):
			archivolt_grid.add_child(button)
		elif i < int(bounds[43]):
			abacus_grid.add_child(button)
		elif i < int(bounds[44]):
			rebate_grid.add_child(button)
		elif i < int(bounds[45]):
			echinus_grid.add_child(button)
		elif i < int(bounds[46]):
			annulet_grid.add_child(button)
		elif i < int(bounds[47]):
			listel_grid.add_child(button)
		elif i < int(bounds[48]):
			necking_grid.add_child(button)
		elif i < int(bounds[49]):
			taenia_grid.add_child(button)
		elif i < int(bounds[50]):
			baguette_grid.add_child(button)
		elif i < int(bounds[51]):
			reglet_grid.add_child(button)
		elif i < int(bounds[52]):
			billet_grid.add_child(button)
		elif i < int(bounds[53]):
			reed_grid.add_child(button)
		elif i < int(bounds[54]):
			staff_grid.add_child(button)
		elif i < int(bounds[55]):
			thumb_grid.add_child(button)
		elif i < int(bounds[56]):
			roll_grid.add_child(button)
		elif i < int(bounds[57]):
			gutta_grid.add_child(button)
		elif i < int(bounds[58]):
			dentil_grid.add_child(button)
		elif i < int(bounds[59]):
			cymatium_grid.add_child(button)
		elif i < int(bounds[60]):
			regula_grid.add_child(button)
		elif i < int(bounds[61]):
			apophyge_grid.add_child(button)
		elif i < int(bounds[62]):
			plinth_grid.add_child(button)
		elif i < int(bounds[63]):
			mutule_grid.add_child(button)
		elif i < int(bounds[64]):
			modillion_grid.add_child(button)
		elif i < int(bounds[65]):
			triglyph_grid.add_child(button)
		elif i < int(bounds[66]):
			acroterion_grid.add_child(button)
		elif i < int(bounds[67]):
			antefix_grid.add_child(button)
		elif i < int(bounds[68]):
			metope_grid.add_child(button)
		elif i < int(bounds[69]):
			antepagment_grid.add_child(button)
		elif i < int(bounds[70]):
			diazoma_grid.add_child(button)
		elif i < int(bounds[71]):
			sima_grid.add_child(button)
		elif i < int(bounds[72]):
			chamfer_grid.add_child(button)
		elif i < int(bounds[73]):
			girdle_grid.add_child(button)
		elif i < int(bounds[74]):
			trochilus_grid.add_child(button)
		elif i < int(bounds[75]):
			talon_grid.add_child(button)
		elif i < int(bounds[76]):
			bellcast_grid.add_child(button)
		elif i < int(bounds[77]):
			bolection_grid.add_child(button)
		elif i < int(bounds[78]):
			nosing_grid.add_child(button)
		elif i < int(bounds[79]):
			embrasure_grid.add_child(button)
		elif i < int(bounds[80]):
			splay_grid.add_child(button)
		elif i < int(bounds[81]):
			reveal_grid.add_child(button)
		elif i < int(bounds[82]):
			arris_grid.add_child(button)
		elif i < int(bounds[83]):
			ingo_grid.add_child(button)
		elif i < int(bounds[84]):
			scontion_grid.add_child(button)
		elif i < int(bounds[85]):
			scoinson_grid.add_child(button)
		elif i < int(bounds[86]):
			lining_grid.add_child(button)
		elif i < int(bounds[87]):
			backband_grid.add_child(button)
		elif i < int(bounds[88]):
			nogging_grid.add_child(button)
		elif i < int(bounds[89]):
			chambranle_grid.add_child(button)
		elif i < int(bounds[90]):
			dwang_grid.add_child(button)
		elif i < int(bounds[91]):
			cripple_grid.add_child(button)
		elif i < int(bounds[92]):
			ashlar_grid.add_child(button)
		elif i < int(bounds[93]):
			quoin_grid.add_child(button)
		elif i < int(bounds[94]):
			perpend_grid.add_child(button)
		elif i < int(bounds[95]):
			closer_grid.add_child(button)
		elif i < int(bounds[96]):
			voussoir_grid.add_child(button)
		elif i < int(bounds[97]):
			kneeler_grid.add_child(button)
		elif i < int(bounds[98]):
			skewback_grid.add_child(button)
		elif i < int(bounds[99]):
			springer_grid.add_child(button)
		elif i < int(bounds[100]):
			intrados_grid.add_child(button)
		elif i < int(bounds[101]):
			extrados_grid.add_child(button)
		elif i < int(bounds[102]):
			keystone_grid.add_child(button)
		elif i < int(bounds[103]):
			dosseret_grid.add_child(button)
		elif i < int(bounds[104]):
			spandrel_grid.add_child(button)
		elif i < int(bounds[105]):
			tympanum_grid.add_child(button)
		elif i < int(bounds[106]):
			respond_grid.add_child(button)
		elif i < int(bounds[107]):
			cordon_grid.add_child(button)
		elif i < int(bounds[108]):
			corbel_grid.add_child(button)
		elif i < int(bounds[109]):
			cartouche_grid.add_child(button)
		elif i < int(bounds[110]):
			console_grid.add_child(button)
		elif i < int(bounds[111]):
			crossette_grid.add_child(button)
		elif i < int(bounds[112]):
			crocket_grid.add_child(button)
		elif i < int(bounds[113]):
			dart_grid.add_child(button)
		elif i < int(bounds[114]):
			egg_grid.add_child(button)
		elif i < int(bounds[115]):
			fleuron_grid.add_child(button)
		elif i < int(bounds[116]):
			fret_grid.add_child(button)
		elif i < int(bounds[117]):
			frieze_grid.add_child(button)
		elif i < int(bounds[118]):
			fusarole_grid.add_child(button)
		elif i < int(bounds[119]):
			gadroon_grid.add_child(button)
		elif i < int(bounds[120]):
			gargoyle_grid.add_child(button)
		elif i < int(bounds[121]):
			geison_grid.add_child(button)
		elif i < int(bounds[122]):
			godroon_grid.add_child(button)
		elif i < int(bounds[123]):
			gola_grid.add_child(button)
		elif i < int(bounds[124]):
			gorge_grid.add_child(button)
		elif i < int(bounds[125]):
			goutte_grid.add_child(button)
		elif i < int(bounds[126]):
			grecque_grid.add_child(button)
		elif i < int(bounds[127]):
			grille_grid.add_child(button)
		elif i < int(bounds[128]):
			groin_grid.add_child(button)
		elif i < int(bounds[129]):
			guilloche_grid.add_child(button)
		elif i < int(bounds[130]):
			helix_grid.add_child(button)
		elif i < int(bounds[131]):
			interlace_grid.add_child(button)
		elif i < int(bounds[132]):
			diaper_grid.add_child(button)
		elif i < int(bounds[133]):
			knotwork_grid.add_child(button)
		elif i < int(bounds[134]):
			strapwork_grid.add_child(button)
		elif i < int(bounds[135]):
			basketwork_grid.add_child(button)
		elif i < int(bounds[136]):
			pelta_grid.add_child(button)
		elif i < int(bounds[137]):
			rinceau_grid.add_child(button)
		elif i < int(bounds[138]):
			palmette_grid.add_child(button)
		elif i < int(bounds[139]):
			patera_grid.add_child(button)
		elif i < int(bounds[140]):
			rosette_grid.add_child(button)
		elif i < int(bounds[141]):
			roundel_grid.add_child(button)
		elif i < int(bounds[142]):
			boss_grid.add_child(button)
		elif i < int(bounds[143]):
			medallion_grid.add_child(button)
		elif i < int(bounds[144]):
			quatrefoil_grid.add_child(button)
		elif i < int(bounds[145]):
			cinquefoil_grid.add_child(button)
		elif i < int(bounds[146]):
			sexfoil_grid.add_child(button)
		elif i < int(bounds[147]):
			heptfoil_grid.add_child(button)
		elif i < int(bounds[148]):
			octofoil_grid.add_child(button)
		elif i < int(bounds[149]):
			multifoil_grid.add_child(button)
		elif i < int(bounds[150]):
			polyfoil_grid.add_child(button)
		elif i < int(bounds[151]):
			nonfoil_grid.add_child(button)
		elif i < int(bounds[152]):
			unifoil_grid.add_child(button)
		elif i < int(bounds[153]):
			foilwork_grid.add_child(button)
		elif i < int(bounds[154]):
			foilage_grid.add_child(button)
		elif i < int(bounds[155]):
			trefoil_grid.add_child(button)
		elif i < int(bounds[156]):
			bifoil_grid.add_child(button)
		elif i < int(bounds[157]):
			hexafoil_grid.add_child(button)
		elif i < int(bounds[158]):
			septfoil_grid.add_child(button)
		elif i < int(bounds[159]):
			octafoil_grid.add_child(button)
		elif i < int(bounds[160]):
			nonafoil_grid.add_child(button)
		elif i < int(bounds[161]):
			decafoil_grid.add_child(button)
		elif i < int(bounds[162]):
			hendecafoil_grid.add_child(button)
		elif i < int(bounds[163]):
			tridecafoil_grid.add_child(button)
		elif i < int(bounds[164]):
			hexadecafoil_grid.add_child(button)
		elif i < int(bounds[165]):
			icosafoil_grid.add_child(button)
		elif i < int(bounds[166]):
			icositetrafoil_grid.add_child(button)
		elif i < int(bounds[167]):
			icosiheptafoil_grid.add_child(button)
		else:
			triacontafoil_grid.add_child(button)
		chart_buttons.append(button)

	title_label = _label("", 20, Palette.TEXT)
	box.add_child(title_label)
	teach_label = _label("", 14, Palette.TEXT)
	teach_label.custom_minimum_size = Vector2(360, 0)
	box.add_child(teach_label)
	selected_label = _label("", 14, Palette.SELECT)
	box.add_child(selected_label)

	tide_clock = TideClock.new()
	tide_clock.custom_minimum_size = Vector2(340, 56)
	box.add_child(tide_clock)
	tide_readout = _label("", 13, Palette.MUTED)
	box.add_child(tide_readout)

	var tide_row := HBoxContainer.new()
	tide_row.add_theme_constant_override("separation", 6)
	box.add_child(tide_row)
	raise_button = _button("Raise tide (T)")
	raise_button.pressed.connect(raise_tide)
	lower_button = _button("Lower (Shift+T)")
	lower_button.pressed.connect(lower_tide)
	tide_row.add_child(raise_button)
	tide_row.add_child(lower_button)

	var turn := _button("Turn (R)")
	turn.pressed.connect(rotate_selected)
	box.add_child(turn)
	var lock := _button("Lock Chart (Space)")
	lock.pressed.connect(try_lock)
	box.add_child(lock)
	hint_button = _button("Hint (H)")
	hint_button.pressed.connect(try_hint)
	box.add_child(hint_button)
	var restart := _button("Restart chart")
	restart.pressed.connect(restart_chart)
	box.add_child(restart)

	held_label = _label("", 15, Palette.GOOD)
	box.add_child(held_label)
	status_label = _label("", 14, Palette.TEXT)
	status_label.custom_minimum_size = Vector2(340, 0)
	box.add_child(status_label)

	var legend := _label("Warm beam, red, and blue. A lamp may already burn one color. One mirror can take two lamps. A tide mirror reflects only while its row is flooded, and lets the beam pass while that row is dry. A shutter stops a beam while its row is dry, and lets the beam pass straight through while that row is flooded. A stain recolors a beam to its own color and lets it pass straight through, on a dry row and under water. A vane turns a beam into its facing, and a head-on beam stops. Water shuts a vane the way it shuts a mirror. A well stops a beam while its row is dry. While that row is flooded, the beam leaves north and keeps its color. A well does not turn. A siphon stops a beam while its row is dry. While that row is flooded, the beam leaves north and swaps red with blue. White stays white. A siphon does not turn. A sluice stops a beam while its row is dry. While that row is flooded, the beam leaves along the sluice's facing and keeps its color. A weir stops a beam while its row is dry. While that row is flooded, the beam leaves along the weir's facing and swaps red with blue. White stays white. A lintel lets a beam pass straight through while its row is dry, and stops the beam while that row is flooded. A lintel does not turn. A mullion lets a north-south beam pass straight through while its row is dry, and an east-west beam stops before it enters. A flooded mullion stops every beam. A mullion does not turn. A transom lets an east-west beam pass straight through while its row is dry, and a north-south beam stops before it enters. A flooded transom stops every beam. A transom does not turn. A casement lets a beam pass straight through while its row is dry, but only in the direction it faces. Every other direction stops before the cell. A flooded casement stops every beam. The casement turns. A jamb passes both directions of the axis it faces while its row is dry, and the other axis stops before the cell. North and south open the north-south axis. East and west open the east-west axis. A flooded jamb stops every beam. The jamb turns. An astragal passes the direction it faces and the next clockwise direction while its row is dry. The other two directions stop before the cell. A flooded astragal stops every beam. The astragal turns. A scotia passes the direction it faces and the next counterclockwise direction while its row is dry. The other two directions stop before the cell. A flooded scotia stops every beam. The scotia turns. A torus passes the direction opposite its facing and the next clockwise direction while its row is dry. The other two directions stop before the cell. A flooded torus stops every beam. The torus turns. An ogee passes the direction opposite its facing and the next counterclockwise direction while its row is dry. The other two directions stop before the cell. A flooded ogee stops every beam. The ogee turns. An ovolo passes every direction except the one it faces while its row is dry. That facing stops before the cell. A flooded ovolo stops every beam. The ovolo turns. A cavetto passes every direction except the opposite of its facing while its row is dry. That opposite direction stops before the cell. A flooded cavetto stops every beam. The cavetto turns. A fillet passes only the opposite of its facing while its row is dry. The facing and both sides stop before the cell. A flooded fillet stops every beam. The fillet turns. A corona passes the two directions perpendicular to its facing while its row is dry. The facing and the opposite stop before the cell. A flooded corona stops every beam. The corona turns. A bead passes only the next clockwise direction while its row is dry. The other three directions stop before the cell. A flooded bead stops every beam. The bead turns. A quirk passes only the next counterclockwise direction while its row is dry. The other three directions stop before the cell. A flooded quirk stops every beam. The quirk turns. A cyma passes only its facing while its row is dry. The other three directions stop before the cell. A flooded cyma stops every beam. The cyma turns. A fascia passes every direction except the next clockwise one while its row is dry. That clockwise direction stops before the cell. A flooded fascia stops every beam. The fascia turns. A soffit passes every direction except the next counterclockwise one while its row is dry. That counterclockwise direction stops before the cell. A flooded soffit stops every beam. The soffit turns. A dry drip passes every direction except the next counterclockwise one. A flooded drip passes only that stopped direction, and the other three stop at the waterline. The drip turns. A dry beak passes every direction except the next clockwise one. A flooded beak passes only that stopped direction, and the other three stop at the waterline. The beak turns. A dry hood passes every direction except its facing. A flooded hood passes only that facing, and the other three stop at the waterline. The hood turns. A dry throat passes every direction except the opposite of its facing. A flooded throat passes only that opposite, and the other three stop at the waterline. The throat turns. A dry larmier passes the two directions perpendicular to its facing. A flooded larmier passes only the facing and the opposite, and the other two stop at the waterline. The larmier turns. The cill turns. While it is dry, a cill passes its facing and the opposite. While it is flooded, only the two perpendicular directions pass. A threshold turns. While it is dry, only the opposite of its facing passes. While it is flooded, every direction except that opposite passes. An impost turns. While it is dry, only its facing passes. While it is flooded, every direction except that facing passes. An architrave turns. While it is dry, the two perpendicular directions pass. While it is flooded, only the facing passes. An archivolt turns. While it is dry, every heading stops. While it is flooded, the two perpendicular directions pass. An abacus turns. While it is dry, every heading stops. While it is flooded, only the facing passes. A rebate turns. While it is dry, every heading stops. While it is flooded, only the opposite of its facing passes. An echinus turns. While it is dry, every heading except the opposite passes. While it is flooded, only the next clockwise heading passes. An annulet turns. While it is dry, every heading except the opposite passes. While it is flooded, only the next counterclockwise heading passes. A listel turns. While it is dry, every heading stops. While it is flooded, the facing and the next clockwise heading pass. A necking turns. While it is dry, every heading stops. While it is flooded, the facing and the next counterclockwise heading pass. A taenia turns. While it is dry, every heading stops. While it is flooded, the facing and the opposite pass. A baguette turns. While it is dry, every heading stops. While it is flooded, every heading except the opposite passes. A reglet turns. While it is dry, every heading stops. While it is flooded, every heading except the next counterclockwise one passes. A billet turns. While it is dry, every heading stops. While it is flooded, every heading except the next clockwise one passes. A reed turns. While it is dry, every heading stops. While it is flooded, every heading passes. A staff turns. While it is dry, every heading stops. While it is flooded, the opposite and the next clockwise heading pass. A thumb turns. While it is dry, every heading stops. While it is flooded, the opposite and the next counterclockwise heading pass. A roll turns. While it is dry, every heading stops. While it is flooded, every heading except the facing passes. A gutta turns. While it is dry, only the facing passes. While it is flooded, the two perpendicular headings pass. A dentil turns. While it is dry, the opposite and the counterclockwise heading pass. While it is flooded, the facing and the opposite pass. A cymatium turns. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the facing and the next clockwise heading pass. A regula turns. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the facing and the next counterclockwise heading pass. An apophyge turns. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the opposite and the next counterclockwise heading pass. A plinth turns. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the facing and the opposite pass. A mutule turns. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, every heading except the facing passes. A modillion turns. While it is dry, every heading except the facing passes. While it is flooded, every heading except the opposite passes. A triglyph turns. While it is dry, the facing and the opposite pass. While it is flooded, every heading passes. An acroterion turns. While it is dry, every heading passes. While it is flooded, the facing and the next clockwise heading pass. An antefix turns. While it is dry, the two perpendicular headings pass. While it is flooded, only the counterclockwise heading passes. A metope turns. While it is dry, only the facing passes. While it is flooded, only the opposite passes. An antepagment turns. While it is dry, the facing and the next clockwise heading pass. While it is flooded, the facing and the next counterclockwise heading pass. A diazoma turns. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the counterclockwise heading passes. A sima turns. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the clockwise heading passes. A chamfer turns. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading passes. A girdle turns. While it is dry, the facing and the next clockwise heading pass. While it is flooded, the opposite and the next clockwise heading pass. A trochilus turns. While it is dry, the facing and the next clockwise heading pass. While it is flooded, the opposite and the next counterclockwise heading pass. A talon turns. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, only the next counterclockwise heading passes. A bellcast turns. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, only the next clockwise heading passes. Docks take only their marked color. Hulls stay dark. Water shuts the other glass it covers.", 13, Palette.MUTED)
	legend.custom_minimum_size = Vector2(360, 0)
	box.add_child(legend)
	var keys := _label("Arrows or Tab select. R turns. M moves a loose piece. Space locks. H hints. T raises tide, Shift+T lowers it. Backspace restarts.", 12, Palette.MUTED)
	keys.custom_minimum_size = Vector2(360, 0)
	box.add_child(keys)

	win_layer = Control.new()
	win_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	win_layer.mouse_filter = Control.MOUSE_FILTER_STOP
	win_layer.visible = false
	win_layer.z_index = 4
	add_child(win_layer)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.62)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	win_layer.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	win_layer.add_child(center)
	var card := Panel.new()
	card.custom_minimum_size = Vector2(460, 220)
	card.add_theme_stylebox_override("panel", _style(Color("12202c"), Palette.LANTERN, 12))
	center.add_child(card)
	var win_box := VBoxContainer.new()
	win_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	win_box.offset_left = 22
	win_box.offset_top = 18
	win_box.offset_right = -22
	win_box.offset_bottom = -18
	win_box.add_theme_constant_override("separation", 10)
	card.add_child(win_box)
	win_box.add_child(_label("The quay holds", 28, Palette.LANTERN_HOT))
	win_body = _label("", 16, Palette.TEXT)
	win_body.custom_minimum_size = Vector2(400, 48)
	win_box.add_child(win_body)
	var win_keys := _label("Space continues. Escape keeps this chart in view.", 13, Palette.MUTED)
	win_box.add_child(win_keys)
	var win_buttons := HBoxContainer.new()
	win_buttons.add_theme_constant_override("separation", 8)
	win_box.add_child(win_buttons)
	win_next = _button("Next chart")
	win_next.pressed.connect(_advance_from_win)
	win_buttons.add_child(win_next)
	var stay := _button("Stay")
	stay.pressed.connect(_stay_on_chart)
	win_buttons.add_child(stay)

func _layout() -> void:
	if _side == null or _laying_out:
		return
	_laying_out = true
	var vp := get_viewport_rect().size
	if vp.x < 200.0 or vp.y < 200.0:
		vp = Vector2(1280, 720)
	var side_w := 468.0
	var panel_left := vp.x - side_w - 16.0
	_side.position = Vector2(panel_left, 16.0)
	_side.size = Vector2(side_w, vp.y - 32.0)
	if not chart.is_empty():
		var left := 28.0
		var gap := 24.0
		var area_w := maxf(panel_left - left - gap, 160.0)
		var area_h := vp.y - 40.0
		var cols := int(chart["cols"])
		var rows := int(chart["rows"])
		var fit := minf(area_w / float(cols), area_h / float(rows))
		board.cell = clampf(fit, 36.0, 84.0)
		var grid_w := float(cols) * board.cell
		var grid_h := float(rows) * board.cell
		if grid_w > area_w:
			board.cell = area_w / float(cols)
			grid_w = float(cols) * board.cell
			grid_h = float(rows) * board.cell
		board.position = Vector2(left + (area_w - grid_w) * 0.5, 18.0 + maxf(area_h - grid_h, 0.0) * 0.5)
		_refresh_board()
	_laying_out = false

func select_chart(index: int) -> bool:
	if index < 0 or index >= charts.size():
		return false
	if not unlocked[index]:
		if status_label:
			status_label.text = "That chart is still locked."
		return false
	chart_index = index
	var book := _book_of(chart_index)
	_book_place[book] = chart_index
	chart = charts[index]
	state = Charts.make_state(chart, false)
	hints_left = HINTS_PER_CHART
	hint_highlight = ""
	board_locked = false
	selected_id = str(chart["pieces"][0]["id"])
	_hide_win()
	if status_label:
		status_label.text = ""
	_refresh()
	return true

func rotate_selected() -> void:
	if selected_id == "" or chart.is_empty():
		return
	var piece := Charts.piece_def(chart, selected_id)
	if piece.is_empty():
		return
	_resume_editing()
	if str(piece["kind"]) == "shutter":
		status_label.text = "A shutter opens with the tide. It does not turn."
		_refresh()
		return
	if str(piece["kind"]) == "stain":
		var stain_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("stain", stain_rot)
		status_label.text = "The stain swaps color. It does not turn."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "vane":
		var vane_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("vane", vane_rot)
		status_label.text = "The vane turns clockwise. It does not recolor."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "well":
		status_label.text = "A well follows the tide. It does not turn."
		_refresh()
		return
	if str(piece["kind"]) == "siphon":
		status_label.text = "A siphon follows the tide. It does not turn."
		_refresh()
		return
	if str(piece["kind"]) == "sluice":
		var sluice_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("sluice", sluice_rot)
		status_label.text = "The sluice turns clockwise. It keeps the color."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "weir":
		var weir_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("weir", weir_rot)
		status_label.text = "The weir turns clockwise. It swaps red and blue."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "lintel":
		status_label.text = "A lintel follows the tide. It does not turn."
		_refresh()
		return
	if str(piece["kind"]) == "mullion":
		status_label.text = "A mullion follows the tide. It does not turn."
		_refresh()
		return
	if str(piece["kind"]) == "transom":
		status_label.text = "A transom follows the tide. It does not turn."
		_refresh()
		return
	if str(piece["kind"]) == "casement":
		var casement_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("casement", casement_rot)
		status_label.text = "The casement turns clockwise. It passes only its facing."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "jamb":
		var jamb_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("jamb", jamb_rot)
		status_label.text = "The jamb turns clockwise. It passes both ways on its open axis."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "astragal":
		var astragal_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("astragal", astragal_rot)
		status_label.text = "The astragal turns clockwise. It passes its facing and the next direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "scotia":
		var scotia_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("scotia", scotia_rot)
		status_label.text = "The scotia turns clockwise. It passes its facing and the next counterclockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "torus":
		var torus_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("torus", torus_rot)
		status_label.text = "The torus turns clockwise. It passes the opposite direction and the next clockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "ogee":
		var ogee_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("ogee", ogee_rot)
		status_label.text = "The ogee turns clockwise. It passes the opposite direction and the next counterclockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "ovolo":
		var ovolo_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("ovolo", ovolo_rot)
		status_label.text = "The ovolo turns clockwise. It passes every direction except its facing."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cavetto":
		var cavetto_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cavetto", cavetto_rot)
		status_label.text = "The cavetto turns clockwise. It passes every direction except the opposite of its facing."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "fillet":
		var fillet_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("fillet", fillet_rot)
		status_label.text = "The fillet turns clockwise. It passes only the opposite of its facing."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "corona":
		var corona_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("corona", corona_rot)
		status_label.text = "The corona turns clockwise. It passes the two directions perpendicular to its facing."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "bead":
		var bead_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("bead", bead_rot)
		status_label.text = "The bead turns clockwise. It passes only the next clockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "quirk":
		var quirk_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("quirk", quirk_rot)
		status_label.text = "The quirk turns clockwise. It passes only the next counterclockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cyma":
		var cyma_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cyma", cyma_rot)
		status_label.text = "The cyma turns clockwise. It passes only its facing."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "fascia":
		var fascia_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("fascia", fascia_rot)
		status_label.text = "The fascia turns clockwise. It passes every direction except the next clockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "soffit":
		var soffit_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("soffit", soffit_rot)
		status_label.text = "The soffit turns clockwise. It passes every direction except the next counterclockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "drip":
		var drip_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("drip", drip_rot)
		status_label.text = "The drip turns clockwise. While it is dry, it passes every direction except the next counterclockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "beak":
		var beak_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("beak", beak_rot)
		status_label.text = "The beak turns clockwise. While it is dry, it passes every direction except the next clockwise direction."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "hood":
		var hood_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("hood", hood_rot)
		status_label.text = "The hood turns clockwise. While it is dry, it passes every direction except its facing. While it is flooded, only that facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "throat":
		var throat_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("throat", throat_rot)
		status_label.text = "The throat turns clockwise. While it is dry, it passes every direction except the opposite of its facing. While it is flooded, only that opposite passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "larmier":
		var larmier_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("larmier", larmier_rot)
		status_label.text = "The larmier turns clockwise. While it is dry, it passes the two directions perpendicular to its facing. While it is flooded, only the facing and the opposite pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cill":
		var cill_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cill", cill_rot)
		status_label.text = "The cill turns clockwise. While it is dry, it passes the facing and the opposite. While it is flooded, only the two perpendicular directions pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "threshold":
		var threshold_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("threshold", threshold_rot)
		status_label.text = "The threshold turns clockwise. While it is dry, only the opposite of its facing passes. While it is flooded, every direction except that opposite passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "impost":
		var impost_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("impost", impost_rot)
		status_label.text = "The impost turns clockwise. While it is dry, only its facing passes. While it is flooded, every direction except that facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "architrave":
		var architrave_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("architrave", architrave_rot)
		status_label.text = "The architrave turns clockwise. While it is dry, the two perpendicular directions pass. While it is flooded, only the facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "archivolt":
		var archivolt_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("archivolt", archivolt_rot)
		status_label.text = "The archivolt turns clockwise. While it is dry, every heading stops. While it is flooded, the two perpendicular directions pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "abacus":
		var abacus_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("abacus", abacus_rot)
		status_label.text = "The abacus turns clockwise. While it is dry, every heading stops. While it is flooded, only the facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "rebate":
		var rebate_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("rebate", rebate_rot)
		status_label.text = "The rebate turns clockwise. While it is dry, every heading stops. While it is flooded, only the opposite of its facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "echinus":
		var echinus_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("echinus", echinus_rot)
		status_label.text = "The echinus turns clockwise. While it is dry, every heading except the opposite passes. While it is flooded, only the next clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "annulet":
		var annulet_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("annulet", annulet_rot)
		status_label.text = "The annulet turns clockwise. While it is dry, every heading except the opposite passes. While it is flooded, only the next counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "listel":
		var listel_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("listel", listel_rot)
		status_label.text = "The listel turns clockwise. While it is dry, every heading stops. While it is flooded, the facing and the next clockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "necking":
		var necking_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("necking", necking_rot)
		status_label.text = "The necking turns clockwise. While it is dry, every heading stops. While it is flooded, the facing and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "taenia":
		var taenia_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("taenia", taenia_rot)
		status_label.text = "The taenia turns clockwise. While it is dry, every heading stops. While it is flooded, the facing and the opposite pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "baguette":
		var baguette_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("baguette", baguette_rot)
		status_label.text = "The baguette turns clockwise. While it is dry, every heading stops. While it is flooded, every heading except the opposite passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "reglet":
		var reglet_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("reglet", reglet_rot)
		status_label.text = "The reglet turns clockwise. While it is dry, every heading stops. While it is flooded, every heading except the next counterclockwise one passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "billet":
		var billet_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("billet", billet_rot)
		status_label.text = "The billet turns clockwise. While it is dry, every heading stops. While it is flooded, every heading except the next clockwise one passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "reed":
		var reed_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("reed", reed_rot)
		status_label.text = "The reed turns clockwise. While it is dry, every heading stops. While it is flooded, every heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "staff":
		var staff_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("staff", staff_rot)
		status_label.text = "The staff turns clockwise. While it is dry, every heading stops. While it is flooded, the opposite and the next clockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "thumb":
		var thumb_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("thumb", thumb_rot)
		status_label.text = "The thumb turns clockwise. While it is dry, every heading stops. While it is flooded, the opposite and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "roll":
		var roll_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("roll", roll_rot)
		status_label.text = "The roll turns clockwise. While it is dry, every heading stops. While it is flooded, every heading except the facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "gutta":
		var gutta_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("gutta", gutta_rot)
		status_label.text = "The gutta turns clockwise. While it is dry, only the facing passes. While it is flooded, the two perpendicular headings pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "dentil":
		var dentil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("dentil", dentil_rot)
		status_label.text = "The dentil turns clockwise. While it is dry, the opposite and the counterclockwise heading pass. While it is flooded, the facing and the opposite pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cymatium":
		var cymatium_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cymatium", cymatium_rot)
		status_label.text = "The cymatium turns clockwise. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the facing and the next clockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "regula":
		var regula_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("regula", regula_rot)
		status_label.text = "The regula turns clockwise. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the facing and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "apophyge":
		var apophyge_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("apophyge", apophyge_rot)
		status_label.text = "The apophyge turns clockwise. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the opposite and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "plinth":
		var plinth_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("plinth", plinth_rot)
		status_label.text = "The plinth turns clockwise. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, the facing and the opposite pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "mutule":
		var mutule_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("mutule", mutule_rot)
		status_label.text = "The mutule turns clockwise. While it is dry, the opposite and the next clockwise heading pass. While it is flooded, every heading except the facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "modillion":
		var modillion_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("modillion", modillion_rot)
		status_label.text = "The modillion turns clockwise. While it is dry, every heading except the facing passes. While it is flooded, every heading except the opposite passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "triglyph":
		var triglyph_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("triglyph", triglyph_rot)
		status_label.text = "The triglyph turns clockwise. While it is dry, the facing and the opposite pass. While it is flooded, every heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "acroterion":
		var acroterion_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("acroterion", acroterion_rot)
		status_label.text = "The acroterion turns clockwise. While it is dry, every heading passes. While it is flooded, the facing and the next clockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "antefix":
		var antefix_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("antefix", antefix_rot)
		status_label.text = "The antefix turns clockwise. While it is dry, the two perpendicular headings pass. While it is flooded, only the counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "metope":
		var metope_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("metope", metope_rot)
		status_label.text = "The metope turns clockwise. While it is dry, only the facing passes. While it is flooded, only the opposite passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "antepagment":
		var antepagment_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("antepagment", antepagment_rot)
		status_label.text = "The antepagment turns clockwise. While it is dry, the facing and the next clockwise heading pass. While it is flooded, the facing and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "diazoma":
		var diazoma_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("diazoma", diazoma_rot)
		status_label.text = "The diazoma turns clockwise. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "sima":
		var sima_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("sima", sima_rot)
		status_label.text = "The sima turns clockwise. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "chamfer":
		var chamfer_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("chamfer", chamfer_rot)
		status_label.text = "The chamfer turns clockwise. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "girdle":
		var girdle_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("girdle", girdle_rot)
		status_label.text = "The girdle turns clockwise. While it is dry, the facing and the next clockwise heading pass. While it is flooded, the opposite and the next clockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "trochilus":
		var trochilus_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("trochilus", trochilus_rot)
		status_label.text = "The trochilus turns clockwise. While it is dry, the facing and the next clockwise heading pass. While it is flooded, the opposite and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "talon":
		var talon_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("talon", talon_rot)
		status_label.text = "The talon turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, only the next counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "bellcast":
		var bellcast_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("bellcast", bellcast_rot)
		status_label.text = "The bellcast turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, only the next clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "bolection":
		var bolection_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("bolection", bolection_rot)
		status_label.text = "The bolection turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, only the facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "nosing":
		var nosing_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("nosing", nosing_rot)
		status_label.text = "The nosing turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, only the opposite heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "embrasure":
		var embrasure_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("embrasure", embrasure_rot)
		status_label.text = "The embrasure turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "splay":
		var splay_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("splay", splay_rot)
		status_label.text = "The splay turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, the next clockwise heading and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "reveal":
		var reveal_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("reveal", reveal_rot)
		status_label.text = "The reveal turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, every heading except the opposite passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "arris":
		var arris_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("arris", arris_rot)
		status_label.text = "The arris turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, every heading except the facing passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "ingo":
		var ingo_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("ingo", ingo_rot)
		status_label.text = "The ingo turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, the facing and the next clockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "scontion":
		var scontion_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("scontion", scontion_rot)
		status_label.text = "The scontion turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, the facing and the next counterclockwise heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "scoinson":
		var scoinson_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("scoinson", scoinson_rot)
		status_label.text = "The scoinson turns clockwise. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, every heading except the next counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "lining":
		var lining_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("lining", lining_rot)
		status_label.text = "The lining turns clockwise. It faces west at the first stop. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, every heading except the next counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "backband":
		var backband_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("backband", backband_rot)
		status_label.text = "The backband turns clockwise. It faces south at the first stop. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, every heading except the next counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "nogging":
		var nogging_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("nogging", nogging_rot)
		status_label.text = "The nogging turns clockwise. It faces east at the first stop. While it is dry, the facing and the next counterclockwise heading pass. While it is flooded, every heading except the next counterclockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "chambranle":
		var chambranle_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("chambranle", chambranle_rot)
		status_label.text = "The chambranle turns clockwise. It faces north at the first stop. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the next clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "dwang":
		var dwang_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("dwang", dwang_rot)
		status_label.text = "The dwang turns clockwise. It faces west at the first stop. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the next clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cripple":
		var cripple_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cripple", cripple_rot)
		status_label.text = "The cripple turns clockwise. It faces south at the first stop. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the next clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "ashlar":
		var ashlar_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("ashlar", ashlar_rot)
		status_label.text = "The ashlar turns clockwise. It faces east at the first stop. While it is dry, the facing and the next clockwise heading pass. While it is flooded, every heading except the next clockwise heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "quoin":
		var quoin_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("quoin", quoin_rot)
		status_label.text = "The quoin turns. It faces north at the first stop. While it is dry, the facing and the opposite heading pass. While it is flooded, every heading except the opposite heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "perpend":
		var perpend_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("perpend", perpend_rot)
		status_label.text = "The perpend turns. It faces west at the first stop. While it is dry, the facing and the opposite heading pass. While it is flooded, every heading except the opposite heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "closer":
		var closer_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("closer", closer_rot)
		status_label.text = "The closer turns. It faces south at the first stop. While it is dry, the facing and the opposite heading pass. While it is flooded, every heading except the opposite heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "voussoir":
		var voussoir_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("voussoir", voussoir_rot)
		status_label.text = "The voussoir turns. It faces east at the first stop. While it is dry, the facing and the opposite heading pass. While it is flooded, every heading except the opposite heading passes."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "kneeler":
		var kneeler_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("kneeler", kneeler_rot)
		status_label.text = "The kneeler turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "skewback":
		var skewback_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("skewback", skewback_rot)
		status_label.text = "The skewback turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "octofoil":
		var octofoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("octofoil", octofoil_rot)
		status_label.text = "The octofoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "multifoil":
		var multifoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("multifoil", multifoil_rot)
		status_label.text = "The multifoil turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "polyfoil":
		var polyfoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("polyfoil", polyfoil_rot)
		status_label.text = "The polyfoil turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "nonfoil":
		var nonfoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("nonfoil", nonfoil_rot)
		status_label.text = "The nonfoil turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "unifoil":
		var unifoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("unifoil", unifoil_rot)
		status_label.text = "The unifoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "foilwork":
		var foilwork_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("foilwork", foilwork_rot)
		status_label.text = "The foilwork turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "foilage":
		var foilage_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("foilage", foilage_rot)
		status_label.text = "The foilage turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "trefoil":
		var trefoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("trefoil", trefoil_rot)
		status_label.text = "The trefoil turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "bifoil":
		var bifoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("bifoil", bifoil_rot)
		status_label.text = "The bifoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "hexafoil":
		var hexafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("hexafoil", hexafoil_rot)
		status_label.text = "The hexafoil turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "septfoil":
		var septfoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("septfoil", septfoil_rot)
		status_label.text = "The septfoil turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "octafoil":
		var octafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("octafoil", octafoil_rot)
		status_label.text = "The octafoil turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "nonafoil":
		var nonafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("nonafoil", nonafoil_rot)
		status_label.text = "The nonafoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "decafoil":
		var decafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("decafoil", decafoil_rot)
		status_label.text = "The decafoil turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "hendecafoil":
		var hendecafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("hendecafoil", hendecafoil_rot)
		status_label.text = "The hendecafoil turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "tridecafoil":
		var tridecafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("tridecafoil", tridecafoil_rot)
		status_label.text = "The tridecafoil turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "hexadecafoil":
		var hexadecafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("hexadecafoil", hexadecafoil_rot)
		status_label.text = "The hexadecafoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "icosafoil":
		var icosafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("icosafoil", icosafoil_rot)
		status_label.text = "The icosafoil turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "icositetrafoil":
		var icositetrafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("icositetrafoil", icositetrafoil_rot)
		status_label.text = "The icositetrafoil turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "icosiheptafoil":
		var icosiheptafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("icosiheptafoil", icosiheptafoil_rot)
		status_label.text = "The icosiheptafoil turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "triacontafoil":
		var triacontafoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("triacontafoil", triacontafoil_rot)
		status_label.text = "The triacontafoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "heptfoil":
		var heptfoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("heptfoil", heptfoil_rot)
		status_label.text = "The heptfoil turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "sexfoil":
		var sexfoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("sexfoil", sexfoil_rot)
		status_label.text = "The sexfoil turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cinquefoil":
		var cinquefoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cinquefoil", cinquefoil_rot)
		status_label.text = "The cinquefoil turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "quatrefoil":
		var quatrefoil_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("quatrefoil", quatrefoil_rot)
		status_label.text = "The quatrefoil turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "medallion":
		var medallion_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("medallion", medallion_rot)
		status_label.text = "The medallion turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "boss":
		var boss_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("boss", boss_rot)
		status_label.text = "The boss turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "roundel":
		var roundel_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("roundel", roundel_rot)
		status_label.text = "The roundel turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "rosette":
		var rosette_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("rosette", rosette_rot)
		status_label.text = "The rosette turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "patera":
		var patera_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("patera", patera_rot)
		status_label.text = "The patera turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "palmette":
		var palmette_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("palmette", palmette_rot)
		status_label.text = "The palmette turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "rinceau":
		var rinceau_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("rinceau", rinceau_rot)
		status_label.text = "The rinceau turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "pelta":
		var pelta_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("pelta", pelta_rot)
		status_label.text = "The pelta turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "basketwork":
		var basketwork_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("basketwork", basketwork_rot)
		status_label.text = "The basketwork turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "strapwork":
		var strapwork_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("strapwork", strapwork_rot)
		status_label.text = "The strapwork turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "knotwork":
		var knotwork_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("knotwork", knotwork_rot)
		status_label.text = "The knotwork turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "diaper":
		var diaper_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("diaper", diaper_rot)
		status_label.text = "The diaper turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "interlace":
		var interlace_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("interlace", interlace_rot)
		status_label.text = "The interlace turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "helix":
		var helix_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("helix", helix_rot)
		status_label.text = "The helix turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "guilloche":
		var guilloche_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("guilloche", guilloche_rot)
		status_label.text = "The guilloche turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "groin":
		var groin_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("groin", groin_rot)
		status_label.text = "The groin turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "grille":
		var grille_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("grille", grille_rot)
		status_label.text = "The grille turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "grecque":
		var grecque_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("grecque", grecque_rot)
		status_label.text = "The grecque turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "goutte":
		var goutte_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("goutte", goutte_rot)
		status_label.text = "The goutte turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "gorge":
		var gorge_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("gorge", gorge_rot)
		status_label.text = "The gorge turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "gola":
		var gola_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("gola", gola_rot)
		status_label.text = "The gola turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "godroon":
		var godroon_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("godroon", godroon_rot)
		status_label.text = "The godroon turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "geison":
		var geison_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("geison", geison_rot)
		status_label.text = "The geison turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "gargoyle":
		var gargoyle_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("gargoyle", gargoyle_rot)
		status_label.text = "The gargoyle turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "gadroon":
		var gadroon_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("gadroon", gadroon_rot)
		status_label.text = "The gadroon turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "fusarole":
		var fusarole_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("fusarole", fusarole_rot)
		status_label.text = "The fusarole turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "frieze":
		var frieze_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("frieze", frieze_rot)
		status_label.text = "The frieze turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "fret":
		var fret_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("fret", fret_rot)
		status_label.text = "The fret turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "fleuron":
		var fleuron_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("fleuron", fleuron_rot)
		status_label.text = "The fleuron turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "egg":
		var egg_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("egg", egg_rot)
		status_label.text = "The egg turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "dart":
		var dart_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("dart", dart_rot)
		status_label.text = "The dart turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "crocket":
		var crocket_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("crocket", crocket_rot)
		status_label.text = "The crocket turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "crossette":
		var crossette_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("crossette", crossette_rot)
		status_label.text = "The crossette turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "console":
		var console_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("console", console_rot)
		status_label.text = "The console turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cartouche":
		var cartouche_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cartouche", cartouche_rot)
		status_label.text = "The cartouche turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "corbel":
		var corbel_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("corbel", corbel_rot)
		status_label.text = "The corbel turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "cordon":
		var cordon_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("cordon", cordon_rot)
		status_label.text = "The cordon turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "respond":
		var respond_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("respond", respond_rot)
		status_label.text = "The respond turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "tympanum":
		var tympanum_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("tympanum", tympanum_rot)
		status_label.text = "The tympanum turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "spandrel":
		var spandrel_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("spandrel", spandrel_rot)
		status_label.text = "The spandrel turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "dosseret":
		var dosseret_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("dosseret", dosseret_rot)
		status_label.text = "The dosseret turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "keystone":
		var keystone_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("keystone", keystone_rot)
		status_label.text = "The keystone turns. It faces west at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "extrados":
		var extrados_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("extrados", extrados_rot)
		status_label.text = "The extrados turns. It faces north at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "intrados":
		var intrados_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("intrados", intrados_rot)
		status_label.text = "The intrados turns. It faces east at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	if str(piece["kind"]) == "springer":
		var springer_rot := int(state["pieces"][selected_id]["rot"])
		state["pieces"][selected_id]["rot"] = Tracer.turn_rot("springer", springer_rot)
		status_label.text = "The springer turns. It faces south at the first stop. While it is dry, the facing and both neighbors pass. While it is flooded, the facing and the opposite heading pass."
		_clear_hint_if_resolved()
		_refresh()
		return
	var cur := int(state["pieces"][selected_id]["rot"])
	state["pieces"][selected_id]["rot"] = Tracer.turn_rot(str(piece["kind"]), cur)
	_clear_hint_if_resolved()
	_refresh()

func move_selected_to(socket_id: String) -> bool:
	var piece := Charts.piece_def(chart, selected_id)
	if piece.is_empty() or not bool(piece["movable"]):
		status_label.text = "This piece turns in place."
		return false
	var found := false
	for raw in piece["sockets"]:
		var sock: Dictionary = raw
		if str(sock["id"]) == socket_id:
			found = true
			break
	if not found:
		return false
	_resume_editing()
	state["pieces"][selected_id]["socket"] = socket_id
	_clear_hint_if_resolved()
	_refresh()
	return true

func cycle_socket() -> void:
	var piece := Charts.piece_def(chart, selected_id)
	if piece.is_empty() or not bool(piece["movable"]):
		status_label.text = "This piece turns in place."
		return
	var sockets: Array = piece["sockets"]
	var cur := str(state["pieces"][selected_id]["socket"])
	var idx := 0
	for i in sockets.size():
		var sock: Dictionary = sockets[i]
		if str(sock["id"]) == cur:
			idx = i
			break
	var nxt: Dictionary = sockets[(idx + 1) % sockets.size()]
	move_selected_to(str(nxt["id"]))

func raise_tide() -> void:
	var phases: Array = chart["tide_phases"]
	if phases.size() <= 1:
		status_label.text = "The tide is fixed on this chart."
		return
	if int(state["tide_index"]) >= phases.size() - 1:
		return
	_resume_editing()
	state["tide_index"] = int(state["tide_index"]) + 1
	_clear_hint_if_resolved()
	_refresh()

func lower_tide() -> void:
	var phases: Array = chart["tide_phases"]
	if phases.size() <= 1:
		status_label.text = "The tide is fixed on this chart."
		return
	if int(state["tide_index"]) <= 0:
		return
	_resume_editing()
	state["tide_index"] = int(state["tide_index"]) - 1
	_clear_hint_if_resolved()
	_refresh()

func try_lock() -> void:
	if board_locked:
		_show_win()
		return
	var notes := Tracer.failure_notes(chart, state)
	if notes.is_empty():
		board_locked = true
		solved[chart_index] = true
		if chart_index + 1 < charts.size():
			unlocked[chart_index + 1] = true
		_save_progress()
		status_label.text = "Chart locked."
		_refresh()
		_show_win()
	else:
		status_label.text = " ".join(notes)
		_refresh_chrome()

func try_hint() -> void:
	if board_locked:
		status_label.text = "This chart is already locked."
		return
	var result := Hints.take_hint(chart, state, hints_left, hint_highlight)
	hints_left = int(result["hints_left"])
	hint_highlight = str(result["mark"])
	match str(result["kind"]):
		"match":
			status_label.text = "Nothing is out of place."
		"same":
			status_label.text = "That mark is still the one to study. Hints left: %d." % hints_left
		"empty":
			status_label.text = "No hints left on this chart."
		_:
			if hint_highlight == "tide":
				status_label.text = "The tide clock is marked. Hints left: %d." % hints_left
			else:
				status_label.text = "One piece is marked. Hints left: %d." % hints_left
	_refresh()

func restart_chart() -> void:
	state = Charts.make_state(chart, false)
	hints_left = HINTS_PER_CHART
	hint_highlight = ""
	board_locked = false
	selected_id = str(chart["pieces"][0]["id"])
	_hide_win()
	status_label.text = "Chart reset."
	_refresh()

func _resume_editing() -> void:
	if board_locked:
		board_locked = false

func _clear_hint_if_resolved() -> void:
	if hint_highlight == "":
		return
	if not Hints.wrong_pieces(chart, state).has(hint_highlight):
		hint_highlight = ""

func _refresh() -> void:
	if chart.is_empty():
		return
	_layout()
	_refresh_chrome()

func _refresh_board() -> void:
	if chart.is_empty() or board == null:
		return
	var traced := Tracer.trace(chart, state)
	board.present(chart, state, traced, selected_id, hint_highlight)

func _refresh_chrome() -> void:
	harbor_label.text = str(chart.get("harbor", Charts.HARBOR))
	title_label.text = "Chart %s  ·  %s" % [str(chart["id"]), str(chart["title"])]
	teach_label.text = str(chart["teach"])
	var piece := Charts.piece_def(chart, selected_id)
	selected_label.text = "Selected: %s" % str(piece.get("name", "none"))
	var flood := Tracer.flood_count(chart, state)
	var phase := _phase_name()
	var water := "Waterline is below the quay."
	if flood == 1:
		water = "Waterline covers the lowest row. Glass there is shut."
	elif flood > 1:
		water = "Waterline covers the lowest %d rows. Glass there is shut." % flood
	if _has_tide_mirror():
		if flood > 0:
			water += " A tide mirror under that water still reflects."
		else:
			water += " A dry tide mirror lets the beam pass."
	if _has_shutter():
		if flood > 0:
			water += " A shutter under that water lets the beam pass."
		else:
			water += " A dry shutter stops the beam."
	if _has_stain():
		water += " A stain recolors the beam on a dry row and under water."
	if _has_vane():
		water += " A vane turns a beam into its facing while its row is dry, and water shuts it."
	if _has_well():
		water += " A dry well stops the beam. A flooded well sends it north."
	if _has_siphon():
		water += " A dry siphon stops the beam. A flooded siphon sends it north and swaps red with blue."
	if _has_sluice():
		water += " A dry sluice stops the beam. A flooded sluice sends it along its facing."
	if _has_weir():
		water += " A dry weir stops the beam. A flooded weir sends it along its facing and swaps red with blue."
	if _has_lintel():
		water += " A dry lintel lets the beam pass straight through. A flooded lintel stops the beam."
	if _has_mullion():
		water += " A dry mullion lets a north-south beam pass and stops an east-west beam. A flooded mullion stops the beam."
	if _has_transom():
		water += " A dry transom lets an east-west beam pass and stops a north-south beam. A flooded transom stops the beam."
	if _has_casement():
		water += " A dry casement passes a beam only in the direction it faces. A flooded casement stops the beam."
	if _has_jamb():
		water += " A dry jamb passes both directions of its open axis. A flooded jamb stops the beam."
	if _has_astragal():
		water += " A dry astragal passes its facing and the next clockwise direction. A flooded astragal stops the beam."
	if _has_scotia():
		water += " A dry scotia passes its facing and the next counterclockwise direction. A flooded scotia stops the beam."
	if _has_torus():
		water += " A dry torus passes the opposite of its facing and the next clockwise direction. A flooded torus stops the beam."
	if _has_ogee():
		water += " A dry ogee passes the opposite of its facing and the next counterclockwise direction. A flooded ogee stops the beam."
	if _has_ovolo():
		water += " A dry ovolo passes every direction except the one it faces. A flooded ovolo stops the beam."
	if _has_cavetto():
		water += " A dry cavetto passes every direction except the opposite of its facing. A flooded cavetto stops the beam."
	if _has_fillet():
		water += " A dry fillet passes only the opposite of its facing. A flooded fillet stops the beam."
	if _has_corona():
		water += " A dry corona passes the two directions perpendicular to its facing. A flooded corona stops the beam."
	if _has_bead():
		water += " A dry bead passes only the next clockwise direction. A flooded bead stops the beam."
	if _has_quirk():
		water += " A dry quirk passes only the next counterclockwise direction. A flooded quirk stops the beam."
	if _has_cyma():
		water += " A dry cyma passes only its facing. A flooded cyma stops the beam."
	if _has_fascia():
		water += " A dry fascia passes every direction except the next clockwise direction. A flooded fascia stops the beam."
	if _has_soffit():
		water += " A dry soffit passes every direction except the next counterclockwise direction. A flooded soffit stops the beam."
	if _has_drip():
		water += " A dry drip passes every direction except the next counterclockwise direction. A flooded drip passes only that stopped direction."
	if _has_beak():
		water += " A dry beak passes every direction except the next clockwise direction. A flooded beak passes only that stopped direction."
	if _has_hood():
		water += " A dry hood passes every direction except its facing. A flooded hood passes only that facing."
	if _has_throat():
		water += " A dry throat passes every direction except the opposite of its facing. A flooded throat passes only that opposite."
	if _has_larmier():
		water += " A dry larmier passes the two directions perpendicular to its facing. A flooded larmier passes only the facing and the opposite."
	if _has_cill():
		water += " A dry cill passes its facing and the opposite. A flooded cill passes only the two perpendicular directions."
	if _has_threshold():
		water += " A dry threshold passes only the opposite of its facing. A flooded threshold passes every direction except that opposite."
	if _has_impost():
		water += " A dry impost passes only its facing. A flooded impost passes every direction except that facing."
	if _has_architrave():
		water += " A dry architrave passes the two directions perpendicular to its facing. A flooded architrave passes only its facing."
	if _has_archivolt():
		water += " A dry archivolt stops every heading. A flooded archivolt passes the two directions perpendicular to its facing."
	if _has_abacus():
		water += " A dry abacus stops every heading. A flooded abacus passes only its facing."
	if _has_rebate():
		water += " A dry rebate stops every heading. A flooded rebate passes only the opposite of its facing."
	if _has_echinus():
		water += " A dry echinus passes every heading except the opposite. A flooded echinus passes only the next clockwise heading."
	if _has_annulet():
		water += " A dry annulet passes every heading except the opposite. A flooded annulet passes only the next counterclockwise heading."
	if _has_listel():
		water += " A dry listel stops every heading. A flooded listel passes its facing and the next clockwise heading."
	if _has_necking():
		water += " A dry necking stops every heading. A flooded necking passes its facing and the next counterclockwise heading."
	if _has_taenia():
		water += " A dry taenia stops every heading. A flooded taenia passes its facing and the opposite."
	if _has_baguette():
		water += " A dry baguette stops every heading. A flooded baguette passes every heading except the opposite."
	if _has_reglet():
		water += " A dry reglet stops every heading. A flooded reglet passes every heading except the next counterclockwise one."
	if _has_billet():
		water += " A dry billet stops every heading. A flooded billet passes every heading except the next clockwise one."
	if _has_reed():
		water += " A dry reed stops every heading. A flooded reed passes every heading."
	if _has_staff():
		water += " A dry staff stops every heading. A flooded staff passes the opposite and the next clockwise heading."
	if _has_thumb():
		water += " A dry thumb stops every heading. A flooded thumb passes the opposite and the next counterclockwise heading."
	if _has_roll():
		water += " A dry roll stops every heading. A flooded roll passes every heading except its facing."
	if _has_gutta():
		water += " A dry gutta passes only its facing. A flooded gutta passes the two perpendicular headings."
	if _has_dentil():
		water += " A dry dentil passes its opposite and the counterclockwise heading. A flooded dentil passes its facing and the opposite."
	if _has_cymatium():
		water += " A dry cymatium passes its opposite and the next clockwise heading. A flooded cymatium passes its facing and the next clockwise heading."
	if _has_regula():
		water += " A dry regula passes its opposite and the next clockwise heading. A flooded regula passes its facing and the next counterclockwise heading."
	if _has_apophyge():
		water += " A dry apophyge passes its opposite and the next clockwise heading. A flooded apophyge passes its opposite and the next counterclockwise heading."
	if _has_plinth():
		water += " A dry plinth passes its opposite and the next clockwise heading. A flooded plinth passes its facing and the opposite."
	if _has_mutule():
		water += " A dry mutule passes its opposite and the next clockwise heading. A flooded mutule passes every heading except its facing."
	if _has_modillion():
		water += " A dry modillion passes every heading except its facing. A flooded modillion passes every heading except its opposite."
	if _has_triglyph():
		water += " A dry triglyph passes its facing and the opposite. A flooded triglyph passes every heading."
	if _has_acroterion():
		water += " A dry acroterion passes every heading. A flooded acroterion passes its facing and the next clockwise heading."
	if _has_antefix():
		water += " A dry antefix passes the two perpendicular headings. A flooded antefix passes only its counterclockwise heading."
	if _has_metope():
		water += " A dry metope passes only its facing. A flooded metope passes only its opposite."
	if _has_antepagment():
		water += " A dry antepagment passes its facing and the next clockwise heading. A flooded antepagment passes its facing and the next counterclockwise heading."
	if _has_diazoma():
		water += " A dry diazoma passes its facing and the next clockwise heading. A flooded diazoma passes every heading except its counterclockwise heading."
	if _has_sima():
		water += " A dry sima passes its facing and the next clockwise heading. A flooded sima passes every heading except its clockwise heading."
	if _has_chamfer():
		water += " A dry chamfer passes its facing and the next clockwise heading. A flooded chamfer passes every heading."
	if _has_girdle():
		water += " A dry girdle passes its facing and the next clockwise heading. A flooded girdle passes the opposite and the next clockwise heading."
	if _has_trochilus():
		water += " A dry trochilus passes its facing and the next clockwise heading. A flooded trochilus passes the opposite and the next counterclockwise heading."
	if _has_talon():
		water += " A dry talon passes its facing and the next counterclockwise heading. A flooded talon passes only the next counterclockwise heading."
	if _has_bellcast():
		water += " A dry bellcast passes its facing and the next counterclockwise heading. A flooded bellcast passes only the next clockwise heading."
	if _has_bolection():
		water += " A dry bolection passes its facing and the next counterclockwise heading. A flooded bolection passes only the facing."
	if _has_nosing():
		water += " A dry nosing passes its facing and the next counterclockwise heading. A flooded nosing passes only the opposite heading."
	if _has_embrasure():
		water += " A dry embrasure passes its facing and the next counterclockwise heading. A flooded embrasure passes the facing and the opposite heading."
	if _has_splay():
		water += " A dry splay passes its facing and the next counterclockwise heading. A flooded splay passes the next clockwise heading and the next counterclockwise heading."
	if _has_reveal():
		water += " A dry reveal passes its facing and the next counterclockwise heading. A flooded reveal passes every heading except the opposite."
	if _has_arris():
		water += " A dry arris passes its facing and the next counterclockwise heading. A flooded arris passes every heading except the facing."
	if _has_ingo():
		water += " A dry ingo passes its facing and the next counterclockwise heading. A flooded ingo passes the facing and the next clockwise heading."
	if _has_scontion():
		water += " A dry scontion passes its facing and the next counterclockwise heading. A flooded scontion passes the facing and the next counterclockwise heading."
	if _has_scoinson():
		water += " A dry scoinson passes its facing and the next counterclockwise heading. A flooded scoinson passes every heading except the next counterclockwise heading."
	if _has_lining():
		water += " A dry lining passes its facing and the next counterclockwise heading. A flooded lining passes every heading except the next counterclockwise heading. The first stop faces west."
	if _has_backband():
		water += " A dry backband passes its facing and the next counterclockwise heading. A flooded backband passes every heading except the next counterclockwise heading. The first stop faces south."
	if _has_nogging():
		water += " A dry nogging passes its facing and the next counterclockwise heading. A flooded nogging passes every heading except the next counterclockwise heading. The first stop faces east."
	if _has_chambranle():
		water += " A dry chambranle passes its facing and the next clockwise heading. A flooded chambranle passes every heading except the next clockwise heading. The first stop faces north."
	if _has_dwang():
		water += " A dry dwang passes its facing and the next clockwise heading. A flooded dwang passes every heading except the next clockwise heading. The first stop faces west."
	if _has_cripple():
		water += " A dry cripple passes its facing and the next clockwise heading. A flooded cripple passes every heading except the next clockwise heading. The first stop faces south."
	if _has_ashlar():
		water += " A dry ashlar passes its facing and the next clockwise heading. A flooded ashlar passes every heading except the next clockwise heading. The first stop faces east."
	if _has_octofoil():
		water += " A dry octofoil passes its facing and both neighbors. A flooded octofoil passes its facing and the opposite heading. The first stop faces east."
	if _has_multifoil():
		water += " A dry multifoil passes its facing and both neighbors. A flooded multifoil passes its facing and the opposite heading. The first stop faces north."
	if _has_polyfoil():
		water += " A dry polyfoil passes its facing and both neighbors. A flooded polyfoil passes its facing and the opposite heading. The first stop faces west."
	if _has_nonfoil():
		water += " A dry nonfoil passes its facing and both neighbors. A flooded nonfoil passes its facing and the opposite heading. The first stop faces south."
	if _has_unifoil():
		water += " A dry unifoil passes its facing and both neighbors. A flooded unifoil passes its facing and the opposite heading. The first stop faces east."
	if _has_foilwork():
		water += " A dry foilwork passes its facing and both neighbors. A flooded foilwork passes its facing and the opposite heading. The first stop faces north."
	if _has_foilage():
		water += " A dry foilage passes its facing and both neighbors. A flooded foilage passes its facing and the opposite heading. The first stop faces west."
	if _has_trefoil():
		water += " A dry trefoil passes its facing and both neighbors. A flooded trefoil passes its facing and the opposite heading. The first stop faces south."
	if _has_bifoil():
		water += " A dry bifoil passes its facing and both neighbors. A flooded bifoil passes its facing and the opposite heading. The first stop faces east."
	if _has_hexafoil():
		water += " A dry hexafoil passes its facing and both neighbors. A flooded hexafoil passes its facing and the opposite heading. The first stop faces north."
	if _has_septfoil():
		water += " A dry septfoil passes its facing and both neighbors. A flooded septfoil passes its facing and the opposite heading. The first stop faces west."
	if _has_octafoil():
		water += " A dry octafoil passes its facing and both neighbors. A flooded octafoil passes its facing and the opposite heading. The first stop faces south."
	if _has_nonafoil():
		water += " A dry nonafoil passes its facing and both neighbors. A flooded nonafoil passes its facing and the opposite heading. The first stop faces east."
	if _has_decafoil():
		water += " A dry decafoil passes its facing and both neighbors. A flooded decafoil passes its facing and the opposite heading. The first stop faces north."
	if _has_hendecafoil():
		water += " A dry hendecafoil passes its facing and both neighbors. A flooded hendecafoil passes its facing and the opposite heading. The first stop faces west."
	if _has_tridecafoil():
		water += " A dry tridecafoil passes its facing and both neighbors. A flooded tridecafoil passes its facing and the opposite heading. The first stop faces south."
	if _has_hexadecafoil():
		water += " A dry hexadecafoil passes its facing and both neighbors. A flooded hexadecafoil passes its facing and the opposite heading. The first stop faces east."
	if _has_icosafoil():
		water += " A dry icosafoil passes its facing and both neighbors. A flooded icosafoil passes its facing and the opposite heading. The first stop faces north."
	if _has_icositetrafoil():
		water += " A dry icositetrafoil passes its facing and both neighbors. A flooded icositetrafoil passes its facing and the opposite heading. The first stop faces west."
	if _has_icosiheptafoil():
		water += " A dry icosiheptafoil passes its facing and both neighbors. A flooded icosiheptafoil passes its facing and the opposite heading. The first stop faces south."
	if _has_triacontafoil():
		water += " A dry triacontafoil passes its facing and both neighbors. A flooded triacontafoil passes its facing and the opposite heading. The first stop faces east."
	if _has_heptfoil():
		water += " A dry heptfoil passes its facing and both neighbors. A flooded heptfoil passes its facing and the opposite heading. The first stop faces south."
	if _has_sexfoil():
		water += " A dry sexfoil passes its facing and both neighbors. A flooded sexfoil passes its facing and the opposite heading. The first stop faces west."
	if _has_cinquefoil():
		water += " A dry cinquefoil passes its facing and both neighbors. A flooded cinquefoil passes its facing and the opposite heading. The first stop faces north."
	if _has_quatrefoil():
		water += " A dry quatrefoil passes its facing and both neighbors. A flooded quatrefoil passes its facing and the opposite heading. The first stop faces east."
	if _has_medallion():
		water += " A dry medallion passes its facing and both neighbors. A flooded medallion passes its facing and the opposite heading. The first stop faces south."
	if _has_boss():
		water += " A dry boss passes its facing and both neighbors. A flooded boss passes its facing and the opposite heading. The first stop faces west."
	if _has_roundel():
		water += " A dry roundel passes its facing and both neighbors. A flooded roundel passes its facing and the opposite heading. The first stop faces north."
	if _has_rosette():
		water += " A dry rosette passes its facing and both neighbors. A flooded rosette passes its facing and the opposite heading. The first stop faces east."
	if _has_patera():
		water += " A dry patera passes its facing and both neighbors. A flooded patera passes its facing and the opposite heading. The first stop faces south."
	if _has_palmette():
		water += " A dry palmette passes its facing and both neighbors. A flooded palmette passes its facing and the opposite heading. The first stop faces west."
	if _has_rinceau():
		water += " A dry rinceau passes its facing and both neighbors. A flooded rinceau passes its facing and the opposite heading. The first stop faces north."
	if _has_pelta():
		water += " A dry pelta passes its facing and both neighbors. A flooded pelta passes its facing and the opposite heading. The first stop faces east."
	if _has_basketwork():
		water += " A dry basketwork passes its facing and both neighbors. A flooded basketwork passes its facing and the opposite heading. The first stop faces south."
	if _has_strapwork():
		water += " A dry strapwork passes its facing and both neighbors. A flooded strapwork passes its facing and the opposite heading. The first stop faces west."
	if _has_knotwork():
		water += " A dry knotwork passes its facing and both neighbors. A flooded knotwork passes its facing and the opposite heading. The first stop faces north."
	if _has_diaper():
		water += " A dry diaper passes its facing and both neighbors. A flooded diaper passes its facing and the opposite heading. The first stop faces east."
	if _has_interlace():
		water += " A dry interlace passes its facing and both neighbors. A flooded interlace passes its facing and the opposite heading. The first stop faces south."
	if _has_helix():
		water += " A dry helix passes its facing and both neighbors. A flooded helix passes its facing and the opposite heading. The first stop faces west."
	if _has_guilloche():
		water += " A dry guilloche passes its facing and both neighbors. A flooded guilloche passes its facing and the opposite heading. The first stop faces north."
	if _has_groin():
		water += " A dry groin passes its facing and both neighbors. A flooded groin passes its facing and the opposite heading. The first stop faces east."
	if _has_grille():
		water += " A dry grille passes its facing and both neighbors. A flooded grille passes its facing and the opposite heading. The first stop faces south."
	if _has_grecque():
		water += " A dry grecque passes its facing and both neighbors. A flooded grecque passes its facing and the opposite heading. The first stop faces west."
	if _has_goutte():
		water += " A dry goutte passes its facing and both neighbors. A flooded goutte passes its facing and the opposite heading. The first stop faces north."
	if _has_gorge():
		water += " A dry gorge passes its facing and both neighbors. A flooded gorge passes its facing and the opposite heading. The first stop faces east."
	if _has_gola():
		water += " A dry gola passes its facing and both neighbors. A flooded gola passes its facing and the opposite heading. The first stop faces south."
	if _has_godroon():
		water += " A dry godroon passes its facing and both neighbors. A flooded godroon passes its facing and the opposite heading. The first stop faces west."
	if _has_geison():
		water += " A dry geison passes its facing and both neighbors. A flooded geison passes its facing and the opposite heading. The first stop faces north."
	if _has_gargoyle():
		water += " A dry gargoyle passes its facing and both neighbors. A flooded gargoyle passes its facing and the opposite heading. The first stop faces east."
	if _has_gadroon():
		water += " A dry gadroon passes its facing and both neighbors. A flooded gadroon passes its facing and the opposite heading. The first stop faces south."
	if _has_fusarole():
		water += " A dry fusarole passes its facing and both neighbors. A flooded fusarole passes its facing and the opposite heading. The first stop faces west."
	if _has_frieze():
		water += " A dry frieze passes its facing and both neighbors. A flooded frieze passes its facing and the opposite heading. The first stop faces north."
	if _has_fret():
		water += " A dry fret passes its facing and both neighbors. A flooded fret passes its facing and the opposite heading. The first stop faces east."
	if _has_fleuron():
		water += " A dry fleuron passes its facing and both neighbors. A flooded fleuron passes its facing and the opposite heading. The first stop faces south."
	if _has_egg():
		water += " A dry egg passes its facing and both neighbors. A flooded egg passes its facing and the opposite heading. The first stop faces west."
	if _has_dart():
		water += " A dry dart passes its facing and both neighbors. A flooded dart passes its facing and the opposite heading. The first stop faces north."
	if _has_crocket():
		water += " A dry crocket passes its facing and both neighbors. A flooded crocket passes its facing and the opposite heading. The first stop faces east."
	if _has_crossette():
		water += " A dry crossette passes its facing and both neighbors. A flooded crossette passes its facing and the opposite heading. The first stop faces south."
	if _has_console():
		water += " A dry console passes its facing and both neighbors. A flooded console passes its facing and the opposite heading. The first stop faces west."
	if _has_cartouche():
		water += " A dry cartouche passes its facing and both neighbors. A flooded cartouche passes its facing and the opposite heading. The first stop faces north."
	if _has_corbel():
		water += " A dry corbel passes its facing and both neighbors. A flooded corbel passes its facing and the opposite heading. The first stop faces east."
	if _has_cordon():
		water += " A dry cordon passes its facing and both neighbors. A flooded cordon passes its facing and the opposite heading. The first stop faces south."
	if _has_respond():
		water += " A dry respond passes its facing and both neighbors. A flooded respond passes its facing and the opposite heading. The first stop faces west."
	if _has_tympanum():
		water += " A dry tympanum passes its facing and both neighbors. A flooded tympanum passes its facing and the opposite heading. The first stop faces north."
	if _has_spandrel():
		water += " A dry spandrel passes its facing and both neighbors. A flooded spandrel passes its facing and the opposite heading. The first stop faces east."
	if _has_dosseret():
		water += " A dry dosseret passes its facing and both neighbors. A flooded dosseret passes its facing and the opposite heading. The first stop faces south."
	if _has_keystone():
		water += " A dry keystone passes its facing and both neighbors. A flooded keystone passes its facing and the opposite heading. The first stop faces west."
	if _has_extrados():
		water += " A dry extrados passes its facing and both neighbors. A flooded extrados passes its facing and the opposite heading. The first stop faces north."
	if _has_intrados():
		water += " A dry intrados passes its facing and both neighbors. A flooded intrados passes its facing and the opposite heading. The first stop faces east."
	if _has_springer():
		water += " A dry springer passes its facing and both neighbors. A flooded springer passes its facing and the opposite heading. The first stop faces south."
	if _has_skewback():
		water += " A dry skewback passes its facing and both neighbors. A flooded skewback passes its facing and the opposite heading. The first stop faces west."
	if _has_kneeler():
		water += " A dry kneeler passes its facing and both neighbors. A flooded kneeler passes its facing and the opposite heading. The first stop faces north."
	if _has_voussoir():
		water += " A dry voussoir passes its facing and the opposite heading. A flooded voussoir passes every heading except the opposite heading. The first stop faces east."
	if _has_closer():
		water += " A dry closer passes its facing and the opposite heading. A flooded closer passes every heading except the opposite heading. The first stop faces south."
	if _has_perpend():
		water += " A dry perpend passes its facing and the opposite heading. A flooded perpend passes every heading except the opposite heading. The first stop faces west."
	if _has_quoin():
		water += " A dry quoin passes its facing and the opposite heading. A flooded quoin passes every heading except the opposite heading. The first stop faces north."
	tide_readout.text = "%s. %s" % [phase, water]
	var phases: Array = chart["tide_phases"]
	var multi := phases.size() > 1
	raise_button.visible = multi
	lower_button.visible = multi
	if multi:
		raise_button.disabled = int(state["tide_index"]) >= phases.size() - 1
		lower_button.disabled = int(state["tide_index"]) <= 0
	tide_clock.phases = phases
	tide_clock.phase_index = int(state["tide_index"])
	tide_clock.rows = int(chart["rows"])
	tide_clock.marked = hint_highlight == "tide"
	tide_clock.queue_redraw()
	hint_button.text = "Hint (H)  %d left" % hints_left
	held_label.visible = board_locked
	held_label.text = "This chart is locked." if board_locked else ""
	for i in chart_buttons.size():
		var button := chart_buttons[i]
		if not unlocked[i]:
			button.text = "Lock %d" % (i + 1)
			button.disabled = true
		else:
			button.disabled = false
			button.text = "Held %d" % (i + 1) if solved[i] else "Chart %d" % (i + 1)
		_paint_button(button, i == chart_index)
	var book := _book_of(chart_index)
	var bounds: Array = _book_bounds()
	quay_grid.visible = book == 0
	reach_grid.visible = book == 1
	basin_grid.visible = book == 2
	paint_grid.visible = book == 3
	west_grid.visible = book == 4
	meet_grid.visible = book == 5
	tide_grid.visible = book == 6
	shutter_grid.visible = book == 7
	stain_grid.visible = book == 8
	vane_grid.visible = book == 9
	well_grid.visible = book == 10
	siphon_grid.visible = book == 11
	sluice_grid.visible = book == 12
	weir_grid.visible = book == 13
	lintel_grid.visible = book == 14
	mullion_grid.visible = book == 15
	transom_grid.visible = book == 16
	casement_grid.visible = book == 17
	jamb_grid.visible = book == 18
	astragal_grid.visible = book == 19
	scotia_grid.visible = book == 20
	torus_grid.visible = book == 21
	ogee_grid.visible = book == 22
	ovolo_grid.visible = book == 23
	cavetto_grid.visible = book == 24
	fillet_grid.visible = book == 25
	corona_grid.visible = book == 26
	bead_grid.visible = book == 27
	quirk_grid.visible = book == 28
	cyma_grid.visible = book == 29
	fascia_grid.visible = book == 30
	soffit_grid.visible = book == 31
	drip_grid.visible = book == 32
	beak_grid.visible = book == 33
	hood_grid.visible = book == 34
	throat_grid.visible = book == 35
	larmier_grid.visible = book == 36
	cill_grid.visible = book == 37
	threshold_grid.visible = book == 38
	impost_grid.visible = book == 39
	architrave_grid.visible = book == 40
	archivolt_grid.visible = book == 41
	abacus_grid.visible = book == 42
	rebate_grid.visible = book == 43
	echinus_grid.visible = book == 44
	annulet_grid.visible = book == 45
	listel_grid.visible = book == 46
	necking_grid.visible = book == 47
	taenia_grid.visible = book == 48
	baguette_grid.visible = book == 49
	reglet_grid.visible = book == 50
	billet_grid.visible = book == 51
	reed_grid.visible = book == 52
	staff_grid.visible = book == 53
	thumb_grid.visible = book == 54
	roll_grid.visible = book == 55
	gutta_grid.visible = book == 56
	dentil_grid.visible = book == 57
	cymatium_grid.visible = book == 58
	regula_grid.visible = book == 59
	apophyge_grid.visible = book == 60
	plinth_grid.visible = book == 61
	mutule_grid.visible = book == 62
	modillion_grid.visible = book == 63
	triglyph_grid.visible = book == 64
	acroterion_grid.visible = book == 65
	antefix_grid.visible = book == 66
	metope_grid.visible = book == 67
	antepagment_grid.visible = book == 68
	diazoma_grid.visible = book == 69
	sima_grid.visible = book == 70
	chamfer_grid.visible = book == 71
	girdle_grid.visible = book == 72
	trochilus_grid.visible = book == 73
	talon_grid.visible = book == 74
	bellcast_grid.visible = book == 75
	bolection_grid.visible = book == 76
	nosing_grid.visible = book == 77
	embrasure_grid.visible = book == 78
	splay_grid.visible = book == 79
	reveal_grid.visible = book == 80
	arris_grid.visible = book == 81
	ingo_grid.visible = book == 82
	scontion_grid.visible = book == 83
	scoinson_grid.visible = book == 84
	lining_grid.visible = book == 85
	backband_grid.visible = book == 86
	nogging_grid.visible = book == 87
	chambranle_grid.visible = book == 88
	dwang_grid.visible = book == 89
	cripple_grid.visible = book == 90
	ashlar_grid.visible = book == 91
	quoin_grid.visible = book == 92
	perpend_grid.visible = book == 93
	closer_grid.visible = book == 94
	voussoir_grid.visible = book == 95
	kneeler_grid.visible = book == 96
	skewback_grid.visible = book == 97
	springer_grid.visible = book == 98
	intrados_grid.visible = book == 99
	extrados_grid.visible = book == 100
	keystone_grid.visible = book == 101
	dosseret_grid.visible = book == 102
	spandrel_grid.visible = book == 103
	tympanum_grid.visible = book == 104
	respond_grid.visible = book == 105
	cordon_grid.visible = book == 106
	corbel_grid.visible = book == 107
	cartouche_grid.visible = book == 108
	console_grid.visible = book == 109
	crossette_grid.visible = book == 110
	crocket_grid.visible = book == 111
	dart_grid.visible = book == 112
	egg_grid.visible = book == 113
	fleuron_grid.visible = book == 114
	fret_grid.visible = book == 115
	frieze_grid.visible = book == 116
	fusarole_grid.visible = book == 117
	gadroon_grid.visible = book == 118
	gargoyle_grid.visible = book == 119
	geison_grid.visible = book == 120
	godroon_grid.visible = book == 121
	gola_grid.visible = book == 122
	gorge_grid.visible = book == 123
	goutte_grid.visible = book == 124
	grecque_grid.visible = book == 125
	grille_grid.visible = book == 126
	groin_grid.visible = book == 127
	guilloche_grid.visible = book == 128
	helix_grid.visible = book == 129
	interlace_grid.visible = book == 130
	diaper_grid.visible = book == 131
	knotwork_grid.visible = book == 132
	strapwork_grid.visible = book == 133
	basketwork_grid.visible = book == 134
	pelta_grid.visible = book == 135
	rinceau_grid.visible = book == 136
	palmette_grid.visible = book == 137
	patera_grid.visible = book == 138
	rosette_grid.visible = book == 139
	roundel_grid.visible = book == 140
	boss_grid.visible = book == 141
	medallion_grid.visible = book == 142
	quatrefoil_grid.visible = book == 143
	cinquefoil_grid.visible = book == 144
	sexfoil_grid.visible = book == 145
	heptfoil_grid.visible = book == 146
	octofoil_grid.visible = book == 147
	multifoil_grid.visible = book == 148
	polyfoil_grid.visible = book == 149
	nonfoil_grid.visible = book == 150
	unifoil_grid.visible = book == 151
	foilwork_grid.visible = book == 152
	foilage_grid.visible = book == 153
	trefoil_grid.visible = book == 154
	bifoil_grid.visible = book == 155
	hexafoil_grid.visible = book == 156
	septfoil_grid.visible = book == 157
	octafoil_grid.visible = book == 158
	nonafoil_grid.visible = book == 159
	decafoil_grid.visible = book == 160
	hendecafoil_grid.visible = book == 161
	tridecafoil_grid.visible = book == 162
	hexadecafoil_grid.visible = book == 163
	icosafoil_grid.visible = book == 164
	icositetrafoil_grid.visible = book == 165
	icosiheptafoil_grid.visible = book == 166
	triacontafoil_grid.visible = book == 167
	reach_book_button.disabled = not unlocked[int(bounds[1])]
	basin_book_button.disabled = not unlocked[int(bounds[2])]
	paint_book_button.disabled = not unlocked[int(bounds[3])]
	west_book_button.disabled = not unlocked[int(bounds[4])]
	meet_book_button.disabled = not unlocked[int(bounds[5])]
	tide_book_button.disabled = not unlocked[int(bounds[6])]
	shutter_book_button.disabled = not unlocked[int(bounds[7])]
	stain_book_button.disabled = not unlocked[int(bounds[8])]
	vane_book_button.disabled = not unlocked[int(bounds[9])]
	well_book_button.disabled = not unlocked[int(bounds[10])]
	siphon_book_button.disabled = not unlocked[int(bounds[11])]
	sluice_book_button.disabled = not unlocked[int(bounds[12])]
	weir_book_button.disabled = not unlocked[int(bounds[13])]
	lintel_book_button.disabled = not unlocked[int(bounds[14])]
	mullion_book_button.disabled = not unlocked[int(bounds[15])]
	transom_book_button.disabled = not unlocked[int(bounds[16])]
	casement_book_button.disabled = not unlocked[int(bounds[17])]
	jamb_book_button.disabled = not unlocked[int(bounds[18])]
	astragal_book_button.disabled = not unlocked[int(bounds[19])]
	scotia_book_button.disabled = not unlocked[int(bounds[20])]
	torus_book_button.disabled = not unlocked[int(bounds[21])]
	ogee_book_button.disabled = not unlocked[int(bounds[22])]
	ovolo_book_button.disabled = not unlocked[int(bounds[23])]
	cavetto_book_button.disabled = not unlocked[int(bounds[24])]
	fillet_book_button.disabled = not unlocked[int(bounds[25])]
	corona_book_button.disabled = not unlocked[int(bounds[26])]
	bead_book_button.disabled = not unlocked[int(bounds[27])]
	quirk_book_button.disabled = not unlocked[int(bounds[28])]
	cyma_book_button.disabled = not unlocked[int(bounds[29])]
	fascia_book_button.disabled = not unlocked[int(bounds[30])]
	soffit_book_button.disabled = not unlocked[int(bounds[31])]
	drip_book_button.disabled = not unlocked[int(bounds[32])]
	beak_book_button.disabled = not unlocked[int(bounds[33])]
	hood_book_button.disabled = not unlocked[int(bounds[34])]
	throat_book_button.disabled = not unlocked[int(bounds[35])]
	larmier_book_button.disabled = not unlocked[int(bounds[36])]
	cill_book_button.disabled = not unlocked[int(bounds[37])]
	threshold_book_button.disabled = not unlocked[int(bounds[38])]
	impost_book_button.disabled = not unlocked[int(bounds[39])]
	architrave_book_button.disabled = not unlocked[int(bounds[40])]
	archivolt_book_button.disabled = not unlocked[int(bounds[41])]
	abacus_book_button.disabled = not unlocked[int(bounds[42])]
	rebate_book_button.disabled = not unlocked[int(bounds[43])]
	echinus_book_button.disabled = not unlocked[int(bounds[44])]
	annulet_book_button.disabled = not unlocked[int(bounds[45])]
	listel_book_button.disabled = not unlocked[int(bounds[46])]
	necking_book_button.disabled = not unlocked[int(bounds[47])]
	taenia_book_button.disabled = not unlocked[int(bounds[48])]
	baguette_book_button.disabled = not unlocked[int(bounds[49])]
	reglet_book_button.disabled = not unlocked[int(bounds[50])]
	billet_book_button.disabled = not unlocked[int(bounds[51])]
	reed_book_button.disabled = not unlocked[int(bounds[52])]
	staff_book_button.disabled = not unlocked[int(bounds[53])]
	thumb_book_button.disabled = not unlocked[int(bounds[54])]
	roll_book_button.disabled = not unlocked[int(bounds[55])]
	gutta_book_button.disabled = not unlocked[int(bounds[56])]
	dentil_book_button.disabled = not unlocked[int(bounds[57])]
	cymatium_book_button.disabled = not unlocked[int(bounds[58])]
	regula_book_button.disabled = not unlocked[int(bounds[59])]
	apophyge_book_button.disabled = not unlocked[int(bounds[60])]
	plinth_book_button.disabled = not unlocked[int(bounds[61])]
	mutule_book_button.disabled = not unlocked[int(bounds[62])]
	modillion_book_button.disabled = not unlocked[int(bounds[63])]
	triglyph_book_button.disabled = not unlocked[int(bounds[64])]
	acroterion_book_button.disabled = not unlocked[int(bounds[65])]
	antefix_book_button.disabled = not unlocked[int(bounds[66])]
	metope_book_button.disabled = not unlocked[int(bounds[67])]
	antepagment_book_button.disabled = not unlocked[int(bounds[68])]
	diazoma_book_button.disabled = not unlocked[int(bounds[69])]
	sima_book_button.disabled = not unlocked[int(bounds[70])]
	chamfer_book_button.disabled = not unlocked[int(bounds[71])]
	girdle_book_button.disabled = not unlocked[int(bounds[72])]
	trochilus_book_button.disabled = not unlocked[int(bounds[73])]
	talon_book_button.disabled = not unlocked[int(bounds[74])]
	bellcast_book_button.disabled = not unlocked[int(bounds[75])]
	bolection_book_button.disabled = not unlocked[int(bounds[76])]
	nosing_book_button.disabled = not unlocked[int(bounds[77])]
	embrasure_book_button.disabled = not unlocked[int(bounds[78])]
	splay_book_button.disabled = not unlocked[int(bounds[79])]
	reveal_book_button.disabled = not unlocked[int(bounds[80])]
	arris_book_button.disabled = not unlocked[int(bounds[81])]
	ingo_book_button.disabled = not unlocked[int(bounds[82])]
	scontion_book_button.disabled = not unlocked[int(bounds[83])]
	scoinson_book_button.disabled = not unlocked[int(bounds[84])]
	lining_book_button.disabled = not unlocked[int(bounds[85])]
	backband_book_button.disabled = not unlocked[int(bounds[86])]
	nogging_book_button.disabled = not unlocked[int(bounds[87])]
	chambranle_book_button.disabled = not unlocked[int(bounds[88])]
	dwang_book_button.disabled = not unlocked[int(bounds[89])]
	cripple_book_button.disabled = not unlocked[int(bounds[90])]
	ashlar_book_button.disabled = not unlocked[int(bounds[91])]
	quoin_book_button.disabled = not unlocked[int(bounds[92])]
	perpend_book_button.disabled = not unlocked[int(bounds[93])]
	closer_book_button.disabled = not unlocked[int(bounds[94])]
	voussoir_book_button.disabled = not unlocked[int(bounds[95])]
	kneeler_book_button.disabled = not unlocked[int(bounds[96])]
	skewback_book_button.disabled = not unlocked[int(bounds[97])]
	springer_book_button.disabled = not unlocked[int(bounds[98])]
	intrados_book_button.disabled = not unlocked[int(bounds[99])]
	extrados_book_button.disabled = not unlocked[int(bounds[100])]
	keystone_book_button.disabled = not unlocked[int(bounds[101])]
	dosseret_book_button.disabled = not unlocked[int(bounds[102])]
	spandrel_book_button.disabled = not unlocked[int(bounds[103])]
	tympanum_book_button.disabled = not unlocked[int(bounds[104])]
	respond_book_button.disabled = not unlocked[int(bounds[105])]
	cordon_book_button.disabled = not unlocked[int(bounds[106])]
	corbel_book_button.disabled = not unlocked[int(bounds[107])]
	cartouche_book_button.disabled = not unlocked[int(bounds[108])]
	console_book_button.disabled = not unlocked[int(bounds[109])]
	crossette_book_button.disabled = not unlocked[int(bounds[110])]
	crocket_book_button.disabled = not unlocked[int(bounds[111])]
	dart_book_button.disabled = not unlocked[int(bounds[112])]
	egg_book_button.disabled = not unlocked[int(bounds[113])]
	fleuron_book_button.disabled = not unlocked[int(bounds[114])]
	fret_book_button.disabled = not unlocked[int(bounds[115])]
	frieze_book_button.disabled = not unlocked[int(bounds[116])]
	fusarole_book_button.disabled = not unlocked[int(bounds[117])]
	gadroon_book_button.disabled = not unlocked[int(bounds[118])]
	gargoyle_book_button.disabled = not unlocked[int(bounds[119])]
	geison_book_button.disabled = not unlocked[int(bounds[120])]
	godroon_book_button.disabled = not unlocked[int(bounds[121])]
	gola_book_button.disabled = not unlocked[int(bounds[122])]
	gorge_book_button.disabled = not unlocked[int(bounds[123])]
	goutte_book_button.disabled = not unlocked[int(bounds[124])]
	grecque_book_button.disabled = not unlocked[int(bounds[125])]
	grille_book_button.disabled = not unlocked[int(bounds[126])]
	groin_book_button.disabled = not unlocked[int(bounds[127])]
	guilloche_book_button.disabled = not unlocked[int(bounds[128])]
	helix_book_button.disabled = not unlocked[int(bounds[129])]
	interlace_book_button.disabled = not unlocked[int(bounds[130])]
	diaper_book_button.disabled = not unlocked[int(bounds[131])]
	knotwork_book_button.disabled = not unlocked[int(bounds[132])]
	strapwork_book_button.disabled = not unlocked[int(bounds[133])]
	basketwork_book_button.disabled = not unlocked[int(bounds[134])]
	pelta_book_button.disabled = not unlocked[int(bounds[135])]
	rinceau_book_button.disabled = not unlocked[int(bounds[136])]
	palmette_book_button.disabled = not unlocked[int(bounds[137])]
	patera_book_button.disabled = not unlocked[int(bounds[138])]
	rosette_book_button.disabled = not unlocked[int(bounds[139])]
	roundel_book_button.disabled = not unlocked[int(bounds[140])]
	boss_book_button.disabled = not unlocked[int(bounds[141])]
	medallion_book_button.disabled = not unlocked[int(bounds[142])]
	quatrefoil_book_button.disabled = not unlocked[int(bounds[143])]
	cinquefoil_book_button.disabled = not unlocked[int(bounds[144])]
	sexfoil_book_button.disabled = not unlocked[int(bounds[145])]
	heptfoil_book_button.disabled = not unlocked[int(bounds[146])]
	octofoil_book_button.disabled = not unlocked[int(bounds[147])]
	multifoil_book_button.disabled = not unlocked[int(bounds[148])]
	polyfoil_book_button.disabled = not unlocked[int(bounds[149])]
	nonfoil_book_button.disabled = not unlocked[int(bounds[150])]
	unifoil_book_button.disabled = not unlocked[int(bounds[151])]
	foilwork_book_button.disabled = not unlocked[int(bounds[152])]
	foilage_book_button.disabled = not unlocked[int(bounds[153])]
	trefoil_book_button.disabled = not unlocked[int(bounds[154])]
	bifoil_book_button.disabled = not unlocked[int(bounds[155])]
	hexafoil_book_button.disabled = not unlocked[int(bounds[156])]
	septfoil_book_button.disabled = not unlocked[int(bounds[157])]
	octafoil_book_button.disabled = not unlocked[int(bounds[158])]
	nonafoil_book_button.disabled = not unlocked[int(bounds[159])]
	decafoil_book_button.disabled = not unlocked[int(bounds[160])]
	hendecafoil_book_button.disabled = not unlocked[int(bounds[161])]
	tridecafoil_book_button.disabled = not unlocked[int(bounds[162])]
	hexadecafoil_book_button.disabled = not unlocked[int(bounds[163])]
	icosafoil_book_button.disabled = not unlocked[int(bounds[164])]
	icositetrafoil_book_button.disabled = not unlocked[int(bounds[165])]
	icosiheptafoil_book_button.disabled = not unlocked[int(bounds[166])]
	triacontafoil_book_button.disabled = not unlocked[int(bounds[167])]
	_paint_button(quay_book_button, book == 0)
	_paint_button(reach_book_button, book == 1)
	_paint_button(basin_book_button, book == 2)
	_paint_button(paint_book_button, book == 3)
	_paint_button(west_book_button, book == 4)
	_paint_button(meet_book_button, book == 5)
	_paint_button(tide_book_button, book == 6)
	_paint_button(shutter_book_button, book == 7)
	_paint_button(stain_book_button, book == 8)
	_paint_button(vane_book_button, book == 9)
	_paint_button(well_book_button, book == 10)
	_paint_button(siphon_book_button, book == 11)
	_paint_button(sluice_book_button, book == 12)
	_paint_button(weir_book_button, book == 13)
	_paint_button(lintel_book_button, book == 14)
	_paint_button(mullion_book_button, book == 15)
	_paint_button(transom_book_button, book == 16)
	_paint_button(casement_book_button, book == 17)
	_paint_button(jamb_book_button, book == 18)
	_paint_button(astragal_book_button, book == 19)
	_paint_button(scotia_book_button, book == 20)
	_paint_button(torus_book_button, book == 21)
	_paint_button(ogee_book_button, book == 22)
	_paint_button(ovolo_book_button, book == 23)
	_paint_button(cavetto_book_button, book == 24)
	_paint_button(fillet_book_button, book == 25)
	_paint_button(corona_book_button, book == 26)
	_paint_button(bead_book_button, book == 27)
	_paint_button(quirk_book_button, book == 28)
	_paint_button(cyma_book_button, book == 29)
	_paint_button(fascia_book_button, book == 30)
	_paint_button(soffit_book_button, book == 31)
	_paint_button(drip_book_button, book == 32)
	_paint_button(beak_book_button, book == 33)
	_paint_button(hood_book_button, book == 34)
	_paint_button(throat_book_button, book == 35)
	_paint_button(larmier_book_button, book == 36)
	_paint_button(cill_book_button, book == 37)
	_paint_button(threshold_book_button, book == 38)
	_paint_button(impost_book_button, book == 39)
	_paint_button(architrave_book_button, book == 40)
	_paint_button(archivolt_book_button, book == 41)
	_paint_button(abacus_book_button, book == 42)
	_paint_button(rebate_book_button, book == 43)
	_paint_button(echinus_book_button, book == 44)
	_paint_button(annulet_book_button, book == 45)
	_paint_button(listel_book_button, book == 46)
	_paint_button(necking_book_button, book == 47)
	_paint_button(taenia_book_button, book == 48)
	_paint_button(baguette_book_button, book == 49)
	_paint_button(reglet_book_button, book == 50)
	_paint_button(billet_book_button, book == 51)
	_paint_button(reed_book_button, book == 52)
	_paint_button(staff_book_button, book == 53)
	_paint_button(thumb_book_button, book == 54)
	_paint_button(roll_book_button, book == 55)
	_paint_button(gutta_book_button, book == 56)
	_paint_button(dentil_book_button, book == 57)
	_paint_button(cymatium_book_button, book == 58)
	_paint_button(regula_book_button, book == 59)
	_paint_button(apophyge_book_button, book == 60)
	_paint_button(plinth_book_button, book == 61)
	_paint_button(mutule_book_button, book == 62)
	_paint_button(modillion_book_button, book == 63)
	_paint_button(triglyph_book_button, book == 64)
	_paint_button(acroterion_book_button, book == 65)
	_paint_button(antefix_book_button, book == 66)
	_paint_button(metope_book_button, book == 67)
	_paint_button(antepagment_book_button, book == 68)
	_paint_button(diazoma_book_button, book == 69)
	_paint_button(sima_book_button, book == 70)
	_paint_button(chamfer_book_button, book == 71)
	_paint_button(girdle_book_button, book == 72)
	_paint_button(trochilus_book_button, book == 73)
	_paint_button(talon_book_button, book == 74)
	_paint_button(bellcast_book_button, book == 75)
	_paint_button(bolection_book_button, book == 76)
	_paint_button(nosing_book_button, book == 77)
	_paint_button(embrasure_book_button, book == 78)
	_paint_button(splay_book_button, book == 79)
	_paint_button(reveal_book_button, book == 80)
	_paint_button(arris_book_button, book == 81)
	_paint_button(ingo_book_button, book == 82)
	_paint_button(scontion_book_button, book == 83)
	_paint_button(scoinson_book_button, book == 84)
	_paint_button(lining_book_button, book == 85)
	_paint_button(backband_book_button, book == 86)
	_paint_button(nogging_book_button, book == 87)
	_paint_button(chambranle_book_button, book == 88)
	_paint_button(dwang_book_button, book == 89)
	_paint_button(cripple_book_button, book == 90)
	_paint_button(ashlar_book_button, book == 91)
	_paint_button(quoin_book_button, book == 92)
	_paint_button(perpend_book_button, book == 93)
	_paint_button(closer_book_button, book == 94)
	_paint_button(voussoir_book_button, book == 95)
	_paint_button(kneeler_book_button, book == 96)
	_paint_button(skewback_book_button, book == 97)
	_paint_button(springer_book_button, book == 98)
	_paint_button(intrados_book_button, book == 99)
	_paint_button(extrados_book_button, book == 100)
	_paint_button(keystone_book_button, book == 101)
	_paint_button(dosseret_book_button, book == 102)
	_paint_button(spandrel_book_button, book == 103)
	_paint_button(tympanum_book_button, book == 104)
	_paint_button(respond_book_button, book == 105)
	_paint_button(cordon_book_button, book == 106)
	_paint_button(corbel_book_button, book == 107)
	_paint_button(cartouche_book_button, book == 108)
	_paint_button(console_book_button, book == 109)
	_paint_button(crossette_book_button, book == 110)
	_paint_button(crocket_book_button, book == 111)
	_paint_button(dart_book_button, book == 112)
	_paint_button(egg_book_button, book == 113)
	_paint_button(fleuron_book_button, book == 114)
	_paint_button(fret_book_button, book == 115)
	_paint_button(frieze_book_button, book == 116)
	_paint_button(fusarole_book_button, book == 117)
	_paint_button(gadroon_book_button, book == 118)
	_paint_button(gargoyle_book_button, book == 119)
	_paint_button(geison_book_button, book == 120)
	_paint_button(godroon_book_button, book == 121)
	_paint_button(gola_book_button, book == 122)
	_paint_button(gorge_book_button, book == 123)
	_paint_button(goutte_book_button, book == 124)
	_paint_button(grecque_book_button, book == 125)
	_paint_button(grille_book_button, book == 126)
	_paint_button(groin_book_button, book == 127)
	_paint_button(guilloche_book_button, book == 128)
	_paint_button(helix_book_button, book == 129)
	_paint_button(interlace_book_button, book == 130)
	_paint_button(diaper_book_button, book == 131)
	_paint_button(knotwork_book_button, book == 132)
	_paint_button(strapwork_book_button, book == 133)
	_paint_button(basketwork_book_button, book == 134)
	_paint_button(pelta_book_button, book == 135)
	_paint_button(rinceau_book_button, book == 136)
	_paint_button(palmette_book_button, book == 137)
	_paint_button(patera_book_button, book == 138)
	_paint_button(rosette_book_button, book == 139)
	_paint_button(roundel_book_button, book == 140)
	_paint_button(boss_book_button, book == 141)
	_paint_button(medallion_book_button, book == 142)
	_paint_button(quatrefoil_book_button, book == 143)
	_paint_button(cinquefoil_book_button, book == 144)
	_paint_button(sexfoil_book_button, book == 145)
	_paint_button(heptfoil_book_button, book == 146)
	_paint_button(octofoil_book_button, book == 147)
	_paint_button(multifoil_book_button, book == 148)
	_paint_button(polyfoil_book_button, book == 149)
	_paint_button(nonfoil_book_button, book == 150)
	_paint_button(unifoil_book_button, book == 151)
	_paint_button(foilwork_book_button, book == 152)
	_paint_button(foilage_book_button, book == 153)
	_paint_button(trefoil_book_button, book == 154)
	_paint_button(bifoil_book_button, book == 155)
	_paint_button(hexafoil_book_button, book == 156)
	_paint_button(septfoil_book_button, book == 157)
	_paint_button(octafoil_book_button, book == 158)
	_paint_button(nonafoil_book_button, book == 159)
	_paint_button(decafoil_book_button, book == 160)
	_paint_button(hendecafoil_book_button, book == 161)
	_paint_button(tridecafoil_book_button, book == 162)
	_paint_button(hexadecafoil_book_button, book == 163)
	_paint_button(icosafoil_book_button, book == 164)
	_paint_button(icositetrafoil_book_button, book == 165)
	_paint_button(icosiheptafoil_book_button, book == 166)
	_paint_button(triacontafoil_book_button, book == 167)

func _show_win() -> void:
	win_body.text = str(chart["win"])
	var has_next := chart_index + 1 < charts.size() and unlocked[chart_index + 1]
	win_next.visible = has_next
	win_next.text = "Next chart"
	win_layer.visible = true

func _hide_win() -> void:
	if win_layer:
		win_layer.visible = false

func _advance_from_win() -> void:
	var nxt := chart_index + 1
	_hide_win()
	if nxt < charts.size() and unlocked[nxt]:
		select_chart(nxt)
	else:
		status_label.text = "Chart locked. The glass holds."
		_refresh_chrome()

func _stay_on_chart() -> void:
	_hide_win()
	status_label.text = "Chart locked. The glass holds."
	_refresh_chrome()

func _on_chart_pressed(index: int) -> void:
	select_chart(index)


func _book_bounds() -> Array:
	var q := Charts.quay().size()
	var r := q + Charts.reach().size()
	var b := r + Charts.basin().size()
	var p := b + Charts.painted().size()
	var w := p + Charts.west().size()
	var m := w + Charts.meet().size()
	var t := m + Charts.tide().size()
	var s := t + Charts.shutter().size()
	var n := s + Charts.stain().size()
	var v := n + Charts.vane().size()
	var well := v + Charts.well().size()
	var siphon := well + Charts.siphon().size()
	var sluice := siphon + Charts.sluice().size()
	var weir := sluice + Charts.weir().size()
	var lintel := weir + Charts.lintel().size()
	var mullion := lintel + Charts.mullion().size()
	var transom := mullion + Charts.transom().size()
	var casement := transom + Charts.casement().size()
	var jamb := casement + Charts.jamb().size()
	var astragal := jamb + Charts.astragal().size()
	var scotia := astragal + Charts.scotia().size()
	var torus := scotia + Charts.torus().size()
	var ogee := torus + Charts.ogee().size()
	var ovolo := ogee + Charts.ovolo().size()
	var cavetto := ovolo + Charts.cavetto().size()
	var fillet := cavetto + Charts.fillet().size()
	var corona := fillet + Charts.corona().size()
	var bead := corona + Charts.bead().size()
	var quirk := bead + Charts.quirk().size()
	var cyma := quirk + Charts.cyma().size()
	var fascia := cyma + Charts.fascia().size()
	var soffit := fascia + Charts.soffit().size()
	var drip := soffit + Charts.drip().size()
	var beak := drip + Charts.beak().size()
	var hood := beak + Charts.hood().size()
	var throat := hood + Charts.throat().size()
	var larmier := throat + Charts.larmier().size()
	var cill := larmier + Charts.cill().size()
	var threshold := cill + Charts.threshold().size()
	var impost := threshold + Charts.impost().size()
	var architrave := impost + Charts.architrave().size()
	var archivolt := architrave + Charts.archivolt().size()
	var abacus := archivolt + Charts.abacus().size()
	var rebate := abacus + Charts.rebate().size()
	var echinus := rebate + Charts.echinus().size()
	var annulet := echinus + Charts.annulet().size()
	var listel := annulet + Charts.listel().size()
	var necking := listel + Charts.necking().size()
	var taenia := necking + Charts.taenia().size()
	var baguette := taenia + Charts.baguette().size()
	var reglet := baguette + Charts.reglet().size()
	var billet := reglet + Charts.billet().size()
	var reed := billet + Charts.reed().size()
	var staff := reed + Charts.staff().size()
	var thumb := staff + Charts.thumb().size()
	var roll := thumb + Charts.roll().size()
	var gutta := roll + Charts.gutta().size()
	var dentil := gutta + Charts.dentil().size()
	var cymatium := dentil + Charts.cymatium().size()
	var regula := cymatium + Charts.regula().size()
	var apophyge := regula + Charts.apophyge().size()
	var plinth := apophyge + Charts.plinth().size()
	var mutule := plinth + Charts.mutule().size()
	var modillion := mutule + Charts.modillion().size()
	var triglyph := modillion + Charts.triglyph().size()
	var acroterion := triglyph + Charts.acroterion().size()
	var antefix := acroterion + Charts.antefix().size()
	var metope := antefix + Charts.metope().size()
	var antepagment := metope + Charts.antepagment().size()
	var diazoma := antepagment + Charts.diazoma().size()
	var sima := diazoma + Charts.sima().size()
	var chamfer := sima + Charts.chamfer().size()
	var girdle := chamfer + Charts.girdle().size()
	var trochilus := girdle + Charts.trochilus().size()
	var talon := trochilus + Charts.talon().size()
	var bellcast := talon + Charts.bellcast().size()
	var bolection := bellcast + Charts.bolection().size()
	var nosing := bolection + Charts.nosing().size()
	var embrasure := nosing + Charts.embrasure().size()
	var splay := embrasure + Charts.splay().size()
	var reveal := splay + Charts.reveal().size()
	var arris := reveal + Charts.arris().size()
	var ingo := arris + Charts.ingo().size()
	var scontion := ingo + Charts.scontion().size()
	var scoinson := scontion + Charts.scoinson().size()
	var lining := scoinson + Charts.lining().size()
	var backband := lining + Charts.backband().size()
	var nogging := backband + Charts.nogging().size()
	var chambranle := nogging + Charts.chambranle().size()
	var dwang := chambranle + Charts.dwang().size()
	var cripple := dwang + Charts.cripple().size()
	var ashlar := cripple + Charts.ashlar().size()
	var quoin := ashlar + Charts.quoin().size()
	var perpend := quoin + Charts.perpend().size()
	var closer := perpend + Charts.closer().size()
	var voussoir := closer + Charts.voussoir().size()
	var kneeler := voussoir + Charts.kneeler().size()
	var skewback := kneeler + Charts.skewback().size()
	var springer := skewback + Charts.springer().size()
	var intrados := springer + Charts.intrados().size()
	var extrados := intrados + Charts.extrados().size()
	var keystone := extrados + Charts.keystone().size()
	var dosseret := keystone + Charts.dosseret().size()
	var spandrel := dosseret + Charts.spandrel().size()
	var tympanum := spandrel + Charts.tympanum().size()
	var respond := tympanum + Charts.respond().size()
	var cordon := respond + Charts.cordon().size()
	var corbel := cordon + Charts.corbel().size()
	var cartouche := corbel + Charts.cartouche().size()
	var console := cartouche + Charts.console().size()
	var crossette := console + Charts.crossette().size()
	var crocket := crossette + Charts.crocket().size()
	var dart := crocket + Charts.dart().size()
	var egg := dart + Charts.egg().size()
	var fleuron := egg + Charts.fleuron().size()
	var fret := fleuron + Charts.fret().size()
	var frieze := fret + Charts.frieze().size()
	var fusarole := frieze + Charts.fusarole().size()
	var gadroon := fusarole + Charts.gadroon().size()
	var gargoyle := gadroon + Charts.gargoyle().size()
	var geison := gargoyle + Charts.geison().size()
	var godroon := geison + Charts.godroon().size()
	var gola := godroon + Charts.gola().size()
	var gorge := gola + Charts.gorge().size()
	var goutte := gorge + Charts.goutte().size()
	var grecque := goutte + Charts.grecque().size()
	var grille := grecque + Charts.grille().size()
	var groin := grille + Charts.groin().size()
	var guilloche := groin + Charts.guilloche().size()
	var helix := guilloche + Charts.helix().size()
	var interlace := helix + Charts.interlace().size()
	var diaper := interlace + Charts.diaper().size()
	var knotwork := diaper + Charts.knotwork().size()
	var strapwork := knotwork + Charts.strapwork().size()
	var basketwork := strapwork + Charts.basketwork().size()
	var pelta := basketwork + Charts.pelta().size()
	var rinceau := pelta + Charts.rinceau().size()
	var palmette := rinceau + Charts.palmette().size()
	var patera := palmette + Charts.patera().size()
	var rosette := patera + Charts.rosette().size()
	var roundel := rosette + Charts.roundel().size()
	var boss := roundel + Charts.boss().size()
	var medallion := boss + Charts.medallion().size()
	var quatrefoil := medallion + Charts.quatrefoil().size()
	var cinquefoil := quatrefoil + Charts.cinquefoil().size()
	var sexfoil := cinquefoil + Charts.sexfoil().size()
	var heptfoil := sexfoil + Charts.heptfoil().size()
	var octofoil := heptfoil + Charts.octofoil().size()
	var multifoil := octofoil + Charts.multifoil().size()
	var polyfoil := multifoil + Charts.polyfoil().size()
	var nonfoil := polyfoil + Charts.nonfoil().size()
	var unifoil := nonfoil + Charts.unifoil().size()
	var foilwork := unifoil + Charts.foilwork().size()
	var foilage := foilwork + Charts.foilage().size()
	var trefoil := foilage + Charts.trefoil().size()
	var bifoil := trefoil + Charts.bifoil().size()
	var hexafoil := bifoil + Charts.hexafoil().size()
	var septfoil := hexafoil + Charts.septfoil().size()
	var octafoil := septfoil + Charts.octafoil().size()
	var nonafoil := octafoil + Charts.nonafoil().size()
	var decafoil := nonafoil + Charts.decafoil().size()
	var hendecafoil := decafoil + Charts.hendecafoil().size()
	var tridecafoil := hendecafoil + Charts.tridecafoil().size()
	var hexadecafoil := tridecafoil + Charts.hexadecafoil().size()
	var icosafoil := hexadecafoil + Charts.icosafoil().size()
	var icositetrafoil := icosafoil + Charts.icositetrafoil().size()
	var icosiheptafoil := icositetrafoil + Charts.icosiheptafoil().size()
	return [0, q, r, b, p, w, m, t, s, n, v, well, siphon, sluice, weir, lintel, mullion, transom, casement, jamb, astragal, scotia, torus, ogee, ovolo, cavetto, fillet, corona, bead, quirk, cyma, fascia, soffit, drip, beak, hood, throat, larmier, cill, threshold, impost, architrave, archivolt, abacus, rebate, echinus, annulet, listel, necking, taenia, baguette, reglet, billet, reed, staff, thumb, roll, gutta, dentil, cymatium, regula, apophyge, plinth, mutule, modillion, triglyph, acroterion, antefix, metope, antepagment, diazoma, sima, chamfer, girdle, trochilus, talon, bellcast, bolection, nosing, embrasure, splay, reveal, arris, ingo, scontion, scoinson, lining, backband, nogging, chambranle, dwang, cripple, ashlar, quoin, perpend, closer, voussoir, kneeler, skewback, springer, intrados, extrados, keystone, dosseret, spandrel, tympanum, respond, cordon, corbel, cartouche, console, crossette, crocket, dart, egg, fleuron, fret, frieze, fusarole, gadroon, gargoyle, geison, godroon, gola, gorge, goutte, grecque, grille, groin, guilloche, helix, interlace, diaper, knotwork, strapwork, basketwork, pelta, rinceau, palmette, patera, rosette, roundel, boss, medallion, quatrefoil, cinquefoil, sexfoil, heptfoil, octofoil, multifoil, polyfoil, nonfoil, unifoil, foilwork, foilage, trefoil, bifoil, hexafoil, septfoil, octafoil, nonafoil, decafoil, hendecafoil, tridecafoil, hexadecafoil, icosafoil, icositetrafoil, icosiheptafoil, charts.size()]


func _book_of(index: int) -> int:
	var bounds: Array = _book_bounds()
	if index >= int(bounds[167]):
		return 167
	if index >= int(bounds[166]):
		return 166
	if index >= int(bounds[165]):
		return 165
	if index >= int(bounds[164]):
		return 164
	if index >= int(bounds[163]):
		return 163
	if index >= int(bounds[162]):
		return 162
	if index >= int(bounds[161]):
		return 161
	if index >= int(bounds[160]):
		return 160
	if index >= int(bounds[159]):
		return 159
	if index >= int(bounds[158]):
		return 158
	if index >= int(bounds[157]):
		return 157
	if index >= int(bounds[156]):
		return 156
	if index >= int(bounds[155]):
		return 155
	if index >= int(bounds[154]):
		return 154
	if index >= int(bounds[153]):
		return 153
	if index >= int(bounds[152]):
		return 152
	if index >= int(bounds[151]):
		return 151
	if index >= int(bounds[150]):
		return 150
	if index >= int(bounds[149]):
		return 149
	if index >= int(bounds[148]):
		return 148
	if index >= int(bounds[147]):
		return 147
	if index >= int(bounds[146]):
		return 146
	if index >= int(bounds[145]):
		return 145
	if index >= int(bounds[144]):
		return 144
	if index >= int(bounds[143]):
		return 143
	if index >= int(bounds[142]):
		return 142
	if index >= int(bounds[141]):
		return 141
	if index >= int(bounds[140]):
		return 140
	if index >= int(bounds[139]):
		return 139
	if index >= int(bounds[138]):
		return 138
	if index >= int(bounds[137]):
		return 137
	if index >= int(bounds[136]):
		return 136
	if index >= int(bounds[135]):
		return 135
	if index >= int(bounds[134]):
		return 134
	if index >= int(bounds[133]):
		return 133
	if index >= int(bounds[132]):
		return 132
	if index >= int(bounds[131]):
		return 131
	if index >= int(bounds[130]):
		return 130
	if index >= int(bounds[129]):
		return 129
	if index >= int(bounds[128]):
		return 128
	if index >= int(bounds[127]):
		return 127
	if index >= int(bounds[126]):
		return 126
	if index >= int(bounds[125]):
		return 125
	if index >= int(bounds[124]):
		return 124
	if index >= int(bounds[123]):
		return 123
	if index >= int(bounds[122]):
		return 122
	if index >= int(bounds[121]):
		return 121
	if index >= int(bounds[120]):
		return 120
	if index >= int(bounds[119]):
		return 119
	if index >= int(bounds[118]):
		return 118
	if index >= int(bounds[117]):
		return 117
	if index >= int(bounds[116]):
		return 116
	if index >= int(bounds[115]):
		return 115
	if index >= int(bounds[114]):
		return 114
	if index >= int(bounds[113]):
		return 113
	if index >= int(bounds[112]):
		return 112
	if index >= int(bounds[111]):
		return 111
	if index >= int(bounds[110]):
		return 110
	if index >= int(bounds[109]):
		return 109
	if index >= int(bounds[108]):
		return 108
	if index >= int(bounds[107]):
		return 107
	if index >= int(bounds[106]):
		return 106
	if index >= int(bounds[105]):
		return 105
	if index >= int(bounds[104]):
		return 104
	if index >= int(bounds[103]):
		return 103
	if index >= int(bounds[102]):
		return 102
	if index >= int(bounds[101]):
		return 101
	if index >= int(bounds[100]):
		return 100
	if index >= int(bounds[99]):
		return 99
	if index >= int(bounds[98]):
		return 98
	if index >= int(bounds[97]):
		return 97
	if index >= int(bounds[96]):
		return 96
	if index >= int(bounds[95]):
		return 95
	if index >= int(bounds[94]):
		return 94
	if index >= int(bounds[93]):
		return 93
	if index >= int(bounds[92]):
		return 92
	if index >= int(bounds[91]):
		return 91
	if index >= int(bounds[90]):
		return 90
	if index >= int(bounds[89]):
		return 89
	if index >= int(bounds[88]):
		return 88
	if index >= int(bounds[87]):
		return 87
	if index >= int(bounds[86]):
		return 86
	if index >= int(bounds[85]):
		return 85
	if index >= int(bounds[84]):
		return 84
	if index >= int(bounds[83]):
		return 83
	if index >= int(bounds[82]):
		return 82
	if index >= int(bounds[81]):
		return 81
	if index >= int(bounds[80]):
		return 80
	if index >= int(bounds[79]):
		return 79
	if index >= int(bounds[78]):
		return 78
	if index >= int(bounds[77]):
		return 77
	if index >= int(bounds[76]):
		return 76
	if index >= int(bounds[75]):
		return 75
	if index >= int(bounds[74]):
		return 74
	if index >= int(bounds[73]):
		return 73
	if index >= int(bounds[72]):
		return 72
	if index >= int(bounds[71]):
		return 71
	if index >= int(bounds[70]):
		return 70
	if index >= int(bounds[69]):
		return 69
	if index >= int(bounds[68]):
		return 68
	if index >= int(bounds[67]):
		return 67
	if index >= int(bounds[66]):
		return 66
	if index >= int(bounds[65]):
		return 65
	if index >= int(bounds[64]):
		return 64
	if index >= int(bounds[63]):
		return 63
	if index >= int(bounds[62]):
		return 62
	if index >= int(bounds[61]):
		return 61
	if index >= int(bounds[60]):
		return 60
	if index >= int(bounds[59]):
		return 59
	if index >= int(bounds[58]):
		return 58
	if index >= int(bounds[57]):
		return 57
	if index >= int(bounds[56]):
		return 56
	if index >= int(bounds[55]):
		return 55
	if index >= int(bounds[54]):
		return 54
	if index >= int(bounds[53]):
		return 53
	if index >= int(bounds[52]):
		return 52
	if index >= int(bounds[51]):
		return 51
	if index >= int(bounds[50]):
		return 50
	if index >= int(bounds[49]):
		return 49
	if index >= int(bounds[48]):
		return 48
	if index >= int(bounds[47]):
		return 47
	if index >= int(bounds[46]):
		return 46
	if index >= int(bounds[45]):
		return 45
	if index >= int(bounds[44]):
		return 44
	if index >= int(bounds[43]):
		return 43
	if index >= int(bounds[42]):
		return 42
	if index >= int(bounds[41]):
		return 41
	if index >= int(bounds[40]):
		return 40
	if index >= int(bounds[39]):
		return 39
	if index >= int(bounds[38]):
		return 38
	if index >= int(bounds[37]):
		return 37
	if index >= int(bounds[36]):
		return 36
	if index >= int(bounds[35]):
		return 35
	if index >= int(bounds[34]):
		return 34
	if index >= int(bounds[33]):
		return 33
	if index >= int(bounds[32]):
		return 32
	if index >= int(bounds[31]):
		return 31
	if index >= int(bounds[30]):
		return 30
	if index >= int(bounds[29]):
		return 29
	if index >= int(bounds[28]):
		return 28
	if index >= int(bounds[27]):
		return 27
	if index >= int(bounds[26]):
		return 26
	if index >= int(bounds[25]):
		return 25
	if index >= int(bounds[24]):
		return 24
	if index >= int(bounds[23]):
		return 23
	if index >= int(bounds[22]):
		return 22
	if index >= int(bounds[21]):
		return 21
	if index >= int(bounds[20]):
		return 20
	if index >= int(bounds[19]):
		return 19
	if index >= int(bounds[18]):
		return 18
	if index >= int(bounds[17]):
		return 17
	if index >= int(bounds[16]):
		return 16
	if index >= int(bounds[15]):
		return 15
	if index >= int(bounds[14]):
		return 14
	if index >= int(bounds[13]):
		return 13
	if index >= int(bounds[12]):
		return 12
	if index >= int(bounds[11]):
		return 11
	if index >= int(bounds[10]):
		return 10
	if index >= int(bounds[9]):
		return 9
	if index >= int(bounds[8]):
		return 8
	if index >= int(bounds[7]):
		return 7
	if index >= int(bounds[6]):
		return 6
	if index >= int(bounds[5]):
		return 5
	if index >= int(bounds[4]):
		return 4
	if index >= int(bounds[3]):
		return 3
	if index >= int(bounds[2]):
		return 2
	if index >= int(bounds[1]):
		return 1
	return 0


func _on_book_pressed(book: int) -> void:
	var bounds: Array = _book_bounds()
	var here := _book_of(chart_index)
	if book == here:
		return
	var first := int(bounds[book])
	if book > 0 and not unlocked[first]:
		if book == 1:
			status_label.text = "The reach is still locked."
		elif book == 2:
			status_label.text = "The basin is still locked."
		elif book == 3:
			status_label.text = "The painted lock is still locked."
		elif book == 4:
			status_label.text = "The west return is still locked."
		elif book == 5:
			status_label.text = "The meeting glass is still locked."
		elif book == 6:
			status_label.text = "The tide mirror is still locked."
		elif book == 7:
			status_label.text = "The shutter is still locked."
		elif book == 8:
			status_label.text = "The stain is still locked."
		elif book == 9:
			status_label.text = "The vane is still locked."
		elif book == 10:
			status_label.text = "The well is still locked."
		elif book == 11:
			status_label.text = "The siphon is still locked."
		elif book == 12:
			status_label.text = "The sluice is still locked."
		elif book == 13:
			status_label.text = "The weir is still locked."
		elif book == 14:
			status_label.text = "The lintel is still locked."
		elif book == 15:
			status_label.text = "The mullion is still locked."
		elif book == 16:
			status_label.text = "The transom is still locked."
		elif book == 17:
			status_label.text = "The casement is still locked."
		elif book == 18:
			status_label.text = "The jamb is still locked."
		elif book == 19:
			status_label.text = "The astragal is still locked."
		elif book == 20:
			status_label.text = "The scotia is still locked."
		elif book == 21:
			status_label.text = "The torus is still locked."
		elif book == 22:
			status_label.text = "The ogee is still locked."
		elif book == 23:
			status_label.text = "The ovolo is still locked."
		elif book == 24:
			status_label.text = "The cavetto is still locked."
		elif book == 25:
			status_label.text = "The fillet is still locked."
		elif book == 26:
			status_label.text = "The corona is still locked."
		elif book == 27:
			status_label.text = "The bead is still locked."
		elif book == 28:
			status_label.text = "The quirk is still locked."
		elif book == 29:
			status_label.text = "The cyma is still locked."
		elif book == 30:
			status_label.text = "The fascia is still locked."
		elif book == 31:
			status_label.text = "The soffit is still locked."
		elif book == 32:
			status_label.text = "The drip is still locked."
		elif book == 33:
			status_label.text = "The beak is still locked."
		elif book == 34:
			status_label.text = "The hood is still locked."
		elif book == 35:
			status_label.text = "The throat is still locked."
		elif book == 36:
			status_label.text = "The larmier is still locked."
		elif book == 37:
			status_label.text = "The cill is still locked."
		elif book == 38:
			status_label.text = "The threshold is still locked."
		elif book == 39:
			status_label.text = "The impost is still locked."
		elif book == 40:
			status_label.text = "The architrave is still locked."
		elif book == 41:
			status_label.text = "The archivolt is still locked."
		elif book == 42:
			status_label.text = "The abacus is still locked."
		elif book == 43:
			status_label.text = "The rebate is still locked."
		elif book == 44:
			status_label.text = "The echinus is still locked."
		elif book == 45:
			status_label.text = "The annulet is still locked."
		elif book == 46:
			status_label.text = "The listel is still locked."
		elif book == 47:
			status_label.text = "The necking is still locked."
		elif book == 48:
			status_label.text = "The taenia is still locked."
		elif book == 49:
			status_label.text = "The baguette is still locked."
		elif book == 50:
			status_label.text = "The reglet is still locked."
		elif book == 51:
			status_label.text = "The billet is still locked."
		elif book == 52:
			status_label.text = "The reed is still locked."
		elif book == 53:
			status_label.text = "The staff is still locked."
		elif book == 54:
			status_label.text = "The thumb is still locked."
		elif book == 55:
			status_label.text = "The roll is still locked."
		elif book == 56:
			status_label.text = "The gutta is still locked."
		elif book == 57:
			status_label.text = "The dentil is still locked."
		elif book == 58:
			status_label.text = "The cymatium is still locked."
		elif book == 59:
			status_label.text = "The regula is still locked."
		elif book == 60:
			status_label.text = "The apophyge is still locked."
		elif book == 61:
			status_label.text = "The plinth is still locked."
		elif book == 62:
			status_label.text = "The mutule is still locked."
		elif book == 63:
			status_label.text = "The modillion is still locked."
		elif book == 64:
			status_label.text = "The triglyph is still locked."
		elif book == 65:
			status_label.text = "The acroterion is still locked."
		elif book == 66:
			status_label.text = "The antefix is still locked."
		elif book == 67:
			status_label.text = "The metope is still locked."
		elif book == 68:
			status_label.text = "The antepagment is still locked."
		elif book == 69:
			status_label.text = "The diazoma is still locked."
		elif book == 70:
			status_label.text = "The sima is still locked."
		elif book == 71:
			status_label.text = "The chamfer is still locked."
		elif book == 72:
			status_label.text = "The girdle is still locked."
		elif book == 73:
			status_label.text = "The trochilus is still locked."
		elif book == 74:
			status_label.text = "The talon is still locked."
		elif book == 75:
			status_label.text = "The bellcast is still locked."
		elif book == 76:
			status_label.text = "The bolection is still locked."
		elif book == 77:
			status_label.text = "The nosing is still locked."
		elif book == 78:
			status_label.text = "The embrasure is still locked."
		elif book == 79:
			status_label.text = "The splay is still locked."
		elif book == 80:
			status_label.text = "The reveal is still locked."
		elif book == 81:
			status_label.text = "The arris is still locked."
		elif book == 82:
			status_label.text = "The ingo is still locked."
		elif book == 83:
			status_label.text = "The scontion is still locked."
		elif book == 84:
			status_label.text = "The scoinson is still locked."
		elif book == 85:
			status_label.text = "The lining is still locked."
		elif book == 86:
			status_label.text = "The backband is still locked."
		elif book == 87:
			status_label.text = "The nogging is still locked."
		elif book == 88:
			status_label.text = "The chambranle is still locked."
		elif book == 89:
			status_label.text = "The dwang is still locked."
		elif book == 90:
			status_label.text = "The cripple is still locked."
		elif book == 91:
			status_label.text = "The ashlar is still locked."
		elif book == 92:
			status_label.text = "The quoin is still locked."
		elif book == 93:
			status_label.text = "The perpend is still locked."
		elif book == 94:
			status_label.text = "The closer is still locked."
		elif book == 95:
			status_label.text = "The voussoir is still locked."
		elif book == 96:
			status_label.text = "The kneeler is still locked."
		elif book == 97:
			status_label.text = "The skewback is still locked."
		elif book == 98:
			status_label.text = "The springer is still locked."
		elif book == 99:
			status_label.text = "The intrados is still locked."
		elif book == 100:
			status_label.text = "The extrados is still locked."
		elif book == 101:
			status_label.text = "The keystone is still locked."
		elif book == 102:
			status_label.text = "The dosseret is still locked."
		elif book == 103:
			status_label.text = "The spandrel is still locked."
		elif book == 104:
			status_label.text = "The tympanum is still locked."
		elif book == 105:
			status_label.text = "The respond is still locked."
		elif book == 106:
			status_label.text = "The cordon is still locked."
		elif book == 107:
			status_label.text = "The corbel is still locked."
		elif book == 108:
			status_label.text = "The cartouche is still locked."
		elif book == 109:
			status_label.text = "The console is still locked."
		elif book == 110:
			status_label.text = "The crossette is still locked."
		elif book == 111:
			status_label.text = "The crocket is still locked."
		elif book == 112:
			status_label.text = "The dart is still locked."
		elif book == 113:
			status_label.text = "The egg is still locked."
		elif book == 114:
			status_label.text = "The fleuron is still locked."
		elif book == 115:
			status_label.text = "The fret is still locked."
		elif book == 116:
			status_label.text = "The frieze is still locked."
		elif book == 117:
			status_label.text = "The fusarole is still locked."
		elif book == 118:
			status_label.text = "The gadroon is still locked."
		elif book == 119:
			status_label.text = "The gargoyle is still locked."
		elif book == 120:
			status_label.text = "The geison is still locked."
		elif book == 121:
			status_label.text = "The godroon is still locked."
		elif book == 122:
			status_label.text = "The gola is still locked."
		elif book == 123:
			status_label.text = "The gorge is still locked."
		elif book == 124:
			status_label.text = "The goutte is still locked."
		elif book == 125:
			status_label.text = "The grecque is still locked."
		elif book == 126:
			status_label.text = "The grille is still locked."
		elif book == 127:
			status_label.text = "The groin is still locked."
		elif book == 128:
			status_label.text = "The guilloche is still locked."
		elif book == 129:
			status_label.text = "The helix is still locked."
		elif book == 130:
			status_label.text = "The interlace is still locked."
		elif book == 131:
			status_label.text = "The diaper is still locked."
		elif book == 132:
			status_label.text = "The knotwork is still locked."
		elif book == 133:
			status_label.text = "The strapwork is still locked."
		elif book == 134:
			status_label.text = "The basketwork is still locked."
		elif book == 135:
			status_label.text = "The pelta is still locked."
		elif book == 136:
			status_label.text = "The rinceau is still locked."
		elif book == 137:
			status_label.text = "The palmette is still locked."
		elif book == 138:
			status_label.text = "The patera is still locked."
		elif book == 139:
			status_label.text = "The rosette is still locked."
		elif book == 140:
			status_label.text = "The roundel is still locked."
		elif book == 141:
			status_label.text = "The boss is still locked."
		elif book == 142:
			status_label.text = "The medallion is still locked."
		elif book == 143:
			status_label.text = "The quatrefoil is still locked."
		elif book == 144:
			status_label.text = "The cinquefoil is still locked."
		elif book == 145:
			status_label.text = "The sexfoil is still locked."
		elif book == 146:
			status_label.text = "The heptfoil is still locked."
		elif book == 147:
			status_label.text = "The octofoil is still locked."
		elif book == 148:
			status_label.text = "The multifoil is still locked."
		elif book == 149:
			status_label.text = "The polyfoil is still locked."
		elif book == 150:
			status_label.text = "The nonfoil is still locked."
		elif book == 151:
			status_label.text = "The unifoil is still locked."
		elif book == 152:
			status_label.text = "The foilwork is still locked."
		elif book == 153:
			status_label.text = "The foilage is still locked."
		elif book == 154:
			status_label.text = "The trefoil is still locked."
		elif book == 155:
			status_label.text = "The bifoil is still locked."
		elif book == 156:
			status_label.text = "The hexafoil is still locked."
		elif book == 157:
			status_label.text = "The septfoil is still locked."
		elif book == 158:
			status_label.text = "The octafoil is still locked."
		elif book == 159:
			status_label.text = "The nonafoil is still locked."
		elif book == 160:
			status_label.text = "The decafoil is still locked."
		elif book == 161:
			status_label.text = "The hendecafoil is still locked."
		elif book == 162:
			status_label.text = "The tridecafoil is still locked."
		elif book == 163:
			status_label.text = "The hexadecafoil is still locked."
		elif book == 164:
			status_label.text = "The icosafoil is still locked."
		elif book == 165:
			status_label.text = "The icositetrafoil is still locked."
		elif book == 166:
			status_label.text = "The icosiheptafoil is still locked."
		else:
			status_label.text = "The triacontafoil is still locked."
		return
	_book_place[here] = chart_index
	var last := int(bounds[book + 1])
	var target := _book_place[book]
	if target < first or target >= last or not unlocked[target]:
		target = first
		for i in range(first, last):
			if unlocked[i]:
				target = i
				break
	select_chart(target)


func _chart_grid() -> GridContainer:
	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 6)
	grid.add_theme_constant_override("v_separation", 6)
	return grid


func _paint_button(button: Button, current: bool) -> void:
	var border := Palette.LANTERN if current else Palette.PANEL_EDGE
	var bg := Color("2c2618") if current else Color("1a2836")
	button.add_theme_stylebox_override("normal", _style(bg, border))
	button.add_theme_stylebox_override("hover", _style(bg.lightened(0.08), Palette.LANTERN))

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse := event as InputEventMouseButton
		if mouse.pressed and (mouse.button_index == MOUSE_BUTTON_LEFT or mouse.button_index == MOUSE_BUTTON_RIGHT):
			_on_board_click(mouse.position, mouse.button_index == MOUSE_BUTTON_RIGHT)
		return
	if event is InputEventKey:
		var key := event as InputEventKey
		if key.pressed and not key.echo:
			_on_key(key)

func _on_key(key: InputEventKey) -> void:
	var code := key.keycode
	if code == KEY_R:
		rotate_selected()
	elif code == KEY_M:
		cycle_socket()
	elif code == KEY_H:
		try_hint()
	elif code == KEY_T:
		if key.shift_pressed:
			lower_tide()
		else:
			raise_tide()
	elif code == KEY_BACKSPACE:
		restart_chart()
	elif code == KEY_ESCAPE:
		if win_layer.visible:
			_stay_on_chart()
	elif code == KEY_SPACE or code == KEY_ENTER or code == KEY_KP_ENTER:
		if win_layer.visible:
			_advance_from_win()
		else:
			try_lock()
	elif code == KEY_LEFT or code == KEY_UP or (code == KEY_TAB and key.shift_pressed):
		_cycle_selection(-1)
	elif code == KEY_RIGHT or code == KEY_DOWN or code == KEY_TAB:
		_cycle_selection(1)

func _on_board_click(pos: Vector2, turn_now: bool) -> void:
	if win_layer.visible or chart.is_empty():
		return
	var cell := board.cell_at_global(pos)
	if cell.x < 0:
		return
	var piece_id := _piece_at(cell)
	if piece_id != "":
		if turn_now or piece_id == selected_id:
			selected_id = piece_id
			rotate_selected()
		else:
			selected_id = piece_id
			_refresh()
		return
	var sock := _socket_at(cell)
	if sock != "":
		move_selected_to(sock)
		return
	if _fixture_at(cell):
		status_label.text = "That glass is set in the stone."

func _piece_at(cell: Vector2i) -> String:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		var id := str(piece["id"])
		if Charts.piece_cell(chart, state, id) == cell:
			return id
	return ""

func _socket_at(cell: Vector2i) -> String:
	var piece := Charts.piece_def(chart, selected_id)
	if piece.is_empty() or not bool(piece["movable"]):
		return ""
	for raw in piece["sockets"]:
		var sock: Dictionary = raw
		if Vector2i(int(sock["x"]), int(sock["y"])) == cell:
			return str(sock["id"])
	return ""

func _fixture_at(cell: Vector2i) -> bool:
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if Vector2i(int(fix["x"]), int(fix["y"])) == cell:
			return true
	return false

func _cycle_selection(step: int) -> void:
	var ids: Array[String] = []
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		ids.append(str(piece["id"]))
	if ids.is_empty():
		return
	var idx := ids.find(selected_id)
	if idx < 0:
		idx = 0
	else:
		idx = posmod(idx + step, ids.size())
	selected_id = ids[idx]
	_refresh()

func _load_progress() -> void:
	if not persist_progress:
		return
	var file := ConfigFile.new()
	if file.load(SAVE_PATH) != OK:
		return
	for i in charts.size():
		solved[i] = bool(file.get_value("progress", "solved_%d" % i, false))
		unlocked[i] = bool(file.get_value("progress", "unlocked_%d" % i, i == 0))
	unlocked[0] = true
	for i in range(charts.size() - 1):
		if solved[i]:
			unlocked[i + 1] = true

func _save_progress() -> void:
	if not persist_progress:
		return
	var file := ConfigFile.new()
	for i in charts.size():
		file.set_value("progress", "solved_%d" % i, solved[i])
		file.set_value("progress", "unlocked_%d" % i, unlocked[i])
	file.save(SAVE_PATH)

func _has_fillet() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "fillet":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "fillet":
			return true
	return false

func _has_corona() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "corona":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "corona":
			return true
	return false

func _has_bead() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "bead":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "bead":
			return true
	return false

func _has_quirk() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "quirk":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "quirk":
			return true
	return false

func _has_cyma() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cyma":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cyma":
			return true
	return false

func _has_fascia() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "fascia":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "fascia":
			return true
	return false

func _has_soffit() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "soffit":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "soffit":
			return true
	return false

func _has_drip() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "drip":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "drip":
			return true
	return false

func _has_beak() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "beak":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "beak":
			return true
	return false

func _has_hood() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "hood":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "hood":
			return true
	return false

func _has_throat() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "throat":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "throat":
			return true
	return false

func _has_dentil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "dentil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "dentil":
			return true
	return false

func _has_cymatium() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cymatium":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cymatium":
			return true
	return false

func _has_regula() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "regula":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "regula":
			return true
	return false

func _has_apophyge() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "apophyge":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "apophyge":
			return true
	return false

func _has_plinth() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "plinth":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "plinth":
			return true
	return false

func _has_mutule() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "mutule":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "mutule":
			return true
	return false

func _has_modillion() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "modillion":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "modillion":
			return true
	return false

func _has_octofoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "octofoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "octofoil":
			return true
	return false

func _has_multifoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "multifoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "multifoil":
			return true
	return false

func _has_polyfoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "polyfoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "polyfoil":
			return true
	return false

func _has_nonfoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "nonfoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "nonfoil":
			return true
	return false

func _has_unifoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "unifoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "unifoil":
			return true
	return false

func _has_foilwork() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "foilwork":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "foilwork":
			return true
	return false

func _has_foilage() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "foilage":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "foilage":
			return true
	return false

func _has_trefoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "trefoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "trefoil":
			return true
	return false

func _has_bifoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "bifoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "bifoil":
			return true
	return false

func _has_hexafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "hexafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "hexafoil":
			return true
	return false

func _has_septfoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "septfoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "septfoil":
			return true
	return false

func _has_octafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "octafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "octafoil":
			return true
	return false

func _has_nonafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "nonafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "nonafoil":
			return true
	return false

func _has_decafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "decafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "decafoil":
			return true
	return false

func _has_hendecafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "hendecafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "hendecafoil":
			return true
	return false

func _has_tridecafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "tridecafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "tridecafoil":
			return true
	return false

func _has_hexadecafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "hexadecafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "hexadecafoil":
			return true
	return false

func _has_icosafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "icosafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "icosafoil":
			return true
	return false

func _has_icositetrafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "icositetrafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "icositetrafoil":
			return true
	return false

func _has_icosiheptafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "icosiheptafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "icosiheptafoil":
			return true
	return false

func _has_triacontafoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "triacontafoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "triacontafoil":
			return true
	return false

func _has_heptfoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "heptfoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "heptfoil":
			return true
	return false

func _has_sexfoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "sexfoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "sexfoil":
			return true
	return false

func _has_cinquefoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cinquefoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cinquefoil":
			return true
	return false

func _has_quatrefoil() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "quatrefoil":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "quatrefoil":
			return true
	return false

func _has_medallion() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "medallion":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "medallion":
			return true
	return false

func _has_boss() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "boss":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "boss":
			return true
	return false

func _has_roundel() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "roundel":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "roundel":
			return true
	return false

func _has_rosette() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "rosette":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "rosette":
			return true
	return false

func _has_patera() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "patera":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "patera":
			return true
	return false

func _has_palmette() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "palmette":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "palmette":
			return true
	return false

func _has_rinceau() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "rinceau":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "rinceau":
			return true
	return false

func _has_pelta() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "pelta":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "pelta":
			return true
	return false

func _has_basketwork() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "basketwork":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "basketwork":
			return true
	return false

func _has_strapwork() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "strapwork":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "strapwork":
			return true
	return false

func _has_knotwork() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "knotwork":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "knotwork":
			return true
	return false

func _has_diaper() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "diaper":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "diaper":
			return true
	return false

func _has_interlace() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "interlace":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "interlace":
			return true
	return false

func _has_helix() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "helix":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "helix":
			return true
	return false

func _has_guilloche() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "guilloche":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "guilloche":
			return true
	return false

func _has_groin() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "groin":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "groin":
			return true
	return false

func _has_grille() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "grille":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "grille":
			return true
	return false

func _has_grecque() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "grecque":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "grecque":
			return true
	return false

func _has_goutte() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "goutte":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "goutte":
			return true
	return false

func _has_gorge() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "gorge":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "gorge":
			return true
	return false

func _has_gola() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "gola":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "gola":
			return true
	return false

func _has_godroon() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "godroon":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "godroon":
			return true
	return false

func _has_geison() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "geison":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "geison":
			return true
	return false

func _has_gargoyle() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "gargoyle":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "gargoyle":
			return true
	return false

func _has_gadroon() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "gadroon":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "gadroon":
			return true
	return false

func _has_fusarole() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "fusarole":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "fusarole":
			return true
	return false

func _has_frieze() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "frieze":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "frieze":
			return true
	return false

func _has_fret() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "fret":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "fret":
			return true
	return false

func _has_fleuron() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "fleuron":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "fleuron":
			return true
	return false

func _has_egg() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "egg":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "egg":
			return true
	return false

func _has_dart() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "dart":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "dart":
			return true
	return false

func _has_crocket() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "crocket":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "crocket":
			return true
	return false

func _has_crossette() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "crossette":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "crossette":
			return true
	return false

func _has_console() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "console":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "console":
			return true
	return false

func _has_cartouche() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cartouche":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cartouche":
			return true
	return false

func _has_corbel() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "corbel":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "corbel":
			return true
	return false

func _has_cordon() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cordon":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cordon":
			return true
	return false

func _has_respond() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "respond":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "respond":
			return true
	return false

func _has_tympanum() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "tympanum":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "tympanum":
			return true
	return false

func _has_spandrel() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "spandrel":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "spandrel":
			return true
	return false

func _has_dosseret() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "dosseret":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "dosseret":
			return true
	return false

func _has_keystone() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "keystone":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "keystone":
			return true
	return false

func _has_extrados() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "extrados":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "extrados":
			return true
	return false

func _has_intrados() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "intrados":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "intrados":
			return true
	return false

func _has_springer() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "springer":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "springer":
			return true
	return false

func _has_skewback() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "skewback":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "skewback":
			return true
	return false

func _has_kneeler() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "kneeler":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "kneeler":
			return true
	return false

func _has_voussoir() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "voussoir":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "voussoir":
			return true
	return false

func _has_closer() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "closer":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "closer":
			return true
	return false

func _has_perpend() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "perpend":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "perpend":
			return true
	return false

func _has_quoin() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "quoin":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "quoin":
			return true
	return false

func _has_ashlar() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "ashlar":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "ashlar":
			return true
	return false

func _has_cripple() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cripple":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cripple":
			return true
	return false

func _has_dwang() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "dwang":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "dwang":
			return true
	return false

func _has_chambranle() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "chambranle":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "chambranle":
			return true
	return false

func _has_nogging() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "nogging":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "nogging":
			return true
	return false

func _has_backband() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "backband":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "backband":
			return true
	return false

func _has_lining() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "lining":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "lining":
			return true
	return false

func _has_scoinson() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "scoinson":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "scoinson":
			return true
	return false

func _has_scontion() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "scontion":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "scontion":
			return true
	return false

func _has_ingo() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "ingo":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "ingo":
			return true
	return false

func _has_arris() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "arris":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "arris":
			return true
	return false

func _has_reveal() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "reveal":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "reveal":
			return true
	return false

func _has_splay() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "splay":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "splay":
			return true
	return false

func _has_embrasure() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "embrasure":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "embrasure":
			return true
	return false

func _has_nosing() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "nosing":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "nosing":
			return true
	return false

func _has_bolection() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "bolection":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "bolection":
			return true
	return false

func _has_bellcast() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "bellcast":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "bellcast":
			return true
	return false


func _has_talon() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "talon":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "talon":
			return true
	return false


func _has_trochilus() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "trochilus":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "trochilus":
			return true
	return false


func _has_girdle() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "girdle":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "girdle":
			return true
	return false


func _has_chamfer() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "chamfer":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "chamfer":
			return true
	return false


func _has_sima() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "sima":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "sima":
			return true
	return false


func _has_diazoma() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "diazoma":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "diazoma":
			return true
	return false

func _has_antepagment() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "antepagment":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "antepagment":
			return true
	return false

func _has_metope() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "metope":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "metope":
			return true
	return false

func _has_antefix() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "antefix":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "antefix":
			return true
	return false

func _has_acroterion() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "acroterion":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "acroterion":
			return true
	return false

func _has_triglyph() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "triglyph":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "triglyph":
			return true
	return false

func _has_gutta() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "gutta":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "gutta":
			return true
	return false

func _has_roll() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "roll":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "roll":
			return true
	return false

func _has_thumb() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "thumb":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "thumb":
			return true
	return false

func _has_staff() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "staff":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "staff":
			return true
	return false

func _has_reed() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "reed":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "reed":
			return true
	return false

func _has_billet() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "billet":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "billet":
			return true
	return false

func _has_reglet() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "reglet":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "reglet":
			return true
	return false

func _has_baguette() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "baguette":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "baguette":
			return true
	return false

func _has_taenia() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "taenia":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "taenia":
			return true
	return false

func _has_necking() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "necking":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "necking":
			return true
	return false

func _has_listel() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "listel":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "listel":
			return true
	return false

func _has_annulet() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "annulet":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "annulet":
			return true
	return false

func _has_echinus() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "echinus":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "echinus":
			return true
	return false

func _has_rebate() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "rebate":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "rebate":
			return true
	return false

func _has_abacus() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "abacus":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "abacus":
			return true
	return false

func _has_archivolt() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "archivolt":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "archivolt":
			return true
	return false

func _has_architrave() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "architrave":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "architrave":
			return true
	return false

func _has_impost() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "impost":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "impost":
			return true
	return false

func _has_threshold() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "threshold":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "threshold":
			return true
	return false

func _has_cill() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cill":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cill":
			return true
	return false

func _has_larmier() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "larmier":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "larmier":
			return true
	return false

func _has_cavetto() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "cavetto":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "cavetto":
			return true
	return false

func _has_ovolo() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "ovolo":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "ovolo":
			return true
	return false

func _has_ogee() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "ogee":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "ogee":
			return true
	return false

func _has_torus() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "torus":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "torus":
			return true
	return false

func _has_scotia() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "scotia":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "scotia":
			return true
	return false

func _has_astragal() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "astragal":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "astragal":
			return true
	return false

func _has_jamb() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "jamb":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "jamb":
			return true
	return false

func _has_casement() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "casement":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "casement":
			return true
	return false

func _has_transom() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "transom":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "transom":
			return true
	return false

func _has_mullion() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "mullion":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "mullion":
			return true
	return false

func _has_lintel() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "lintel":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "lintel":
			return true
	return false

func _has_weir() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "weir":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "weir":
			return true
	return false

func _has_sluice() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "sluice":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "sluice":
			return true
	return false

func _has_siphon() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "siphon":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "siphon":
			return true
	return false

func _has_well() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "well":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "well":
			return true
	return false

func _has_vane() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "vane":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "vane":
			return true
	return false

func _has_stain() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "stain":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "stain":
			return true
	return false

func _has_shutter() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "shutter":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "shutter":
			return true
	return false

func _has_tide_mirror() -> bool:
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		if str(piece["kind"]) == "tide_mirror":
			return true
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		if str(fix["kind"]) == "tide_mirror":
			return true
	return false

func _phase_name() -> String:
	var phases: Array = chart["tide_phases"]
	if phases.size() <= 1:
		return "Tide holding"
	var index := int(state["tide_index"])
	if index <= 0:
		return "Low water"
	if index >= phases.size() - 1:
		return "High water"
	return "Mid water"

func _label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label

func _button(text: String) -> Button:
	var button := Button.new()
	button.text = text
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", Palette.TEXT)
	button.add_theme_color_override("font_hover_color", Palette.LANTERN_HOT)
	button.add_theme_color_override("font_pressed_color", Palette.LANTERN)
	button.add_theme_color_override("font_disabled_color", Color("667484"))
	button.add_theme_stylebox_override("normal", _style(Color("1a2836"), Palette.PANEL_EDGE))
	button.add_theme_stylebox_override("hover", _style(Color("243848"), Palette.LANTERN))
	button.add_theme_stylebox_override("pressed", _style(Color("101820"), Palette.LANTERN))
	button.add_theme_stylebox_override("disabled", _style(Color("12181e"), Color("243038")))
	button.custom_minimum_size = Vector2(0, 26)
	return button

func _style(bg: Color, border: Color, radius: int = 6) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = bg
	box.border_color = border
	box.set_border_width_all(1)
	box.set_corner_radius_all(radius)
	box.content_margin_left = 8
	box.content_margin_right = 8
	box.content_margin_top = 4
	box.content_margin_bottom = 4
	return box
