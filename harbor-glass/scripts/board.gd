extends Node2D
class_name HarborBoard

# The quay is drawn here: stone cells, glass, hulls, and a water shader on the
# flooded rows. Beams are Line2D children so they stay visible above the glass.

const Tracer := preload("res://scripts/beam_tracer.gd")
const Charts := preload("res://scripts/charts.gd")
const Palette := preload("res://scripts/palette.gd")

var chart: Dictionary = {}
var puzzle_state: Dictionary = {}
var trace: Dictionary = {}
var selected_id := ""
var hint_id := ""
var cell := 76.0
var _pulse := 0.0
var _water: Polygon2D
var _glow: Array[Line2D] = []
var _core: Array[Line2D] = []

func _ready() -> void:
	_water = Polygon2D.new()
	_water.show_behind_parent = true
	_water.color = Color.WHITE
	_water.antialiased = true
	var shader: Shader = load("res://shaders/water.gdshader")
	if shader:
		var mat := ShaderMaterial.new()
		mat.shader = shader
		_water.material = mat
	add_child(_water)

func _process(_delta: float) -> void:
	_pulse = 0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * 3.2)
	queue_redraw()

func present(next_chart: Dictionary, next_state: Dictionary, next_trace: Dictionary, selected: String, hint: String) -> void:
	chart = next_chart
	puzzle_state = next_state
	trace = next_trace
	selected_id = selected
	hint_id = hint
	_sync_beams()
	_layout_water()
	queue_redraw()

func cell_at_global(global_pos: Vector2) -> Vector2i:
	if chart.is_empty() or cell <= 1.0:
		return Vector2i(-1, -1)
	var local := get_global_transform_with_canvas().affine_inverse() * global_pos
	var c := int(floor(local.x / cell))
	var r := int(floor(local.y / cell))
	if c < 0 or r < 0 or c >= int(chart["cols"]) or r >= int(chart["rows"]):
		return Vector2i(-1, -1)
	return Vector2i(c, r)

func _layout_water() -> void:
	if chart.is_empty():
		_water.polygon = PackedVector2Array()
		return
	var cols := int(chart["cols"])
	var rows := int(chart["rows"])
	var flood := int(trace.get("flood", 0))
	var top := float(rows) * cell
	if flood > 0:
		top = float(rows - flood) * cell
	var bottom := float(rows) * cell + cell * 0.42
	var left := -6.0
	var right := float(cols) * cell + 6.0
	_water.polygon = PackedVector2Array([
		Vector2(left, top),
		Vector2(right, top),
		Vector2(right, bottom),
		Vector2(left, bottom),
	])
	_water.uv = PackedVector2Array([
		Vector2(0, 0),
		Vector2(1, 0),
		Vector2(1, 1),
		Vector2(0, 1),
	])

func _sync_beams() -> void:
	var segments: Array = _coalesce(trace.get("segments", []))
	while _glow.size() < segments.size():
		var glow := Line2D.new()
		glow.width = 15.0
		glow.joint_mode = Line2D.LINE_JOINT_ROUND
		glow.begin_cap_mode = Line2D.LINE_CAP_ROUND
		glow.end_cap_mode = Line2D.LINE_CAP_ROUND
		glow.z_index = 4
		add_child(glow)
		_glow.append(glow)
		var core := Line2D.new()
		core.width = 3.5
		core.joint_mode = Line2D.LINE_JOINT_ROUND
		core.begin_cap_mode = Line2D.LINE_CAP_ROUND
		core.end_cap_mode = Line2D.LINE_CAP_ROUND
		core.z_index = 5
		add_child(core)
		_core.append(core)
	for i in _glow.size():
		var on := i < segments.size()
		_glow[i].visible = on
		_core[i].visible = on
		if not on:
			continue
		var seg: Dictionary = segments[i]
		var a := Vector2(float(seg["x0"]), float(seg["y0"])) * cell
		var b := Vector2(float(seg["x1"]), float(seg["y1"])) * cell
		var col := Palette.beam(str(seg["color"]))
		_glow[i].points = PackedVector2Array([a, b])
		_core[i].points = PackedVector2Array([a, b])
		var soft := col
		soft.a = 0.38
		_glow[i].default_color = soft
		var hot := col
		hot.a = 0.95
		_core[i].default_color = hot

func _coalesce(segments: Array) -> Array:
	var merged: Array = []
	for raw in segments:
		var seg: Dictionary = raw
		if merged.is_empty():
			merged.append(seg.duplicate())
			continue
		var prev: Dictionary = merged[merged.size() - 1]
		var same_color := str(prev["color"]) == str(seg["color"])
		var connected := is_equal_approx(float(prev["x1"]), float(seg["x0"])) and is_equal_approx(float(prev["y1"]), float(seg["y0"]))
		var dx1 := float(prev["x1"]) - float(prev["x0"])
		var dy1 := float(prev["y1"]) - float(prev["y0"])
		var dx2 := float(seg["x1"]) - float(seg["x0"])
		var dy2 := float(seg["y1"]) - float(seg["y0"])
		var colinear := absf(dx1 * dy2 - dy1 * dx2) < 0.001
		if same_color and connected and colinear:
			prev["x1"] = seg["x1"]
			prev["y1"] = seg["y1"]
		else:
			merged.append(seg.duplicate())
	return merged

func _draw() -> void:
	if chart.is_empty():
		return
	var cols := int(chart["cols"])
	var rows := int(chart["rows"])
	var frame := Rect2(Vector2(-8, -8), Vector2(cols * cell + 16, rows * cell + 16))
	draw_rect(frame, Color("0e1822"), false, 2.0)
	for r in rows:
		for c in cols:
			var flooded := Tracer.is_flooded(chart, puzzle_state, Vector2i(c, r))
			var rect := _cell_rect(c, r)
			if flooded:
				draw_rect(rect, Color(0.07, 0.30, 0.44, 0.94))
				draw_rect(rect, Color(0.62, 0.88, 0.94, 0.35), false, 1.0)
			else:
				var stone := Palette.STONE if (c + r) % 2 == 0 else Palette.STONE_ALT
				draw_rect(rect, stone)
				draw_rect(rect, Palette.GRID_LINE, false, 1.0)
	var flood := int(trace.get("flood", 0))
	if flood > 0:
		var y := float(rows - flood) * cell
		draw_line(Vector2(-6, y), Vector2(cols * cell + 6, y), Palette.FOAM, 2.0)
	for raw in chart["obstacles"]:
		_draw_piling(raw)
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		_draw_kind(str(fix["kind"]), int(fix["rot"]), Vector2i(int(fix["x"]), int(fix["y"])), false, true)
	for raw in chart["lanterns"]:
		var lantern: Dictionary = raw
		_draw_lantern(lantern)
	for raw in chart["boats"]:
		var boat: Dictionary = raw
		_draw_boat(boat)
	for raw in chart["docks"]:
		var dock: Dictionary = raw
		_draw_dock(dock)
	for raw in chart["pieces"]:
		var piece: Dictionary = raw
		var id := str(piece["id"])
		var at := Charts.piece_cell(chart, puzzle_state, id)
		var pst: Dictionary = puzzle_state["pieces"][id]
		_draw_kind(str(piece["kind"]), int(pst["rot"]), at, true, false)
		_draw_sockets(piece, at)
		if not _keeps_its_face_under_water(str(piece["kind"])) and Tracer.is_flooded(chart, puzzle_state, at):
			_draw_shutters(at)
	for raw in chart["fixtures"]:
		var fix: Dictionary = raw
		var at := Vector2i(int(fix["x"]), int(fix["y"]))
		if not _keeps_its_face_under_water(str(fix["kind"])) and Tracer.is_flooded(chart, puzzle_state, at):
			_draw_shutters(at)
	for raw in chart["lanterns"]:
		var lantern: Dictionary = raw
		var at := Vector2i(int(lantern["x"]), int(lantern["y"]))
		if Tracer.is_flooded(chart, puzzle_state, at):
			_draw_shutters(at)
	_draw_marks()

func _draw_sockets(piece: Dictionary, occupied: Vector2i) -> void:
	if not bool(piece["movable"]):
		return
	if str(piece["id"]) != selected_id:
		return
	for raw in piece["sockets"]:
		var sock: Dictionary = raw
		var at := Vector2i(int(sock["x"]), int(sock["y"]))
		if at == occupied:
			continue
		var center := _center(at)
		var col := Palette.SELECT
		col.a = 0.45 + 0.35 * _pulse
		draw_arc(center, cell * 0.28, 0, TAU, 24, col, 2.0, true)

func _draw_marks() -> void:
	if selected_id != "":
		var at := Charts.piece_cell(chart, puzzle_state, selected_id)
		if at.x >= 0:
			var col := Palette.SELECT
			col.a = 0.55 + 0.45 * _pulse
			draw_rect(_cell_rect(at.x, at.y).grow(3), col, false, 2.5)
	if hint_id != "" and hint_id != "tide":
		var at := Charts.piece_cell(chart, puzzle_state, hint_id)
		if at.x >= 0:
			var col := Palette.HINT
			col.a = 0.4 + 0.6 * _pulse
			draw_rect(_cell_rect(at.x, at.y).grow(7), col, false, 3.0)

func _draw_kind(kind: String, rot: int, at: Vector2i, player: bool, fixed: bool) -> void:
	match kind:
		"mirror":
			_draw_mirror(at, rot, player, fixed)
		"tide_mirror":
			_draw_tide_mirror(at, rot)
		"shutter":
			_draw_shutter_gate(at)
		"stain":
			_draw_stain(at, rot)
		"vane":
			_draw_vane(at, rot)
		"well":
			_draw_well(at)
		"siphon":
			_draw_siphon(at)
		"sluice":
			_draw_sluice(at, rot)
		"weir":
			_draw_weir(at, rot)
		"lintel":
			_draw_lintel(at)
		"mullion":
			_draw_mullion(at)
		"transom":
			_draw_transom(at)
		"casement":
			_draw_casement(at, rot)
		"jamb":
			_draw_jamb(at, rot)
		"astragal":
			_draw_astragal(at, rot)
		"scotia":
			_draw_scotia(at, rot)
		"torus":
			_draw_torus(at, rot)
		"ogee":
			_draw_ogee(at, rot)
		"ovolo":
			_draw_ovolo(at, rot)
		"cavetto":
			_draw_cavetto(at, rot)
		"fillet":
			_draw_fillet(at, rot)
		"corona":
			_draw_corona(at, rot)
		"bead":
			_draw_bead(at, rot)
		"quirk":
			_draw_quirk(at, rot)
		"cyma":
			_draw_cyma(at, rot)
		"fascia":
			_draw_fascia(at, rot)
		"soffit":
			_draw_soffit(at, rot)
		"drip":
			_draw_drip(at, rot)
		"beak":
			_draw_beak(at, rot)
		"hood":
			_draw_hood(at, rot)
		"throat":
			_draw_throat(at, rot)
		"larmier":
			_draw_larmier(at, rot)
		"cill":
			_draw_cill(at, rot)
		"threshold":
			_draw_threshold(at, rot)
		"impost":
			_draw_impost(at, rot)
		"architrave":
			_draw_architrave(at, rot)
		"archivolt":
			_draw_archivolt(at, rot)
		"abacus":
			_draw_abacus(at, rot)
		"rebate":
			_draw_rebate(at, rot)
		"echinus":
			_draw_echinus(at, rot)
		"annulet":
			_draw_annulet(at, rot)
		"listel":
			_draw_listel(at, rot)
		"necking":
			_draw_necking(at, rot)
		"taenia":
			_draw_taenia(at, rot)
		"baguette":
			_draw_baguette(at, rot)
		"reglet":
			_draw_reglet(at, rot)
		"billet":
			_draw_billet(at, rot)
		"reed":
			_draw_reed(at, rot)
		"staff":
			_draw_staff(at, rot)
		"thumb":
			_draw_thumb(at, rot)
		"roll":
			_draw_roll(at, rot)
		"gutta":
			_draw_gutta(at, rot)
		"dentil":
			_draw_dentil(at, rot)
		"cymatium":
			_draw_cymatium(at, rot)
		"regula":
			_draw_regula(at, rot)
		"apophyge":
			_draw_apophyge(at, rot)
		"plinth":
			_draw_plinth(at, rot)
		"mutule":
			_draw_mutule(at, rot)
		"modillion":
			_draw_modillion(at, rot)
		"triglyph":
			_draw_triglyph(at, rot)
		"acroterion":
			_draw_acroterion(at, rot)
		"antefix":
			_draw_antefix(at, rot)
		"metope":
			_draw_metope(at, rot)
		"antepagment":
			_draw_antepagment(at, rot)
		"diazoma":
			_draw_diazoma(at, rot)
		"sima":
			_draw_sima(at, rot)
		"chamfer":
			_draw_chamfer(at, rot)
		"girdle":
			_draw_girdle(at, rot)
		"trochilus":
			_draw_trochilus(at, rot)
		"talon":
			_draw_talon(at, rot)
		"bellcast":
			_draw_bellcast(at, rot)
		"bolection":
			_draw_bolection(at, rot)
		"nosing":
			_draw_nosing(at, rot)
		"embrasure":
			_draw_embrasure(at, rot)
		"splay":
			_draw_splay(at, rot)
		"reveal":
			_draw_reveal(at, rot)
		"arris":
			_draw_arris(at, rot)
		"ingo":
			_draw_ingo(at, rot)
		"scontion":
			_draw_scontion(at, rot)
		"scoinson":
			_draw_scoinson(at, rot)
		"lining":
			_draw_lining(at, rot)
		"backband":
			_draw_backband(at, rot)
		"nogging":
			_draw_nogging(at, rot)
		"chambranle":
			_draw_chambranle(at, rot)
		"dwang":
			_draw_dwang(at, rot)
		"cripple":
			_draw_cripple(at, rot)
		"ashlar":
			_draw_ashlar(at, rot)
		"quoin":
			_draw_quoin(at, rot)
		"perpend":
			_draw_perpend(at, rot)
		"closer":
			_draw_closer(at, rot)
		"voussoir":
			_draw_voussoir(at, rot)
		"octofoil":
			_draw_octofoil(at, rot)
		"multifoil":
			_draw_multifoil(at, rot)
		"polyfoil":
			_draw_polyfoil(at, rot)
		"nonfoil":
			_draw_nonfoil(at, rot)
		"unifoil":
			_draw_unifoil(at, rot)
		"foilwork":
			_draw_foilwork(at, rot)
		"foilage":
			_draw_foilage(at, rot)
		"trefoil":
			_draw_trefoil(at, rot)
		"bifoil":
			_draw_bifoil(at, rot)
		"hexafoil":
			_draw_hexafoil(at, rot)
		"septfoil":
			_draw_septfoil(at, rot)
		"octafoil":
			_draw_octafoil(at, rot)
		"nonafoil":
			_draw_nonafoil(at, rot)
		"decafoil":
			_draw_decafoil(at, rot)
		"hendecafoil":
			_draw_hendecafoil(at, rot)
		"tridecafoil":
			_draw_tridecafoil(at, rot)
		"hexadecafoil":
			_draw_hexadecafoil(at, rot)
		"icosafoil":
			_draw_icosafoil(at, rot)
		"icositetrafoil":
			_draw_icositetrafoil(at, rot)
		"icosiheptafoil":
			_draw_icosiheptafoil(at, rot)
		"triacontafoil":
			_draw_triacontafoil(at, rot)
		"heptfoil":
			_draw_heptfoil(at, rot)
		"sexfoil":
			_draw_sexfoil(at, rot)
		"cinquefoil":
			_draw_cinquefoil(at, rot)
		"quatrefoil":
			_draw_quatrefoil(at, rot)
		"medallion":
			_draw_medallion(at, rot)
		"boss":
			_draw_boss(at, rot)
		"roundel":
			_draw_roundel(at, rot)
		"rosette":
			_draw_rosette(at, rot)
		"patera":
			_draw_patera(at, rot)
		"palmette":
			_draw_palmette(at, rot)
		"rinceau":
			_draw_rinceau(at, rot)
		"pelta":
			_draw_pelta(at, rot)
		"basketwork":
			_draw_basketwork(at, rot)
		"strapwork":
			_draw_strapwork(at, rot)
		"knotwork":
			_draw_knotwork(at, rot)
		"diaper":
			_draw_diaper(at, rot)
		"interlace":
			_draw_interlace(at, rot)
		"helix":
			_draw_helix(at, rot)
		"guilloche":
			_draw_guilloche(at, rot)
		"groin":
			_draw_groin(at, rot)
		"grille":
			_draw_grille(at, rot)
		"grecque":
			_draw_grecque(at, rot)
		"goutte":
			_draw_goutte(at, rot)
		"gorge":
			_draw_gorge(at, rot)
		"gola":
			_draw_gola(at, rot)
		"godroon":
			_draw_godroon(at, rot)
		"geison":
			_draw_geison(at, rot)
		"gargoyle":
			_draw_gargoyle(at, rot)
		"gadroon":
			_draw_gadroon(at, rot)
		"fusarole":
			_draw_fusarole(at, rot)
		"frieze":
			_draw_frieze(at, rot)
		"fret":
			_draw_fret(at, rot)
		"fleuron":
			_draw_fleuron(at, rot)
		"egg":
			_draw_egg(at, rot)
		"dart":
			_draw_dart(at, rot)
		"crocket":
			_draw_crocket(at, rot)
		"crossette":
			_draw_crossette(at, rot)
		"console":
			_draw_console(at, rot)
		"cartouche":
			_draw_cartouche(at, rot)
		"corbel":
			_draw_corbel(at, rot)
		"cordon":
			_draw_cordon(at, rot)
		"respond":
			_draw_respond(at, rot)
		"tympanum":
			_draw_tympanum(at, rot)
		"spandrel":
			_draw_spandrel(at, rot)
		"dosseret":
			_draw_dosseret(at, rot)
		"keystone":
			_draw_keystone(at, rot)
		"extrados":
			_draw_extrados(at, rot)
		"intrados":
			_draw_intrados(at, rot)
		"springer":
			_draw_springer(at, rot)
		"skewback":
			_draw_skewback(at, rot)
		"kneeler":
			_draw_kneeler(at, rot)
		"prism":
			_draw_prism(at, rot, fixed)
		"pane":
			_draw_pane(at, rot, fixed)
		_:
			pass

func _draw_mirror(at: Vector2i, rot: int, player: bool, fixed: bool) -> void:
	var center := _center(at)
	var r := cell * 0.30
	var glass := Palette.GLASS if player else Palette.SET_GLASS
	if fixed:
		glass = Palette.SET_GLASS
	var poly := PackedVector2Array([
		center + Vector2(0, -r),
		center + Vector2(r, 0),
		center + Vector2(0, r),
		center + Vector2(-r, 0),
	])
	draw_colored_polygon(poly, Color(glass.r, glass.g, glass.b, 0.88))
	var slash := Tracer.norm_rot("mirror", rot) == 0
	var a: Vector2
	var b: Vector2
	if slash:
		a = center + Vector2(-r * 0.72, r * 0.72)
		b = center + Vector2(r * 0.72, -r * 0.72)
	else:
		a = center + Vector2(-r * 0.72, -r * 0.72)
		b = center + Vector2(r * 0.72, r * 0.72)
	draw_line(a, b, Palette.GLASS_EDGE, 4.0)
	draw_line(a, b, Color("7f5a32"), 1.5)

func _draw_tide_mirror(at: Vector2i, rot: int) -> void:
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var r := cell * 0.30
	var poly := PackedVector2Array([
		center + Vector2(0, -r),
		center + Vector2(r, 0),
		center + Vector2(0, r),
		center + Vector2(-r, 0),
	])
	var fill := Palette.TIDE if flooded else Palette.GLASS
	fill.a = 0.9 if flooded else 0.22
	draw_colored_polygon(poly, fill)
	var rim := poly.duplicate()
	rim.append(poly[0])
	draw_polyline(rim, Palette.FOAM if flooded else Palette.TIDE, 2.0)
	var slash := Tracer.norm_rot("tide_mirror", rot) == 0
	var a := center + (Vector2(-r, r) if slash else Vector2(-r, -r)) * 0.72
	var b := center + (Vector2(r, -r) if slash else Vector2(r, r)) * 0.72
	if flooded:
		draw_line(a, b, Palette.FOAM, 4.0)
		draw_line(a, b, Palette.TIDE_DEEP, 1.5)
	else:
		var mid := (a + b) * 0.5
		var gap := (b - a).normalized() * cell * 0.08
		draw_line(a, mid - gap, Palette.TIDE, 3.0)
		draw_line(mid + gap, b, Palette.TIDE, 3.0)
	var wave := center.y + r * 0.62
	var wave_col := Palette.FOAM if flooded else Palette.TIDE_DEEP
	draw_line(Vector2(center.x - r * 0.62, wave), Vector2(center.x - r * 0.16, wave - 3.0), wave_col, 2.0)
	draw_line(Vector2(center.x - r * 0.16, wave - 3.0), Vector2(center.x + r * 0.16, wave + 3.0), wave_col, 2.0)
	draw_line(Vector2(center.x + r * 0.16, wave + 3.0), Vector2(center.x + r * 0.62, wave), wave_col, 2.0)

func _keeps_its_face_under_water(kind: String) -> bool:
	# These still act under water, so the closed bars are not drawn over them.
	return kind == "tide_mirror" or kind == "shutter" or kind == "stain" or kind == "well" or kind == "siphon" or kind == "sluice" or kind == "weir"

func _draw_shutter_gate(at: Vector2i) -> void:
	# A shutter, not a mirror. Closed bars while the row is dry. An open slot
	# while that row is flooded, so the beam can pass straight through.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var rect := Rect2(center - Vector2(cell * 0.30, cell * 0.32), Vector2(cell * 0.60, cell * 0.64))
	var frame := Palette.GATE_IRON
	draw_rect(rect, Color(frame.r, frame.g, frame.b, 0.55 if flooded else 0.92))
	draw_rect(rect, Palette.GATE if flooded else Palette.GATE_IRON, false, 2.0)
	var bar := Palette.FOAM if flooded else Palette.GATE
	if flooded:
		var gap := cell * 0.16
		draw_rect(Rect2(rect.position, Vector2(rect.size.x, 5.0)), bar)
		draw_rect(Rect2(Vector2(rect.position.x, rect.end.y - 5.0), Vector2(rect.size.x, 5.0)), bar)
		draw_rect(Rect2(rect.position, Vector2(5.0, rect.size.y)), bar)
		draw_rect(Rect2(Vector2(rect.end.x - 5.0, rect.position.y), Vector2(5.0, rect.size.y)), bar)
		draw_line(Vector2(rect.position.x + 8.0, center.y), Vector2(center.x - gap, center.y), bar, 3.0)
		draw_line(Vector2(center.x + gap, center.y), Vector2(rect.end.x - 8.0, center.y), bar, 3.0)
	else:
		for i in 4:
			var y := rect.position.y + 6.0 + float(i) * (rect.size.y - 10.0) / 3.0
			draw_line(Vector2(rect.position.x + 4.0, y), Vector2(rect.end.x - 4.0, y), bar, 3.0)

func _draw_stain(at: Vector2i, rot: int) -> void:
	# A blot of pigment on glass. No facing: the color is the whole piece.
	var center := _center(at)
	var tint := Tracer.stain_color(rot)
	var col := Palette.BEAM_RED if tint == "red" else Palette.BEAM_BLUE
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	draw_circle(center, cell * 0.30, Color(Palette.GLASS.r, Palette.GLASS.g, Palette.GLASS.b, 0.28))
	draw_arc(center, cell * 0.30, 0, TAU, 28, Palette.GLASS_EDGE, 2.0, true)
	var blot := col
	blot.a = 0.88
	draw_circle(center + Vector2(-6, 3), cell * 0.15, blot)
	draw_circle(center + Vector2(7, -4), cell * 0.09, blot)
	draw_circle(center + Vector2(1, 9), cell * 0.06, blot)
	draw_line(center + Vector2(1, 8), center + Vector2(3, cell * 0.22), blot, 3.0)
	var chip := Rect2(center.x - 18.0, center.y - 9.0, 36.0, 16.0)
	draw_rect(chip, Color(0.05, 0.04, 0.06, 0.78))
	_label(center + Vector2(-14, 4), tint, 12, Color.WHITE)
	if flooded:
		draw_arc(center, cell * 0.34, 0, TAU, 24, Palette.FOAM, 1.5, true)

func _draw_vane(at: Vector2i, rot: int) -> void:
	# A weather vane cut from the quay glass. The arrow is the facing.
	# Head-on light meets the tip and stops. Light from the tail or either
	# flank leaves along the arrow.
	var center := _center(at)
	var facing := Tracer.vane_facing(rot)
	var dir := _dir_vec(facing)
	var flank := Vector2(-dir.y, dir.x)
	var r := cell * 0.30
	draw_circle(center, r, Color(Palette.GLASS.r, Palette.GLASS.g, Palette.GLASS.b, 0.34))
	draw_arc(center, r, 0, TAU, 28, Palette.GLASS_EDGE, 2.0, true)
	var tail := center - dir * r * 0.72
	draw_line(center, tail, Palette.GATE, 4.0)
	draw_line(tail + flank * 7.0, tail - flank * 7.0, Palette.GATE, 3.0)
	var tip := center + dir * r * 0.88
	var head := PackedVector2Array([
		tip,
		center + dir * r * 0.16 + flank * r * 0.46,
		center + dir * r * 0.16 - flank * r * 0.46,
	])
	draw_colored_polygon(head, Palette.LANTERN)
	draw_line(center - dir * r * 0.08, center + dir * r * 0.2, Palette.LANTERN, 4.0)
	draw_circle(center, 3.5, Palette.WOOD_DARK)

func _draw_well(at: Vector2i) -> void:
	# A round dark mouth, separate from the vane's arrow. Dry boards lie
	# across the mouth. Flooded water leaves it open.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var outer := cell * 0.30
	var mouth := cell * 0.16
	draw_circle(center, outer, Color(Palette.WOOD_DARK.r, Palette.WOOD_DARK.g, Palette.WOOD_DARK.b, 0.96))
	draw_arc(center, outer, 0, TAU, 32, Palette.WOOD, 3.0, true)
	draw_circle(center, mouth, Color("07090d"))
	draw_arc(center, mouth, 0, TAU, 28, Palette.HULL_EDGE, 1.5, true)
	if flooded:
		draw_arc(center, mouth * 0.62, 0.35, PI - 0.35, 14, Palette.FOAM, 1.5, true)
		draw_circle(center + Vector2(-mouth * 0.28, -mouth * 0.2), 2.2, Color(Palette.FOAM.r, Palette.FOAM.g, Palette.FOAM.b, 0.85))
	else:
		draw_line(center + Vector2(-mouth * 0.92, -2.0), center + Vector2(mouth * 0.92, -2.0), Palette.WOOD, 2.5)
		draw_line(center + Vector2(-mouth * 0.68, 4.0), center + Vector2(mouth * 0.68, 4.0), Palette.PILE_EDGE, 2.0)

func _draw_siphon(at: Vector2i) -> void:
	# A bent tube with a north spout. The silhouette is an arch and two legs,
	# not the well's round mouth. Dry bars close the tube. Flood opens the
	# spout and shows the red/blue swap.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var metal := Palette.TIDE if flooded else Palette.GATE_IRON
	var arch_c := center + Vector2(0, -cell * 0.04)
	var radius := cell * 0.18
	draw_arc(arch_c, radius, PI, TAU, 20, metal, 5.0, true)
	var west_top := arch_c + Vector2(-radius, 0)
	var west_foot := west_top + Vector2(0, cell * 0.30)
	draw_line(west_top, west_foot, metal, 5.0)
	var east_top := arch_c + Vector2(radius, 0)
	var spout := center + Vector2(cell * 0.06, -cell * 0.36)
	draw_line(east_top, spout, metal, 5.0)
	var tip := spout + Vector2(0, -cell * 0.10)
	var flank := cell * 0.07
	var head := PackedVector2Array([
		tip,
		spout + Vector2(-flank, cell * 0.02),
		spout + Vector2(flank, cell * 0.02),
	])
	draw_colored_polygon(head, Palette.LANTERN if flooded else Palette.GATE)
	var red_at := center + Vector2(-cell * 0.08, cell * 0.06)
	var blue_at := center + Vector2(cell * 0.08, cell * 0.00)
	draw_rect(Rect2(red_at, Vector2(8, 8)), Palette.BEAM_RED)
	draw_rect(Rect2(blue_at, Vector2(8, 8)), Palette.BEAM_BLUE)
	draw_line(red_at + Vector2(8, 4), blue_at + Vector2(0, 4), Palette.GLASS_EDGE, 1.5)
	if flooded:
		draw_arc(arch_c, radius * 0.55, PI + 0.35, TAU - 0.35, 12, Palette.FOAM, 2.0, true)
	else:
		draw_line(west_top + Vector2(-6, cell * 0.12), west_top + Vector2(6, cell * 0.12), Palette.WOOD, 3.0)
		draw_line(east_top + Vector2(-4, cell * 0.08), east_top + Vector2(8, cell * 0.12), Palette.WOOD, 3.0)

func _draw_sluice(at: Vector2i, rot: int) -> void:
	# A straight gate with a spout along the facing. Not the siphon's bent
	# tube, and not the well's round mouth. Dry bars close the gate. Flood
	# opens the channel and the spout shows the exit.
	var center := _center(at)
	var facing := Tracer.sluice_facing(rot)
	var dir := _dir_vec(facing)
	var flank := Vector2(-dir.y, dir.x)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var metal := Palette.TIDE if flooded else Palette.GATE_IRON
	var length := cell * 0.34
	var half := cell * 0.11
	var tail := center - dir * length
	var mouth := center + dir * length * 0.42
	draw_line(tail + flank * half, mouth + flank * half, metal, 4.0)
	draw_line(tail - flank * half, mouth - flank * half, metal, 4.0)
	draw_line(tail + flank * half, tail - flank * half, metal, 4.0)
	var tip := center + dir * length * 1.05
	var base := center + dir * length * 0.28
	var head := PackedVector2Array([
		tip,
		base + flank * half * 1.7,
		base - flank * half * 1.7,
	])
	draw_colored_polygon(head, Palette.LANTERN if flooded else Palette.GATE)
	if flooded:
		draw_line(tail + dir * cell * 0.08, mouth, Palette.FOAM, 2.0)
	else:
		for i in 3:
			var p := tail.lerp(mouth, 0.28 + float(i) * 0.24)
			draw_line(p + flank * half, p - flank * half, Palette.WOOD, 3.0)

func _draw_weir(at: Vector2i, rot: int) -> void:
	# A straight gate with an open spout along the facing and a twist mark on
	# the gate. Not the sluice's filled spout, and not the siphon's bent tube.
	# Dry bars close the gate. Flood opens the channel and leaves the twist.
	var center := _center(at)
	var facing := Tracer.weir_facing(rot)
	var dir := _dir_vec(facing)
	var flank := Vector2(-dir.y, dir.x)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var metal := Palette.TIDE if flooded else Palette.GATE_IRON
	var length := cell * 0.34
	var half := cell * 0.11
	var tail := center - dir * length
	var mouth := center + dir * length * 0.42
	draw_line(tail + flank * half, mouth + flank * half, metal, 4.0)
	draw_line(tail - flank * half, mouth - flank * half, metal, 4.0)
	draw_line(tail + flank * half, tail - flank * half, metal, 4.0)
	var tip := center + dir * length * 1.02
	var lip := half * 0.45
	draw_line(mouth + flank * half, tip + flank * lip, metal, 4.0)
	draw_line(mouth - flank * half, tip - flank * lip, metal, 4.0)
	draw_line(tip + flank * lip, tip - flank * lip, Palette.LANTERN if flooded else Palette.GATE, 3.0)
	if flooded:
		draw_line(tail + dir * cell * 0.1, mouth - dir * cell * 0.02, Palette.FOAM, 2.0)
	else:
		for i in 3:
			var p := tail.lerp(mouth, 0.22 + float(i) * 0.26)
			draw_line(p + flank * half, p - flank * half, Palette.WOOD, 3.0)
	var twist := tail.lerp(mouth, 0.48)
	var along := dir * half * 0.95
	var across := flank * half * 0.72
	draw_line(twist - along + across, twist - across * 0.15, Palette.BEAM_RED, 2.5)
	draw_line(twist - across * 0.15, twist + along - across, Palette.BEAM_BLUE, 2.5)

func _draw_lintel(at: Vector2i) -> void:
	# A flat stone bar with a gap under it. Not the weir's gate, spout, or
	# twist mark. The bar does not turn: a lintel has no facing.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var stone := Palette.WOOD if flooded else Palette.WOOD_DARK
	var edge := Palette.PILE_EDGE if flooded else Palette.WOOD
	var bar := Rect2(center + Vector2(-cell * 0.36, -cell * 0.30), Vector2(cell * 0.72, cell * 0.14))
	draw_rect(bar, stone)
	draw_rect(bar, edge, false, 2.0)
	draw_line(bar.position + Vector2(5, 3), bar.position + Vector2(bar.size.x - 5, 3), Palette.LANTERN_HOT, 1.5)
	var jamb_w := cell * 0.12
	var gap_top := bar.end.y + cell * 0.06
	var gap_bot := center.y + cell * 0.32
	var jamb_h := maxf(gap_bot - gap_top, 8.0)
	var left := Rect2(Vector2(bar.position.x, gap_top), Vector2(jamb_w, jamb_h))
	var right := Rect2(Vector2(bar.end.x - jamb_w, gap_top), Vector2(jamb_w, jamb_h))
	draw_rect(left, stone)
	draw_rect(right, stone)
	draw_rect(left, edge, false, 1.5)
	draw_rect(right, edge, false, 1.5)

func _draw_mullion(at: Vector2i) -> void:
	# A vertical stone bar. Not the lintel's horizontal bar, and not a shutter slat.
	# The bar does not turn: a mullion has no facing.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var stone := Palette.WOOD if flooded else Palette.WOOD_DARK
	var edge := Palette.PILE_EDGE if flooded else Palette.WOOD
	var cap_w := cell * 0.30
	var cap_h := cell * 0.10
	var shaft_w := cell * 0.16
	var top := center.y - cell * 0.38
	var bot := center.y + cell * 0.38
	var top_cap := Rect2(Vector2(center.x - cap_w * 0.5, top), Vector2(cap_w, cap_h))
	var bot_cap := Rect2(Vector2(center.x - cap_w * 0.5, bot - cap_h), Vector2(cap_w, cap_h))
	var shaft := Rect2(Vector2(center.x - shaft_w * 0.5, top_cap.end.y), Vector2(shaft_w, bot_cap.position.y - top_cap.end.y))
	draw_rect(top_cap, stone)
	draw_rect(bot_cap, stone)
	draw_rect(shaft, stone)
	draw_rect(top_cap, edge, false, 1.5)
	draw_rect(bot_cap, edge, false, 1.5)
	draw_rect(shaft, edge, false, 2.0)
	draw_line(Vector2(center.x, shaft.position.y + 4.0), Vector2(center.x, shaft.end.y - 4.0), Palette.LANTERN_HOT, 1.5)

func _draw_transom(at: Vector2i) -> void:
	# A pale horizontal bar with a dark center stroke. Not the lintel's solid
	# stone bar, and not the mullion's vertical bar. The bar does not turn:
	# a transom has no facing.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var pale := Palette.GLASS
	pale.a = 0.55 if flooded else 0.96
	var bar := Rect2(center + Vector2(-cell * 0.42, -cell * 0.11), Vector2(cell * 0.84, cell * 0.22))
	draw_rect(bar, pale)
	draw_rect(bar, Palette.FOAM if flooded else Palette.GLASS_EDGE, false, 2.0)
	draw_line(Vector2(bar.position.x + 6.0, center.y), Vector2(bar.end.x - 6.0, center.y), Palette.GATE_IRON, 3.0)

func _draw_casement(at: Vector2i, rot: int) -> void:
	# A pale hinged leaf. The dark hinge sits on the facing edge and moves
	# when the piece is rotated. The leaf has no center stroke, so it is not
	# the transom's thin bar, and it is not the mullion's vertical shaft.
	var center := _center(at)
	var facing := Tracer.casement_facing(rot)
	var dir := _dir_vec(facing)
	var flank := Vector2(-dir.y, dir.x)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var pale := Palette.GLASS
	pale.a = 0.42 if flooded else 0.96
	var half_along := cell * 0.28
	var half_across := cell * 0.20
	var mid := center - dir * cell * 0.06
	var back := mid - dir * half_along
	var front := mid + dir * half_along
	var leaf := PackedVector2Array([
		back - flank * half_across,
		back + flank * half_across,
		front + flank * half_across,
		front - flank * half_across,
	])
	draw_colored_polygon(leaf, pale)
	var rim := leaf.duplicate()
	rim.append(leaf[0])
	draw_polyline(rim, Palette.FOAM if flooded else Palette.GLASS_EDGE, 2.0)
	var hinge_a := front - flank * (half_across + cell * 0.04)
	var hinge_b := front + flank * (half_across + cell * 0.04)
	draw_line(hinge_a, hinge_b, Palette.GATE_IRON, 6.0)
	draw_circle(hinge_a, 4.2, Palette.WOOD_DARK)
	draw_circle(hinge_b, 4.2, Palette.WOOD_DARK)
	draw_circle(hinge_a.lerp(hinge_b, 0.5), 3.2, Palette.GATE_IRON)

func _draw_jamb(at: Vector2i, rot: int) -> void:
	# Two dark posts on the edges of the open axis, with a pale gap between
	# them. North or south puts the posts on the north and south edges. East
	# or west puts them on the east and west edges. Not one hinge, not one
	# bar, and not one shaft.
	var center := _center(at)
	var facing := Tracer.jamb_facing(rot)
	var north_south := facing == "N" or facing == "S"
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var post := Palette.WOOD_DARK if not flooded else Palette.WOOD
	var edge := Palette.PILE_EDGE if not flooded else Palette.FOAM
	var gap := Palette.GLASS
	gap.a = 0.42 if flooded else 0.96
	if north_south:
		var post_w := cell * 0.70
		var post_h := cell * 0.13
		var north := Rect2(center + Vector2(-post_w * 0.5, -cell * 0.42), Vector2(post_w, post_h))
		var south := Rect2(center + Vector2(-post_w * 0.5, cell * 0.42 - post_h), Vector2(post_w, post_h))
		var opening := Rect2(center + Vector2(-cell * 0.11, -cell * 0.24), Vector2(cell * 0.22, cell * 0.48))
		draw_rect(opening, gap)
		draw_rect(opening, Palette.GLASS_EDGE, false, 1.5)
		draw_rect(north, post)
		draw_rect(south, post)
		draw_rect(north, edge, false, 2.0)
		draw_rect(south, edge, false, 2.0)
	else:
		var post_w := cell * 0.13
		var post_h := cell * 0.70
		var west := Rect2(center + Vector2(-cell * 0.42, -post_h * 0.5), Vector2(post_w, post_h))
		var east := Rect2(center + Vector2(cell * 0.42 - post_w, -post_h * 0.5), Vector2(post_w, post_h))
		var opening := Rect2(center + Vector2(-cell * 0.24, -cell * 0.11), Vector2(cell * 0.48, cell * 0.22))
		draw_rect(opening, gap)
		draw_rect(opening, Palette.GLASS_EDGE, false, 1.5)
		draw_rect(west, post)
		draw_rect(east, post)
		draw_rect(west, edge, false, 2.0)
		draw_rect(east, edge, false, 2.0)

func _draw_astragal(at: Vector2i, rot: int) -> void:
	# Two dark posts on the facing edge and the clockwise edge, with a pale
	# corner between them. A north astragal puts the posts on the north and
	# east edges. Not the jamb's two opposite posts, not the casement's single
	# hinge, not the transom's one horizontal bar, and not the mullion's one
	# vertical shaft.
	var center := _center(at)
	var facing := Tracer.astragal_facing(rot)
	var clock := Tracer.rotate_dir(facing, 1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var post := Palette.GATE_IRON if not flooded else Palette.WOOD
	var edge := Palette.WOOD_DARK if not flooded else Palette.FOAM
	var gap := Palette.GLASS
	gap.a = 0.5 if flooded else 0.98
	var sx := 1.0 if facing == "E" or clock == "E" else -1.0
	var sy := 1.0 if facing == "S" or clock == "S" else -1.0
	var reach := cell * 0.40
	var thick := cell * 0.15
	var pocket := cell * 0.24
	var corner_x := center.x + sx * reach
	var corner_y := center.y + sy * reach
	var pale_x := corner_x - (pocket if sx > 0.0 else 0.0)
	var pale_y := corner_y - (pocket if sy > 0.0 else 0.0)
	var pale := Rect2(Vector2(pale_x, pale_y), Vector2(pocket, pocket))
	draw_rect(pale, gap)
	draw_rect(pale, Palette.GLASS_EDGE, false, 2.0)
	var face_post := _astragal_post(center, facing, sx, sy, reach, thick, pocket)
	var clock_post := _astragal_post(center, clock, sx, sy, reach, thick, pocket)
	draw_rect(face_post, post)
	draw_rect(clock_post, post)
	draw_rect(face_post, edge, false, 2.0)
	draw_rect(clock_post, edge, false, 2.0)

func _draw_scotia(at: Vector2i, rot: int) -> void:
	# Two dark posts on the facing edge and the counterclockwise edge, with a
	# pale cove between them. A north scotia puts the posts on the north and
	# west edges. The cove is a quarter-round of pale wood, not the astragal's
	# square glass pocket, and the posts are dark timber rather than iron bars.
	var center := _center(at)
	var facing := Tracer.scotia_facing(rot)
	var back := Tracer.rotate_dir(facing, -1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var post := Palette.WOOD_DARK if not flooded else Palette.WOOD
	var edge := Palette.PILE if not flooded else Palette.FOAM
	var cove := Palette.GATE
	cove.a = 0.55 if flooded else 0.98
	var sx := 1.0 if facing == "E" or back == "E" else -1.0
	var sy := 1.0 if facing == "S" or back == "S" else -1.0
	var reach := cell * 0.42
	var thick := cell * 0.18
	var pocket := cell * 0.28
	var corner := Vector2(center.x + sx * reach, center.y + sy * reach)
	var into := Vector2(-sx, -sy)
	var cove_poly := PackedVector2Array()
	cove_poly.append(corner)
	var steps := 8
	for i in steps + 1:
		var t := float(i) / float(steps) * PI * 0.5
		cove_poly.append(corner + Vector2(into.x * cos(t), into.y * sin(t)) * pocket)
	draw_colored_polygon(cove_poly, cove)
	var groove := PackedVector2Array()
	for i in steps + 1:
		var t := float(i) / float(steps) * PI * 0.5
		groove.append(corner + Vector2(into.x * cos(t), into.y * sin(t)) * pocket * 0.62)
	draw_polyline(groove, Palette.WOOD_DARK if not flooded else Palette.FOAM, 2.0)
	var face_post := _scotia_post(center, facing, sx, sy, reach, thick, pocket)
	var back_post := _scotia_post(center, back, sx, sy, reach, thick, pocket)
	draw_rect(face_post, post)
	draw_rect(back_post, post)
	draw_rect(face_post, edge, false, 2.5)
	draw_rect(back_post, edge, false, 2.5)
	_scotia_fillet(face_post, facing, flooded)
	_scotia_fillet(back_post, back, flooded)

func _draw_torus(at: Vector2i, rot: int) -> void:
	# Two rounded beads on the opposite edge and the clockwise edge, with a
	# pale gap between them. A north torus puts the beads on the south and
	# east edges. The beads are round and pale. They are not the scotia's two
	# dark posts, and they are not the astragal's iron bars.
	var center := _center(at)
	var facing := Tracer.torus_facing(rot)
	var opposite := Tracer.rotate_dir(facing, 2)
	var clock := Tracer.rotate_dir(facing, 1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var sx := 1.0 if opposite == "E" or clock == "E" else -1.0
	var sy := 1.0 if opposite == "S" or clock == "S" else -1.0
	var bead_r := cell * 0.115
	var along := cell * 0.05
	var edge := cell * 0.34
	var opp_at := center + Vector2(sx * along, sy * edge)
	var clock_at := center + Vector2(sx * edge, sy * along)
	var gap_at := (opp_at + clock_at) * 0.5
	var gap := Palette.GLASS
	gap.a = 0.42 if flooded else 0.98
	draw_circle(gap_at, cell * 0.075, gap)
	draw_arc(gap_at, cell * 0.075, 0.0, TAU, 16, Palette.GLASS_EDGE, 1.5)
	var bead := Palette.GATE if not flooded else Palette.WOOD
	var rim := Palette.LANTERN if not flooded else Palette.FOAM
	var highlight := Color(1, 1, 1, 0.28 if flooded else 0.72)
	for bead_at in [opp_at, clock_at]:
		draw_circle(bead_at, bead_r, bead)
		draw_arc(bead_at, bead_r, 0.0, TAU, 20, rim, 2.5)
		draw_circle(bead_at + Vector2(-bead_r * 0.28, -bead_r * 0.28), bead_r * 0.32, highlight)

func _draw_ogee(at: Vector2i, rot: int) -> void:
	# A pale S-curve on the opposite edge and the counterclockwise edge.
	# A north ogee puts the curve on the south and west edges. The curve is
	# an S of pale glass. It is not the torus's round beads, and it is not
	# the scotia's two dark posts.
	var center := _center(at)
	var facing := Tracer.ogee_facing(rot)
	var opposite := Tracer.rotate_dir(facing, 2)
	var back := Tracer.rotate_dir(facing, -1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var curve := Palette.GLASS if not flooded else Palette.FOAM
	var shade := Palette.TIDE if not flooded else Palette.WOOD
	_ogee_curve(center, opposite, curve, shade)
	_ogee_curve(center, back, curve, shade)

func _ogee_curve(center: Vector2, dir: String, curve: Color, shade: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := cell * 0.36
	var amp := cell * 0.11
	var half := cell * 0.28
	var origin := center + outward * edge - along * half
	var steps := 16
	var spine := PackedVector2Array()
	var inner := PackedVector2Array()
	for i in steps + 1:
		var t := float(i) / float(steps)
		var bow := sin(t * TAU)
		var at := origin + along * (half * 2.0 * t) + outward * (amp * bow)
		spine.append(at)
		inner.append(at - outward * (cell * 0.035))
	draw_polyline(spine, curve, 3.5)
	draw_polyline(inner, shade, 1.75)

func _draw_ovolo(at: Vector2i, rot: int) -> void:
	# A pale convex bow on every open edge. A north ovolo bows on the east,
	# south, and west edges. Each bow is one quarter-round hump. It is not
	# the torus beads, not the scotia posts, and not the ogee S-curve.
	var center := _center(at)
	var facing := Tracer.ovolo_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var bow := Palette.GLASS if not flooded else Palette.FOAM
	var shade := Palette.TIDE if not flooded else Palette.WOOD
	for dir in ["N", "E", "S", "W"]:
		if dir == facing:
			continue
		_ovolo_bow(center, dir, bow, shade)

func _ovolo_bow(center: Vector2, dir: String, bow: Color, shade: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := cell * 0.34
	var rise := cell * 0.13
	var half := cell * 0.24
	var origin := center + outward * edge - along * half
	var steps := 12
	var spine := PackedVector2Array()
	var inner := PackedVector2Array()
	for i in steps + 1:
		var t := float(i) / float(steps)
		var hump := sin(t * PI)
		var bow_at := origin + along * (half * 2.0 * t) + outward * (rise * hump)
		spine.append(bow_at)
		inner.append(bow_at - outward * (cell * 0.04))
	draw_polyline(spine, bow, 4.0)
	draw_polyline(inner, shade, 1.6)

func _draw_cavetto(at: Vector2i, rot: int) -> void:
	# A pale inward notch on every open edge. A north cavetto notches the
	# north, east, and west edges. The notch is a V cut into the glass. It is
	# not the torus beads, not the scotia posts, not the ogee S-curve, and
	# not the ovolo bow.
	var center := _center(at)
	var facing := Tracer.cavetto_facing(rot)
	var stopped := Tracer.rotate_dir(facing, 2)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var notch := Palette.GLASS if not flooded else Palette.FOAM
	var shade := Palette.WOOD_DARK if not flooded else Palette.WOOD
	for dir in ["N", "E", "S", "W"]:
		if dir == stopped:
			continue
		_cavetto_notch(center, dir, notch, shade)

func _cavetto_notch(center: Vector2, dir: String, notch: Color, shade: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := cell * 0.36
	var depth := cell * 0.18
	var half := cell * 0.20
	var mouth := center + outward * edge
	var left := mouth - along * half
	var right := mouth + along * half
	var tip := mouth - outward * depth
	var fill := PackedVector2Array([left, tip, right])
	draw_colored_polygon(fill, notch)
	draw_polyline(PackedVector2Array([left, tip, right]), shade, 2.2)

func _draw_fillet(at: Vector2i, rot: int) -> void:
	# A thin pale flat band on the one passing edge. A north fillet bands the
	# south edge. The band is a straight rectangle. It is not the cavetto
	# notch, not the ovolo bow, and not the ogee S-curve.
	var center := _center(at)
	var passing := Tracer.rotate_dir(Tracer.fillet_facing(rot), 2)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var band := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	_fillet_band(center, passing, band)

func _fillet_band(center: Vector2, dir: String, band: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := cell * 0.34
	var thick := cell * 0.07
	var half := cell * 0.26
	var outer := center + outward * edge
	var inner := outer - outward * thick
	var rect := PackedVector2Array([
		outer - along * half,
		outer + along * half,
		inner + along * half,
		inner - along * half,
	])
	draw_colored_polygon(rect, band)

func _draw_corona(at: Vector2i, rot: int) -> void:
	# A thin pale shelf on each passing edge. A north corona shelves the east
	# and west edges. Each shelf is a flat ledge. It is not the fillet's
	# single band and not the cavetto's inward V-notch.
	var center := _center(at)
	var facing := Tracer.corona_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var shelf := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lip := Palette.GLASS if not flooded else Palette.TIDE
	for turn in [1, -1]:
		_corona_shelf(center, Tracer.rotate_dir(facing, turn), shelf, lip)

func _corona_shelf(center: Vector2, dir: String, shelf: Color, lip: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := cell * 0.40
	var thick := cell * 0.05
	var half := cell * 0.32
	var outer := center + outward * edge
	var inner := outer - outward * thick
	var rect := PackedVector2Array([
		outer - along * half,
		outer + along * half,
		inner + along * half,
		inner - along * half,
	])
	draw_colored_polygon(rect, shelf)
	draw_line(inner - along * half, inner + along * half, lip, 1.4)

func _draw_bead(at: Vector2i, rot: int) -> void:
	# One small square pip on the single clockwise edge. A north bead marks
	# the east edge. The pip is square. It is not the torus's two round beads,
	# not the fillet's band, and not the corona's two shelves.
	var center := _center(at)
	var passing := Tracer.rotate_dir(Tracer.bead_facing(rot), 1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var pip := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.DOWN
	match passing:
		"N":
			outward = Vector2.UP
		"S":
			outward = Vector2.DOWN
		"E":
			outward = Vector2.RIGHT
		_:
			outward = Vector2.LEFT
	var half := cell * 0.07
	var spot := center + outward * cell * 0.34
	var rect := Rect2(spot - Vector2(half, half), Vector2(half * 2.0, half * 2.0))
	draw_rect(rect, pip)

func _draw_quirk(at: Vector2i, rot: int) -> void:
	# One small pale diamond on the single counterclockwise edge. A north quirk
	# marks the west edge. The mark is a diamond. It is not the bead's square
	# pip, not the fillet's band, and not the corona's two shelves.
	var center := _center(at)
	var passing := Tracer.rotate_dir(Tracer.quirk_facing(rot), -1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var pip := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.LEFT
	match passing:
		"N":
			outward = Vector2.UP
		"S":
			outward = Vector2.DOWN
		"E":
			outward = Vector2.RIGHT
		_:
			outward = Vector2.LEFT
	var half := cell * 0.08
	var spot := center + outward * cell * 0.34
	var diamond := PackedVector2Array([
		spot + Vector2(0, -half),
		spot + Vector2(half, 0),
		spot + Vector2(0, half),
		spot + Vector2(-half, 0),
	])
	draw_colored_polygon(diamond, pip)

func _draw_cyma(at: Vector2i, rot: int) -> void:
	# A short pale wave on the facing edge. A north cyma marks the north edge.
	# The wave is not the quirk's diamond and not the bead's square pip.
	var center := _center(at)
	var passing := Tracer.cyma_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var wave := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.UP
	var along := Vector2.RIGHT
	match passing:
		"N":
			outward = Vector2.UP
			along = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
			along = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			along = Vector2.DOWN
		_:
			outward = Vector2.LEFT
			along = Vector2.DOWN
	var half := cell * 0.16
	var spot := center + outward * cell * 0.30
	var left := spot - along * half + outward * cell * 0.06
	var mid := spot - outward * cell * 0.05
	var right := spot + along * half + outward * cell * 0.06
	draw_line(left, mid, wave, 2.2)
	draw_line(mid, right, wave, 2.2)

func _draw_fascia(at: Vector2i, rot: int) -> void:
	# Two short pale ticks on the stopped clockwise edge. A north fascia marks
	# the east edge. The ticks are not the cyma's wave and not the fillet's band.
	var center := _center(at)
	var stopped := Tracer.rotate_dir(Tracer.fascia_facing(rot), 1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.RIGHT
	var along := Vector2.DOWN
	match stopped:
		"N":
			outward = Vector2.UP
			along = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
			along = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			along = Vector2.DOWN
		_:
			outward = Vector2.LEFT
			along = Vector2.DOWN
	var spot := center + outward * cell * 0.32
	var gap := cell * 0.05
	var reach := cell * 0.11
	draw_line(spot - along * (gap + reach), spot - along * gap, mark, 2.4)
	draw_line(spot + along * gap, spot + along * (gap + reach), mark, 2.4)

func _draw_soffit(at: Vector2i, rot: int) -> void:
	# One short pale bar on the stopped counterclockwise edge. A north soffit
	# marks the west edge. The bar is not the fascia's two ticks.
	var center := _center(at)
	var stopped := Tracer.rotate_dir(Tracer.soffit_facing(rot), -1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.LEFT
	var along := Vector2.DOWN
	match stopped:
		"N":
			outward = Vector2.UP
			along = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
			along = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			along = Vector2.DOWN
		_:
			outward = Vector2.LEFT
			along = Vector2.DOWN
	var spot := center + outward * cell * 0.30
	var half := cell * 0.14
	draw_line(spot - along * half, spot + along * half, mark, 3.2)

func _draw_drip(at: Vector2i, rot: int) -> void:
	# A pale drop on the dry-stopped edge, which is the edge that opens under
	# water. A north drip marks the west edge. The drop is not the soffit's bar.
	var center := _center(at)
	var marked := Tracer.rotate_dir(Tracer.drip_facing(rot), -1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var drop := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.LEFT
	match marked:
		"N":
			outward = Vector2.UP
		"S":
			outward = Vector2.DOWN
		"E":
			outward = Vector2.RIGHT
		_:
			outward = Vector2.LEFT
	var spot := center + outward * cell * 0.30
	draw_circle(spot, cell * 0.07, drop)

func _draw_beak(at: Vector2i, rot: int) -> void:
	# A pale point on the dry-stopped clockwise edge, which opens under water.
	# A north beak marks the east edge. The point is not the drip's circle.
	var center := _center(at)
	var marked := Tracer.rotate_dir(Tracer.beak_facing(rot), 1)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var tip := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.RIGHT
	var along := Vector2.DOWN
	match marked:
		"N":
			outward = Vector2.UP
			along = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
			along = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			along = Vector2.DOWN
		_:
			outward = Vector2.LEFT
			along = Vector2.DOWN
	var nose := center + outward * cell * 0.34
	var base := center + outward * cell * 0.18
	draw_colored_polygon(PackedVector2Array([
		nose,
		base + along * cell * 0.08,
		base - along * cell * 0.08,
	]), tip)

func _draw_hood(at: Vector2i, rot: int) -> void:
	# A wide pale cap on the facing edge, the edge that opens under water.
	# A north hood caps the north edge. The cap is not the beak's point and
	# not the ovolo's bow.
	var center := _center(at)
	var marked := Tracer.hood_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var cap := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.UP
	var along := Vector2.RIGHT
	match marked:
		"N":
			outward = Vector2.UP
			along = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
			along = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			along = Vector2.DOWN
		_:
			outward = Vector2.LEFT
			along = Vector2.DOWN
	var brim := center + outward * cell * 0.22
	var eave := center + outward * cell * 0.34
	var half := cell * 0.22
	var lip := cell * 0.12
	draw_colored_polygon(PackedVector2Array([
		brim - along * half,
		brim + along * half,
		eave + along * lip,
		eave - along * lip,
	]), cap)

func _draw_throat(at: Vector2i, rot: int) -> void:
	# Two pale posts with a gap on the opposite edge, the edge that opens
	# under water. A north throat marks the south edge. The gap is not the
	# hood's cap and not the beak's point.
	var center := _center(at)
	var marked := Tracer.rotate_dir(Tracer.throat_facing(rot), 2)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var post := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.DOWN
	var along := Vector2.RIGHT
	match marked:
		"N":
			outward = Vector2.UP
			along = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
			along = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			along = Vector2.DOWN
		_:
			outward = Vector2.LEFT
			along = Vector2.DOWN
	var edge := center + outward * cell * 0.30
	var inner := center + outward * cell * 0.16
	var gap := cell * 0.06
	var reach := cell * 0.18
	draw_colored_polygon(PackedVector2Array([
		inner + along * gap,
		inner + along * reach,
		edge + along * reach,
		edge + along * gap,
	]), post)
	draw_colored_polygon(PackedVector2Array([
		inner - along * gap,
		inner - along * reach,
		edge - along * reach,
		edge - along * gap,
	]), post)

func _draw_larmier(at: Vector2i, rot: int) -> void:
	# A short pale cap on the facing and on the opposite. A north larmier marks
	# the north edge and the south edge. The caps are not the corona's side
	# shelves and not the throat's gap.
	var center := _center(at)
	var facing := Tracer.larmier_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var cap := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	for turn in [0, 2]:
		var marked := Tracer.rotate_dir(facing, turn)
		var outward := Vector2.UP
		var along := Vector2.RIGHT
		match marked:
			"N":
				outward = Vector2.UP
				along = Vector2.RIGHT
			"S":
				outward = Vector2.DOWN
				along = Vector2.RIGHT
			"E":
				outward = Vector2.RIGHT
				along = Vector2.DOWN
			_:
				outward = Vector2.LEFT
				along = Vector2.DOWN
		var brim := center + outward * cell * 0.28
		var eave := center + outward * cell * 0.38
		var half := cell * 0.10
		var lip := cell * 0.05
		draw_colored_polygon(PackedVector2Array([
			brim - along * half,
			brim + along * half,
			eave + along * lip,
			eave - along * lip,
		]), cap)

func _draw_cill(at: Vector2i, rot: int) -> void:
	# A pale bar along the dry-stopped axis. A north cill bars east and west.
	# The bar is not the larmier's end caps and not the corona's side shelves.
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var bar := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var along_dir := Tracer.rotate_dir(Tracer.cill_facing(rot), 1)
	var along := Vector2.RIGHT if along_dir == "E" or along_dir == "W" else Vector2.DOWN
	var half := cell * 0.32
	var thick := cell * 0.08
	draw_colored_polygon(PackedVector2Array([
		center - along * half - along.orthogonal() * thick,
		center + along * half - along.orthogonal() * thick,
		center + along * half + along.orthogonal() * thick,
		center - along * half + along.orthogonal() * thick,
	]), bar)

func _draw_threshold(at: Vector2i, rot: int) -> void:
	# A low broken step on the opposite edge, the dry pass. A north threshold
	# steps the south edge. The gap in the step is not the fillet's solid band
	# and not the throat's two posts.
	var center := _center(at)
	var passing := Tracer.rotate_dir(Tracer.threshold_facing(rot), 2)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var step := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match passing:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := center + outward * cell * 0.36
	var inner := center + outward * cell * 0.18
	var gap := cell * 0.05
	var reach := cell * 0.16
	draw_colored_polygon(PackedVector2Array([
		inner + along * gap,
		inner + along * reach,
		edge + along * reach,
		edge + along * gap,
	]), step)
	draw_colored_polygon(PackedVector2Array([
		inner - along * gap,
		inner - along * reach,
		edge - along * reach,
		edge - along * gap,
	]), step)

func _draw_impost(at: Vector2i, rot: int) -> void:
	# A keystone on the facing edge, the dry pass. A north impost caps the
	# north edge. The cap is wider than the cyma's wave and is not the
	# threshold's broken step.
	var center := _center(at)
	var passing := Tracer.impost_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var stone := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var along := Vector2.RIGHT
	var outward := Vector2.UP
	match passing:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var outer := center + outward * cell * 0.38
	var inner := center + outward * cell * 0.16
	var wide := cell * 0.18
	var narrow := cell * 0.08
	draw_colored_polygon(PackedVector2Array([
		inner + along * narrow,
		inner - along * narrow,
		outer - along * wide,
		outer + along * wide,
	]), stone)

func _draw_architrave(at: Vector2i, rot: int) -> void:
	# Two short posts on the perpendicular edges, the dry pass, and a cap on
	# the facing. A north architrave posts the east and west edges. The posts
	# are narrower than the corona's shelves.
	var center := _center(at)
	var facing := Tracer.architrave_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	for turn in [1, -1]:
		_architrave_post(center, Tracer.rotate_dir(facing, turn), mark)
	_architrave_cap(center, facing, mark)

func _architrave_post(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var edge := center + outward * cell * 0.34
	var inner := center + outward * cell * 0.18
	var half := cell * 0.07
	draw_colored_polygon(PackedVector2Array([
		inner - along * half,
		inner + along * half,
		edge + along * half,
		edge - along * half,
	]), mark)

func _architrave_cap(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.UP
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var tip := center + outward * cell * 0.22
	var base := center + outward * cell * 0.08
	draw_colored_polygon(PackedVector2Array([
		base - along * cell * 0.05,
		base + along * cell * 0.05,
		tip,
	]), mark)

func _draw_archivolt(at: Vector2i, rot: int) -> void:
	# A curved band on the facing, the dry stop, and an open notch on each
	# perpendicular edge, the flood pass. A north archivolt arches the north
	# edge and notches east and west. The band is curved. It is not the
	# architrave's two posts and not the corona's two shelves.
	var center := _center(at)
	var facing := Tracer.archivolt_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	_archivolt_arch(center, facing, mark)
	for turn in [1, -1]:
		_archivolt_notch(center, Tracer.rotate_dir(facing, turn), mark)

func _archivolt_arch(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.UP
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var outer := PackedVector2Array()
	var inner := PackedVector2Array()
	for i in 7:
		var ang := lerpf(-PI * 0.5, PI * 0.5, float(i) / 6.0)
		var side := along * sin(ang) + outward * cos(ang)
		outer.append(center + side * cell * 0.40)
		inner.append(center + side * cell * 0.26)
	for i in 6:
		draw_colored_polygon(PackedVector2Array([outer[i], outer[i + 1], inner[i + 1], inner[i]]), mark)

func _archivolt_notch(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var tip := center + outward * cell * 0.34
	var base := center + outward * cell * 0.14
	draw_line(base - along * cell * 0.10, tip, mark, 2.0)
	draw_line(base + along * cell * 0.10, tip, mark, 2.0)

func _draw_abacus(at: Vector2i, rot: int) -> void:
	# A flat square slab, the capital's abacus, with a peg on the facing.
	# A north abacus lays the slab across the upper half and pegs the north
	# edge. The slab is square-ended. It is not the archivolt's arch and not
	# the architrave's two posts.
	var center := _center(at)
	var facing := Tracer.abacus_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	_abacus_slab(center, facing, mark)
	_abacus_peg(center, facing, mark)

func _abacus_slab(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.UP
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var outer := center + outward * cell * 0.34
	var inner := center + outward * cell * 0.08
	var half := cell * 0.36
	draw_colored_polygon(PackedVector2Array([
		inner - along * half,
		inner + along * half,
		outer + along * half,
		outer - along * half,
	]), mark)

func _abacus_peg(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.UP
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var tip := center + outward * cell * 0.42
	var base := center + outward * cell * 0.30
	var half := cell * 0.07
	draw_colored_polygon(PackedVector2Array([
		base - along * half,
		base + along * half,
		tip + along * half,
		tip - along * half,
	]), mark)

func _draw_rebate(at: Vector2i, rot: int) -> void:
	# A rectangular recess open on the opposite edge. A north rebate leaves
	# the south side open. It is not the abacus slab and not the archivolt arch.
	var center := _center(at)
	var facing := Tracer.rebate_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var gap := "S"
	match facing:
		"N":
			gap = "S"
		"S":
			gap = "N"
		"E":
			gap = "W"
		_:
			gap = "E"
	_rebate_channel(center, gap, mark)

func _rebate_channel(center: Vector2, gap: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.DOWN
	match gap:
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"W":
			along = Vector2.DOWN
			outward = Vector2.LEFT
		_:
			along = Vector2.DOWN
			outward = Vector2.RIGHT
	var half := cell * 0.34
	var thick := cell * 0.08
	var back := center - outward * cell * 0.28
	var side := cell * 0.28
	draw_colored_polygon(PackedVector2Array([
		back - along * half,
		back + along * half,
		back + along * half - outward * thick,
		back - along * half - outward * thick,
	]), mark)
	var cheek := center + outward * cell * 0.16
	draw_colored_polygon(PackedVector2Array([
		back - along * half,
		back - along * half + along * thick,
		cheek - along * side + along * thick,
		cheek - along * side,
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		back + along * half,
		back + along * half - along * thick,
		cheek + along * side - along * thick,
		cheek + along * side,
	]), mark)

func _draw_echinus(at: Vector2i, rot: int) -> void:
	# A convex quarter-round under the capital, bulging toward the facing,
	# with a tick on the clockwise edge. It is not the rebate's open channel.
	var center := _center(at)
	var facing := Tracer.echinus_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	_echinus_bulge(center, facing, mark)
	_echinus_tick(center, facing, mark)

func _echinus_bulge(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	var outward := Vector2.UP
	match dir:
		"N":
			along = Vector2.RIGHT
			outward = Vector2.UP
		"S":
			along = Vector2.RIGHT
			outward = Vector2.DOWN
		"E":
			along = Vector2.DOWN
			outward = Vector2.RIGHT
		_:
			along = Vector2.DOWN
			outward = Vector2.LEFT
	var root := center - outward * cell * 0.06
	var crown := center + outward * cell * 0.36
	var hip := cell * 0.30
	draw_colored_polygon(PackedVector2Array([
		root - along * hip,
		root + along * hip,
		root + along * hip * 0.55 + outward * cell * 0.22,
		crown,
		root - along * hip * 0.55 + outward * cell * 0.22,
	]), mark)

func _echinus_tick(center: Vector2, dir: String, mark: Color) -> void:
	var clock := Vector2.RIGHT
	match dir:
		"N":
			clock = Vector2.RIGHT
		"E":
			clock = Vector2.DOWN
		"S":
			clock = Vector2.LEFT
		_:
			clock = Vector2.UP
	var inner := center + clock * cell * 0.18
	var outer := center + clock * cell * 0.40
	var half := cell * 0.06
	var across := Vector2(-clock.y, clock.x)
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_annulet(at: Vector2i, rot: int) -> void:
	# A small closed ring, with a tick on the counterclockwise edge. It is
	# not the echinus bulge and not the rebate's open channel.
	var center := _center(at)
	var facing := Tracer.annulet_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	_annulet_ring(center, mark)
	var counter := "W"
	match facing:
		"N":
			counter = "W"
		"E":
			counter = "N"
		"S":
			counter = "E"
		_:
			counter = "S"
	_annulet_tick(center, counter, mark)

func _annulet_ring(center: Vector2, mark: Color) -> void:
	var outer := cell * 0.34
	var inner := cell * 0.18
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-outer, -outer),
		center + Vector2(outer, -outer),
		center + Vector2(outer, -inner),
		center + Vector2(-outer, -inner),
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-outer, inner),
		center + Vector2(outer, inner),
		center + Vector2(outer, outer),
		center + Vector2(-outer, outer),
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-outer, -inner),
		center + Vector2(-inner, -inner),
		center + Vector2(-inner, inner),
		center + Vector2(-outer, inner),
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(inner, -inner),
		center + Vector2(outer, -inner),
		center + Vector2(outer, inner),
		center + Vector2(inner, inner),
	]), mark)

func _annulet_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.30
	var outer := center + outward * cell * 0.44
	var half := cell * 0.06
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_listel(at: Vector2i, rot: int) -> void:
	# A narrow band with ticks on the facing and the clockwise edge. It is
	# thinner than the annulet ring.
	var center := _center(at)
	var facing := Tracer.listel_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var clock := "E"
	match facing:
		"N":
			clock = "E"
		"E":
			clock = "S"
		"S":
			clock = "W"
		_:
			clock = "N"
	_listel_band(center, facing, mark)
	_listel_tick(center, facing, mark)
	_listel_tick(center, clock, mark)

func _listel_band(center: Vector2, dir: String, mark: Color) -> void:
	var along := Vector2.RIGHT
	match dir:
		"N", "S":
			along = Vector2.RIGHT
		_:
			along = Vector2.DOWN
	var half := cell * 0.36
	var thick := cell * 0.05
	var across := Vector2(-along.y, along.x)
	draw_colored_polygon(PackedVector2Array([
		center - along * half - across * thick,
		center + along * half - across * thick,
		center + along * half + across * thick,
		center - along * half + across * thick,
	]), mark)

func _listel_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.08
	var outer := center + outward * cell * 0.28
	var half := cell * 0.045
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_necking(at: Vector2i, rot: int) -> void:
	# A thin collar with ticks on the facing and the counterclockwise edge.
	# The collar stays square, unlike the listel's turning band.
	var center := _center(at)
	var facing := Tracer.necking_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var counter := "W"
	match facing:
		"N":
			counter = "W"
		"E":
			counter = "N"
		"S":
			counter = "E"
		_:
			counter = "S"
	var outer := cell * 0.34
	var inner := cell * 0.26
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-outer, -outer),
		center + Vector2(outer, -outer),
		center + Vector2(outer, -inner),
		center + Vector2(-outer, -inner),
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-outer, inner),
		center + Vector2(outer, inner),
		center + Vector2(outer, outer),
		center + Vector2(-outer, outer),
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-outer, -inner),
		center + Vector2(-inner, -inner),
		center + Vector2(-inner, inner),
		center + Vector2(-outer, inner),
	]), mark)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(inner, -inner),
		center + Vector2(outer, -inner),
		center + Vector2(outer, inner),
		center + Vector2(inner, inner),
	]), mark)
	_necking_tick(center, facing, mark)
	_necking_tick(center, counter, mark)

func _necking_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.36
	var outer := center + outward * cell * 0.48
	var half := cell * 0.04
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_taenia(at: Vector2i, rot: int) -> void:
	# A broad ribbon along the open axis, with a tick at each end. It is wider
	# than the listel band and is not the necking's closed collar.
	var center := _center(at)
	var facing := Tracer.taenia_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var along := Vector2.DOWN
	var other := "S"
	match facing:
		"N", "S":
			along = Vector2.DOWN
			other = "S" if facing == "N" else "N"
		_:
			along = Vector2.RIGHT
			other = "W" if facing == "E" else "E"
	var half := cell * 0.40
	var thick := cell * 0.11
	var across := Vector2(-along.y, along.x)
	draw_colored_polygon(PackedVector2Array([
		center - along * half - across * thick,
		center + along * half - across * thick,
		center + along * half + across * thick,
		center - along * half + across * thick,
	]), mark)
	_taenia_tick(center, facing, mark)
	_taenia_tick(center, other, mark)

func _taenia_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.42
	var outer := center + outward * cell * 0.50
	var half := cell * 0.07
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_baguette(at: Vector2i, rot: int) -> void:
	# A half-round bead with ticks on the three flooded headings and none on
	# the stopped opposite. It is rounder than the taenia ribbon.
	var center := _center(at)
	var facing := Tracer.baguette_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var stop := "S"
	match facing:
		"N":
			stop = "S"
		"E":
			stop = "W"
		"S":
			stop = "N"
		_:
			stop = "E"
	var radius := cell * 0.22
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(0, -radius),
		center + Vector2(radius * 0.7, -radius * 0.7),
		center + Vector2(radius, 0),
		center + Vector2(radius * 0.7, radius * 0.7),
		center + Vector2(0, radius),
		center + Vector2(-radius * 0.7, radius * 0.7),
		center + Vector2(-radius, 0),
		center + Vector2(-radius * 0.7, -radius * 0.7),
	]), mark)
	for dir in ["N", "E", "S", "W"]:
		if dir == stop:
			continue
		_baguette_tick(center, dir, mark)

func _baguette_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.26
	var outer := center + outward * cell * 0.42
	var half := cell * 0.035
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_reglet(at: Vector2i, rot: int) -> void:
	# A narrow flat fillet with ticks on the three flooded headings. It is
	# flatter than the baguette bead.
	var center := _center(at)
	var facing := Tracer.reglet_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var stop := "W"
	match facing:
		"N":
			stop = "W"
		"E":
			stop = "N"
		"S":
			stop = "E"
		_:
			stop = "S"
	var along := Vector2.RIGHT if facing == "N" or facing == "S" else Vector2.DOWN
	var half := cell * 0.34
	var thick := cell * 0.045
	var across := Vector2(-along.y, along.x)
	draw_colored_polygon(PackedVector2Array([
		center - along * half - across * thick,
		center + along * half - across * thick,
		center + along * half + across * thick,
		center - along * half + across * thick,
	]), mark)
	for dir in ["N", "E", "S", "W"]:
		if dir == stop:
			continue
		_reglet_tick(center, dir, mark)

func _reglet_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.10
	var outer := center + outward * cell * 0.30
	var half := cell * 0.03
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_billet(at: Vector2i, rot: int) -> void:
	# Three short bricks on the flooded headings and a gap on the stopped
	# clockwise heading. The bricks stay separate, unlike the reglet strip.
	var center := _center(at)
	var facing := Tracer.billet_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var stop := "E"
	match facing:
		"N":
			stop = "E"
		"E":
			stop = "S"
		"S":
			stop = "W"
		_:
			stop = "N"
	var brick := cell * 0.11
	draw_rect(Rect2(center - Vector2(brick, brick) * 0.45, Vector2(brick, brick) * 0.9), mark, true)
	for dir in ["N", "E", "S", "W"]:
		if dir == stop:
			continue
		_billet_brick(center, dir, mark)

func _billet_brick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var mid := center + outward * cell * 0.28
	var half_along := cell * 0.07
	var half_across := cell * 0.09
	draw_colored_polygon(PackedVector2Array([
		mid - outward * half_along - across * half_across,
		mid + outward * half_along - across * half_across,
		mid + outward * half_along + across * half_across,
		mid - outward * half_along + across * half_across,
	]), mark)

func _draw_reed(at: Vector2i, rot: int) -> void:
	# A slender stalk on the facing, with a rib on every heading once the row
	# is flooded. The ribs are thinner than the billet bricks.
	var center := _center(at)
	var facing := Tracer.reed_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.UP
	match facing:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var stalk := cell * 0.34
	var thin := cell * 0.025
	draw_colored_polygon(PackedVector2Array([
		center - outward * stalk - across * thin,
		center + outward * stalk - across * thin,
		center + outward * stalk + across * thin,
		center - outward * stalk + across * thin,
	]), mark)
	if not flooded:
		return
	for dir in ["N", "E", "S", "W"]:
		_reed_rib(center, dir, mark)

func _reed_rib(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.08
	var outer := center + outward * cell * 0.22
	var half := cell * 0.012
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_staff(at: Vector2i, rot: int) -> void:
	# A staff shaft with a knob, plus bars on the headings that pass. Dry, no
	# heading passes, so only the shaft shows. Flooded, the opposite and the
	# clockwise heading each carry a bar, thicker than a reed rib.
	var center := _center(at)
	var facing := Tracer.staff_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := Vector2.UP
	match facing:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var reach := cell * 0.30
	var thick := cell * 0.055
	draw_colored_polygon(PackedVector2Array([
		center - outward * reach - across * thick,
		center + outward * reach - across * thick,
		center + outward * reach + across * thick,
		center - outward * reach + across * thick,
	]), mark)
	var knob := center + outward * reach
	draw_colored_polygon(PackedVector2Array([
		knob + Vector2(-cell * 0.07, -cell * 0.07),
		knob + Vector2(cell * 0.07, -cell * 0.07),
		knob + Vector2(cell * 0.07, cell * 0.07),
		knob + Vector2(-cell * 0.07, cell * 0.07),
	]), mark)
	if not flooded:
		return
	_staff_bar(center, Tracer.rotate_dir(facing, 2), mark)
	_staff_bar(center, Tracer.rotate_dir(facing, 1), mark)

func _staff_bar(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.10
	var outer := center + outward * cell * 0.26
	var half := cell * 0.04
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _draw_thumb(at: Vector2i, rot: int) -> void:
	# A round pad on the facing. Flooded, a lobe sits on the opposite heading
	# and another on the counterclockwise heading. Dry, only the pad shows.
	var center := _center(at)
	var facing := Tracer.thumb_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := _thumb_vec(facing)
	var pad := center + outward * cell * 0.06
	draw_circle(pad, cell * 0.16, mark)
	draw_arc(pad, cell * 0.16, 0.0, TAU, 20, mark, 2.0, true)
	if not flooded:
		return
	_thumb_lobe(center, Tracer.rotate_dir(facing, 2), mark)
	_thumb_lobe(center, Tracer.rotate_dir(facing, -1), mark)

func _thumb_lobe(center: Vector2, dir: String, mark: Color) -> void:
	var outward := _thumb_vec(dir)
	var at := center + outward * cell * 0.24
	draw_circle(at, cell * 0.07, mark)

func _thumb_vec(dir: String) -> Vector2:
	match dir:
		"N":
			return Vector2.UP
		"E":
			return Vector2.RIGHT
		"S":
			return Vector2.DOWN
		_:
			return Vector2.LEFT

func _draw_roll(at: Vector2i, rot: int) -> void:
	# A barrel across the facing, with caps at both ends. Flooded, a spoke
	# sits on every heading except the facing.
	var center := _center(at)
	var facing := Tracer.roll_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var outward := _roll_vec(facing)
	var across := Vector2(-outward.y, outward.x)
	var half := cell * 0.22
	var thick := cell * 0.07
	draw_colored_polygon(PackedVector2Array([
		center - across * half - outward * thick,
		center + across * half - outward * thick,
		center + across * half + outward * thick,
		center - across * half + outward * thick,
	]), mark)
	draw_circle(center - across * half, cell * 0.09, mark)
	draw_circle(center + across * half, cell * 0.09, mark)
	if not flooded:
		return
	_roll_spoke(center, Tracer.rotate_dir(facing, 1), mark)
	_roll_spoke(center, Tracer.rotate_dir(facing, -1), mark)
	_roll_spoke(center, Tracer.rotate_dir(facing, 2), mark)

func _roll_spoke(center: Vector2, dir: String, mark: Color) -> void:
	var outward := _roll_vec(dir)
	var across := Vector2(-outward.y, outward.x)
	var inner := center + outward * cell * 0.12
	var outer := center + outward * cell * 0.28
	var half := cell * 0.018
	draw_colored_polygon(PackedVector2Array([
		inner - across * half,
		inner + across * half,
		outer + across * half,
		outer - across * half,
	]), mark)

func _roll_vec(dir: String) -> Vector2:
	match dir:
		"N":
			return Vector2.UP
		"E":
			return Vector2.RIGHT
		"S":
			return Vector2.DOWN
		_:
			return Vector2.LEFT

func _draw_gutta(at: Vector2i, rot: int) -> void:
	# A small drop on the facing while the row is dry. Flooded, the facing
	# drop is gone and a drop hangs on each perpendicular heading.
	var center := _center(at)
	var facing := Tracer.gutta_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if not flooded:
		_gutta_drop(center, facing, mark, cell * 0.11)
		return
	_gutta_drop(center, Tracer.rotate_dir(facing, 1), mark, cell * 0.08)
	_gutta_drop(center, Tracer.rotate_dir(facing, -1), mark, cell * 0.08)

func _gutta_drop(center: Vector2, dir: String, mark: Color, radius: float) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var at := center + outward * cell * 0.2
	draw_circle(at, radius, mark)
	draw_colored_polygon(PackedVector2Array([
		at - outward * radius * 0.2 + Vector2(-outward.y, outward.x) * radius * 0.55,
		at - outward * radius * 0.2 + Vector2(outward.y, -outward.x) * radius * 0.55,
		at + outward * radius * 1.15,
	]), mark)

func _draw_dentil(at: Vector2i, rot: int) -> void:
	# Small teeth on the open headings. Dry, one tooth on the opposite and one
	# on the counterclockwise side. Flooded, a tooth on the facing and one on
	# the opposite.
	var center := _center(at)
	var facing := Tracer.dentil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		_dentil_tooth(center, facing, mark)
		_dentil_tooth(center, Tracer.rotate_dir(facing, 2), mark)
		return
	_dentil_tooth(center, Tracer.rotate_dir(facing, 2), mark)
	_dentil_tooth(center, Tracer.rotate_dir(facing, -1), mark)

func _dentil_tooth(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	var side := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
			side = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			side = Vector2.DOWN
		"S":
			outward = Vector2.DOWN
			side = Vector2.RIGHT
		_:
			outward = Vector2.LEFT
			side = Vector2.DOWN
	var at := center + outward * cell * 0.16
	var half := cell * 0.07
	var reach := cell * 0.16
	draw_colored_polygon(PackedVector2Array([
		at - side * half,
		at + side * half,
		at + side * half + outward * reach,
		at - side * half + outward * reach,
	]), mark)

func _draw_cymatium(at: Vector2i, rot: int) -> void:
	# A wave on each open heading. Dry, one wave on the opposite and one on
	# the clockwise side. Flooded, a wave on the facing and one on the clockwise side.
	var center := _center(at)
	var facing := Tracer.cymatium_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		_cymatium_wave(center, facing, mark)
		_cymatium_wave(center, Tracer.rotate_dir(facing, 1), mark)
		return
	_cymatium_wave(center, Tracer.rotate_dir(facing, 2), mark)
	_cymatium_wave(center, Tracer.rotate_dir(facing, 1), mark)

func _cymatium_wave(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	var side := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
			side = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			side = Vector2.DOWN
		"S":
			outward = Vector2.DOWN
			side = Vector2.RIGHT
		_:
			outward = Vector2.LEFT
			side = Vector2.DOWN
	var at := center + outward * cell * 0.12
	var span := cell * 0.11
	var rise := cell * 0.08
	var pts := PackedVector2Array([
		at - side * span,
		at - side * span * 0.35 + outward * rise,
		at + side * span * 0.35 - outward * rise,
		at + side * span,
	])
	for i in pts.size() - 1:
		draw_line(pts[i], pts[i + 1], mark, 2.0)

func _draw_regula(at: Vector2i, rot: int) -> void:
	# A flat band on each open heading. Dry, one band on the opposite and one
	# on the clockwise side. Flooded, a band on the facing and one on the
	# counterclockwise side.
	var center := _center(at)
	var facing := Tracer.regula_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		_regula_band(center, facing, mark)
		_regula_band(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_regula_band(center, Tracer.rotate_dir(facing, 2), mark)
	_regula_band(center, Tracer.rotate_dir(facing, 1), mark)

func _regula_band(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	var side := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
			side = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			side = Vector2.DOWN
		"S":
			outward = Vector2.DOWN
			side = Vector2.RIGHT
		_:
			outward = Vector2.LEFT
			side = Vector2.DOWN
	var at := center + outward * cell * 0.16
	var span := cell * 0.16
	draw_line(at - side * span, at + side * span, mark, 4.0)

func _draw_apophyge(at: Vector2i, rot: int) -> void:
	# A concave curve on each open heading. Dry, one curve on the opposite and
	# one on the clockwise side. Flooded, a curve on the opposite and one on
	# the counterclockwise side.
	var center := _center(at)
	var facing := Tracer.apophyge_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		_apophyge_curve(center, Tracer.rotate_dir(facing, 2), mark)
		_apophyge_curve(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_apophyge_curve(center, Tracer.rotate_dir(facing, 2), mark)
	_apophyge_curve(center, Tracer.rotate_dir(facing, 1), mark)

func _apophyge_curve(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	var angle := PI * 0.5
	match dir:
		"N":
			outward = Vector2.UP
			angle = -PI * 0.5
		"E":
			outward = Vector2.RIGHT
			angle = 0.0
		"S":
			outward = Vector2.DOWN
			angle = PI * 0.5
		_:
			outward = Vector2.LEFT
			angle = PI
	var at := center + outward * cell * 0.18
	draw_arc(at, cell * 0.12, angle - 0.7, angle + 0.7, 8, mark, 2.0)

func _draw_plinth(at: Vector2i, rot: int) -> void:
	# A square block on each open heading. Dry, one block on the opposite and
	# one on the clockwise side. Flooded, a block on the facing and one on the
	# opposite.
	var center := _center(at)
	var facing := Tracer.plinth_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		_plinth_block(center, facing, mark)
		_plinth_block(center, Tracer.rotate_dir(facing, 2), mark)
		return
	_plinth_block(center, Tracer.rotate_dir(facing, 2), mark)
	_plinth_block(center, Tracer.rotate_dir(facing, 1), mark)

func _plinth_block(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var span := cell * 0.1
	var at := center + outward * cell * 0.2 - Vector2(span, span)
	draw_rect(Rect2(at, Vector2(span * 2.0, span * 2.0)), mark, false, 2.0)

func _draw_mutule(at: Vector2i, rot: int) -> void:
	# A solid bracket on each open heading. Dry, one on the opposite and one
	# on the clockwise side. Flooded, one on every heading except the facing.
	var center := _center(at)
	var facing := Tracer.mutule_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		for turn in [1, 2, -1]:
			_mutule_block(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_mutule_block(center, Tracer.rotate_dir(facing, 2), mark)
	_mutule_block(center, Tracer.rotate_dir(facing, 1), mark)

func _mutule_block(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	var span := cell * 0.08
	var at := center + outward * cell * 0.22 - Vector2(span, span)
	draw_rect(Rect2(at, Vector2(span * 2.0, span * 2.0)), mark, true)
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.2, mark, 2.0)

func _draw_modillion(at: Vector2i, rot: int) -> void:
	# A scrolled bracket on each open heading. Dry, one on every heading except
	# the facing. Flooded, one on every heading except the opposite.
	var center := _center(at)
	var facing := Tracer.modillion_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	if flooded:
		for turn in [0, 1, -1]:
			_modillion_scroll(center, Tracer.rotate_dir(facing, turn), mark)
		return
	for turn in [1, 2, -1]:
		_modillion_scroll(center, Tracer.rotate_dir(facing, turn), mark)

func _modillion_scroll(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	var side := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
			side = Vector2.RIGHT
		"E":
			outward = Vector2.RIGHT
			side = Vector2.DOWN
		"S":
			outward = Vector2.DOWN
			side = Vector2.LEFT
		_:
			outward = Vector2.LEFT
			side = Vector2.UP
	var tip := center + outward * cell * 0.26
	var heel := center + outward * cell * 0.08
	draw_line(heel, tip, mark, 2.0)
	draw_arc(tip, cell * 0.07, 0.0, PI, 8, mark, 2.0)
	draw_line(heel, heel + side * cell * 0.1, mark, 2.0)

func _draw_triglyph(at: Vector2i, rot: int) -> void:
	# Three glyphs along the facing. Dry marks sit on the facing and the
	# opposite. Flooded marks sit on every heading.
	var center := _center(at)
	var facing := Tracer.triglyph_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var along := Vector2.UP
	var across := Vector2.RIGHT
	if facing == "E" or facing == "W":
		along = Vector2.RIGHT
		across = Vector2.DOWN
	for slot in [-1, 0, 1]:
		var glyph: Vector2 = center + across * cell * 0.12 * float(slot) - along * cell * 0.16
		var size := Vector2(cell * 0.05, cell * 0.32)
		if facing == "E" or facing == "W":
			size = Vector2(cell * 0.32, cell * 0.05)
		draw_rect(Rect2(glyph - size * 0.5, size), mark, false, 2.0)
	if flooded:
		for turn in [0, 1, 2, -1]:
			_triglyph_tick(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_triglyph_tick(center, facing, mark)
	_triglyph_tick(center, Tracer.rotate_dir(facing, 2), mark)

func _draw_acroterion(at: Vector2i, rot: int) -> void:
	# A pediment finial. Dry marks sit on every heading. Flooded marks sit on
	# the facing and the next clockwise heading.
	var center := _center(at)
	var facing := Tracer.acroterion_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var peak := center + Vector2(0, -cell * 0.22)
	var left := center + Vector2(-cell * 0.22, cell * 0.08)
	var right := center + Vector2(cell * 0.22, cell * 0.08)
	draw_line(left, peak, mark, 2.0)
	draw_line(peak, right, mark, 2.0)
	draw_line(left, right, mark, 2.0)
	draw_line(peak, peak + Vector2(0, -cell * 0.1), mark, 2.0)
	if flooded:
		_acroterion_tick(center, facing, mark)
		_acroterion_tick(center, Tracer.rotate_dir(facing, 1), mark)
		return
	for turn in [0, 1, 2, -1]:
		_acroterion_tick(center, Tracer.rotate_dir(facing, turn), mark)

func _draw_antefix(at: Vector2i, rot: int) -> void:
	# An upright eaves tile. Dry marks sit on the two perpendicular headings.
	# A flooded mark sits on the counterclockwise heading.
	var center := _center(at)
	var facing := Tracer.antefix_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var tile := Rect2(center + Vector2(-cell * 0.12, -cell * 0.08), Vector2(cell * 0.24, cell * 0.28))
	draw_rect(tile, mark, false, 2.0)
	draw_arc(center + Vector2(0, -cell * 0.08), cell * 0.12, PI, TAU, 8, mark, 2.0)
	if flooded:
		_antefix_tick(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_antefix_tick(center, Tracer.rotate_dir(facing, 1), mark)
	_antefix_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_bellcast(at: Vector2i, rot: int) -> void:
	# A flare. Dry marks sit on the facing and the next counterclockwise
	# heading. The flooded mark sits only on the clockwise heading.
	var center := _center(at)
	var facing := Tracer.bellcast_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * -0.06), center + Vector2(cell * -0.08, cell * 0.1), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.1), center + Vector2(cell * 0.08, cell * 0.1), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.1), center + Vector2(cell * 0.18, cell * -0.06), mark, 2.0)
	if flooded:
		_bellcast_tick(center, Tracer.rotate_dir(facing, 1), mark)
		return
	_bellcast_tick(center, facing, mark)
	_bellcast_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_octofoil(at: Vector2i, rot: int) -> void:
	# A raised octofoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.octofoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.05), Vector2(-0.034, -0.13), Vector2(0, -0.22), Vector2(0.034, -0.13)]
	for petal_i in 8:
		var ang := float(petal_i) * PI / 4.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in base.size():
			var point: Vector2 = base[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.05, 0), Vector2(0.035, 0.035), Vector2(0, 0.05), Vector2(-0.035, 0.035), Vector2(-0.05, 0), Vector2(-0.035, -0.035), Vector2(0, -0.05), Vector2(0.035, -0.035)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_octofoil_tick(center, facing, mark)
	if flooded:
		_octofoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_octofoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_octofoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_multifoil(at: Vector2i, rot: int) -> void:
	# A raised multifoil. More lobes than the octofoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.multifoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.04), Vector2(-0.028, -0.12), Vector2(0, -0.22), Vector2(0.028, -0.12)]
	for petal_i in 12:
		var ang := float(petal_i) * PI / 6.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in base.size():
			var point: Vector2 = base[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.045, 0), Vector2(0.032, 0.032), Vector2(0, 0.045), Vector2(-0.032, 0.032), Vector2(-0.045, 0), Vector2(-0.032, -0.032), Vector2(0, -0.045), Vector2(0.032, -0.032)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_multifoil_tick(center, facing, mark)
	if flooded:
		_multifoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_multifoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_multifoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_polyfoil(at: Vector2i, rot: int) -> void:
	# A raised polyfoil. More lobes than the multifoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.polyfoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.04), Vector2(-0.024, -0.11), Vector2(0, -0.20), Vector2(0.024, -0.11)]
	for petal_i in 16:
		var ang := float(petal_i) * PI / 8.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in base.size():
			var point: Vector2 = base[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.045, 0), Vector2(0.032, 0.032), Vector2(0, 0.045), Vector2(-0.032, 0.032), Vector2(-0.045, 0), Vector2(-0.032, -0.032), Vector2(0, -0.045), Vector2(0.032, -0.032)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_polyfoil_tick(center, facing, mark)
	if flooded:
		_polyfoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_polyfoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_polyfoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_nonfoil(at: Vector2i, rot: int) -> void:
	# A raised nonfoil. More lobes than the polyfoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.nonfoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.035), Vector2(-0.02, -0.1), Vector2(0, -0.18), Vector2(0.02, -0.1)]
	for petal_i in 18:
		var ang := float(petal_i) * TAU / 18.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in base.size():
			var point: Vector2 = base[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.04, 0), Vector2(0.028, 0.028), Vector2(0, 0.04), Vector2(-0.028, 0.028), Vector2(-0.04, 0), Vector2(-0.028, -0.028), Vector2(0, -0.04), Vector2(0.028, -0.028)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_nonfoil_tick(center, facing, mark)
	if flooded:
		_nonfoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_nonfoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_nonfoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_unifoil(at: Vector2i, rot: int) -> void:
	# A raised unifoil. One lobe.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.unifoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.05), Vector2(-0.05, -0.12), Vector2(0, -0.22), Vector2(0.05, -0.12)]
	var heading := Vector2.UP
	match facing:
		"E":
			heading = Vector2.RIGHT
		"S":
			heading = Vector2.DOWN
		"W":
			heading = Vector2.LEFT
		_:
			heading = Vector2.UP
	var side := Vector2(-heading.y, heading.x)
	var prev := Vector2.ZERO
	var first := Vector2.ZERO
	for i in base.size():
		var point: Vector2 = base[i]
		var spun := side * point.x + heading * (-point.y)
		if i == 0:
			first = spun
			prev = spun
		else:
			draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
			prev = spun
	draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.04, 0), Vector2(0.028, 0.028), Vector2(0, 0.04), Vector2(-0.028, 0.028), Vector2(-0.04, 0), Vector2(-0.028, -0.028), Vector2(0, -0.04), Vector2(0.028, -0.028)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_unifoil_tick(center, facing, mark)
	if flooded:
		_unifoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_unifoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_unifoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_foilwork(at: Vector2i, rot: int) -> void:
	# A raised foilwork. Mixed lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.foilwork_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.042), Vector2(-0.03, -0.12), Vector2(0, -0.22), Vector2(0.03, -0.12)]
	for petal_i in 10:
		var ang := float(petal_i) * TAU / 10.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in base.size():
			var point: Vector2 = base[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.042, 0), Vector2(0.03, 0.03), Vector2(0, 0.042), Vector2(-0.03, 0.03), Vector2(-0.042, 0), Vector2(-0.03, -0.03), Vector2(0, -0.042), Vector2(0.03, -0.03)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_foilwork_tick(center, facing, mark)
	if flooded:
		_foilwork_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_foilwork_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_foilwork_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_foilage(at: Vector2i, rot: int) -> void:
	# A raised foilage. Leaves around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.foilage_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var base: Array[Vector2] = [Vector2(0, -0.03), Vector2(-0.04, -0.1), Vector2(-0.02, -0.2), Vector2(0.02, -0.16), Vector2(0.045, -0.08)]
	for leaf_i in 7:
		var ang := float(leaf_i) * TAU / 7.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in base.size():
			var point: Vector2 = base[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.038, 0), Vector2(0.027, 0.027), Vector2(0, 0.038), Vector2(-0.027, 0.027), Vector2(-0.038, 0), Vector2(-0.027, -0.027), Vector2(0, -0.038), Vector2(0.027, -0.027)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_foilage_tick(center, facing, mark)
	if flooded:
		_foilage_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_foilage_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_foilage_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _foilage_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)


func _draw_trefoil(at: Vector2i, rot: int) -> void:
	# A raised trefoil. Three lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.trefoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.05, -0.08), Vector2(-0.03, -0.18), Vector2(0.03, -0.18), Vector2(0.05, -0.08)]
	for lobe_i in 3:
		var ang := float(lobe_i) * TAU / 3.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_trefoil_tick(center, facing, mark)
	if flooded:
		_trefoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_trefoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_trefoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _trefoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)


func _draw_bifoil(at: Vector2i, rot: int) -> void:
	# A raised bifoil. Two lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.bifoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.06, -0.08), Vector2(-0.04, -0.18), Vector2(0.04, -0.18), Vector2(0.06, -0.08)]
	for lobe_i in 2:
		var ang := float(lobe_i) * TAU / 2.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_bifoil_tick(center, facing, mark)
	if flooded:
		_bifoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_bifoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_bifoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _bifoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_hexafoil(at: Vector2i, rot: int) -> void:
	# A raised hexafoil. Six lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.hexafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.04, -0.08), Vector2(-0.025, -0.18), Vector2(0.025, -0.18), Vector2(0.04, -0.08)]
	for lobe_i in 6:
		var ang := float(lobe_i) * TAU / 6.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_hexafoil_tick(center, facing, mark)
	if flooded:
		_hexafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_hexafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_hexafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _hexafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_septfoil(at: Vector2i, rot: int) -> void:
	# A raised septfoil. Seven lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.septfoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.035, -0.08), Vector2(-0.022, -0.18), Vector2(0.022, -0.18), Vector2(0.035, -0.08)]
	for lobe_i in 7:
		var ang := float(lobe_i) * TAU / 7.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_septfoil_tick(center, facing, mark)
	if flooded:
		_septfoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_septfoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_septfoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _septfoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_octafoil(at: Vector2i, rot: int) -> void:
	# A raised octafoil. Eight lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.octafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 8:
		var ang := float(lobe_i) * TAU / 8.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_octafoil_tick(center, facing, mark)
	if flooded:
		_octafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_octafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_octafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _octafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_nonafoil(at: Vector2i, rot: int) -> void:
	# A raised nonafoil. Nine lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.nonafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 9:
		var ang := float(lobe_i) * TAU / 9.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_nonafoil_tick(center, facing, mark)
	if flooded:
		_nonafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_nonafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_nonafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _nonafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_decafoil(at: Vector2i, rot: int) -> void:
	# A raised decafoil. Ten lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.decafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 10:
		var ang := float(lobe_i) * TAU / 10.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_decafoil_tick(center, facing, mark)
	if flooded:
		_decafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_decafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_decafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _draw_hendecafoil(at: Vector2i, rot: int) -> void:
	# A raised hendecafoil. Eleven lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.hendecafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 11:
		var ang := float(lobe_i) * TAU / 11.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_hendecafoil_tick(center, facing, mark)
	if flooded:
		_hendecafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_hendecafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_hendecafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _hendecafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_tridecafoil(at: Vector2i, rot: int) -> void:
	# A raised tridecafoil. Thirteen lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.tridecafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 13:
		var ang := float(lobe_i) * TAU / 13.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_tridecafoil_tick(center, facing, mark)
	if flooded:
		_tridecafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_tridecafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_tridecafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _tridecafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_hexadecafoil(at: Vector2i, rot: int) -> void:
	# A raised hexadecafoil. Sixteen lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.hexadecafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 16:
		var ang := float(lobe_i) * TAU / 16.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_hexadecafoil_tick(center, facing, mark)
	if flooded:
		_hexadecafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_hexadecafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_hexadecafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _hexadecafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_icosafoil(at: Vector2i, rot: int) -> void:
	# A raised icosafoil. Twenty lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.icosafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 20:
		var ang := float(lobe_i) * TAU / 20.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_icosafoil_tick(center, facing, mark)
	if flooded:
		_icosafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_icosafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_icosafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _icosafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_icositetrafoil(at: Vector2i, rot: int) -> void:
	# A raised icositetrafoil. Twenty-four lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.icositetrafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 24:
		var ang := float(lobe_i) * TAU / 24.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_icositetrafoil_tick(center, facing, mark)
	if flooded:
		_icositetrafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_icositetrafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_icositetrafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _icositetrafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_icosiheptafoil(at: Vector2i, rot: int) -> void:
	# A raised icosiheptafoil. Twenty-seven lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.icosiheptafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 27:
		var ang := float(lobe_i) * TAU / 27.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_icosiheptafoil_tick(center, facing, mark)
	if flooded:
		_icosiheptafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_icosiheptafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_icosiheptafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _icosiheptafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _draw_triacontafoil(at: Vector2i, rot: int) -> void:
	# A raised triacontafoil. Thirty lobes around the hub.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.triacontafoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var lobe: Array[Vector2] = [Vector2(0, -0.02), Vector2(-0.03, -0.08), Vector2(-0.02, -0.18), Vector2(0.02, -0.18), Vector2(0.03, -0.08)]
	for lobe_i in 30:
		var ang := float(lobe_i) * TAU / 30.0
		var cs := cos(ang)
		var sn := sin(ang)
		var prev := Vector2.ZERO
		var first := Vector2.ZERO
		for i in lobe.size():
			var point: Vector2 = lobe[i]
			var spun := Vector2(point.x * cs - point.y * sn, point.x * sn + point.y * cs)
			if i == 0:
				first = spun
				prev = spun
			else:
				draw_line(center + prev * cell, center + spun * cell, mark, 2.0)
				prev = spun
		draw_line(center + prev * cell, center + first * cell, mark, 2.0)
	var hub: Array[Vector2] = [Vector2(0.03, 0), Vector2(0.021, 0.021), Vector2(0, 0.03), Vector2(-0.021, 0.021), Vector2(-0.03, 0), Vector2(-0.021, -0.021), Vector2(0, -0.03), Vector2(0.021, -0.021)]
	for i in hub.size():
		var a: Vector2 = hub[i]
		var b: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	_triacontafoil_tick(center, facing, mark)
	if flooded:
		_triacontafoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_triacontafoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_triacontafoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _triacontafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _decafoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _foilwork_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _unifoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _nonfoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _polyfoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _multifoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.08, center + outward * cell * 0.28, mark, 2.0)

func _octofoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.40, mark, 2.0)

func _draw_heptfoil(at: Vector2i, rot: int) -> void:
	# A raised heptfoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.heptfoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var petal_a: Array[Vector2] = [Vector2(0, -0.05), Vector2(-0.04, -0.16), Vector2(0, -0.28), Vector2(0.04, -0.16)]
	var petal_b: Array[Vector2] = [Vector2(0.045, -0.03), Vector2(0.12, -0.12), Vector2(0.20, -0.16), Vector2(0.11, -0.02)]
	var petal_c: Array[Vector2] = [Vector2(0.05, 0.02), Vector2(0.16, 0.02), Vector2(0.24, 0.08), Vector2(0.12, 0.09)]
	var petal_d: Array[Vector2] = [Vector2(0.02, 0.05), Vector2(0.08, 0.14), Vector2(0.06, 0.26), Vector2(-0.01, 0.14)]
	var petal_e: Array[Vector2] = [Vector2(-0.02, 0.05), Vector2(-0.01, 0.14), Vector2(-0.10, 0.24), Vector2(-0.10, 0.12)]
	var petal_f: Array[Vector2] = [Vector2(-0.05, 0.02), Vector2(-0.14, 0.08), Vector2(-0.24, 0.04), Vector2(-0.14, -0.01)]
	var petal_g: Array[Vector2] = [Vector2(-0.045, -0.03), Vector2(-0.12, -0.02), Vector2(-0.20, -0.12), Vector2(-0.10, -0.12)]
	var hub: Array[Vector2] = [Vector2(0, -0.06), Vector2(0.05, -0.03), Vector2(0.055, 0.02), Vector2(0.02, 0.055), Vector2(-0.03, 0.05), Vector2(-0.055, 0.01), Vector2(-0.04, -0.04)]
	var petals: Array = [petal_a, petal_b, petal_c, petal_d, petal_e, petal_f, petal_g]
	for petal_i in petals.size():
		var petal: Array[Vector2] = petals[petal_i]
		for i in petal.size():
			var a: Vector2 = petal[i]
			var b: Vector2 = petal[(i + 1) % petal.size()]
			draw_line(center + a * cell, center + b * cell, mark, 2.0)
	for i in hub.size():
		var c: Vector2 = hub[i]
		var d: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	_heptfoil_tick(center, facing, mark)
	if flooded:
		_heptfoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_heptfoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_heptfoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _heptfoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.40, mark, 2.0)

func _draw_sexfoil(at: Vector2i, rot: int) -> void:
	# A raised sexfoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.sexfoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var petal_a: Array[Vector2] = [Vector2(0, -0.07), Vector2(-0.045, -0.15), Vector2(0, -0.26), Vector2(0.045, -0.15)]
	var petal_b: Array[Vector2] = [Vector2(0.06, -0.035), Vector2(0.14, -0.11), Vector2(0.22, -0.13), Vector2(0.13, -0.02)]
	var petal_c: Array[Vector2] = [Vector2(0.06, 0.035), Vector2(0.13, 0.02), Vector2(0.22, 0.13), Vector2(0.14, 0.11)]
	var petal_d: Array[Vector2] = [Vector2(0, 0.07), Vector2(0.045, 0.15), Vector2(0, 0.26), Vector2(-0.045, 0.15)]
	var petal_e: Array[Vector2] = [Vector2(-0.06, 0.035), Vector2(-0.14, 0.11), Vector2(-0.22, 0.13), Vector2(-0.13, 0.02)]
	var petal_f: Array[Vector2] = [Vector2(-0.06, -0.035), Vector2(-0.13, -0.02), Vector2(-0.22, -0.13), Vector2(-0.14, -0.11)]
	var hub: Array[Vector2] = [Vector2(0, -0.055), Vector2(0.048, -0.028), Vector2(0.048, 0.028), Vector2(0, 0.055), Vector2(-0.048, 0.028), Vector2(-0.048, -0.028)]
	var petals: Array = [petal_a, petal_b, petal_c, petal_d, petal_e, petal_f]
	for petal_i in petals.size():
		var petal: Array[Vector2] = petals[petal_i]
		for i in petal.size():
			var a: Vector2 = petal[i]
			var b: Vector2 = petal[(i + 1) % petal.size()]
			draw_line(center + a * cell, center + b * cell, mark, 2.0)
	for i in hub.size():
		var c: Vector2 = hub[i]
		var d: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	_sexfoil_tick(center, facing, mark)
	if flooded:
		_sexfoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_sexfoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_sexfoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _sexfoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.30, center + outward * cell * 0.38, mark, 2.0)

func _draw_cinquefoil(at: Vector2i, rot: int) -> void:
	# A raised cinquefoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.cinquefoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var petal_a: Array[Vector2] = [Vector2(0, -0.08), Vector2(-0.055, -0.15), Vector2(0, -0.22), Vector2(0.055, -0.15)]
	var petal_b: Array[Vector2] = [Vector2(0.076, -0.025), Vector2(0.15, -0.07), Vector2(0.21, -0.02), Vector2(0.13, 0.035)]
	var petal_c: Array[Vector2] = [Vector2(0.047, 0.065), Vector2(0.09, 0.14), Vector2(0.03, 0.20), Vector2(-0.015, 0.13)]
	var petal_d: Array[Vector2] = [Vector2(-0.047, 0.065), Vector2(-0.015, 0.13), Vector2(-0.09, 0.18), Vector2(-0.12, 0.09)]
	var petal_e: Array[Vector2] = [Vector2(-0.076, -0.025), Vector2(-0.15, -0.07), Vector2(-0.19, 0.0), Vector2(-0.12, 0.04)]
	var hub: Array[Vector2] = [Vector2(0, -0.045), Vector2(0.043, -0.014), Vector2(0.026, 0.036), Vector2(-0.026, 0.036), Vector2(-0.043, -0.014)]
	var petals: Array = [petal_a, petal_b, petal_c, petal_d, petal_e]
	for petal_i in petals.size():
		var petal: Array[Vector2] = petals[petal_i]
		for i in petal.size():
			var a: Vector2 = petal[i]
			var b: Vector2 = petal[(i + 1) % petal.size()]
			draw_line(center + a * cell, center + b * cell, mark, 2.0)
	for i in hub.size():
		var c: Vector2 = hub[i]
		var d: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	_cinquefoil_tick(center, facing, mark)
	if flooded:
		_cinquefoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_cinquefoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_cinquefoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _cinquefoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.36, mark, 2.0)

func _draw_quatrefoil(at: Vector2i, rot: int) -> void:
	# A raised quatrefoil.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.quatrefoil_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var petal_n: Array[Vector2] = [Vector2(0, -0.08), Vector2(-0.07, -0.16), Vector2(0, -0.24), Vector2(0.07, -0.16)]
	var petal_e: Array[Vector2] = [Vector2(0.08, 0), Vector2(0.16, 0.07), Vector2(0.24, 0), Vector2(0.16, -0.07)]
	var petal_s: Array[Vector2] = [Vector2(0, 0.08), Vector2(0.07, 0.16), Vector2(0, 0.24), Vector2(-0.07, 0.16)]
	var petal_w: Array[Vector2] = [Vector2(-0.08, 0), Vector2(-0.16, -0.07), Vector2(-0.24, 0), Vector2(-0.16, 0.07)]
	var hub: Array[Vector2] = [Vector2(0.05, 0), Vector2(0.035, 0.035), Vector2(0, 0.05), Vector2(-0.035, 0.035), Vector2(-0.05, 0), Vector2(-0.035, -0.035), Vector2(0, -0.05), Vector2(0.035, -0.035)]
	var petals: Array = [petal_n, petal_e, petal_s, petal_w]
	for petal_i in petals.size():
		var petal: Array[Vector2] = petals[petal_i]
		for i in petal.size():
			var a: Vector2 = petal[i]
			var b: Vector2 = petal[(i + 1) % petal.size()]
			draw_line(center + a * cell, center + b * cell, mark, 2.0)
	for i in hub.size():
		var c: Vector2 = hub[i]
		var d: Vector2 = hub[(i + 1) % hub.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	_quatrefoil_tick(center, facing, mark)
	if flooded:
		_quatrefoil_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_quatrefoil_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_quatrefoil_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _quatrefoil_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.30, center + outward * cell * 0.38, mark, 2.0)

func _draw_medallion(at: Vector2i, rot: int) -> void:
	# A raised medallion.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.medallion_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var ring: Array[Vector2] = [Vector2(0.22, 0.0), Vector2(0.203, 0.084), Vector2(0.156, 0.156), Vector2(0.084, 0.203), Vector2(0.0, 0.22), Vector2(-0.084, 0.203), Vector2(-0.156, 0.156), Vector2(-0.203, 0.084), Vector2(-0.22, 0.0), Vector2(-0.203, -0.084), Vector2(-0.156, -0.156), Vector2(-0.084, -0.203), Vector2(0.0, -0.22), Vector2(0.084, -0.203), Vector2(0.156, -0.156), Vector2(0.203, -0.084)]
	var inner: Array[Vector2] = [Vector2(0.10, 0.0), Vector2(0.092, 0.038), Vector2(0.071, 0.071), Vector2(0.038, 0.092), Vector2(0.0, 0.10), Vector2(-0.038, 0.092), Vector2(-0.071, 0.071), Vector2(-0.092, 0.038), Vector2(-0.10, 0.0), Vector2(-0.092, -0.038), Vector2(-0.071, -0.071), Vector2(-0.038, -0.092), Vector2(0.0, -0.10), Vector2(0.038, -0.092), Vector2(0.071, -0.071), Vector2(0.092, -0.038)]
	for i in ring.size():
		var a: Vector2 = ring[i]
		var b: Vector2 = ring[(i + 1) % ring.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	for i in inner.size():
		var c: Vector2 = inner[i]
		var d: Vector2 = inner[(i + 1) % inner.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	_medallion_tick(center, facing, mark)
	if flooded:
		_medallion_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_medallion_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_medallion_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _medallion_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.26, center + outward * cell * 0.36, mark, 2.0)

func _draw_boss(at: Vector2i, rot: int) -> void:
	# A raised boss.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.boss_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var ring: Array[Vector2] = [Vector2(0.20, 0.0), Vector2(0.14, 0.14), Vector2(0.0, 0.20), Vector2(-0.14, 0.14), Vector2(-0.20, 0.0), Vector2(-0.14, -0.14), Vector2(0.0, -0.20), Vector2(0.14, -0.14)]
	var knob: Array[Vector2] = [Vector2(0.07, 0.0), Vector2(0.0, 0.09), Vector2(-0.07, 0.0), Vector2(0.0, -0.09)]
	for i in ring.size():
		var a: Vector2 = ring[i]
		var b: Vector2 = ring[(i + 1) % ring.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
	for i in knob.size():
		var c: Vector2 = knob[i]
		var d: Vector2 = knob[(i + 1) % knob.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	_boss_tick(center, facing, mark)
	if flooded:
		_boss_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_boss_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_boss_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _boss_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.40, mark, 2.0)

func _draw_roundel(at: Vector2i, rot: int) -> void:
	# A round disk.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.roundel_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var ring: Array[Vector2] = [Vector2(0.32, 0.0), Vector2(0.277, 0.16), Vector2(0.16, 0.277), Vector2(0.0, 0.32), Vector2(-0.16, 0.277), Vector2(-0.277, 0.16), Vector2(-0.32, 0.0), Vector2(-0.277, -0.16), Vector2(-0.16, -0.277), Vector2(0.0, -0.32), Vector2(0.16, -0.277), Vector2(0.277, -0.16)]
	var inner: Array[Vector2] = [Vector2(0.12, 0.0), Vector2(0.104, 0.06), Vector2(0.06, 0.104), Vector2(0.0, 0.12), Vector2(-0.06, 0.104), Vector2(-0.104, 0.06), Vector2(-0.12, 0.0), Vector2(-0.104, -0.06), Vector2(-0.06, -0.104), Vector2(0.0, -0.12), Vector2(0.06, -0.104), Vector2(0.104, -0.06)]
	for i in ring.size():
		var a: Vector2 = ring[i]
		var b: Vector2 = ring[(i + 1) % ring.size()]
		draw_line(center + a * cell, center + b * cell, mark, 2.0)
		var c: Vector2 = inner[i]
		var d: Vector2 = inner[(i + 1) % inner.size()]
		draw_line(center + c * cell, center + d * cell, mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * -0.04), center + Vector2(cell * 0.04, cell * -0.04), mark, 2.0)
	draw_line(center + Vector2(cell * 0.04, cell * -0.04), center + Vector2(cell * 0.04, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * 0.04, cell * 0.04), center + Vector2(cell * -0.04, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * 0.04), center + Vector2(cell * -0.04, cell * -0.04), mark, 2.0)
	_roundel_tick(center, facing, mark)
	if flooded:
		_roundel_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_roundel_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_roundel_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _roundel_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_rosette(at: Vector2i, rot: int) -> void:
	# A ring of petals.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.rosette_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(0, cell * -0.08), center + Vector2(0, cell * -0.30), mark, 3.0)
	draw_line(center + Vector2(cell * -0.07, cell * -0.16), center + Vector2(0, cell * -0.30), mark, 2.0)
	draw_line(center + Vector2(cell * 0.07, cell * -0.16), center + Vector2(0, cell * -0.30), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, 0), center + Vector2(cell * 0.30, 0), mark, 3.0)
	draw_line(center + Vector2(cell * 0.16, cell * -0.07), center + Vector2(cell * 0.30, 0), mark, 2.0)
	draw_line(center + Vector2(cell * 0.16, cell * 0.07), center + Vector2(cell * 0.30, 0), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.08), center + Vector2(0, cell * 0.30), mark, 3.0)
	draw_line(center + Vector2(cell * -0.07, cell * 0.16), center + Vector2(0, cell * 0.30), mark, 2.0)
	draw_line(center + Vector2(cell * 0.07, cell * 0.16), center + Vector2(0, cell * 0.30), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, 0), center + Vector2(cell * -0.30, 0), mark, 3.0)
	draw_line(center + Vector2(cell * -0.16, cell * -0.07), center + Vector2(cell * -0.30, 0), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.07), center + Vector2(cell * -0.30, 0), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * -0.06), center + Vector2(cell * 0.06, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * -0.06), center + Vector2(cell * 0.06, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * 0.06), center + Vector2(cell * -0.06, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.06), center + Vector2(cell * -0.06, cell * -0.06), mark, 2.0)
	_rosette_tick(center, facing, mark)
	if flooded:
		_rosette_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_rosette_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_rosette_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _rosette_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.46, mark, 2.0)

func _draw_patera(at: Vector2i, rot: int) -> void:
	# A shallow dish.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.patera_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, 0), center + Vector2(cell * -0.20, cell * -0.18), mark, 3.0)
	draw_line(center + Vector2(cell * -0.20, cell * -0.18), center + Vector2(cell * 0.20, cell * -0.18), mark, 3.0)
	draw_line(center + Vector2(cell * 0.20, cell * -0.18), center + Vector2(cell * 0.28, 0), mark, 3.0)
	draw_line(center + Vector2(cell * 0.28, 0), center + Vector2(cell * 0.20, cell * 0.18), mark, 3.0)
	draw_line(center + Vector2(cell * 0.20, cell * 0.18), center + Vector2(cell * -0.20, cell * 0.18), mark, 3.0)
	draw_line(center + Vector2(cell * -0.20, cell * 0.18), center + Vector2(cell * -0.28, 0), mark, 3.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.06), center + Vector2(cell * 0.08, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * -0.06), center + Vector2(cell * 0.08, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.06), center + Vector2(cell * -0.08, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.06), center + Vector2(cell * -0.08, cell * -0.06), mark, 2.0)
	_patera_tick(center, facing, mark)
	if flooded:
		_patera_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_patera_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_patera_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _patera_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_palmette(at: Vector2i, rot: int) -> void:
	# A fan of leaves.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.palmette_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(0, cell * 0.30), center + Vector2(0, cell * 0.02), mark, 3.0)
	draw_line(center + Vector2(0, cell * 0.02), center + Vector2(cell * -0.30, cell * -0.16), mark, 3.0)
	draw_line(center + Vector2(0, cell * 0.02), center + Vector2(cell * -0.18, cell * -0.28), mark, 3.0)
	draw_line(center + Vector2(0, cell * 0.02), center + Vector2(0, cell * -0.32), mark, 3.0)
	draw_line(center + Vector2(0, cell * 0.02), center + Vector2(cell * 0.18, cell * -0.28), mark, 3.0)
	draw_line(center + Vector2(0, cell * 0.02), center + Vector2(cell * 0.30, cell * -0.16), mark, 3.0)
	_palmette_tick(center, facing, mark)
	if flooded:
		_palmette_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_palmette_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_palmette_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _palmette_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_rinceau(at: Vector2i, rot: int) -> void:
	# A leafy scroll.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.rinceau_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * 0.28), center + Vector2(cell * -0.28, cell * 0.06), mark, 3.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.06), center + Vector2(cell * -0.10, cell * -0.16), mark, 3.0)
	draw_line(center + Vector2(cell * -0.10, cell * -0.16), center + Vector2(cell * 0.12, cell * -0.22), mark, 3.0)
	draw_line(center + Vector2(cell * 0.12, cell * -0.22), center + Vector2(cell * 0.26, cell * -0.04), mark, 3.0)
	draw_line(center + Vector2(cell * 0.26, cell * -0.04), center + Vector2(cell * 0.14, cell * 0.10), mark, 3.0)
	draw_line(center + Vector2(cell * 0.14, cell * 0.10), center + Vector2(cell * 0.30, cell * 0.22), mark, 3.0)
	draw_line(center + Vector2(cell * 0.30, cell * 0.22), center + Vector2(cell * 0.08, cell * 0.24), mark, 3.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.24), center + Vector2(cell * 0.14, cell * 0.10), mark, 3.0)
	_rinceau_tick(center, facing, mark)
	if flooded:
		_rinceau_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_rinceau_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_rinceau_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _rinceau_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_pelta(at: Vector2i, rot: int) -> void:
	# A crescent shield.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.pelta_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.08, cell * -0.30), center + Vector2(cell * -0.26, cell * -0.16), mark, 3.0)
	draw_line(center + Vector2(cell * -0.26, cell * -0.16), center + Vector2(cell * -0.30, cell * 0.0), mark, 3.0)
	draw_line(center + Vector2(cell * -0.30, cell * 0.0), center + Vector2(cell * -0.26, cell * 0.16), mark, 3.0)
	draw_line(center + Vector2(cell * -0.26, cell * 0.16), center + Vector2(cell * -0.08, cell * 0.30), mark, 3.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.30), center + Vector2(cell * 0.04, cell * -0.12), mark, 3.0)
	draw_line(center + Vector2(cell * 0.04, cell * -0.12), center + Vector2(cell * 0.08, cell * 0.0), mark, 3.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.0), center + Vector2(cell * 0.04, cell * 0.12), mark, 3.0)
	draw_line(center + Vector2(cell * 0.04, cell * 0.12), center + Vector2(cell * -0.08, cell * 0.30), mark, 3.0)
	_pelta_tick(center, facing, mark)
	if flooded:
		_pelta_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_pelta_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_pelta_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _pelta_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_basketwork(at: Vector2i, rot: int) -> void:
	# Short woven bands.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.basketwork_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.34, cell * -0.22), center + Vector2(cell * -0.04, cell * -0.22), mark, 3.0)
	draw_line(center + Vector2(cell * 0.04, cell * -0.10), center + Vector2(cell * 0.34, cell * -0.10), mark, 3.0)
	draw_line(center + Vector2(cell * -0.34, cell * 0.02), center + Vector2(cell * -0.04, cell * 0.02), mark, 3.0)
	draw_line(center + Vector2(cell * 0.04, cell * 0.14), center + Vector2(cell * 0.34, cell * 0.14), mark, 3.0)
	draw_line(center + Vector2(cell * -0.18, cell * -0.34), center + Vector2(cell * -0.18, cell * -0.04), mark, 3.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.04), center + Vector2(cell * -0.06, cell * 0.34), mark, 3.0)
	draw_line(center + Vector2(cell * 0.06, cell * -0.34), center + Vector2(cell * 0.06, cell * -0.04), mark, 3.0)
	draw_line(center + Vector2(cell * 0.18, cell * 0.04), center + Vector2(cell * 0.18, cell * 0.34), mark, 3.0)
	_basketwork_tick(center, facing, mark)
	if flooded:
		_basketwork_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_basketwork_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_basketwork_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _basketwork_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_strapwork(at: Vector2i, rot: int) -> void:
	# Straight straps in a band.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.strapwork_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.16), center + Vector2(cell * 0.28, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * -0.08), center + Vector2(cell * 0.28, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.08), center + Vector2(cell * 0.28, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.16), center + Vector2(cell * 0.28, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * -0.28), center + Vector2(cell * -0.06, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * -0.28), center + Vector2(cell * 0.06, cell * 0.28), mark, 2.0)
	_strapwork_tick(center, facing, mark)
	if flooded:
		_strapwork_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_strapwork_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_strapwork_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _strapwork_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_knotwork(at: Vector2i, rot: int) -> void:
	# A square knot of straight segments.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.knotwork_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * 0.22), center + Vector2(cell * -0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.22), center + Vector2(cell * -0.22, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.10, cell * -0.10), center + Vector2(cell * 0.10, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * -0.10), center + Vector2(cell * 0.10, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * 0.10), center + Vector2(cell * -0.10, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.10, cell * 0.10), center + Vector2(cell * -0.10, cell * -0.10), mark, 2.0)
	_knotwork_tick(center, facing, mark)
	if flooded:
		_knotwork_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_knotwork_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_knotwork_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _knotwork_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_diaper(at: Vector2i, rot: int) -> void:
	# A diamond lattice of straight segments.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.diaper_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.24, 0), center + Vector2(0, cell * -0.24), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.24), center + Vector2(cell * 0.24, 0), mark, 2.0)
	draw_line(center + Vector2(cell * 0.24, 0), center + Vector2(0, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.24), center + Vector2(cell * -0.24, 0), mark, 2.0)
	draw_line(center + Vector2(cell * -0.12, 0), center + Vector2(0, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.12), center + Vector2(cell * 0.12, 0), mark, 2.0)
	draw_line(center + Vector2(cell * 0.12, 0), center + Vector2(0, cell * 0.12), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.12), center + Vector2(cell * -0.12, 0), mark, 2.0)
	_diaper_tick(center, facing, mark)
	if flooded:
		_diaper_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_diaper_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_diaper_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _diaper_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_interlace(at: Vector2i, rot: int) -> void:
	# A closed loop of straight segments.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.interlace_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * 0.22), center + Vector2(cell * 0.22, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.22), center + Vector2(cell * -0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.22), center + Vector2(cell * -0.22, cell * -0.22), mark, 2.0)
	_interlace_tick(center, facing, mark)
	if flooded:
		_interlace_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_interlace_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_interlace_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _interlace_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_helix(at: Vector2i, rot: int) -> void:
	# A square spiral turns inward.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.helix_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.28), center + Vector2(cell * 0.28, cell * -0.28), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * -0.28), center + Vector2(cell * 0.28, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * 0.28), center + Vector2(cell * -0.16, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.28), center + Vector2(cell * -0.16, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * -0.12), center + Vector2(cell * 0.12, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * 0.12, cell * -0.12), center + Vector2(cell * 0.12, cell * 0.12), mark, 2.0)
	_helix_tick(center, facing, mark)
	if flooded:
		_helix_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_helix_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_helix_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _helix_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_guilloche(at: Vector2i, rot: int) -> void:
	# Two bands interlace.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.guilloche_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.24, cell * -0.08), center + Vector2(cell * -0.08, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.08), center + Vector2(cell * 0.08, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * -0.08), center + Vector2(cell * 0.24, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * 0.08), center + Vector2(cell * -0.08, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.08), center + Vector2(cell * 0.08, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.08), center + Vector2(cell * 0.24, cell * -0.08), mark, 2.0)
	_guilloche_tick(center, facing, mark)
	if flooded:
		_guilloche_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_guilloche_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_guilloche_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _guilloche_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_groin(at: Vector2i, rot: int) -> void:
	# Two ribs meet on the vault.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.groin_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.22), center + Vector2(cell * 0.22, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.08), center + Vector2(0, cell * 0.08), mark, 2.0)
	_groin_tick(center, facing, mark)
	if flooded:
		_groin_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_groin_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_groin_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _groin_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_grille(at: Vector2i, rot: int) -> void:
	# A square lattice of straight bars.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.grille_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * -0.18), center + Vector2(cell * 0.18, cell * -0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, 0), center + Vector2(cell * 0.18, 0), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * 0.18), center + Vector2(cell * 0.18, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * -0.18), center + Vector2(cell * -0.18, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.18), center + Vector2(0, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.18), center + Vector2(cell * 0.18, cell * 0.18), mark, 2.0)
	_grille_tick(center, facing, mark)
	if flooded:
		_grille_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_grille_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_grille_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _grille_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_grecque(at: Vector2i, rot: int) -> void:
	# A square key of straight steps.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.grecque_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * 0.06), center + Vector2(cell * -0.06, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.06), center + Vector2(cell * -0.06, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * -0.06), center + Vector2(cell * 0.06, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * -0.06), center + Vector2(cell * 0.06, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * 0.22), center + Vector2(cell * -0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.22), center + Vector2(cell * -0.22, cell * -0.22), mark, 2.0)
	_grecque_tick(center, facing, mark)
	if flooded:
		_grecque_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_grecque_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_grecque_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _grecque_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_goutte(at: Vector2i, rot: int) -> void:
	# A pendant drop drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.goutte_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(0, cell * -0.22), center + Vector2(cell * -0.14, cell * 0.02), mark, 2.0)
	draw_line(center + Vector2(cell * -0.14, cell * 0.02), center + Vector2(cell * -0.08, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.18), center + Vector2(0, cell * 0.26), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.26), center + Vector2(cell * 0.08, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.18), center + Vector2(cell * 0.14, cell * 0.02), mark, 2.0)
	draw_line(center + Vector2(cell * 0.14, cell * 0.02), center + Vector2(0, cell * -0.22), mark, 2.0)
	_goutte_tick(center, facing, mark)
	if flooded:
		_goutte_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_goutte_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_goutte_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _goutte_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_gorge(at: Vector2i, rot: int) -> void:
	# A hollow drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.gorge_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.12), center + Vector2(cell * -0.08, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.16), center + Vector2(cell * 0.10, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * 0.16), center + Vector2(cell * 0.28, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * -0.02), center + Vector2(0, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.08), center + Vector2(cell * 0.16, cell * -0.02), mark, 2.0)
	_gorge_tick(center, facing, mark)
	if flooded:
		_gorge_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_gorge_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_gorge_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _gorge_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_gola(at: Vector2i, rot: int) -> void:
	# An S curve drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.gola_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.26, cell * 0.16), center + Vector2(cell * -0.08, cell * -0.02), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.02), center + Vector2(cell * 0.02, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * -0.16), center + Vector2(cell * 0.12, cell * -0.02), mark, 2.0)
	draw_line(center + Vector2(cell * 0.12, cell * -0.02), center + Vector2(cell * 0.26, cell * 0.14), mark, 2.0)
	_gola_tick(center, facing, mark)
	if flooded:
		_gola_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_gola_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_gola_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _gola_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_godroon(at: Vector2i, rot: int) -> void:
	# A row of small convex reeds drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.godroon_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * 0.08), center + Vector2(cell * 0.28, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.08), center + Vector2(cell * -0.18, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * -0.10), center + Vector2(cell * -0.08, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.08), center + Vector2(cell * 0.02, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * -0.10), center + Vector2(cell * 0.12, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.12, cell * 0.08), center + Vector2(cell * 0.28, cell * -0.04), mark, 2.0)
	_godroon_tick(center, facing, mark)
	if flooded:
		_godroon_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_godroon_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_godroon_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _godroon_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_geison(at: Vector2i, rot: int) -> void:
	# A projecting shelf drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.geison_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.30, cell * -0.10), center + Vector2(cell * 0.30, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * -0.10), center + Vector2(cell * -0.30, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * 0.30, cell * -0.10), center + Vector2(cell * 0.30, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.04), center + Vector2(cell * 0.16, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.04), center + Vector2(cell * -0.16, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * 0.16, cell * 0.04), center + Vector2(cell * 0.16, cell * 0.18), mark, 2.0)
	_geison_tick(center, facing, mark)
	if flooded:
		_geison_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_geison_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_geison_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _geison_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_gargoyle(at: Vector2i, rot: int) -> void:
	# A projecting spout drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.gargoyle_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.16), center + Vector2(cell * 0.02, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * -0.16), center + Vector2(cell * 0.02, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * 0.10), center + Vector2(cell * -0.22, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.10), center + Vector2(cell * -0.22, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * -0.06), center + Vector2(cell * 0.28, cell * 0.02), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * 0.08), center + Vector2(cell * 0.28, cell * 0.02), mark, 2.0)
	_gargoyle_tick(center, facing, mark)
	if flooded:
		_gargoyle_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_gargoyle_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_gargoyle_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _gargoyle_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_gadroon(at: Vector2i, rot: int) -> void:
	# A row of convex lobes drawn as straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.gadroon_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.30, cell * 0.06), center + Vector2(cell * -0.20, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.20, cell * -0.12), center + Vector2(cell * -0.10, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.10, cell * 0.06), center + Vector2(cell * 0.00, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * 0.00, cell * -0.12), center + Vector2(cell * 0.10, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * 0.06), center + Vector2(cell * 0.20, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * 0.20, cell * -0.12), center + Vector2(cell * 0.30, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * 0.06), center + Vector2(cell * 0.30, cell * 0.06), mark, 2.0)
	_gadroon_tick(center, facing, mark)
	if flooded:
		_gadroon_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_gadroon_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_gadroon_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _gadroon_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_fusarole(at: Vector2i, rot: int) -> void:
	# A bead of straight chords.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.fusarole_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.24, cell * 0.08), center + Vector2(cell * -0.12, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.12, cell * -0.10), center + Vector2(cell * 0.12, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.12, cell * -0.10), center + Vector2(cell * 0.24, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * 0.08), center + Vector2(cell * 0.24, cell * 0.08), mark, 2.0)
	_fusarole_tick(center, facing, mark)
	if flooded:
		_fusarole_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_fusarole_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_fusarole_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _fusarole_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.46, mark, 2.0)

func _draw_frieze(at: Vector2i, rot: int) -> void:
	# A horizontal band of straight runs.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.frieze_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.10), center + Vector2(cell * 0.28, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.10), center + Vector2(cell * 0.28, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * -0.10), center + Vector2(cell * -0.16, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.00, cell * -0.10), center + Vector2(cell * 0.00, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.16, cell * -0.10), center + Vector2(cell * 0.16, cell * 0.10), mark, 2.0)
	_frieze_tick(center, facing, mark)
	if flooded:
		_frieze_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_frieze_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_frieze_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _frieze_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_fret(at: Vector2i, rot: int) -> void:
	# A squared key of straight runs.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.fret_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * -0.16), center + Vector2(cell * 0.18, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.16), center + Vector2(cell * 0.18, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * 0.16), center + Vector2(cell * -0.06, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.16), center + Vector2(cell * -0.06, cell * -0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * -0.04), center + Vector2(cell * 0.06, cell * -0.04), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * -0.04), center + Vector2(cell * 0.06, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * 0.06), center + Vector2(cell * -0.18, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * 0.06), center + Vector2(cell * -0.18, cell * -0.16), mark, 2.0)
	_fret_tick(center, facing, mark)
	if flooded:
		_fret_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_fret_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_fret_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _fret_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_fleuron(at: Vector2i, rot: int) -> void:
	# A small flower of straight petals.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.fleuron_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(0, cell * -0.08), center + Vector2(cell * -0.08, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.22), center + Vector2(cell * 0.08, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * -0.22), center + Vector2(0, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.04), center + Vector2(cell * 0.20, cell * -0.04), mark, 2.0)
	draw_line(center + Vector2(cell * 0.20, cell * -0.04), center + Vector2(cell * 0.20, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.20, cell * 0.10), center + Vector2(0, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.06), center + Vector2(cell * -0.06, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.22), center + Vector2(cell * 0.06, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * 0.22), center + Vector2(0, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.04), center + Vector2(cell * -0.20, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.20, cell * 0.10), center + Vector2(cell * -0.20, cell * -0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.20, cell * -0.04), center + Vector2(0, cell * -0.04), mark, 2.0)
	_fleuron_tick(center, facing, mark)
	if flooded:
		_fleuron_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_fleuron_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_fleuron_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _fleuron_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_egg(at: Vector2i, rot: int) -> void:
	# A small oval leaf.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.egg_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.12, cell * 0.06), center + Vector2(0, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.22), center + Vector2(cell * 0.12, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.12, cell * 0.06), center + Vector2(0, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.22), center + Vector2(cell * -0.12, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, 0), center + Vector2(cell * 0.06, 0), mark, 2.0)
	_egg_tick(center, facing, mark)
	if flooded:
		_egg_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_egg_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_egg_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _egg_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_dart(at: Vector2i, rot: int) -> void:
	# A pointed leaf on a short shaft.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.dart_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(0, cell * 0.30), center + Vector2(0, cell * -0.02), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.06), center + Vector2(0, cell * -0.28), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.28), center + Vector2(cell * 0.16, cell * 0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.12, cell * 0.16), center + Vector2(0, cell * 0.02), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.02), center + Vector2(cell * 0.12, cell * 0.16), mark, 2.0)
	_dart_tick(center, facing, mark)
	if flooded:
		_dart_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_dart_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_dart_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _dart_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_crocket(at: Vector2i, rot: int) -> void:
	# A hooked bud on a stem.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.crocket_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.04, cell * 0.30), center + Vector2(cell * -0.04, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * -0.06), center + Vector2(cell * 0.18, cell * -0.24), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.24), center + Vector2(cell * 0.26, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.26, cell * -0.08), center + Vector2(cell * 0.08, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.10), center + Vector2(cell * 0.02, cell * -0.02), mark, 2.0)
	_crocket_tick(center, facing, mark)
	if flooded:
		_crocket_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_crocket_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_crocket_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _crocket_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_crossette(at: Vector2i, rot: int) -> void:
	# An architrave ear: a horizontal run with a stepped return.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.crossette_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.08), center + Vector2(cell * 0.10, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * -0.08), center + Vector2(cell * 0.10, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * -0.22), center + Vector2(cell * 0.28, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * -0.22), center + Vector2(cell * 0.28, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * 0.08), center + Vector2(cell * -0.28, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.08), center + Vector2(cell * -0.28, cell * -0.08), mark, 2.0)
	_crossette_tick(center, facing, mark)
	if flooded:
		_crossette_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_crossette_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_crossette_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _crossette_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_console(at: Vector2i, rot: int) -> void:
	# A scrolled bracket: a stem with a top curl and a bottom curl.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.console_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.08, cell * -0.30), center + Vector2(cell * 0.18, cell * -0.30), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.30), center + Vector2(cell * 0.18, cell * -0.14), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.14), center + Vector2(cell * -0.04, cell * -0.14), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * -0.14), center + Vector2(cell * -0.04, cell * 0.14), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * 0.14), center + Vector2(cell * -0.22, cell * 0.14), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.14), center + Vector2(cell * -0.22, cell * 0.30), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.30), center + Vector2(cell * 0.06, cell * 0.30), mark, 2.0)
	_console_tick(center, facing, mark)
	if flooded:
		_console_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_console_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_console_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _console_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.40, center + outward * cell * 0.52, mark, 2.0)

func _draw_cartouche(at: Vector2i, rot: int) -> void:
	# An oval plaque: six straight chords around a short center bar.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.cartouche_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * -0.28), center + Vector2(cell * 0.18, cell * -0.28), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.28), center + Vector2(cell * 0.32, cell * 0.0), mark, 2.0)
	draw_line(center + Vector2(cell * 0.32, cell * 0.0), center + Vector2(cell * 0.18, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * 0.28), center + Vector2(cell * -0.18, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * 0.28), center + Vector2(cell * -0.32, cell * 0.0), mark, 2.0)
	draw_line(center + Vector2(cell * -0.32, cell * 0.0), center + Vector2(cell * -0.18, cell * -0.28), mark, 2.0)
	draw_line(center + Vector2(cell * -0.10, cell * 0.0), center + Vector2(cell * 0.10, cell * 0.0), mark, 2.0)
	_cartouche_tick(center, facing, mark)
	if flooded:
		_cartouche_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_cartouche_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_cartouche_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _cartouche_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.38, center + outward * cell * 0.50, mark, 2.0)

func _draw_corbel(at: Vector2i, rot: int) -> void:
	# A wall bracket: a level ledge over a sloping brace. Dry marks sit on the
	# facing and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.corbel_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.32, cell * -0.20), center + Vector2(cell * 0.32, cell * -0.20), mark, 2.0)
	draw_line(center + Vector2(cell * -0.32, cell * -0.06), center + Vector2(cell * 0.32, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.32, cell * -0.20), center + Vector2(cell * -0.32, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.32, cell * -0.20), center + Vector2(cell * 0.32, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * -0.06), center + Vector2(cell * -0.16, cell * 0.26), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.26), center + Vector2(cell * 0.28, cell * -0.06), mark, 2.0)
	_corbel_tick(center, facing, mark)
	if flooded:
		_corbel_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_corbel_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_corbel_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _corbel_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_cordon(at: Vector2i, rot: int) -> void:
	# A horizontal string course with a lower lip. Dry marks sit on the facing
	# and both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.cordon_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.34, cell * -0.08), center + Vector2(cell * 0.34, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.34, cell * 0.08), center + Vector2(cell * 0.34, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.34, cell * -0.08), center + Vector2(cell * -0.34, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.34, cell * -0.08), center + Vector2(cell * 0.34, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * 0.08), center + Vector2(cell * -0.26, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(cell * 0.26, cell * 0.08), center + Vector2(cell * 0.26, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * 0.24), center + Vector2(cell * 0.26, cell * 0.24), mark, 2.0)
	_cordon_tick(center, facing, mark)
	if flooded:
		_cordon_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_cordon_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_cordon_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _cordon_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_respond(at: Vector2i, rot: int) -> void:
	# A wall pier with a projecting capital. Dry marks sit on the facing and
	# both neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.respond_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * 0.30), center + Vector2(cell * -0.18, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.30), center + Vector2(cell * 0.08, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * 0.30), center + Vector2(cell * 0.08, cell * 0.30), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * -0.06), center + Vector2(cell * 0.22, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * -0.06), center + Vector2(cell * -0.30, cell * -0.24), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.06), center + Vector2(cell * 0.22, cell * -0.24), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * -0.24), center + Vector2(cell * 0.22, cell * -0.24), mark, 2.0)
	_respond_tick(center, facing, mark)
	if flooded:
		_respond_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_respond_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_respond_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _respond_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_tympanum(at: Vector2i, rot: int) -> void:
	# A pediment: a triangle seated on a rectangular base. Dry marks sit on
	# the facing and both neighbors. Flooded marks sit on the facing and the
	# opposite heading.
	var center := _center(at)
	var facing := Tracer.tympanum_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.34, cell * 0.02), center + Vector2(0, cell * -0.30), mark, 2.0)
	draw_line(center + Vector2(cell * 0.34, cell * 0.02), center + Vector2(0, cell * -0.30), mark, 2.0)
	draw_line(center + Vector2(cell * -0.34, cell * 0.02), center + Vector2(cell * 0.34, cell * 0.02), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.02), center + Vector2(cell * -0.28, cell * 0.26), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * 0.02), center + Vector2(cell * 0.28, cell * 0.26), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.26), center + Vector2(cell * 0.28, cell * 0.26), mark, 2.0)
	_tympanum_tick(center, facing, mark)
	if flooded:
		_tympanum_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_tympanum_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_tympanum_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _tympanum_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_spandrel(at: Vector2i, rot: int) -> void:
	# A triangular field, point up, with a level base. Dry marks sit on the
	# facing and both neighbors. Flooded marks sit on the facing and the
	# opposite heading.
	var center := _center(at)
	var facing := Tracer.spandrel_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(0, cell * -0.30), center + Vector2(cell * -0.32, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.30), center + Vector2(cell * 0.32, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.32, cell * 0.22), center + Vector2(cell * 0.32, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * -0.04), center + Vector2(cell * 0.16, cell * -0.04), mark, 2.0)
	_spandrel_tick(center, facing, mark)
	if flooded:
		_spandrel_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_spandrel_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_spandrel_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _spandrel_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_dosseret(at: Vector2i, rot: int) -> void:
	# A squared block on a narrower bed, with a wider cap above the joint.
	# Dry marks sit on the facing and both neighbors. Flooded marks sit on
	# the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.dosseret_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.32, cell * -0.24), center + Vector2(cell * 0.32, cell * -0.24), mark, 2.0)
	draw_line(center + Vector2(cell * -0.32, cell * -0.24), center + Vector2(cell * -0.32, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * 0.32, cell * -0.24), center + Vector2(cell * 0.32, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.32, cell * -0.06), center + Vector2(cell * 0.32, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * -0.06), center + Vector2(cell * -0.18, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.06), center + Vector2(cell * 0.18, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * 0.24), center + Vector2(cell * 0.18, cell * 0.24), mark, 2.0)
	_dosseret_tick(center, facing, mark)
	if flooded:
		_dosseret_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_dosseret_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_dosseret_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _dosseret_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.36, center + outward * cell * 0.48, mark, 2.0)

func _draw_keystone(at: Vector2i, rot: int) -> void:
	# A crown wedge, wide along the top and narrow along the bed. Dry marks
	# sit on the facing and both neighbors. Flooded marks sit on the facing
	# and the opposite heading.
	var center := _center(at)
	var facing := Tracer.keystone_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.18), center + Vector2(cell * 0.28, cell * -0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * -0.18), center + Vector2(cell * -0.12, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * -0.18), center + Vector2(cell * 0.12, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.12, cell * 0.22), center + Vector2(cell * 0.12, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.18), center + Vector2(0, cell * 0.22), mark, 2.0)
	_keystone_tick(center, facing, mark)
	if flooded:
		_keystone_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_keystone_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_keystone_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _keystone_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.48, mark, 2.0)

func _draw_extrados(at: Vector2i, rot: int) -> void:
	# The outer curve of the arch, bowed above a short inner chord. Dry marks
	# sit on the facing and both neighbors. Flooded marks sit on the facing
	# and the opposite heading.
	var center := _center(at)
	var facing := Tracer.extrados_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_arc(center + Vector2(0, cell * 0.24), cell * 0.46, PI + 0.9, TAU - 0.9, 12, mark, 2.0)
	draw_line(center + Vector2(cell * -0.20, cell * -0.02), center + Vector2(cell * 0.20, cell * -0.02), mark, 2.0)
	draw_line(center + Vector2(cell * -0.20, cell * -0.02), center + Vector2(cell * -0.28, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.20, cell * -0.02), center + Vector2(cell * 0.28, cell * -0.16), mark, 2.0)
	_extrados_tick(center, facing, mark)
	if flooded:
		_extrados_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_extrados_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_extrados_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _extrados_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.48, mark, 2.0)

func _draw_intrados(at: Vector2i, rot: int) -> void:
	# The inner curve of the arch, with the springing line below it. Dry marks
	# sit on the facing and both neighbors. Flooded marks sit on the facing
	# and the opposite heading.
	var center := _center(at)
	var facing := Tracer.intrados_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_arc(center + Vector2(0, cell * 0.06), cell * 0.30, PI + 0.35, TAU - 0.35, 14, mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * -0.04), center + Vector2(cell * -0.26, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.26, cell * -0.04), center + Vector2(cell * 0.26, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * 0.22), center + Vector2(cell * 0.26, cell * 0.22), mark, 2.0)
	_intrados_tick(center, facing, mark)
	if flooded:
		_intrados_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_intrados_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_intrados_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _intrados_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.48, mark, 2.0)

func _draw_springer(at: Vector2i, rot: int) -> void:
	# The first arch stone on its bed. Dry marks sit on the facing and both
	# neighbors. Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.springer_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.26, cell * 0.22), center + Vector2(cell * 0.26, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.26, cell * 0.22), center + Vector2(cell * 0.26, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * 0.22), center + Vector2(cell * -0.08, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.16), center + Vector2(cell * 0.26, cell * -0.08), mark, 2.0)
	draw_arc(center + Vector2(cell * -0.08, cell * 0.02), cell * 0.10, PI, TAU, 8, mark, 2.0)
	_springer_tick(center, facing, mark)
	if flooded:
		_springer_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_springer_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_springer_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _springer_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.48, mark, 2.0)

func _draw_skewback(at: Vector2i, rot: int) -> void:
	# A raked springing stone. Dry marks sit on the facing and both neighbors.
	# Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.skewback_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * 0.20), center + Vector2(cell * 0.28, cell * 0.20), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.20), center + Vector2(cell * 0.28, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.28, cell * -0.22), center + Vector2(cell * 0.28, cell * 0.20), mark, 2.0)
	draw_line(center + Vector2(cell * 0.04, cell * -0.06), center + Vector2(cell * 0.28, cell * -0.06), mark, 2.0)
	_skewback_tick(center, facing, mark)
	if flooded:
		_skewback_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_skewback_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_skewback_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _skewback_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.46, mark, 2.0)

func _draw_kneeler(at: Vector2i, rot: int) -> void:
	# A sloping seat. Dry marks sit on the facing and both neighbors.
	# Flooded marks sit on the facing and the opposite heading.
	var center := _center(at)
	var facing := Tracer.kneeler_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.24, cell * -0.18), center + Vector2(cell * 0.24, cell * -0.02), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * -0.18), center + Vector2(cell * -0.24, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.24, cell * -0.02), center + Vector2(cell * 0.24, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * 0.16), center + Vector2(cell * 0.24, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * -0.14), center + Vector2(cell * -0.04, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * 0.04), center + Vector2(cell * 0.08, cell * 0.04), mark, 2.0)
	_kneeler_tick(center, facing, mark)
	if flooded:
		_kneeler_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_kneeler_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_kneeler_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _kneeler_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.30, center + outward * cell * 0.44, mark, 2.0)

func _draw_voussoir(at: Vector2i, rot: int) -> void:
	# A wedge stone. Dry marks sit on the facing and the opposite heading.
	# Flooded marks sit on every heading except the opposite.
	var center := _center(at)
	var facing := Tracer.voussoir_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.26, cell * -0.18), center + Vector2(cell * 0.26, cell * -0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.10, cell * 0.18), center + Vector2(cell * 0.10, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * -0.18), center + Vector2(cell * -0.10, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * 0.26, cell * -0.18), center + Vector2(cell * 0.10, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * 0.0, cell * -0.18), center + Vector2(cell * 0.0, cell * 0.18), mark, 2.0)
	_voussoir_tick(center, facing, mark)
	if flooded:
		_voussoir_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_voussoir_tick(center, Tracer.rotate_dir(facing, -1), mark)
	else:
		_voussoir_tick(center, Tracer.rotate_dir(facing, 2), mark)

func _voussoir_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.46, mark, 2.0)

func _draw_closer(at: Vector2i, rot: int) -> void:
	# A cut brick that closes the course. Dry marks sit on the facing and the
	# opposite heading. Flooded marks sit on every heading except the opposite.
	var center := _center(at)
	var facing := Tracer.closer_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.16), center + Vector2(cell * 0.22, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.16), center + Vector2(cell * 0.06, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * -0.16), center + Vector2(cell * -0.22, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.16), center + Vector2(cell * 0.06, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * -0.16), center + Vector2(cell * -0.04, cell * 0.16), mark, 2.0)
	_closer_tick(center, facing, mark)
	if flooded:
		_closer_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_closer_tick(center, Tracer.rotate_dir(facing, -1), mark)
	else:
		_closer_tick(center, Tracer.rotate_dir(facing, 2), mark)

func _closer_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.30, center + outward * cell * 0.44, mark, 2.0)

func _draw_perpend(at: Vector2i, rot: int) -> void:
	# A through-stone. Dry marks sit on the facing and the opposite heading.
	# Flooded marks sit on every heading except the opposite.
	var center := _center(at)
	var facing := Tracer.perpend_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.30, cell * -0.10), center + Vector2(cell * 0.30, cell * -0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * 0.10), center + Vector2(cell * 0.30, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.30, cell * -0.10), center + Vector2(cell * -0.30, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * 0.30, cell * -0.10), center + Vector2(cell * 0.30, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.10, cell * -0.22), center + Vector2(cell * -0.10, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.10, cell * -0.22), center + Vector2(cell * 0.10, cell * 0.22), mark, 2.0)
	_perpend_tick(center, facing, mark)
	if flooded:
		_perpend_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_perpend_tick(center, Tracer.rotate_dir(facing, -1), mark)
	else:
		_perpend_tick(center, Tracer.rotate_dir(facing, 2), mark)

func _perpend_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.46, mark, 2.0)

func _draw_quoin(at: Vector2i, rot: int) -> void:
	# A corner block. Dry marks sit on the facing and the opposite heading.
	# Flooded marks sit on every heading except the opposite.
	var center := _center(at)
	var facing := Tracer.quoin_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.24, cell * -0.24), center + Vector2(cell * 0.18, cell * -0.24), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * -0.24), center + Vector2(cell * -0.24, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.24), center + Vector2(cell * 0.18, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.24, cell * 0.18), center + Vector2(cell * -0.08, cell * 0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.18), center + Vector2(cell * -0.08, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.18, cell * -0.08), center + Vector2(cell * -0.08, cell * -0.08), mark, 2.0)
	_quoin_tick(center, facing, mark)
	if flooded:
		_quoin_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_quoin_tick(center, Tracer.rotate_dir(facing, -1), mark)
	else:
		_quoin_tick(center, Tracer.rotate_dir(facing, 2), mark)

func _quoin_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.44, mark, 2.0)

func _draw_ashlar(at: Vector2i, rot: int) -> void:
	# A dressed block. Dry marks sit on the facing and the next clockwise
	# heading. Flooded marks sit on every heading except that clockwise one.
	var center := _center(at)
	var facing := Tracer.ashlar_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.22), center + Vector2(cell * 0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * -0.22), center + Vector2(cell * -0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.22), center + Vector2(cell * 0.22, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.0), center + Vector2(cell * 0.22, cell * 0.0), mark, 2.0)
	_ashlar_tick(center, facing, mark)
	if flooded:
		_ashlar_tick(center, Tracer.rotate_dir(facing, -1), mark)
		_ashlar_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_ashlar_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _ashlar_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.44, mark, 2.0)

func _draw_cripple(at: Vector2i, rot: int) -> void:
	# A short brace. Dry marks sit on the facing and the next clockwise
	# heading. Flooded marks sit on every heading except that clockwise one.
	var center := _center(at)
	var facing := Tracer.cripple_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.16, cell * -0.24), center + Vector2(cell * -0.16, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(cell * 0.16, cell * -0.24), center + Vector2(cell * 0.16, cell * 0.24), mark, 2.0)
	draw_line(center + Vector2(cell * -0.16, cell * 0.18), center + Vector2(cell * 0.16, cell * -0.18), mark, 2.0)
	_cripple_tick(center, facing, mark)
	if flooded:
		_cripple_tick(center, Tracer.rotate_dir(facing, -1), mark)
		_cripple_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_cripple_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _cripple_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.44, mark, 2.0)

func _draw_dwang(at: Vector2i, rot: int) -> void:
	# A short horizontal strut. Dry marks sit on the facing and the next
	# clockwise heading. Flooded marks sit on every heading except that
	# clockwise one.
	var center := _center(at)
	var facing := Tracer.dwang_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.26, cell * -0.16), center + Vector2(cell * 0.26, cell * -0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.26, cell * 0.16), center + Vector2(cell * 0.26, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * -0.16), center + Vector2(cell * -0.08, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * -0.16), center + Vector2(cell * 0.08, cell * 0.16), mark, 2.0)
	_dwang_tick(center, facing, mark)
	if flooded:
		_dwang_tick(center, Tracer.rotate_dir(facing, -1), mark)
		_dwang_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_dwang_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _dwang_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.LEFT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.44, mark, 2.0)

func _draw_chambranle(at: Vector2i, rot: int) -> void:
	# A frame around the opening. Dry marks sit on the facing and the next
	# clockwise heading. Flooded marks sit on every heading except that
	# clockwise one.
	var center := _center(at)
	var facing := Tracer.chambranle_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.28), center + Vector2(cell * 0.22, cell * -0.28), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * -0.28), center + Vector2(cell * -0.22, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * 0.22, cell * -0.28), center + Vector2(cell * 0.22, cell * 0.28), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.28), center + Vector2(cell * 0.22, cell * 0.28), mark, 2.0)
	_chambranle_tick(center, facing, mark)
	if flooded:
		_chambranle_tick(center, Tracer.rotate_dir(facing, -1), mark)
		_chambranle_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_chambranle_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _chambranle_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.UP
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.34, center + outward * cell * 0.46, mark, 2.0)

func _draw_nogging(at: Vector2i, rot: int) -> void:
	# Bricks set on edge between studs. Dry marks sit on the facing and the
	# next counterclockwise heading. Flooded marks sit on every heading except
	# that counterclockwise one.
	var center := _center(at)
	var facing := Tracer.nogging_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.28, cell * -0.18), center + Vector2(cell * 0.28, cell * -0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, 0.0), center + Vector2(cell * 0.28, 0.0), mark, 2.0)
	draw_line(center + Vector2(cell * -0.28, cell * 0.18), center + Vector2(cell * 0.28, cell * 0.18), mark, 2.0)
	_nogging_tick(center, facing, mark)
	if flooded:
		_nogging_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_nogging_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_nogging_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _nogging_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.RIGHT
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.32, center + outward * cell * 0.44, mark, 2.0)

func _draw_backband(at: Vector2i, rot: int) -> void:
	# A strip behind the lining. Dry marks sit on the facing and the next
	# counterclockwise heading. Flooded marks sit on every heading except that
	# counterclockwise one.
	var center := _center(at)
	var facing := Tracer.backband_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.34, cell * -0.22), center + Vector2(cell * 0.34, cell * -0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.34, cell * 0.22), center + Vector2(cell * 0.34, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * -0.34, cell * -0.22), center + Vector2(cell * -0.34, cell * 0.22), mark, 2.0)
	draw_line(center + Vector2(cell * 0.34, cell * -0.22), center + Vector2(cell * 0.34, cell * 0.22), mark, 2.0)
	_backband_tick(center, facing, mark)
	if flooded:
		_backband_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_backband_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_backband_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _backband_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.38, center + outward * cell * 0.48, mark, 2.0)

func _draw_lining(at: Vector2i, rot: int) -> void:
	# An inner board. Dry marks sit on the facing and the next counterclockwise
	# heading. Flooded marks sit on every heading except that counterclockwise one.
	var center := _center(at)
	var facing := Tracer.lining_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.2, cell * -0.12), center + Vector2(cell * 0.2, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.2, cell * 0.12), center + Vector2(cell * 0.2, cell * 0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.2, cell * -0.12), center + Vector2(cell * -0.2, cell * 0.12), mark, 2.0)
	draw_line(center + Vector2(cell * 0.2, cell * -0.12), center + Vector2(cell * 0.2, cell * 0.12), mark, 2.0)
	_lining_tick(center, facing, mark)
	if flooded:
		_lining_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_lining_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_lining_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _lining_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.3, center + outward * cell * 0.42, mark, 2.0)

func _draw_scoinson(at: Vector2i, rot: int) -> void:
	# A corner return. Dry marks sit on the facing and the next
	# counterclockwise heading. Flooded marks sit on every heading except that
	# counterclockwise one.
	var center := _center(at)
	var facing := Tracer.scoinson_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * -0.18), center + Vector2(cell * 0.06, cell * -0.18), mark, 2.0)
	draw_line(center + Vector2(cell * -0.18, cell * -0.18), center + Vector2(cell * -0.18, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * -0.06), center + Vector2(cell * 0.16, cell * -0.06), mark, 2.0)
	_scoinson_tick(center, facing, mark)
	if flooded:
		_scoinson_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_scoinson_tick(center, Tracer.rotate_dir(facing, 2), mark)
	else:
		_scoinson_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _scoinson_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.4, mark, 2.0)

func _draw_scontion(at: Vector2i, rot: int) -> void:
	# A returned jamb. Dry and flooded marks sit on the facing and the next
	# counterclockwise heading.
	var center := _center(at)
	var facing := Tracer.scontion_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.16, cell * -0.12), center + Vector2(cell * -0.04, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * -0.12), center + Vector2(cell * -0.04, cell * 0.12), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * 0.12), center + Vector2(cell * 0.14, cell * 0.12), mark, 2.0)
	_scontion_tick(center, facing, mark)
	_scontion_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _scontion_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.4, mark, 2.0)

func _draw_ingo(at: Vector2i, rot: int) -> void:
	# A returning cheek. Dry marks sit on the facing and the next
	# counterclockwise heading. Flooded marks sit on the facing and the next
	# clockwise heading.
	var center := _center(at)
	var facing := Tracer.ingo_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.14, cell * -0.14), center + Vector2(cell * 0.02, cell * -0.02), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * -0.02), center + Vector2(cell * 0.14, cell * 0.10), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.08), center + Vector2(cell * 0.10, cell * -0.06), mark, 2.0)
	if flooded:
		_ingo_tick(center, facing, mark)
		_ingo_tick(center, Tracer.rotate_dir(facing, 1), mark)
		return
	_ingo_tick(center, facing, mark)
	_ingo_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _ingo_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.4, mark, 2.0)

func _draw_arris(at: Vector2i, rot: int) -> void:
	# A sharp edge. Dry marks sit on the facing and the next counterclockwise
	# heading. Flooded marks sit on every heading except the facing.
	var center := _center(at)
	var facing := Tracer.arris_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.16, cell * -0.04), center + Vector2(cell * 0.02, cell * -0.04), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * -0.04), center + Vector2(cell * 0.02, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.08, cell * 0.08), center + Vector2(cell * 0.10, cell * 0.08), mark, 2.0)
	if flooded:
		_arris_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_arris_tick(center, Tracer.rotate_dir(facing, 2), mark)
		_arris_tick(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_arris_tick(center, facing, mark)
	_arris_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _arris_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.4, mark, 2.0)

func _draw_reveal(at: Vector2i, rot: int) -> void:
	# A slit in the edge. Dry marks sit on the facing and the next
	# counterclockwise heading. Flooded marks sit on every heading except the opposite.
	var center := _center(at)
	var facing := Tracer.reveal_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.05, cell * -0.16), center + Vector2(cell * -0.05, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * 0.05, cell * -0.16), center + Vector2(cell * 0.05, cell * 0.16), mark, 2.0)
	draw_line(center + Vector2(cell * -0.05, cell * 0.16), center + Vector2(cell * 0.05, cell * 0.16), mark, 2.0)
	if flooded:
		_reveal_tick(center, facing, mark)
		_reveal_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_reveal_tick(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_reveal_tick(center, facing, mark)
	_reveal_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _reveal_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.28, center + outward * cell * 0.4, mark, 2.0)

func _draw_splay(at: Vector2i, rot: int) -> void:
	# A flared cheek. Dry marks sit on the facing and the next counterclockwise
	# heading. Flooded marks sit on the two perpendicular headings.
	var center := _center(at)
	var facing := Tracer.splay_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.16, cell * -0.12), center + Vector2(cell * -0.04, cell * 0.04), mark, 2.0)
	draw_line(center + Vector2(cell * -0.04, cell * 0.04), center + Vector2(cell * 0.04, cell * 0.12), mark, 2.0)
	draw_line(center + Vector2(cell * 0.04, cell * 0.12), center + Vector2(cell * 0.16, cell * 0.02), mark, 2.0)
	if flooded:
		_splay_tick(center, Tracer.rotate_dir(facing, 1), mark)
		_splay_tick(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_splay_tick(center, facing, mark)
	_splay_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _splay_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.26, center + outward * cell * 0.38, mark, 2.0)

func _draw_embrasure(at: Vector2i, rot: int) -> void:
	# A splayed opening. Dry marks sit on the facing and the next
	# counterclockwise heading. Flooded marks sit on the facing and the opposite.
	var center := _center(at)
	var facing := Tracer.embrasure_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * -0.1), center + Vector2(cell * -0.06, cell * 0.1), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.1), center + Vector2(cell * 0.06, cell * 0.1), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * 0.1), center + Vector2(cell * 0.18, cell * -0.1), mark, 2.0)
	if flooded:
		_embrasure_tick(center, facing, mark)
		_embrasure_tick(center, Tracer.rotate_dir(facing, 2), mark)
		return
	_embrasure_tick(center, facing, mark)
	_embrasure_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _embrasure_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.36, mark, 2.0)

func _draw_nosing(at: Vector2i, rot: int) -> void:
	# A rounded edge. Dry marks sit on the facing and the next counterclockwise
	# heading. The flooded mark sits only on the opposite heading.
	var center := _center(at)
	var facing := Tracer.nosing_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.16, cell * 0.08), center + Vector2(cell * 0.02, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.02, cell * 0.08), center + Vector2(cell * 0.1, cell * 0.02), mark, 2.0)
	draw_line(center + Vector2(cell * 0.1, cell * 0.02), center + Vector2(cell * 0.14, cell * -0.08), mark, 2.0)
	if flooded:
		_nosing_tick(center, Tracer.rotate_dir(facing, 2), mark)
		return
	_nosing_tick(center, facing, mark)
	_nosing_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _nosing_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.22, center + outward * cell * 0.34, mark, 2.0)

func _draw_bolection(at: Vector2i, rot: int) -> void:
	# A raised step. Dry marks sit on the facing and the next counterclockwise
	# heading. The flooded mark sits only on the facing.
	var center := _center(at)
	var facing := Tracer.bolection_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.18, cell * 0.08), center + Vector2(cell * -0.06, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * 0.08), center + Vector2(cell * -0.06, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * -0.08), center + Vector2(cell * 0.08, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * -0.08), center + Vector2(cell * 0.08, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.08, cell * 0.08), center + Vector2(cell * 0.18, cell * 0.08), mark, 2.0)
	if flooded:
		_bolection_tick(center, facing, mark)
		return
	_bolection_tick(center, facing, mark)
	_bolection_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _bolection_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.22, center + outward * cell * 0.34, mark, 2.0)

func _bellcast_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_talon(at: Vector2i, rot: int) -> void:
	# A rising hook. Dry marks sit on the facing and the next counterclockwise
	# heading. The flooded mark sits only on the counterclockwise heading.
	var center := _center(at)
	var facing := Tracer.talon_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.16, cell * 0.1), center + Vector2(0, cell * -0.12), mark, 2.0)
	draw_line(center + Vector2(0, cell * -0.12), center + Vector2(cell * 0.16, cell * 0.02), mark, 2.0)
	if flooded:
		_talon_tick(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_talon_tick(center, facing, mark)
	_talon_tick(center, Tracer.rotate_dir(facing, -1), mark)

func _talon_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_trochilus(at: Vector2i, rot: int) -> void:
	# A hollow. Dry marks sit on the facing and the next clockwise heading.
	# Flooded marks sit on the opposite and the next counterclockwise heading.
	var center := _center(at)
	var facing := Tracer.trochilus_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.2, cell * -0.1), center + Vector2(0, cell * 0.12), mark, 2.0)
	draw_line(center + Vector2(0, cell * 0.12), center + Vector2(cell * 0.2, cell * -0.1), mark, 2.0)
	if flooded:
		for step in [2, -1]:
			var turn := int(step)
			_trochilus_tick(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_trochilus_tick(center, facing, mark)
	_trochilus_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _trochilus_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_girdle(at: Vector2i, rot: int) -> void:
	# A double band. Dry marks sit on the facing and the next clockwise heading.
	# Flooded marks sit on the opposite and the next clockwise heading.
	var center := _center(at)
	var facing := Tracer.girdle_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * -0.06), center + Vector2(cell * 0.22, cell * -0.06), mark, 2.0)
	draw_line(center + Vector2(cell * -0.22, cell * 0.08), center + Vector2(cell * 0.22, cell * 0.08), mark, 2.0)
	if flooded:
		for step in [2, 1]:
			var turn := int(step)
			_girdle_tick(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_girdle_tick(center, facing, mark)
	_girdle_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _girdle_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_chamfer(at: Vector2i, rot: int) -> void:
	# A beveled edge. Dry marks sit on the facing and the next clockwise heading.
	# Flooded marks sit on every heading.
	var center := _center(at)
	var facing := Tracer.chamfer_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.22, cell * 0.16), center + Vector2(cell * 0.22, cell * -0.16), mark, 2.0)
	if flooded:
		for step in [0, 1, 2, -1]:
			var turn := int(step)
			_chamfer_tick(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_chamfer_tick(center, facing, mark)
	_chamfer_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _chamfer_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_sima(at: Vector2i, rot: int) -> void:
	# A gutter lip. Dry marks sit on the facing and the next clockwise heading.
	# Flooded marks sit on every heading except the clockwise one.
	var center := _center(at)
	var facing := Tracer.sima_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	draw_line(center + Vector2(cell * -0.2, cell * 0.06), center + Vector2(cell * -0.06, cell * -0.08), mark, 2.0)
	draw_line(center + Vector2(cell * -0.06, cell * -0.08), center + Vector2(cell * 0.06, cell * 0.08), mark, 2.0)
	draw_line(center + Vector2(cell * 0.06, cell * 0.08), center + Vector2(cell * 0.2, cell * -0.04), mark, 2.0)
	if flooded:
		for step in [0, 2, -1]:
			var turn := int(step)
			_sima_tick(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_sima_tick(center, facing, mark)
	_sima_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _sima_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_diazoma(at: Vector2i, rot: int) -> void:
	# A horizontal walkway. Dry marks sit on the facing and the next clockwise
	# heading. Flooded marks sit on every heading except the counterclockwise one.
	var center := _center(at)
	var facing := Tracer.diazoma_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var band := Rect2(center - Vector2(cell * 0.22, cell * 0.08), Vector2(cell * 0.44, cell * 0.16))
	draw_rect(band, mark, false, 2.0)
	draw_line(band.position + Vector2(cell * 0.08, cell * 0.08), band.position + Vector2(cell * 0.36, cell * 0.08), mark, 2.0)
	if flooded:
		for step in [0, 1, 2]:
			var turn := int(step)
			_diazoma_tick(center, Tracer.rotate_dir(facing, turn), mark)
		return
	_diazoma_tick(center, facing, mark)
	_diazoma_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _diazoma_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_antepagment(at: Vector2i, rot: int) -> void:
	# A tall casing. Dry marks sit on the facing and the next clockwise
	# heading. Flooded marks sit on the facing and the next counterclockwise
	# heading.
	var center := _center(at)
	var facing := Tracer.antepagment_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var panel := Rect2(center - Vector2(cell * 0.1, cell * 0.22), Vector2(cell * 0.2, cell * 0.44))
	draw_rect(panel, mark, false, 2.0)
	draw_line(panel.position + Vector2(cell * 0.1, cell * 0.08), panel.position + Vector2(cell * 0.1, cell * 0.36), mark, 2.0)
	if flooded:
		_antepagment_tick(center, facing, mark)
		_antepagment_tick(center, Tracer.rotate_dir(facing, -1), mark)
		return
	_antepagment_tick(center, facing, mark)
	_antepagment_tick(center, Tracer.rotate_dir(facing, 1), mark)

func _antepagment_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.24, center + outward * cell * 0.34, mark, 2.0)

func _draw_metope(at: Vector2i, rot: int) -> void:
	# A square panel. A dry mark sits on the facing. A flooded mark sits on
	# the opposite.
	var center := _center(at)
	var facing := Tracer.metope_facing(rot)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var mark := Palette.GLASS_EDGE if not flooded else Palette.FOAM
	var panel := Rect2(center - Vector2(cell * 0.16, cell * 0.16), Vector2(cell * 0.32, cell * 0.32))
	draw_rect(panel, mark, false, 2.0)
	draw_line(panel.position + Vector2(cell * 0.06, cell * 0.16), panel.position + Vector2(cell * 0.26, cell * 0.16), mark, 2.0)
	if flooded:
		_metope_tick(center, Tracer.rotate_dir(facing, 2), mark)
		return
	_metope_tick(center, facing, mark)

func _metope_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.2, center + outward * cell * 0.3, mark, 2.0)

func _antefix_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.2, center + outward * cell * 0.3, mark, 2.0)

func _acroterion_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.2, center + outward * cell * 0.3, mark, 2.0)

func _triglyph_tick(center: Vector2, dir: String, mark: Color) -> void:
	var outward := Vector2.DOWN
	match dir:
		"N":
			outward = Vector2.UP
		"E":
			outward = Vector2.RIGHT
		"S":
			outward = Vector2.DOWN
		_:
			outward = Vector2.LEFT
	draw_line(center + outward * cell * 0.2, center + outward * cell * 0.3, mark, 2.0)

func _scotia_post(center: Vector2, dir: String, sx: float, sy: float, reach: float, thick: float, pocket: float) -> Rect2:
	if dir == "N" or dir == "S":
		var y := center.y + sy * reach - (thick if sy > 0.0 else 0.0)
		var far := center.x - sx * reach
		var near := center.x + sx * (reach - pocket)
		return Rect2(Vector2(minf(far, near), y), Vector2(absf(near - far), thick))
	var x := center.x + sx * reach - (thick if sx > 0.0 else 0.0)
	var far_y := center.y - sy * reach
	var near_y := center.y + sy * (reach - pocket)
	return Rect2(Vector2(x, minf(far_y, near_y)), Vector2(thick, absf(near_y - far_y)))

func _scotia_fillet(post: Rect2, dir: String, flooded: bool) -> void:
	var fillet := Palette.GATE if not flooded else Palette.FOAM
	fillet.a = 0.95
	match dir:
		"N":
			draw_line(post.position + Vector2(3, post.size.y - 2), post.position + Vector2(post.size.x - 3, post.size.y - 2), fillet, 2.0)
		"S":
			draw_line(post.position + Vector2(3, 2), post.position + Vector2(post.size.x - 3, 2), fillet, 2.0)
		"W":
			draw_line(post.position + Vector2(post.size.x - 2, 3), post.position + Vector2(post.size.x - 2, post.size.y - 3), fillet, 2.0)
		_:
			draw_line(post.position + Vector2(2, 3), post.position + Vector2(2, post.size.y - 3), fillet, 2.0)

func _astragal_post(center: Vector2, dir: String, sx: float, sy: float, reach: float, thick: float, pocket: float) -> Rect2:
	if dir == "N" or dir == "S":
		var y := center.y + sy * reach - (thick if sy > 0.0 else 0.0)
		var far := center.x - sx * reach
		var near := center.x + sx * (reach - pocket)
		return Rect2(Vector2(minf(far, near), y), Vector2(absf(near - far), thick))
	var x := center.x + sx * reach - (thick if sx > 0.0 else 0.0)
	var far_y := center.y - sy * reach
	var near_y := center.y + sy * (reach - pocket)
	return Rect2(Vector2(x, minf(far_y, near_y)), Vector2(thick, absf(near_y - far_y)))

func _draw_prism(at: Vector2i, rot: int, set_in_stone: bool) -> void:
	var center := _center(at)
	var r := cell * 0.32
	var poly := PackedVector2Array([
		center + Vector2(0, -r),
		center + Vector2(r * 0.9, r * 0.7),
		center + Vector2(-r * 0.9, r * 0.7),
	])
	var glass := Palette.SET_GLASS if set_in_stone else Palette.GLASS
	draw_colored_polygon(poly, Color(glass.r, glass.g, glass.b, 0.78))
	var ports := Tracer.prism_ports(rot)
	var red_at := center + _dir_vec(str(ports["red"])) * r * 0.62
	var blue_at := center + _dir_vec(str(ports["blue"])) * r * 0.62
	draw_circle(red_at, 5.5, Palette.BEAM_RED)
	draw_circle(blue_at, 5.5, Palette.BEAM_BLUE)
	_label(red_at + Vector2(6, 4), "R", 12, Color("2a060c"))
	_label(blue_at + Vector2(6, 4), "B", 12, Color("041424"))

func _draw_pane(at: Vector2i, rot: int, set_in_stone: bool) -> void:
	var center := _center(at)
	var tint := Tracer.pane_color(rot)
	var col := Palette.BEAM_RED if tint == "red" else Palette.BEAM_BLUE
	var rect := Rect2(center - Vector2(cell * 0.22, cell * 0.30), Vector2(cell * 0.44, cell * 0.60))
	var fill := col
	fill.a = 0.38 if set_in_stone else 0.55
	draw_rect(rect, fill)
	draw_rect(rect, Palette.GLASS_EDGE, false, 2.0)
	draw_line(rect.position + Vector2(4, 6), rect.position + Vector2(rect.size.x - 8, 6), Color(1, 1, 1, 0.55), 2.0)
	var chip := Rect2(center.x - 18.0, center.y - 9.0, 36.0, 16.0)
	draw_rect(chip, Color(0.03, 0.05, 0.08, 0.78))
	_label(center + Vector2(-13, 4), tint, 13, Color.WHITE)

func _draw_lantern(lantern: Dictionary) -> void:
	var at := Vector2i(int(lantern["x"]), int(lantern["y"]))
	var center := _center(at)
	var flooded := Tracer.is_flooded(chart, puzzle_state, at)
	var body := Rect2(center - Vector2(cell * 0.16, cell * 0.22), Vector2(cell * 0.32, cell * 0.40))
	draw_rect(body, Color("3a2a22"))
	draw_rect(body, Color("6b4a32"), false, 2.0)
	var tint := str(lantern["color"])
	var glow := Palette.LANTERN_HOT if not flooded else Color("5c5148")
	var rim := Palette.LANTERN
	if tint != "white":
		glow = Palette.beam(tint) if not flooded else Color("5c5148")
		rim = Palette.beam(tint)
	draw_circle(center + Vector2(0, -2), cell * 0.12, glow)
	draw_circle(center + Vector2(0, -2), cell * 0.12, rim, false, 2.0)
	if not flooded:
		var dir := _dir_vec(str(lantern["dir"]))
		draw_line(center, center + dir * cell * 0.34, rim if tint != "white" else Palette.LANTERN, 3.0)
	if tint != "white":
		_label(center + Vector2(-14, cell * 0.36), tint, 12, Palette.beam(tint))

func _draw_dock(dock: Dictionary) -> void:
	var at := Vector2i(int(dock["x"]), int(dock["y"]))
	var rect := _cell_rect(at.x, at.y)
	var wood := Rect2(rect.position + Vector2(6, rect.size.y * 0.42), Vector2(rect.size.x - 12, rect.size.y * 0.46))
	draw_rect(wood, Palette.WOOD)
	for i in 3:
		var y := wood.position.y + 6.0 + float(i) * (wood.size.y / 3.5)
		draw_line(Vector2(wood.position.x + 3, y), Vector2(wood.position.x + wood.size.x - 3, y), Palette.WOOD_DARK, 1.5)
	if bool(dock.get("pass_other", false)):
		var slot := Rect2(wood.position.x + wood.size.x * 0.42, wood.position.y + 2.0, wood.size.x * 0.16, wood.size.y - 4.0)
		draw_rect(slot, Color(Palette.NIGHT.r, Palette.NIGHT.g, Palette.NIGHT.b, 0.55))
	var keep_dark := bool(dock.get("keep_dark", false))
	var required := "dark" if keep_dark else str(dock["color"])
	var hits: Array = trace.get("docks", {}).get(str(dock["id"]), [])
	var lamp := Palette.beam(required)
	lamp = lamp.darkened(0.55)
	if keep_dark:
		lamp = Color("243140") if hits.is_empty() else Palette.WARN
	elif hits.has(required):
		lamp = Palette.beam(required)
	elif not hits.is_empty():
		lamp = Palette.beam(str(hits[0])).darkened(0.15)
	var lamp_at := rect.position + Vector2(rect.size.x * 0.5, rect.size.y * 0.28)
	draw_rect(Rect2(lamp_at - Vector2(3, 10), Vector2(6, 12)), Palette.WOOD_DARK)
	draw_circle(lamp_at, 8.0, lamp)
	_label(rect.position + Vector2(rect.size.x * 0.5 - 18, 14), required, 13, Palette.TEXT)

func _draw_boat(boat: Dictionary) -> void:
	var at := Vector2i(int(boat["x"]), int(boat["y"]))
	var center := _center(at)
	var lit := bool(trace.get("boats", {}).get(str(boat["id"]), false))
	var hull := PackedVector2Array([
		center + Vector2(-cell * 0.34, cell * 0.02),
		center + Vector2(-cell * 0.18, cell * 0.20),
		center + Vector2(cell * 0.18, cell * 0.20),
		center + Vector2(cell * 0.34, cell * 0.02),
		center + Vector2(cell * 0.16, -cell * 0.16),
		center + Vector2(-cell * 0.16, -cell * 0.16),
	])
	draw_colored_polygon(hull, Palette.HULL)
	var rim := hull.duplicate()
	rim.append(hull[0])
	draw_polyline(rim, Palette.HULL_EDGE, 2.0)
	var cabin := Rect2(center + Vector2(-cell * 0.10, -cell * 0.12), Vector2(cell * 0.20, cell * 0.16))
	draw_rect(cabin, Color("1c2836"))
	var window := Palette.LANTERN if lit else Color("243140")
	draw_rect(Rect2(cabin.position + Vector2(4, 4), Vector2(cabin.size.x - 8, 6)), window)
	_label(center + Vector2(-18, cell * 0.36), "in light" if lit else "asleep", 11, Palette.WARN if lit else Palette.MUTED)

func _draw_piling(at: Vector2i) -> void:
	var center := _center(at)
	for offset in [Vector2(-12, 8), Vector2(0, 0), Vector2(12, 8)]:
		var post := Rect2(center + offset - Vector2(5, 16), Vector2(10, 28))
		draw_rect(post, Palette.PILE)
		draw_rect(post, Palette.PILE_EDGE, false, 1.0)
	draw_rect(Rect2(center + Vector2(-16, -18), Vector2(32, 6)), Palette.PILE_EDGE)

func _draw_shutters(at: Vector2i) -> void:
	var rect := _cell_rect(at.x, at.y)
	draw_rect(rect, Color(0.04, 0.14, 0.20, 0.42))
	for i in 3:
		var y := rect.position.y + rect.size.y * (0.30 + 0.18 * float(i))
		draw_line(Vector2(rect.position.x + 8, y), Vector2(rect.end.x - 8, y), Color(0.78, 0.92, 0.96, 0.7), 2.0)

func _label(at: Vector2, text: String, size: int, color: Color) -> void:
	var font := ThemeDB.fallback_font
	if font == null or text == "":
		return
	draw_string(font, at, text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)

func _cell_rect(c: int, r: int) -> Rect2:
	return Rect2(Vector2(c, r) * cell, Vector2(cell, cell)).grow(-3)

func _center(at: Vector2i) -> Vector2:
	return Vector2(at.x + 0.5, at.y + 0.5) * cell

func _dir_vec(dir: String) -> Vector2:
	match dir:
		"N":
			return Vector2(0, -1)
		"E":
			return Vector2(1, 0)
		"S":
			return Vector2(0, 1)
		"W":
			return Vector2(-1, 0)
	return Vector2.ZERO
