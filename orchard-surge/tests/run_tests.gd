extends SceneTree

## Headless checks for Orchard Surge. No window. Non-zero exit if any check fails.
##   godot --headless --path orchard-surge --script res://tests/run_tests.gd

const Sim = preload("res://sim/orchard_sim.gd")
const Catalog = preload("res://sim/plant_catalog.gd")
const Tooltip = preload("res://ui/plant_tooltip.gd")

var _failures := 0


func _initialize() -> void:
	print("Orchard Surge tests")
	print("Godot ", Engine.get_version_info()["string"])
	_test_tooltip_matches_sim()
	_test_planting_and_movement()
	_test_stationary_dies()
	_test_scripted_survives()
	_test_shroud_rule()
	_test_later_nights()
	_test_rind_rule()
	_test_deeper_nights()
	_test_pitch_rule()
	_test_eighth_nights()
	_test_frost_rule()
	_test_tenth_nights()
	_test_web_rule()
	_test_twelfth_nights()
	_test_glass_rule()
	_test_fourteenth_nights()
	_test_scale_rule()
	_test_sixteenth_nights()
	_test_mail_rule()
	_test_eighteenth_nights()
	_test_hide_rule()
	_test_twentieth_nights()
	_test_dusk_rule()
	_test_twenty_second_nights()
	_test_veil_rule()
	_test_twenty_fourth_nights()
	_test_pall_rule()
	_test_twenty_sixth_nights()
	_test_gloom_rule()
	_test_twenty_eighth_nights()
	_test_murk_rule()
	_test_thirtieth_nights()
	_test_dread_rule()
	_test_thirty_second_nights()
	_test_woe_rule()
	_test_thirty_fourth_nights()
	_test_blight_rule()
	_test_thirty_sixth_nights()
	_test_rot_rule()
	_test_thirty_eighth_nights()
	_test_mildew_rule()
	_test_fortieth_nights()
	_test_rust_rule()
	_test_forty_second_nights()
	_test_scab_rule()
	_test_forty_fourth_nights()
	_test_spot_rule()
	_test_forty_sixth_nights()
	_test_scald_rule()
	_test_forty_eighth_nights()
	_test_blister_rule()
	_test_fiftieth_nights()
	_test_char_rule()
	_test_fifty_second_nights()
	_test_scorch_rule()
	_test_fifty_fourth_nights()
	_test_sear_rule()
	_test_fifty_sixth_nights()
	_test_singe_rule()
	_test_fifty_eighth_nights()
	_test_brand_rule()
	_test_sixtieth_nights()
	_test_scathe_rule()
	_test_sixty_second_nights()
	_test_cauter_rule()
	_test_sixty_fourth_nights()
	_test_blain_rule()
	_test_sixty_sixth_nights()
	_test_scurf_rule()
	_test_sixty_eighth_nights()
	_test_smut_rule()
	_test_seventieth_nights()
	_test_bunt_rule()
	_test_seventy_second_nights()
	_test_ergot_rule()
	_test_seventy_fourth_nights()
	_test_canker_rule()
	_test_seventy_sixth_nights()
	_test_wilt_rule()
	_test_seventy_eighth_nights()
	_test_curl_rule()
	_test_eightieth_nights()
	_test_fog_visibility()
	_test_no_dominance()
	_test_scene_shows_tooltips()
	call_deferred("_finish")


var _scene_node = null


func _finish() -> void:
	await process_frame
	_test_card_layout()
	if _scene_node != null:
		_scene_node.queue_free()
	if _failures > 0:
		printerr("%d test(s) failed" % _failures)
		quit(1)
	else:
		print("ALL TESTS PASSED")
		quit(0)


func _expect(ok: bool, msg: String) -> void:
	if ok:
		print("  PASS  ", msg)
	else:
		printerr("  FAIL  ", msg)
		_failures += 1


func _test_tooltip_matches_sim() -> void:
	print("tooltip numbers match planted sim stats and dealt damage")
	var planter = Sim.new(3)
	planter.seeds = Catalog.COUNT
	var tiles := [Vector2i(2, 2), Vector2i(4, 2), Vector2i(6, 2), Vector2i(8, 2), Vector2i(10, 2), Vector2i(12, 2), Vector2i(12, 4), Vector2i(10, 4), Vector2i(8, 4), Vector2i(6, 4), Vector2i(4, 4), Vector2i(2, 4), Vector2i(2, 6), Vector2i(4, 6), Vector2i(6, 6), Vector2i(8, 6), Vector2i(10, 6), Vector2i(12, 6), Vector2i(12, 8), Vector2i(10, 8), Vector2i(8, 8), Vector2i(6, 8), Vector2i(4, 8), Vector2i(2, 8), Vector2i(13, 2), Vector2i(13, 4), Vector2i(13, 6), Vector2i(13, 8), Vector2i(13, 1), Vector2i(13, 3), Vector2i(13, 5), Vector2i(13, 7), Vector2i(13, 9), Vector2i(11, 2), Vector2i(12, 3), Vector2i(11, 3), Vector2i(14, 9), Vector2i(14, 8), Vector2i(14, 7), Vector2i(14, 6), Vector2i(14, 5), Vector2i(14, 4), Vector2i(14, 3)]
	for kind in Catalog.COUNT:
		var cmd = Sim.Command.new()
		cmd.plant_kind = kind
		cmd.tile = tiles[kind]
		planter.step(cmd)
		var plant = planter.plant_of_kind(kind)
		var stats := Catalog.get_stats(kind)
		_expect(plant != null, "planted %s" % str(stats["name"]))
		if plant == null:
			continue
		_expect(int(plant.damage) == int(stats["damage"]), "%s damage constant copied" % stats["name"])
		_expect(int(plant.fire_ticks) == int(stats["fire_ticks"]), "%s fire ticks copied" % stats["name"])
		_expect(is_equal_approx(float(plant.light_radius), float(stats["light_radius"])), "%s light copied" % stats["name"])
		_expect(is_equal_approx(float(plant.weapon_range), float(stats["weapon_range"])), "%s range copied" % stats["name"])
		_expect(is_equal_approx(float(plant.projectile_speed), float(stats["projectile_speed"])), "%s projectile speed copied" % stats["name"])
		_expect(is_equal_approx(float(plant.slow_factor), float(stats["slow_factor"])), "%s slow factor copied" % stats["name"])
		_expect(int(plant.slow_ticks) == int(stats["slow_ticks"]), "%s slow ticks copied" % stats["name"])
		_expect(is_equal_approx(float(plant.splash_radius), float(stats["splash_radius"])), "%s splash copied" % stats["name"])
		_expect(bool(plant.burns_shroud) == bool(stats["burns_shroud"]), "%s shroud rule copied" % stats["name"])
		_expect(bool(plant.cracks_rind) == bool(stats["cracks_rind"]), "%s rind rule copied" % stats["name"])
		_expect(bool(plant.melts_pitch) == bool(stats["melts_pitch"]), "%s pitch rule copied" % stats["name"])
		_expect(bool(plant.thaws_frost) == bool(stats["thaws_frost"]), "%s frost rule copied" % stats["name"])
		_expect(bool(plant.cuts_web) == bool(stats["cuts_web"]), "%s web rule copied" % stats["name"])
		_expect(bool(plant.cracks_glass) == bool(stats["cracks_glass"]), "%s glass rule copied" % stats["name"])
		_expect(bool(plant.strips_scale) == bool(stats["strips_scale"]), "%s scale rule copied" % stats["name"])
		_expect(bool(plant.cracks_mail) == bool(stats["cracks_mail"]), "%s mail rule copied" % stats["name"])
		_expect(bool(plant.splits_hide) == bool(stats["splits_hide"]), "%s hide rule copied" % stats["name"])
		_expect(bool(plant.shades_dusk) == bool(stats["shades_dusk"]), "%s dusk rule copied" % stats["name"])
		_expect(bool(plant.cowls_veil) == bool(stats["cowls_veil"]), "%s veil rule copied" % stats["name"])
		_expect(bool(plant.hoods_pall) == bool(stats["hoods_pall"]), "%s pall rule copied" % stats["name"])
		_expect(bool(plant.cloaks_gloom) == bool(stats["cloaks_gloom"]), "%s gloom rule copied" % stats["name"])
		_expect(bool(plant.capes_murk) == bool(stats["capes_murk"]), "%s murk rule copied" % stats["name"])
		_expect(bool(plant.shawls_dread) == bool(stats["shawls_dread"]), "%s dread rule copied" % stats["name"])
		_expect(bool(plant.stoles_woe) == bool(stats["stoles_woe"]), "%s woe rule copied" % stats["name"])
		_expect(bool(plant.mantles_blight) == bool(stats["mantles_blight"]), "%s blight rule copied" % stats["name"])
		_expect(bool(plant.tippets_rot) == bool(stats["tippets_rot"]), "%s rot rule copied" % stats["name"])
		_expect(bool(plant.wimples_mildew) == bool(stats["wimples_mildew"]), "%s mildew rule copied" % stats["name"])
		_expect(bool(plant.albs_rust) == bool(stats["albs_rust"]), "%s rust rule copied" % stats["name"])
		_expect(bool(plant.amices_scab) == bool(stats["amices_scab"]), "%s scab rule copied" % stats["name"])
		_expect(bool(plant.orphreys_spot) == bool(stats["orphreys_spot"]), "%s spot rule copied" % stats["name"])
		_expect(bool(plant.maniples_scald) == bool(stats["maniples_scald"]), "%s scald rule copied" % stats["name"])
		_expect(bool(plant.chasubles_blister) == bool(stats["chasubles_blister"]), "%s blister rule copied" % stats["name"])
		_expect(bool(plant.dalmatics_char) == bool(stats["dalmatics_char"]), "%s char rule copied" % stats["name"])
		_expect(bool(plant.tunicles_scorch) == bool(stats["tunicles_scorch"]), "%s scorch rule copied" % stats["name"])
		_expect(bool(plant.rochets_sear) == bool(stats["rochets_sear"]), "%s sear rule copied" % stats["name"])
		_expect(bool(plant.copes_singe) == bool(stats["copes_singe"]), "%s singe rule copied" % stats["name"])
		_expect(bool(plant.surplices_brand) == bool(stats["surplices_brand"]), "%s brand rule copied" % stats["name"])
		_expect(bool(plant.cottas_scathe) == bool(stats["cottas_scathe"]), "%s scathe rule copied" % stats["name"])
		_expect(bool(plant.chimeres_cauter) == bool(stats["chimeres_cauter"]), "%s cauter rule copied" % stats["name"])
		_expect(bool(plant.mozzettas_blain) == bool(stats["mozzettas_blain"]), "%s blain rule copied" % stats["name"])
		_expect(bool(plant.birettas_scurf) == bool(stats["birettas_scurf"]), "%s scurf rule copied" % stats["name"])
		_expect(bool(plant.zucchettos_smut) == bool(stats["zucchettos_smut"]), "%s smut rule copied" % stats["name"])
		_expect(bool(plant.cinctures_bunt) == bool(stats["cinctures_bunt"]), "%s bunt rule copied" % stats["name"])
		_expect(bool(plant.vimpas_ergot) == bool(stats["vimpas_ergot"]), "%s ergot rule copied" % stats["name"])
		_expect(bool(plant.sudariums_canker) == bool(stats["sudariums_canker"]), "%s canker rule copied" % stats["name"])
		_expect(bool(plant.fanons_wilt) == bool(stats["fanons_wilt"]), "%s wilt rule copied" % stats["name"])
		_expect(bool(plant.orales_curl) == bool(stats["orales_curl"]), "%s curl rule copied" % stats["name"])
		_expect(bool(plant.casts_light) == bool(stats["casts_light"]), "%s light rule copied" % stats["name"])
		var shown := _parse_tooltip(kind)
		_expect(int(shown["damage"]) == int(plant.damage), "%s tooltip damage" % stats["name"])
		_expect(is_equal_approx(float(shown["fire"]), float(plant.fire_ticks) * Catalog.DT), "%s tooltip fire interval" % stats["name"])
		_expect(is_equal_approx(float(shown["light"]), float(plant.light_radius)), "%s tooltip light" % stats["name"])
		if int(plant.slow_ticks) == 0:
			_expect(bool(shown["slow_none"]), "%s tooltip says no slow" % stats["name"])
		else:
			_expect(is_equal_approx(float(shown["slow_factor"]), float(plant.slow_factor)), "%s tooltip slow factor" % stats["name"])
			_expect(is_equal_approx(float(shown["slow_duration"]), float(plant.slow_ticks) * Catalog.DT), "%s tooltip slow duration" % stats["name"])
		_expect(is_equal_approx(float(shown["splash"]), float(plant.splash_radius)), "%s tooltip splash" % stats["name"])
		var shroud_line := Tooltip.stat_lines(kind)[7]
		if bool(plant.burns_shroud):
			_expect(shroud_line == "Shroud: burns", "%s tooltip burns shroud" % stats["name"])
		else:
			_expect(shroud_line == "Shroud: none", "%s tooltip has no shroud burn" % stats["name"])
		var rind_line := Tooltip.stat_lines(kind)[8]
		if bool(plant.cracks_rind):
			_expect(rind_line == "Rind: cracks", "%s tooltip cracks rind" % stats["name"])
		else:
			_expect(rind_line == "Rind: none", "%s tooltip has no rind crack" % stats["name"])
		var pitch_line := Tooltip.stat_lines(kind)[9]
		if bool(plant.melts_pitch):
			_expect(pitch_line == "Pitch: melts", "%s tooltip melts pitch" % stats["name"])
		else:
			_expect(pitch_line == "Pitch: none", "%s tooltip has no pitch melt" % stats["name"])
		var frost_line := Tooltip.stat_lines(kind)[10]
		if bool(plant.thaws_frost):
			_expect(frost_line == "Frost: thaws", "%s tooltip thaws frost" % stats["name"])
		else:
			_expect(frost_line == "Frost: none", "%s tooltip has no frost thaw" % stats["name"])
		var web_line := Tooltip.stat_lines(kind)[11]
		if bool(plant.cuts_web):
			_expect(web_line == "Web: cuts", "%s tooltip cuts web" % stats["name"])
		else:
			_expect(web_line == "Web: none", "%s tooltip has no web cut" % stats["name"])
		var glass_line := Tooltip.stat_lines(kind)[12]
		if bool(plant.cracks_glass):
			_expect(glass_line == "Glass: cracks", "%s tooltip cracks glass" % stats["name"])
		else:
			_expect(glass_line == "Glass: none", "%s tooltip has no glass crack" % stats["name"])
		var scale_line := Tooltip.stat_lines(kind)[13]
		if bool(plant.strips_scale):
			_expect(scale_line == "Scale: strips", "%s tooltip strips scale" % stats["name"])
		else:
			_expect(scale_line == "Scale: none", "%s tooltip has no scale strip" % stats["name"])
		var mail_line := Tooltip.stat_lines(kind)[14]
		if bool(plant.cracks_mail):
			_expect(mail_line == "Mail: cracks", "%s tooltip cracks mail" % stats["name"])
		else:
			_expect(mail_line == "Mail: none", "%s tooltip has no mail crack" % stats["name"])
		var hide_line := Tooltip.stat_lines(kind)[15]
		if bool(plant.splits_hide):
			_expect(hide_line == "Hide: splits", "%s tooltip splits hide" % stats["name"])
		else:
			_expect(hide_line == "Hide: none", "%s tooltip has no hide split" % stats["name"])
		var dusk_line := Tooltip.stat_lines(kind)[16]
		if bool(plant.shades_dusk):
			_expect(dusk_line == "Dusk: shades", "%s tooltip shades dusk" % stats["name"])
		else:
			_expect(dusk_line == "Dusk: none", "%s tooltip has no dusk shade" % stats["name"])
		var veil_line := Tooltip.stat_lines(kind)[17]
		if bool(plant.cowls_veil):
			_expect(veil_line == "Veil: cowls", "%s tooltip cowls veil" % stats["name"])
		else:
			_expect(veil_line == "Veil: none", "%s tooltip has no veil cowl" % stats["name"])
		var pall_line := Tooltip.stat_lines(kind)[18]
		if bool(plant.hoods_pall):
			_expect(pall_line == "Pall: hoods", "%s tooltip hoods pall" % stats["name"])
		else:
			_expect(pall_line == "Pall: none", "%s tooltip has no pall hood" % stats["name"])
		var gloom_line := Tooltip.stat_lines(kind)[19]
		if bool(plant.cloaks_gloom):
			_expect(gloom_line == "Gloom: cloaks", "%s tooltip cloaks gloom" % stats["name"])
		else:
			_expect(gloom_line == "Gloom: none", "%s tooltip has no gloom cloak" % stats["name"])
		var murk_line := Tooltip.stat_lines(kind)[20]
		if bool(plant.capes_murk):
			_expect(murk_line == "Murk: capes", "%s tooltip capes murk" % stats["name"])
		else:
			_expect(murk_line == "Murk: none", "%s tooltip has no murk cape" % stats["name"])
		var dread_line := Tooltip.stat_lines(kind)[21]
		if bool(plant.shawls_dread):
			_expect(dread_line == "Dread: shawls", "%s tooltip shawls dread" % stats["name"])
		else:
			_expect(dread_line == "Dread: none", "%s tooltip has no dread shawl" % stats["name"])
		var woe_line := Tooltip.stat_lines(kind)[22]
		if bool(plant.stoles_woe):
			_expect(woe_line == "Woe: stoles", "%s tooltip stoles woe" % stats["name"])
		else:
			_expect(woe_line == "Woe: none", "%s tooltip has no woe stole" % stats["name"])
		var blight_line := Tooltip.stat_lines(kind)[23]
		if bool(plant.mantles_blight):
			_expect(blight_line == "Blight: mantles", "%s tooltip mantles blight" % stats["name"])
		else:
			_expect(blight_line == "Blight: none", "%s tooltip has no blight mantle" % stats["name"])
		var rot_line := Tooltip.stat_lines(kind)[24]
		if bool(plant.tippets_rot):
			_expect(rot_line == "Rot: tippets", "%s tooltip tippets rot" % stats["name"])
		else:
			_expect(rot_line == "Rot: none", "%s tooltip has no rot tippet" % stats["name"])
		var mildew_line := Tooltip.stat_lines(kind)[25]
		if bool(plant.wimples_mildew):
			_expect(mildew_line == "Mildew: wimples", "%s tooltip wimples mildew" % stats["name"])
		else:
			_expect(mildew_line == "Mildew: none", "%s tooltip has no mildew wimple" % stats["name"])
		var rust_line := Tooltip.stat_lines(kind)[26]
		if bool(plant.albs_rust):
			_expect(rust_line == "Rust: albs", "%s tooltip albs rust" % stats["name"])
		else:
			_expect(rust_line == "Rust: none", "%s tooltip has no rust alb" % stats["name"])
		var scab_line := Tooltip.stat_lines(kind)[27]
		if bool(plant.amices_scab):
			_expect(scab_line == "Scab: amices", "%s tooltip amices scab" % stats["name"])
		else:
			_expect(scab_line == "Scab: none", "%s tooltip has no scab amice" % stats["name"])
		var spot_line := Tooltip.stat_lines(kind)[28]
		if bool(plant.orphreys_spot):
			_expect(spot_line == "Spot: orphreys", "%s tooltip orphreys spot" % stats["name"])
		else:
			_expect(spot_line == "Spot: none", "%s tooltip has no spot orphrey" % stats["name"])
		var scald_line := Tooltip.stat_lines(kind)[29]
		if bool(plant.maniples_scald):
			_expect(scald_line == "Scald: maniples", "%s tooltip maniples scald" % stats["name"])
		else:
			_expect(scald_line == "Scald: none", "%s tooltip has no scald maniple" % stats["name"])
		var blister_line := Tooltip.stat_lines(kind)[30]
		if bool(plant.chasubles_blister):
			_expect(blister_line == "Blister: chasubles", "%s tooltip chasubles blister" % stats["name"])
		else:
			_expect(blister_line == "Blister: none", "%s tooltip has no blister chasuble" % stats["name"])
		var char_line := Tooltip.stat_lines(kind)[31]
		if bool(plant.dalmatics_char):
			_expect(char_line == "Char: dalmatics", "%s tooltip dalmatics char" % stats["name"])
		else:
			_expect(char_line == "Char: none", "%s tooltip has no char dalmatic" % stats["name"])
		var scorch_line := Tooltip.stat_lines(kind)[32]
		if bool(plant.tunicles_scorch):
			_expect(scorch_line == "Scorch: tunicles", "%s tooltip tunicles scorch" % stats["name"])
		else:
			_expect(scorch_line == "Scorch: none", "%s tooltip has no scorch tunicle" % stats["name"])
		var sear_line := Tooltip.stat_lines(kind)[33]
		if bool(plant.rochets_sear):
			_expect(sear_line == "Sear: rochets", "%s tooltip rochets sear" % stats["name"])
		else:
			_expect(sear_line == "Sear: none", "%s tooltip has no sear rochet" % stats["name"])
		var singe_line := Tooltip.stat_lines(kind)[34]
		if bool(plant.copes_singe):
			_expect(singe_line == "Singe: copes", "%s tooltip copes singe" % stats["name"])
		else:
			_expect(singe_line == "Singe: none", "%s tooltip has no singe cope" % stats["name"])
		var brand_line := Tooltip.stat_lines(kind)[35]
		if bool(plant.surplices_brand):
			_expect(brand_line == "Brand: surplices", "%s tooltip surplices brand" % stats["name"])
		else:
			_expect(brand_line == "Brand: none", "%s tooltip has no brand surplice" % stats["name"])
		var scathe_line := Tooltip.stat_lines(kind)[36]
		if bool(plant.cottas_scathe):
			_expect(scathe_line == "Scathe: cottas", "%s tooltip cottas scathe" % stats["name"])
		else:
			_expect(scathe_line == "Scathe: none", "%s tooltip has no scathe cotta" % stats["name"])
		var cauter_line := Tooltip.stat_lines(kind)[37]
		if bool(plant.chimeres_cauter):
			_expect(cauter_line == "Cauter: chimeres", "%s tooltip chimeres cauter" % stats["name"])
		else:
			_expect(cauter_line == "Cauter: none", "%s tooltip has no cauter chimere" % stats["name"])
		var blain_line := Tooltip.stat_lines(kind)[38]
		if bool(plant.mozzettas_blain):
			_expect(blain_line == "Blain: mozzettas", "%s tooltip mozzettas blain" % stats["name"])
		else:
			_expect(blain_line == "Blain: none", "%s tooltip has no blain mozzetta" % stats["name"])
		var scurf_line := Tooltip.stat_lines(kind)[39]
		if bool(plant.birettas_scurf):
			_expect(scurf_line == "Scurf: birettas", "%s tooltip birettas scurf" % stats["name"])
		else:
			_expect(scurf_line == "Scurf: none", "%s tooltip has no scurf biretta" % stats["name"])
		var smut_line := Tooltip.stat_lines(kind)[40]
		if bool(plant.zucchettos_smut):
			_expect(smut_line == "Smut: zucchettos", "%s tooltip zucchettos smut" % stats["name"])
		else:
			_expect(smut_line == "Smut: none", "%s tooltip has no smut zucchetto" % stats["name"])
		var bunt_line := Tooltip.stat_lines(kind)[41]
		if bool(plant.cinctures_bunt):
			_expect(bunt_line == "Bunt: cinctures", "%s tooltip cinctures bunt" % stats["name"])
		else:
			_expect(bunt_line == "Bunt: none", "%s tooltip has no bunt cincture" % stats["name"])
		var ergot_line := Tooltip.stat_lines(kind)[42]
		if bool(plant.vimpas_ergot):
			_expect(ergot_line == "Ergot: vimpas", "%s tooltip vimpas ergot" % stats["name"])
		else:
			_expect(ergot_line == "Ergot: none", "%s tooltip has no ergot vimpa" % stats["name"])
		var canker_line := Tooltip.stat_lines(kind)[43]
		if bool(plant.sudariums_canker):
			_expect(canker_line == "Canker: sudariums", "%s tooltip sudariums canker" % stats["name"])
		else:
			_expect(canker_line == "Canker: none", "%s tooltip has no canker sudarium" % stats["name"])
		var wilt_line := Tooltip.stat_lines(kind)[44]
		if bool(plant.fanons_wilt):
			_expect(wilt_line == "Wilt: fanons", "%s tooltip fanons wilt" % stats["name"])
		else:
			_expect(wilt_line == "Wilt: none", "%s tooltip has no wilt fanon" % stats["name"])
		var curl_line := Tooltip.stat_lines(kind)[45]
		if bool(plant.orales_curl):
			_expect(curl_line == "Curl: orales", "%s tooltip orales curl" % stats["name"])
		else:
			_expect(curl_line == "Curl: none", "%s tooltip has no curl orale" % stats["name"])
		var radius_line := Tooltip.stat_lines(kind)[4]
		if bool(plant.cowls_veil):
			_expect(radius_line.begins_with("Cowl: "), "%s tooltip calls its radius a cowl" % stats["name"])
		elif bool(plant.hoods_pall):
			_expect(radius_line.begins_with("Hood: "), "%s tooltip calls its radius a hood" % stats["name"])
		elif bool(plant.cloaks_gloom):
			_expect(radius_line.begins_with("Cloak: "), "%s tooltip calls its radius a cloak" % stats["name"])
		elif bool(plant.capes_murk):
			_expect(radius_line.begins_with("Cape: "), "%s tooltip calls its radius a cape" % stats["name"])
		elif bool(plant.shawls_dread):
			_expect(radius_line.begins_with("Shawl: "), "%s tooltip calls its radius a shawl" % stats["name"])
		elif bool(plant.stoles_woe):
			_expect(radius_line.begins_with("Stole: "), "%s tooltip calls its radius a stole" % stats["name"])
		elif bool(plant.mantles_blight):
			_expect(radius_line.begins_with("Mantle: "), "%s tooltip calls its radius a mantle" % stats["name"])
		elif bool(plant.tippets_rot):
			_expect(radius_line.begins_with("Tippet: "), "%s tooltip calls its radius a tippet" % stats["name"])
		elif bool(plant.wimples_mildew):
			_expect(radius_line.begins_with("Wimple: "), "%s tooltip calls its radius a wimple" % stats["name"])
		elif bool(plant.albs_rust):
			_expect(radius_line.begins_with("Alb: "), "%s tooltip calls its radius an alb" % stats["name"])
		elif bool(plant.amices_scab):
			_expect(radius_line.begins_with("Amice: "), "%s tooltip calls its radius an amice" % stats["name"])
		elif bool(plant.orphreys_spot):
			_expect(radius_line.begins_with("Orphrey: "), "%s tooltip calls its radius an orphrey" % stats["name"])
		elif bool(plant.maniples_scald):
			_expect(radius_line.begins_with("Maniple: "), "%s tooltip calls its radius a maniple" % stats["name"])
		elif bool(plant.chasubles_blister):
			_expect(radius_line.begins_with("Chasuble: "), "%s tooltip calls its radius a chasuble" % stats["name"])
		elif bool(plant.dalmatics_char):
			_expect(radius_line.begins_with("Dalmatic: "), "%s tooltip calls its radius a dalmatic" % stats["name"])
		elif bool(plant.tunicles_scorch):
			_expect(radius_line.begins_with("Tunicle: "), "%s tooltip calls its radius a tunicle" % stats["name"])
		elif bool(plant.rochets_sear):
			_expect(radius_line.begins_with("Rochet: "), "%s tooltip calls its radius a rochet" % stats["name"])
		elif bool(plant.copes_singe):
			_expect(radius_line.begins_with("Cope: "), "%s tooltip calls its radius a cope" % stats["name"])
		elif bool(plant.surplices_brand):
			_expect(radius_line.begins_with("Surplice: "), "%s tooltip calls its radius a surplice" % stats["name"])
		elif bool(plant.cottas_scathe):
			_expect(radius_line.begins_with("Cotta: "), "%s tooltip calls its radius a cotta" % stats["name"])
		elif bool(plant.chimeres_cauter):
			_expect(radius_line.begins_with("Chimere: "), "%s tooltip calls its radius a chimere" % stats["name"])
		elif bool(plant.mozzettas_blain):
			_expect(radius_line.begins_with("Mozzetta: "), "%s tooltip calls its radius a mozzetta" % stats["name"])
		elif bool(plant.birettas_scurf):
			_expect(radius_line.begins_with("Biretta: "), "%s tooltip calls its radius a biretta" % stats["name"])
		elif bool(plant.zucchettos_smut):
			_expect(radius_line.begins_with("Zucchetto: "), "%s tooltip calls its radius a zucchetto" % stats["name"])
		elif bool(plant.cinctures_bunt):
			_expect(radius_line.begins_with("Cincture: "), "%s tooltip calls its radius a cincture" % stats["name"])
		elif bool(plant.vimpas_ergot):
			_expect(radius_line.begins_with("Vimpa: "), "%s tooltip calls its radius a vimpa" % stats["name"])
		elif bool(plant.orales_curl):
			_expect(radius_line.begins_with("Orale: "), "%s tooltip calls its radius an orale" % stats["name"])
		elif bool(plant.fanons_wilt):
			_expect(radius_line.begins_with("Fanon: "), "%s tooltip calls its radius a fanon" % stats["name"])
		elif bool(plant.sudariums_canker):
			_expect(radius_line.begins_with("Sudarium: "), "%s tooltip calls its radius a sudarium" % stats["name"])
		elif bool(plant.casts_light):
			_expect(radius_line.begins_with("Light: "), "%s tooltip calls its radius light" % stats["name"])
		else:
			_expect(radius_line.begins_with("Shade: "), "%s tooltip calls its radius shade" % stats["name"])
		var dealt := _first_hit_damage(kind)
		_expect(dealt == int(plant.damage), "%s first hit deals %s (got %s)" % [stats["name"], str(plant.damage), str(dealt)])


func _parse_tooltip(kind: int) -> Dictionary:
	var lines := Tooltip.stat_lines(kind)
	var fire_text := _after_colon(lines[3]).trim_suffix("s")
	var light_text := _after_colon(lines[4]).trim_suffix("px")
	var slow_text := _after_colon(lines[5])
	var splash_text := _after_colon(lines[6])
	var slow_none := slow_text == "none"
	var slow_factor := 1.0
	var slow_duration := 0.0
	if not slow_none:
		var bits := slow_text.split(" for ")
		slow_factor = float(bits[0])
		slow_duration = float(str(bits[1]).trim_suffix("s"))
	var splash := 0.0
	if splash_text != "none":
		splash = float(splash_text.trim_suffix("px"))
	return {
		"damage": int(_after_colon(lines[2])),
		"fire": float(fire_text),
		"light": float(light_text),
		"slow_none": slow_none,
		"slow_factor": slow_factor,
		"slow_duration": slow_duration,
		"splash": splash,
	}


func _after_colon(line: String) -> String:
	var parts := line.split(": ", false, 1)
	return parts[1] if parts.size() > 1 else ""


func _first_hit_damage(kind: int) -> int:
	var sim = Sim.new(11 + kind)
	var plant_cmd = Sim.Command.new()
	plant_cmd.plant_kind = kind
	plant_cmd.tile = Sim.START_CELL
	sim.step(plant_cmd)
	if not bool(Catalog.get_stats(kind)["casts_light"]):
		var lamp = Sim.Command.new()
		lamp.plant_kind = Catalog.LANTERN
		lamp.tile = Vector2i(6, 5)
		sim.step(lamp)
	var idle = Sim.Command.new()
	var guard := 0
	while sim.outcome == Sim.OUTCOME_RUNNING and guard < 20000:
		var before := {}
		for pest in sim.pests:
			if pest.alive:
				before[pest.id] = pest.hp
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event.get("kind", -1)) != kind:
				continue
			var dealt := int(event["damage"])
			var pest_id := int(event["pest_id"])
			if not before.has(pest_id):
				continue
			var hp_after := int(event["hp_after"])
			var expected := maxi(int(before[pest_id]) - dealt, 0)
			if hp_after != expected:
				printerr("  hp_after ", hp_after, " expected ", expected)
				return -1
			return dealt
	return -1


func _test_planting_and_movement() -> void:
	print("planting rules and movement pause")
	var sim = Sim.new(5)
	var start: Vector2 = sim.player_pos
	var move = Sim.Command.new()
	move.move_x = 1
	sim.step(move)
	_expect(is_equal_approx(sim.player_pos.x, start.x) and is_equal_approx(sim.player_pos.y, start.y), "movement paused during planting")
	var outside = Sim.Command.new()
	outside.plant_kind = Catalog.PEA
	outside.tile = Vector2i(0, 0)
	var seeds_before: int = sim.seeds
	sim.step(outside)
	_expect(sim.seeds == seeds_before and not sim.has_plant(Catalog.PEA), "border tiles reject seeds")
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.PEA
	sow.tile = Vector2i(3, 3)
	sim.step(sow)
	_expect(sim.has_plant(Catalog.PEA) and sim.seeds == seeds_before - 1, "orchard tile spends one seed")
	var again = Sim.Command.new()
	again.plant_kind = Catalog.VINE
	again.tile = Vector2i(3, 3)
	sim.step(again)
	_expect(not sim.has_plant(Catalog.VINE) and sim.seeds == seeds_before - 1, "occupied tile rejects a second plant")
	var idle = Sim.Command.new()
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and guard < 2000:
		sim.step(idle)
		guard += 1
	_expect(sim.phase == Sim.PHASE_WAVE, "planting interval ends and a wave starts")
	var during = Sim.Command.new()
	during.plant_kind = Catalog.GOURD
	during.tile = Vector2i(4, 4)
	var seeds_mid: int = sim.seeds
	sim.step(during)
	_expect(sim.seeds == seeds_mid and not sim.has_plant(Catalog.GOURD), "cannot plant during a wave")
	var before: Vector2 = sim.player_pos
	var stride = Sim.Command.new()
	stride.move_x = 1
	sim.step(stride)
	_expect(sim.player_pos.x > before.x + 0.1, "movement works during a wave")


func _test_stationary_dies() -> void:
	print("stationary bot with no plants")
	var sim = Sim.new(42)
	var idle = Sim.Command.new()
	var guard := 0
	while sim.outcome == Sim.OUTCOME_RUNNING and sim.wave < 3 and guard < 30000:
		sim.step(idle)
		guard += 1
	print("  stationary outcome=%s night=%s hp=%s tick=%s" % [sim.outcome, sim.wave, sim.player_hp, sim.tick])
	_expect(sim.seeds == Sim.START_SEEDS, "stationary bot planted nothing")
	_expect(sim.outcome == Sim.OUTCOME_LOST, "stationary bot died")
	_expect(sim.player_hp == 0, "health reached zero")
	_expect(sim.wave < 3, "died before night 3 (night %s)" % str(sim.wave))


func _survival_command(sim):
	var cmd = Sim.Command.new()
	if sim.outcome != Sim.OUTCOME_RUNNING:
		return cmd
	if sim.phase != Sim.PHASE_PLANT or sim.seeds <= 0:
		return cmd
	if not sim.has_plant(Catalog.LANTERN):
		cmd.plant_kind = Catalog.LANTERN
		cmd.tile = Vector2i(7, 5)
	elif not sim.has_plant(Catalog.PEA):
		cmd.plant_kind = Catalog.PEA
		cmd.tile = Vector2i(8, 5)
	return cmd


func _cleared_third_night(sim) -> bool:
	return sim.outcome == Sim.OUTCOME_RUNNING and sim.wave == 3 and sim.phase == Sim.PHASE_PLANT


func _test_scripted_survives() -> void:
	print("scripted lantern + pea bot clears the first three nights")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var sim = Sim.new(run_seed)
		var guard := 0
		while sim.outcome == Sim.OUTCOME_RUNNING and not _cleared_third_night(sim) and guard < 30000:
			sim.step(_survival_command(sim))
			guard += 1
		print("  three-night seed=%s outcome=%s night=%s phase=%s hp=%s tick=%s" % [run_seed, sim.outcome, sim.wave, sim.phase, sim.player_hp, sim.tick])
		_expect(_cleared_third_night(sim), "seed %s cleared nights 1-3 (outcome=%s night=%s hp=%s)" % [run_seed, sim.outcome, sim.wave, sim.player_hp])
		_expect(sim.has_plant(Catalog.LANTERN), "seed %s planted a lantern" % run_seed)
		_expect(sim.has_plant(Catalog.PEA), "seed %s planted a pea" % run_seed)
		_expect(not sim.has_plant(Catalog.WICK), "seed %s did not need a wick yet" % run_seed)
		_expect(not sim.has_plant(Catalog.BRIAR), "seed %s did not need a briar yet" % run_seed)
		_expect(not sim.has_plant(Catalog.FLARE), "seed %s did not need a flare yet" % run_seed)
		_expect(not sim.has_plant(Catalog.HEARTH), "seed %s did not need a hearth yet" % run_seed)
		_expect(not sim.has_plant(Catalog.SHEAR), "seed %s did not need a shear yet" % run_seed)
		_expect(not sim.has_plant(Catalog.CHIME), "seed %s did not need a chime yet" % run_seed)
		_expect(not sim.has_plant(Catalog.RASP), "seed %s did not need a rasp yet" % run_seed)
		_expect(not sim.has_plant(Catalog.MAUL), "seed %s did not need a maul yet" % run_seed)
		_expect(not sim.has_plant(Catalog.BILL), "seed %s did not need a bill yet" % run_seed)
		_expect(not sim.has_plant(Catalog.SHADE), "seed %s did not need a shade yet" % run_seed)
		_expect(not sim.has_plant(Catalog.COWL), "seed %s did not need a cowl yet" % run_seed)
		_expect(not sim.has_plant(Catalog.HOOD), "seed %s did not need a hood yet" % run_seed)
		_expect(not sim.has_plant(Catalog.CLOAK), "seed %s did not need a cloak yet" % run_seed)
		_expect(not sim.has_plant(Catalog.CAPE), "seed %s did not need a cape yet" % run_seed)
		_expect(not sim.has_plant(Catalog.SHAWL), "seed %s did not need a shawl yet" % run_seed)
		_expect(not sim.has_plant(Catalog.STOLE), "seed %s did not need a stole yet" % run_seed)
		_expect(not sim.has_plant(Catalog.MANTLE), "seed %s did not need a mantle yet" % run_seed)
		_expect(not sim.has_plant(Catalog.TIPPET), "seed %s did not need a tippet yet" % run_seed)
		_expect(not sim.has_plant(Catalog.WIMPLE), "seed %s did not need a wimple yet" % run_seed)
		_expect(not sim.has_plant(Catalog.ALB), "seed %s did not need an alb yet" % run_seed)
		_expect(not sim.has_plant(Catalog.AMICE), "seed %s did not need an amice yet" % run_seed)
		_expect(not sim.has_plant(Catalog.ORPHREY), "seed %s did not need an orphrey yet" % run_seed)
		_expect(not sim.has_plant(Catalog.MANIPLE), "seed %s did not need a maniple yet" % run_seed)
		_expect(not sim.has_plant(Catalog.CHASUBLE), "seed %s did not need a chasuble yet" % run_seed)
		_expect(not sim.has_plant(Catalog.DALMATIC), "seed %s did not need a dalmatic yet" % run_seed)
		_expect(not sim.has_plant(Catalog.TUNICLE), "seed %s did not need a tunicle yet" % run_seed)
		_expect(not sim.has_plant(Catalog.ROCHET), "seed %s did not need a rochet yet" % run_seed)
		_expect(not sim.has_plant(Catalog.COPE), "seed %s did not need a cope yet" % run_seed)
		_expect(not sim.has_plant(Catalog.SURPLICE), "seed %s did not need a surplice yet" % run_seed)
		_expect(not sim.has_plant(Catalog.COTTA), "seed %s did not need a cotta yet" % run_seed)
		_expect(not sim.has_plant(Catalog.CHIMERE), "seed %s did not need a chimere yet" % run_seed)
		_expect(not sim.has_plant(Catalog.MOZZETTA), "seed %s did not need a mozzetta yet" % run_seed)
		_expect(not sim.has_plant(Catalog.BIRETTA), "seed %s did not need a biretta yet" % run_seed)
		_expect(not sim.has_plant(Catalog.ZUCCHETTO), "seed %s did not need a zucchetto yet" % run_seed)
		_expect(not sim.has_plant(Catalog.CINCTURE), "seed %s did not need a cincture yet" % run_seed)
		_expect(not sim.has_plant(Catalog.VIMPA), "seed %s did not need a vimpa yet" % run_seed)
		_expect(not sim.has_plant(Catalog.SUDARIUM), "seed %s did not need a sudarium yet" % run_seed)
		_expect(not sim.has_plant(Catalog.FANON), "seed %s did not need a fanon yet" % run_seed)
		_expect(not sim.has_plant(Catalog.ORALE), "seed %s did not need an orale yet" % run_seed)
		_expect(sim.seeds == Sim.START_SEEDS - 2, "seed %s spent only those two seeds" % run_seed)


func _garden_command(sim, wick_tile: Vector2i, briar_tile: Vector2i = Vector2i(-1, -1), flare_tile: Vector2i = Vector2i(-1, -1), hearth_tile: Vector2i = Vector2i(-1, -1), shear_tile: Vector2i = Vector2i(-1, -1), chime_tile: Vector2i = Vector2i(-1, -1), rasp_tile: Vector2i = Vector2i(-1, -1), maul_tile: Vector2i = Vector2i(-1, -1), bill_tile: Vector2i = Vector2i(-1, -1), shade_tile: Vector2i = Vector2i(-1, -1), use_lantern: bool = true, cowl_tile: Vector2i = Vector2i(-1, -1), hood_tile: Vector2i = Vector2i(-1, -1), cloak_tile: Vector2i = Vector2i(-1, -1), cape_tile: Vector2i = Vector2i(-1, -1), shawl_tile: Vector2i = Vector2i(-1, -1), stole_tile: Vector2i = Vector2i(-1, -1), mantle_tile: Vector2i = Vector2i(-1, -1), tippet_tile: Vector2i = Vector2i(-1, -1), wimple_tile: Vector2i = Vector2i(-1, -1), alb_tile: Vector2i = Vector2i(-1, -1), amice_tile: Vector2i = Vector2i(-1, -1), orphrey_tile: Vector2i = Vector2i(-1, -1), maniple_tile: Vector2i = Vector2i(-1, -1), chasuble_tile: Vector2i = Vector2i(-1, -1), dalmatic_tile: Vector2i = Vector2i(-1, -1), tunicle_tile: Vector2i = Vector2i(-1, -1), rochet_tile: Vector2i = Vector2i(-1, -1), cope_tile: Vector2i = Vector2i(-1, -1), surplice_tile: Vector2i = Vector2i(-1, -1), cotta_tile: Vector2i = Vector2i(-1, -1), chimere_tile: Vector2i = Vector2i(-1, -1), mozzetta_tile: Vector2i = Vector2i(-1, -1), biretta_tile: Vector2i = Vector2i(-1, -1), zucchetto_tile: Vector2i = Vector2i(-1, -1), cincture_tile: Vector2i = Vector2i(-1, -1), vimpa_tile: Vector2i = Vector2i(-1, -1), sudarium_tile: Vector2i = Vector2i(-1, -1), fanon_tile: Vector2i = Vector2i(-1, -1), orale_tile: Vector2i = Vector2i(-1, -1)):
	var cmd = Sim.Command.new()
	if sim.outcome != Sim.OUTCOME_RUNNING or sim.phase != Sim.PHASE_PLANT or sim.seeds <= 0:
		return cmd
	if use_lantern and not sim.has_plant(Catalog.LANTERN):
		cmd.plant_kind = Catalog.LANTERN
		cmd.tile = Vector2i(7, 5)
	elif not sim.has_plant(Catalog.PEA):
		cmd.plant_kind = Catalog.PEA
		cmd.tile = Vector2i(8, 5)
	elif not sim.has_plant(Catalog.WICK):
		cmd.plant_kind = Catalog.WICK
		cmd.tile = wick_tile
	elif briar_tile.x >= 0 and not sim.has_plant(Catalog.BRIAR):
		cmd.plant_kind = Catalog.BRIAR
		cmd.tile = briar_tile
	elif flare_tile.x >= 0 and not sim.has_plant(Catalog.FLARE):
		cmd.plant_kind = Catalog.FLARE
		cmd.tile = flare_tile
	elif hearth_tile.x >= 0 and not sim.has_plant(Catalog.HEARTH):
		cmd.plant_kind = Catalog.HEARTH
		cmd.tile = hearth_tile
	elif shear_tile.x >= 0 and not sim.has_plant(Catalog.SHEAR):
		cmd.plant_kind = Catalog.SHEAR
		cmd.tile = shear_tile
	elif chime_tile.x >= 0 and not sim.has_plant(Catalog.CHIME):
		cmd.plant_kind = Catalog.CHIME
		cmd.tile = chime_tile
	elif rasp_tile.x >= 0 and not sim.has_plant(Catalog.RASP):
		cmd.plant_kind = Catalog.RASP
		cmd.tile = rasp_tile
	elif maul_tile.x >= 0 and not sim.has_plant(Catalog.MAUL):
		cmd.plant_kind = Catalog.MAUL
		cmd.tile = maul_tile
	elif bill_tile.x >= 0 and not sim.has_plant(Catalog.BILL):
		cmd.plant_kind = Catalog.BILL
		cmd.tile = bill_tile
	elif shade_tile.x >= 0 and not sim.has_plant(Catalog.SHADE):
		cmd.plant_kind = Catalog.SHADE
		cmd.tile = shade_tile
	elif cowl_tile.x >= 0 and not sim.has_plant(Catalog.COWL):
		cmd.plant_kind = Catalog.COWL
		cmd.tile = cowl_tile
	elif hood_tile.x >= 0 and not sim.has_plant(Catalog.HOOD):
		cmd.plant_kind = Catalog.HOOD
		cmd.tile = hood_tile
	elif cloak_tile.x >= 0 and not sim.has_plant(Catalog.CLOAK):
		cmd.plant_kind = Catalog.CLOAK
		cmd.tile = cloak_tile
	elif cape_tile.x >= 0 and not sim.has_plant(Catalog.CAPE):
		cmd.plant_kind = Catalog.CAPE
		cmd.tile = cape_tile
	elif shawl_tile.x >= 0 and not sim.has_plant(Catalog.SHAWL):
		cmd.plant_kind = Catalog.SHAWL
		cmd.tile = shawl_tile
	elif stole_tile.x >= 0 and not sim.has_plant(Catalog.STOLE):
		cmd.plant_kind = Catalog.STOLE
		cmd.tile = stole_tile
	elif mantle_tile.x >= 0 and not sim.has_plant(Catalog.MANTLE):
		cmd.plant_kind = Catalog.MANTLE
		cmd.tile = mantle_tile
	elif tippet_tile.x >= 0 and not sim.has_plant(Catalog.TIPPET):
		cmd.plant_kind = Catalog.TIPPET
		cmd.tile = tippet_tile
	elif wimple_tile.x >= 0 and not sim.has_plant(Catalog.WIMPLE):
		cmd.plant_kind = Catalog.WIMPLE
		cmd.tile = wimple_tile
	elif alb_tile.x >= 0 and not sim.has_plant(Catalog.ALB):
		cmd.plant_kind = Catalog.ALB
		cmd.tile = alb_tile
	elif amice_tile.x >= 0 and not sim.has_plant(Catalog.AMICE):
		cmd.plant_kind = Catalog.AMICE
		cmd.tile = amice_tile
	elif orphrey_tile.x >= 0 and not sim.has_plant(Catalog.ORPHREY):
		cmd.plant_kind = Catalog.ORPHREY
		cmd.tile = orphrey_tile
	elif maniple_tile.x >= 0 and not sim.has_plant(Catalog.MANIPLE):
		cmd.plant_kind = Catalog.MANIPLE
		cmd.tile = maniple_tile
	elif chasuble_tile.x >= 0 and not sim.has_plant(Catalog.CHASUBLE):
		cmd.plant_kind = Catalog.CHASUBLE
		cmd.tile = chasuble_tile
	elif dalmatic_tile.x >= 0 and not sim.has_plant(Catalog.DALMATIC):
		cmd.plant_kind = Catalog.DALMATIC
		cmd.tile = dalmatic_tile
	elif tunicle_tile.x >= 0 and not sim.has_plant(Catalog.TUNICLE):
		cmd.plant_kind = Catalog.TUNICLE
		cmd.tile = tunicle_tile
	elif rochet_tile.x >= 0 and not sim.has_plant(Catalog.ROCHET):
		cmd.plant_kind = Catalog.ROCHET
		cmd.tile = rochet_tile
	elif cope_tile.x >= 0 and not sim.has_plant(Catalog.COPE):
		cmd.plant_kind = Catalog.COPE
		cmd.tile = cope_tile
	elif surplice_tile.x >= 0 and not sim.has_plant(Catalog.SURPLICE):
		cmd.plant_kind = Catalog.SURPLICE
		cmd.tile = surplice_tile
	elif cotta_tile.x >= 0 and not sim.has_plant(Catalog.COTTA):
		cmd.plant_kind = Catalog.COTTA
		cmd.tile = cotta_tile
	elif chimere_tile.x >= 0 and not sim.has_plant(Catalog.CHIMERE):
		cmd.plant_kind = Catalog.CHIMERE
		cmd.tile = chimere_tile
	elif mozzetta_tile.x >= 0 and not sim.has_plant(Catalog.MOZZETTA):
		cmd.plant_kind = Catalog.MOZZETTA
		cmd.tile = mozzetta_tile
	elif biretta_tile.x >= 0 and not sim.has_plant(Catalog.BIRETTA):
		cmd.plant_kind = Catalog.BIRETTA
		cmd.tile = biretta_tile
	elif zucchetto_tile.x >= 0 and not sim.has_plant(Catalog.ZUCCHETTO):
		cmd.plant_kind = Catalog.ZUCCHETTO
		cmd.tile = zucchetto_tile
	elif cincture_tile.x >= 0 and not sim.has_plant(Catalog.CINCTURE):
		cmd.plant_kind = Catalog.CINCTURE
		cmd.tile = cincture_tile
	elif vimpa_tile.x >= 0 and not sim.has_plant(Catalog.VIMPA):
		cmd.plant_kind = Catalog.VIMPA
		cmd.tile = vimpa_tile
	elif sudarium_tile.x >= 0 and not sim.has_plant(Catalog.SUDARIUM):
		cmd.plant_kind = Catalog.SUDARIUM
		cmd.tile = sudarium_tile
	elif fanon_tile.x >= 0 and not sim.has_plant(Catalog.FANON):
		cmd.plant_kind = Catalog.FANON
		cmd.tile = fanon_tile
	elif orale_tile.x >= 0 and not sim.has_plant(Catalog.ORALE):
		cmd.plant_kind = Catalog.ORALE
		cmd.tile = orale_tile
	return cmd


func _wick_command(sim):
	return _garden_command(sim, Vector2i(6, 5))


func _corner_wick_command(sim):
	return _garden_command(sim, Vector2i(1, 1))


func _briar_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4))


func _corner_briar_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(1, 1))


func _flare_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4))


func _corner_flare_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(1, 1))


func _hearth_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5))


func _corner_hearth_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(1, 1))


func _shear_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6))


func _corner_shear_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(1, 1))


func _chime_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6))


func _corner_chime_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(1, 1))


func _rasp_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5))


func _corner_rasp_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(1, 1))


func _maul_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6))


func _corner_maul_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(1, 1))


func _bill_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4))


func _corner_bill_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(1, 1))


func _shade_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false)


func _corner_shade_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(1, 1), false)


func _cowl_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5))


func _corner_cowl_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(1, 1))


func _hood_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6))


func _corner_hood_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(1, 1))


func _cloak_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6))


func _corner_cloak_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(1, 1))


func _cape_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6))


func _corner_cape_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(1, 1))


func _shawl_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6))


func _corner_shawl_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(1, 1))


# (1, 6) is open, west of the shawl, but its 320px radius misses the bill tile (8, 4). (1, 5) is the next open tile that covers every kill tile the shawl covers.
const STOLE_TILE := Vector2i(1, 5)


func _stole_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE)


func _corner_stole_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), Vector2i(1, 1))


# (1, 6) is open, south of the stole and west of the shawl. A 336px radius there covers the stole and every tile a Canker moth needs all at once. Rasp (9, 5) and maul (9, 6) sit outside that intersection, so they are not a miss.
const MANTLE_TILE := Vector2i(1, 6)


func _mantle_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE)


func _corner_mantle_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, Vector2i(1, 1))


# (1, 7) is the first open tile south of the mantle. A 352px radius there covers the mantle and every tile a Smut moth needs all at once. Rasp (9, 5) and maul (9, 6) sit outside that intersection, so they are not a miss.
const TIPPET_TILE := Vector2i(1, 7)


func _tippet_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE)


func _corner_tippet_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, Vector2i(1, 1))


# (1, 8) is open, one tile south of the tippet. A 368px radius there covers the tippet and every tile an Ergot moth needs all at once. Rasp (9, 5) sits outside that radius. Maul (9, 6) is inside the radius, and both rasp and maul sit outside the shared kill intersection, so neither is a miss.
const WIMPLE_TILE := Vector2i(1, 8)

# (1, 9) is open, one tile south of the wimple. A 384px radius there covers the wimple and every tile a Brand moth needs all at once. Rasp (9, 5) sits outside that radius. Maul (9, 6) is inside the radius, and both rasp and maul sit outside the shared kill intersection, so neither is a miss.
const ALB_TILE := Vector2i(1, 9)


func _wimple_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE)


func _corner_wimple_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, Vector2i(1, 1))


# [outcome, wave, phase, tick, hp, shots, shrouds_spawned, shrouds_killed, seeds, plants, rinds_spawned, rinds_killed, pitches_spawned, pitches_killed, frosts_spawned, frosts_killed, webs_spawned, webs_killed, glasses_spawned, glasses_killed, scales_spawned, scales_killed, mails_spawned, mails_killed, hides_spawned, hides_killed, dusks_spawned, dusks_killed, veils_spawned, veils_killed, palls_spawned, palls_killed, glooms_spawned, glooms_killed, murks_spawned, murks_killed, dreads_spawned, dreads_killed, woes_spawned, woes_killed, blights_spawned, blights_killed, rots_spawned, rots_killed, mildews_spawned, mildews_killed, rusts_spawned, rusts_killed, scabs_spawned, scabs_killed, spots_spawned, spots_killed, scalds_spawned, scalds_killed, blisters_spawned, blisters_killed, chars_spawned, chars_killed, scorches_spawned, scorches_killed, sears_spawned, sears_killed, singes_spawned, singes_killed, brands_spawned, brands_killed, scathes_spawned, scathes_killed, cauters_spawned, cauters_killed, blains_spawned, blains_killed, scurfs_spawned, scurfs_killed, smuts_spawned, smuts_killed]
func _play(seed: int, planner: Callable, stop_after_night: int = -1) -> Array:
	var sim = Sim.new(seed)
	var guard := 0
	while sim.outcome == Sim.OUTCOME_RUNNING and guard < 120000:
		if stop_after_night > 0 and sim.wave == stop_after_night and sim.phase == Sim.PHASE_PLANT and sim.phase_ticks == 0:
			break
		sim.step(planner.call(sim))
		guard += 1
	return [sim.outcome, sim.wave, sim.phase, sim.tick, sim.player_hp, sim.shots_fired, sim.shrouds_spawned, sim.shrouds_killed, sim.seeds, sim.plants.size(), sim.rinds_spawned, sim.rinds_killed, sim.pitches_spawned, sim.pitches_killed, sim.frosts_spawned, sim.frosts_killed, sim.webs_spawned, sim.webs_killed, sim.glasses_spawned, sim.glasses_killed, sim.scales_spawned, sim.scales_killed, sim.mails_spawned, sim.mails_killed, sim.hides_spawned, sim.hides_killed, sim.dusks_spawned, sim.dusks_killed, sim.veils_spawned, sim.veils_killed, sim.palls_spawned, sim.palls_killed, sim.glooms_spawned, sim.glooms_killed, sim.murks_spawned, sim.murks_killed, sim.dreads_spawned, sim.dreads_killed, sim.woes_spawned, sim.woes_killed, sim.blights_spawned, sim.blights_killed, sim.rots_spawned, sim.rots_killed, sim.mildews_spawned, sim.mildews_killed, sim.rusts_spawned, sim.rusts_killed, sim.scabs_spawned, sim.scabs_killed, sim.spots_spawned, sim.spots_killed, sim.scalds_spawned, sim.scalds_killed, sim.blisters_spawned, sim.blisters_killed, sim.chars_spawned, sim.chars_killed, sim.scorches_spawned, sim.scorches_killed, sim.sears_spawned, sim.sears_killed, sim.singes_spawned, sim.singes_killed, sim.brands_spawned, sim.brands_killed, sim.scathes_spawned, sim.scathes_killed, sim.cauters_spawned, sim.cauters_killed, sim.blains_spawned, sim.blains_killed, sim.scurfs_spawned, sim.scurfs_killed, sim.smuts_spawned, sim.smuts_killed, sim.bunts_spawned, sim.bunts_killed, sim.ergots_spawned, sim.ergots_killed, sim.cankers_spawned, sim.cankers_killed, sim.wilts_spawned, sim.wilts_killed, sim.curls_spawned, sim.curls_killed]


func _test_shroud_rule() -> void:
	print("wick shroud rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.WICK
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_lit(7, 5), "lantern lights the gardener tile")
	_expect(not placed.tile_burns_shroud(7, 5), "a corner wick does not burn the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.WICK
	beside.tile = Vector2i(6, 5)
	placed.step(beside)
	_expect(placed.tile_burns_shroud(7, 5), "a wick beside the gardener burns that tile")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var shroud = sim.spawn_pest(sim.tile_center(7, 1), true)
	var normal = sim.spawn_pest(sim.tile_center(7, 8), false)
	var shroud_id := int(shroud.id)
	var normal_id := int(normal.id)
	sim.step(idle)
	_expect(sim.tile_lit(7, 1) and shroud.hidden, "ordinary light leaves the shroud hidden")
	_expect(not normal.hidden, "ordinary light reveals a normal moth")
	var normal_hit := false
	var shroud_hit := false
	var guard := 0
	while guard < 40 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
	var untouched = sim.pest_by_id(shroud_id)
	_expect(normal_hit, "pea damages the lit normal moth")
	_expect(not shroud_hit and untouched != null and int(untouched.hp) == Sim.PEST_HP, "pea does not damage a shroud outside wick light")
	var cell: Vector2i = sim.cell_of(untouched.pos)
	var wick_tile := Vector2i(cell.x + 1, cell.y)
	if wick_tile.x > Sim.MAP_W - 2:
		wick_tile.x = cell.x - 1
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = wick_tile
	sim.step(sow_wick)
	var revealed = sim.pest_by_id(shroud_id)
	_expect(revealed != null and not revealed.hidden, "wick light beside the shroud reveals it")
	var burned := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not burned:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == shroud_id:
				burned = true
	_expect(burned, "the revealed shroud takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a shroud outside wick light")


func _test_later_nights() -> void:
	print("nights 4 and 5")
	_expect(Sim.WAVE_COUNT == 81, "fifty-seven nights")
	_expect(int(Sim.WAVES[0]["count"]) == 8 and int(Sim.WAVES[0]["interval"]) == 72 and int(Sim.WAVES[0]["shroud_every"]) == 0 and int(Sim.WAVES[0]["rind_every"]) == 0 and int(Sim.WAVES[0]["pitch_every"]) == 0, "night 1 is the original wave")
	_expect(int(Sim.WAVES[1]["count"]) == 12 and int(Sim.WAVES[1]["interval"]) == 66 and int(Sim.WAVES[1]["shroud_every"]) == 0 and int(Sim.WAVES[1]["rind_every"]) == 0 and int(Sim.WAVES[1]["pitch_every"]) == 0, "night 2 is the original wave")
	_expect(int(Sim.WAVES[2]["count"]) == 22 and int(Sim.WAVES[2]["interval"]) == 60 and int(Sim.WAVES[2]["shroud_every"]) == 0 and int(Sim.WAVES[2]["rind_every"]) == 0 and int(Sim.WAVES[2]["pitch_every"]) == 0, "night 3 is the original wave")
	_expect(int(Sim.WAVES[3]["count"]) == 8 and int(Sim.WAVES[3]["interval"]) == 78 and int(Sim.WAVES[3]["shroud_every"]) == 1 and int(Sim.WAVES[3]["rind_every"]) == 0 and int(Sim.WAVES[3]["pitch_every"]) == 0 and str(Sim.WAVES[3]["name"]) == "Shroud", "night 4 is all shroud")
	_expect(int(Sim.WAVES[4]["count"]) == 16 and int(Sim.WAVES[4]["interval"]) == 54 and int(Sim.WAVES[4]["shroud_every"]) == 2 and int(Sim.WAVES[4]["rind_every"]) == 0 and int(Sim.WAVES[4]["pitch_every"]) == 0 and str(Sim.WAVES[4]["name"]) == "Ash", "night 5 alternates shroud")
	var named = Sim.new(1)
	named.wave = 4
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 4 of 81 (Shroud) — 0 pests left", "night 4 heading: %s" % named.phase_text())
	named.wave = 5
	_expect(named.phase_text() == "Night 5 of 81 (Ash) — 0 pests left", "night 5 heading: %s" % named.phase_text())
	named.wave = 3
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 4 (Shroud)"), "planting before shroud: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_corner_wick_command"))
		print("  ignore seed=%s outcome=%s night=%s hp=%s tick=%s spawned=%s killed=%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[6], ignored[7]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when wick light misses the gardener" % run_seed)
		_expect(int(ignored[1]) == 4, "seed %s dies on the shroud night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(ignored[8]) == Sim.START_SEEDS - 3 and int(ignored[9]) == 3, "seed %s planted the wick, just not where the night arrives" % run_seed)
		_expect(int(ignored[6]) > int(ignored[7]), "seed %s left shroud moths unburned (%s spawned, %s killed)" % [run_seed, ignored[6], ignored[7]])
		var cleared := _play(run_seed, Callable(self, "_wick_command"), 5)
		print("  wick through night 5 seed=%s outcome=%s night=%s phase=%s hp=%s shrouds=%s/%s rinds=%s" % [run_seed, cleared[0], cleared[1], cleared[2], cleared[4], cleared[7], cleared[6], cleared[10]])
		_expect(int(cleared[0]) == Sim.OUTCOME_RUNNING and int(cleared[1]) == 5 and int(cleared[2]) == Sim.PHASE_PLANT, "seed %s still clears night 5 with wick light on the gardener" % run_seed)
		_expect(int(cleared[4]) == 100, "seed %s takes no damage through night 5 (hp %s)" % [run_seed, cleared[4]])
		_expect(int(cleared[6]) == 16 and int(cleared[7]) == 16, "seed %s burned every shroud moth of nights 4 and 5 (%s/%s)" % [run_seed, cleared[7], cleared[6]])
		_expect(int(cleared[10]) == 0 and int(cleared[11]) == 0, "seed %s meets no rind moth before night 6" % run_seed)
		_expect(int(cleared[12]) == 0 and int(cleared[13]) == 0, "seed %s meets no pitch moth before night 6" % run_seed)
		_expect(int(cleared[8]) == Sim.START_SEEDS - 3, "seed %s spent lantern, pea, and wick" % run_seed)
		var held := _play(run_seed, Callable(self, "_wick_command"))
		print("  wick without briar seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10]])
		_expect(int(held[0]) == Sim.OUTCOME_LOST, "seed %s dies when the briar rule is ignored" % run_seed)
		_expect(int(held[1]) == 6, "seed %s dies on the rind night (night %s)" % [run_seed, held[1]])
		_expect(int(held[4]) == 0, "seed %s health reached zero on the rind night" % run_seed)
		_expect(int(held[6]) == 16 and int(held[7]) == 16, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) > 0 and int(held[11]) == 0, "seed %s left every rind moth uncracked (%s spawned, %s killed)" % [run_seed, held[10], held[11]])
		_expect(int(held[8]) == Sim.START_SEEDS - 3 and int(held[9]) == 3, "seed %s never planted a briar" % run_seed)
	var again := _play(42, Callable(self, "_wick_command"))
	var replay := _play(42, Callable(self, "_wick_command"))
	_expect(str(again) == str(replay), "same seed and wick plan replay")


func _test_rind_rule() -> void:
	print("briar rind rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(6, 4), "the wick burns the tile north of itself")
	_expect(not placed.tile_cracks_rind(6, 4), "wick light does not crack rind")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.BRIAR
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_cracks_rind(7, 5), "a corner briar does not crack the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.BRIAR
	beside.tile = Vector2i(6, 4)
	placed.step(beside)
	_expect(placed.tile_cracks_rind(6, 4), "a briar on that tile cracks it")
	_expect(placed.tile_cracks_rind(7, 5), "that briar also cracks the gardener tile")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).burns_shroud, "the briar does not burn shroud")
	_expect(not placed.plant_of_kind(Catalog.WICK).cracks_rind, "the wick does not crack rind")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var rind = sim.spawn_pest(sim.tile_center(6, 4), false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false)
	var rind_id := int(rind.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	_expect(sim.tile_lit(6, 4) and sim.tile_burns_shroud(6, 4) and rind.hidden, "wick light leaves the rind hidden")
	_expect(shroud.hidden, "briar-less light leaves the shroud hidden")
	var normal_hit := false
	var rind_hit := false
	var shroud_hit := false
	var guard := 0
	while guard < 30 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == rind_id:
				rind_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
	var rind_now = sim.pest_by_id(rind_id)
	var shroud_now = sim.pest_by_id(shroud_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not rind_hit and rind_now != null and int(rind_now.hp) == Sim.PEST_HP, "pea does not damage a rind outside briar light")
	_expect(not shroud_hit and shroud_now != null and int(shroud_now.hp) == Sim.PEST_HP, "wick rule still blocks a shroud outside wick light")
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(7, 4)
	sim.step(sow_briar)
	var revealed = sim.pest_by_id(rind_id)
	_expect(revealed != null and not revealed.hidden, "briar light beside the rind reveals it")
	var burned_shroud = sim.pest_by_id(shroud_id)
	_expect(burned_shroud != null and burned_shroud.hidden, "briar light does not reveal a shroud")
	var cracked := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not cracked:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == rind_id:
				cracked = true
	_expect(cracked, "the revealed rind takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the rind")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a rind outside briar light")

	var gall = Sim.new(9)
	var gall_lamp = Sim.Command.new()
	gall_lamp.plant_kind = Catalog.LANTERN
	gall_lamp.tile = Vector2i(7, 5)
	gall.step(gall_lamp)
	var gall_wick = Sim.Command.new()
	gall_wick.plant_kind = Catalog.WICK
	gall_wick.tile = Vector2i(6, 5)
	gall.step(gall_wick)
	var gall_pea = Sim.Command.new()
	gall_pea.plant_kind = Catalog.PEA
	gall_pea.tile = Vector2i(8, 5)
	gall.step(gall_pea)
	var both = gall.spawn_pest(gall.tile_center(6, 6), true, true)
	var both_id := int(both.id)
	_expect(gall.tile_burns_shroud(6, 6) and not gall.tile_cracks_rind(6, 6) and both.hidden, "wick light alone leaves a gall moth hidden")
	guard = 0
	var gall_hit := false
	while guard < 20 and gall.outcome == Sim.OUTCOME_RUNNING:
		gall.step(idle)
		guard += 1
		for event in gall.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == both_id:
				gall_hit = true
	var both_now = gall.pest_by_id(both_id)
	_expect(not gall_hit and both_now != null and int(both_now.hp) == Sim.PEST_HP, "a gall moth ignores shots until the briar cracks it")
	var gall_briar = Sim.Command.new()
	gall_briar.plant_kind = Catalog.BRIAR
	gall_briar.tile = Vector2i(6, 4)
	gall.step(gall_briar)
	var opened = gall.pest_by_id(both_id)
	_expect(opened != null and not opened.hidden, "wick and briar together reveal a gall moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and gall.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		gall.step(idle)
		guard += 1
		for event in gall.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == both_id:
				opened_hit = true
	_expect(opened_hit, "the opened gall moth takes a hit")


func _test_deeper_nights() -> void:
	print("nights 6 and 7")
	_expect(int(Sim.WAVES[5]["count"]) == 10 and int(Sim.WAVES[5]["interval"]) == 72 and int(Sim.WAVES[5]["shroud_every"]) == 0 and int(Sim.WAVES[5]["rind_every"]) == 1 and int(Sim.WAVES[5]["pitch_every"]) == 0 and str(Sim.WAVES[5]["name"]) == "Rind", "night 6 is all rind")
	_expect(int(Sim.WAVES[6]["count"]) == 16 and int(Sim.WAVES[6]["interval"]) == 60 and int(Sim.WAVES[6]["shroud_every"]) == 2 and int(Sim.WAVES[6]["rind_every"]) == 1 and int(Sim.WAVES[6]["pitch_every"]) == 0 and str(Sim.WAVES[6]["name"]) == "Gall", "night 7 is rind with every second also a shroud")
	var named = Sim.new(1)
	named.wave = 6
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 6 of 81 (Rind) — 0 pests left", "night 6 heading: %s" % named.phase_text())
	named.wave = 7
	_expect(named.phase_text() == "Night 7 of 81 (Gall) — 0 pests left", "night 7 heading: %s" % named.phase_text())
	named.wave = 5
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 6 (Rind)"), "planting before rind: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_briar_command"))
		print("  corner briar seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[7], missed[6], missed[11], missed[10]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when briar light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 6, "seed %s dies on the rind night (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 4 and int(missed[9]) == 4, "seed %s planted the briar, just not where the night arrives" % run_seed)
		_expect(int(missed[7]) >= 16, "seed %s had already burned the shroud nights (%s killed)" % [run_seed, missed[7]])
		_expect(int(missed[10]) > int(missed[11]), "seed %s left rind moths uncracked (%s spawned, %s killed)" % [run_seed, missed[10], missed[11]])
		var held := _play(run_seed, Callable(self, "_briar_command"), 7)
		print("  briar through night 7 seed=%s outcome=%s night=%s phase=%s hp=%s shrouds=%s/%s rinds=%s/%s pitches=%s" % [run_seed, held[0], held[1], held[2], held[4], held[7], held[6], held[11], held[10], held[12]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 7 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 7 with lantern, pea, wick, and briar" % run_seed)
		_expect(int(held[4]) > 0, "seed %s still has health after night 7 (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 24 and int(held[7]) == 24, "seed %s burned every shroud moth through night 7 (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 26 and int(held[11]) == 26, "seed %s cracked every rind moth through night 7 (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 0 and int(held[13]) == 0, "seed %s meets no pitch moth before night 8" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 4 and int(held[9]) == 4, "seed %s spent lantern, pea, wick, and briar" % run_seed)
	var again := _play(42, Callable(self, "_briar_command"), 7)
	var replay := _play(42, Callable(self, "_briar_command"), 7)
	_expect(str(again) == str(replay), "same seed and briar plan replay through night 7")


func _test_pitch_rule() -> void:
	print("flare pitch rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 4) and placed.tile_cracks_rind(7, 4), "wick and briar already cover the tile north of the gardener")
	_expect(not placed.tile_melts_pitch(7, 4), "wick and briar light does not melt pitch")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.FLARE
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_melts_pitch(7, 5), "a corner flare does not melt the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.FLARE
	beside.tile = Vector2i(7, 4)
	placed.step(beside)
	_expect(placed.tile_melts_pitch(7, 4), "a flare on that tile melts it")
	_expect(placed.tile_melts_pitch(7, 5), "that flare also melts the gardener tile")
	var flare_plant = placed.plant_of_kind(Catalog.FLARE)
	_expect(flare_plant != null and not flare_plant.burns_shroud and not flare_plant.cracks_rind, "the flare does not burn shroud or crack rind")
	_expect(not placed.plant_of_kind(Catalog.WICK).melts_pitch, "the wick does not melt pitch")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).melts_pitch, "the briar does not melt pitch")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var pitch = sim.spawn_pest(sim.tile_center(7, 4), false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false)
	var rind = sim.spawn_pest(sim.tile_center(8, 6), false, true, false)
	var pitch_id := int(pitch.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var rind_id := int(rind.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and pitch.hidden, "wick and briar light leaves the pitch hidden")
	var normal_hit := false
	var pitch_hit := false
	var shroud_hit := false
	var rind_hit := false
	var guard := 0
	while guard < 30 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == pitch_id:
				pitch_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == rind_id:
				rind_hit = true
	var pitch_now = sim.pest_by_id(pitch_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not pitch_hit and pitch_now != null and int(pitch_now.hp) == Sim.PEST_HP, "pea does not damage a pitch outside flare light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(rind_hit, "briar light still lets a rind take damage")
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(8, 4)
	sim.step(sow_flare)
	var revealed = sim.pest_by_id(pitch_id)
	_expect(revealed != null and not revealed.hidden, "flare light beside the pitch reveals it")
	var still_shroud = sim.pest_by_id(shroud_id)
	_expect(still_shroud != null and still_shroud.hidden, "flare light does not reveal a shroud")
	var melted := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not melted:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == pitch_id:
				melted = true
	_expect(melted, "the revealed pitch takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the pitch")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a pitch outside flare light")

	var tar = Sim.new(9)
	var tar_lamp = Sim.Command.new()
	tar_lamp.plant_kind = Catalog.LANTERN
	tar_lamp.tile = Vector2i(7, 5)
	tar.step(tar_lamp)
	var tar_wick = Sim.Command.new()
	tar_wick.plant_kind = Catalog.WICK
	tar_wick.tile = Vector2i(6, 5)
	tar.step(tar_wick)
	var tar_briar = Sim.Command.new()
	tar_briar.plant_kind = Catalog.BRIAR
	tar_briar.tile = Vector2i(6, 4)
	tar.step(tar_briar)
	var tar_pea = Sim.Command.new()
	tar_pea.plant_kind = Catalog.PEA
	tar_pea.tile = Vector2i(8, 5)
	tar.step(tar_pea)
	var sealed = tar.spawn_pest(tar.tile_center(7, 4), true, true, true)
	var sealed_id := int(sealed.id)
	_expect(tar.tile_burns_shroud(7, 4) and tar.tile_cracks_rind(7, 4) and not tar.tile_melts_pitch(7, 4) and sealed.hidden, "wick and briar leave a tar moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and tar.outcome == Sim.OUTCOME_RUNNING:
		tar.step(idle)
		guard += 1
		for event in tar.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = tar.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a tar moth ignores shots until the flare melts it")
	var tar_flare = Sim.Command.new()
	tar_flare.plant_kind = Catalog.FLARE
	tar_flare.tile = Vector2i(7, 6)
	tar.step(tar_flare)
	var opened = tar.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, and flare together reveal a tar moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and tar.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		tar.step(idle)
		guard += 1
		for event in tar.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened tar moth takes a hit")


func _test_eighth_nights() -> void:
	print("nights 8 and 9")
	_expect(int(Sim.WAVES[7]["count"]) == 10 and int(Sim.WAVES[7]["interval"]) == 72 and int(Sim.WAVES[7]["shroud_every"]) == 0 and int(Sim.WAVES[7]["rind_every"]) == 0 and int(Sim.WAVES[7]["pitch_every"]) == 1 and int(Sim.WAVES[7]["frost_every"]) == 0 and str(Sim.WAVES[7]["name"]) == "Pitch", "night 8 is all pitch")
	_expect(int(Sim.WAVES[8]["count"]) == 16 and int(Sim.WAVES[8]["interval"]) == 60 and int(Sim.WAVES[8]["shroud_every"]) == 2 and int(Sim.WAVES[8]["rind_every"]) == 1 and int(Sim.WAVES[8]["pitch_every"]) == 1 and int(Sim.WAVES[8]["frost_every"]) == 0 and str(Sim.WAVES[8]["name"]) == "Tar", "night 9 is pitch and rind, every second also a shroud")
	var named = Sim.new(1)
	named.wave = 8
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 8 of 81 (Pitch) — 0 pests left", "night 8 heading: %s" % named.phase_text())
	named.wave = 9
	_expect(named.phase_text() == "Night 9 of 81 (Tar) — 0 pests left", "night 9 heading: %s" % named.phase_text())
	named.wave = 7
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 8 (Pitch)"), "planting before pitch: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_briar_command"))
		print("  no flare seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the flare rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 8, "seed %s dies on the pitch night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the pitch night" % run_seed)
		_expect(int(ignored[6]) == 24 and int(ignored[7]) == 24, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 26 and int(ignored[11]) == 26, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) > 0 and int(ignored[13]) == 0, "seed %s left every pitch moth unmelted (%s spawned, %s killed)" % [run_seed, ignored[12], ignored[13]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 4 and int(ignored[9]) == 4, "seed %s never planted a flare" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_flare_command"))
		print("  corner flare seed=%s outcome=%s night=%s hp=%s tick=%s pitches=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[13], missed[12]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when flare light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 8, "seed %s dies on the pitch night with a corner flare (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 5 and int(missed[9]) == 5, "seed %s planted the flare, just not where the night arrives" % run_seed)
		_expect(int(missed[12]) > int(missed[13]), "seed %s left pitch moths unmelted (%s spawned, %s killed)" % [run_seed, missed[12], missed[13]])
		var held := _play(run_seed, Callable(self, "_flare_command"), 9)
		print("  flare through night 9 seed=%s outcome=%s night=%s phase=%s hp=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s" % [run_seed, held[0], held[1], held[2], held[4], held[7], held[6], held[11], held[10], held[13], held[12], held[14]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 9 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 9 with lantern, pea, wick, briar, and flare" % run_seed)
		_expect(int(held[4]) > 0, "seed %s still has health after night 9 (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 32 and int(held[7]) == 32, "seed %s burned every shroud moth through night 9 (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 42 and int(held[11]) == 42, "seed %s cracked every rind moth through night 9 (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 26 and int(held[13]) == 26, "seed %s melted every pitch moth through night 9 (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 0 and int(held[15]) == 0, "seed %s meets no frost moth before night 10" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 5 and int(held[9]) == 5, "seed %s spent lantern, pea, wick, briar, and flare" % run_seed)
	var again := _play(42, Callable(self, "_flare_command"), 9)
	var replay := _play(42, Callable(self, "_flare_command"), 9)
	_expect(str(again) == str(replay), "same seed and flare plan replay through night 9")


func _test_frost_rule() -> void:
	print("hearth frost rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 5) and placed.tile_cracks_rind(7, 5) and placed.tile_melts_pitch(7, 5), "wick, briar, and flare already cover the gardener")
	_expect(not placed.tile_thaws_frost(7, 5), "wick, briar, and flare light does not thaw frost")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.HEARTH
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_thaws_frost(7, 5), "a corner hearth does not thaw the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.HEARTH
	beside.tile = Vector2i(5, 5)
	placed.step(beside)
	_expect(placed.tile_thaws_frost(5, 5), "a hearth on its own tile thaws it")
	_expect(placed.tile_thaws_frost(7, 5), "that hearth also thaws the gardener tile")
	var hearth_plant = placed.plant_of_kind(Catalog.HEARTH)
	_expect(hearth_plant != null and hearth_plant.thaws_frost and not hearth_plant.burns_shroud and not hearth_plant.cracks_rind and not hearth_plant.melts_pitch, "the hearth thaws frost and does not burn, crack, or melt")
	_expect(not placed.plant_of_kind(Catalog.WICK).thaws_frost, "the wick does not thaw frost")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).thaws_frost, "the briar does not thaw frost")
	_expect(not placed.plant_of_kind(Catalog.FLARE).thaws_frost, "the flare does not thaw frost")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(7, 4)
	sim.step(sow_flare)
	var frost = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false, false)
	var rind = sim.spawn_pest(sim.tile_center(8, 6), false, true, false, false)
	var pitch = sim.spawn_pest(sim.tile_center(8, 4), false, false, true, false)
	var frost_id := int(frost.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var rind_id := int(rind.id)
	var pitch_id := int(pitch.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and sim.tile_melts_pitch(7, 4) and frost.hidden, "wick, briar, and flare light leaves the frost hidden")
	var normal_hit := false
	var frost_hit := false
	var shroud_hit := false
	var rind_hit := false
	var pitch_hit := false
	var guard := 0
	while guard < 40 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == frost_id:
				frost_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == rind_id:
				rind_hit = true
			if int(event["pest_id"]) == pitch_id:
				pitch_hit = true
	var frost_now = sim.pest_by_id(frost_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not frost_hit and frost_now != null and int(frost_now.hp) == Sim.PEST_HP, "pea does not damage a frost outside hearth light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(rind_hit, "briar light still lets a rind take damage")
	_expect(pitch_hit, "flare light still lets a pitch take damage")
	var sow_hearth = Sim.Command.new()
	sow_hearth.plant_kind = Catalog.HEARTH
	sow_hearth.tile = Vector2i(5, 5)
	sim.step(sow_hearth)
	var revealed = sim.pest_by_id(frost_id)
	_expect(revealed != null and not revealed.hidden, "hearth light beside the frost reveals it")
	var parked = sim.spawn_pest(sim.tile_center(4, 7), true, false, false, false)
	_expect(sim.tile_thaws_frost(4, 7) and not sim.tile_burns_shroud(4, 7), "the hearth covers that shroud tile without burning it")
	_expect(parked != null and parked.hidden, "hearth light does not reveal a shroud")
	var thawed := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not thawed:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == frost_id:
				thawed = true
	_expect(thawed, "the revealed frost takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the frost")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a frost outside hearth light")

	var rime = Sim.new(9)
	var rime_lamp = Sim.Command.new()
	rime_lamp.plant_kind = Catalog.LANTERN
	rime_lamp.tile = Vector2i(7, 5)
	rime.step(rime_lamp)
	var rime_wick = Sim.Command.new()
	rime_wick.plant_kind = Catalog.WICK
	rime_wick.tile = Vector2i(6, 5)
	rime.step(rime_wick)
	var rime_briar = Sim.Command.new()
	rime_briar.plant_kind = Catalog.BRIAR
	rime_briar.tile = Vector2i(6, 4)
	rime.step(rime_briar)
	var rime_flare = Sim.Command.new()
	rime_flare.plant_kind = Catalog.FLARE
	rime_flare.tile = Vector2i(7, 4)
	rime.step(rime_flare)
	var rime_pea = Sim.Command.new()
	rime_pea.plant_kind = Catalog.PEA
	rime_pea.tile = Vector2i(8, 5)
	rime.step(rime_pea)
	var sealed = rime.spawn_pest(rime.tile_center(7, 4), true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(rime.tile_burns_shroud(7, 4) and rime.tile_cracks_rind(7, 4) and rime.tile_melts_pitch(7, 4) and not rime.tile_thaws_frost(7, 4) and sealed.hidden, "wick, briar, and flare leave a rime moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and rime.outcome == Sim.OUTCOME_RUNNING:
		rime.step(idle)
		guard += 1
		for event in rime.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = rime.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a rime moth ignores shots until the hearth thaws it")
	var rime_hearth = Sim.Command.new()
	rime_hearth.plant_kind = Catalog.HEARTH
	rime_hearth.tile = Vector2i(5, 5)
	rime.step(rime_hearth)
	var opened = rime.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, flare, and hearth together reveal a rime moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and rime.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		rime.step(idle)
		guard += 1
		for event in rime.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened rime moth takes a hit")


func _test_tenth_nights() -> void:
	print("nights 10 and 11")
	# count, interval, shroud, rind, pitch, frost, name. Nights 1–9 stay on the nine-night table.
	var nights := [
		[8, 72, 0, 0, 0, 0, ""],
		[12, 66, 0, 0, 0, 0, ""],
		[22, 60, 0, 0, 0, 0, ""],
		[8, 78, 1, 0, 0, 0, "Shroud"],
		[16, 54, 2, 0, 0, 0, "Ash"],
		[10, 72, 0, 1, 0, 0, "Rind"],
		[16, 60, 2, 1, 0, 0, "Gall"],
		[10, 72, 0, 0, 1, 0, "Pitch"],
		[16, 60, 2, 1, 1, 0, "Tar"],
		[10, 72, 0, 0, 0, 1, "Frost"],
		[16, 60, 2, 1, 1, 1, "Rime"],
	]
	_expect(Sim.WAVES.size() == 81 and Sim.WAVE_COUNT == 81, "fifty-seven nights")
	for i in nights.size():
		var spec: Dictionary = Sim.WAVES[i]
		var want: Array = nights[i]
		var same := int(spec["count"]) == int(want[0]) and int(spec["interval"]) == int(want[1])
		same = same and int(spec["shroud_every"]) == int(want[2]) and int(spec["rind_every"]) == int(want[3])
		same = same and int(spec["pitch_every"]) == int(want[4]) and int(spec["frost_every"]) == int(want[5])
		same = same and str(spec["name"]) == str(want[6])
		same = same and int(spec["web_every"]) == 0
		same = same and int(spec["glass_every"]) == 0
		same = same and int(spec["scale_every"]) == 0
		same = same and int(spec["mail_every"]) == 0
		same = same and int(spec["hide_every"]) == 0
		_expect(same, "night %d stays on the eleven-night table" % (i + 1))
	var named = Sim.new(1)
	named.wave = 10
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 10 of 81 (Frost) — 0 pests left", "night 10 heading: %s" % named.phase_text())
	named.wave = 11
	_expect(named.phase_text() == "Night 11 of 81 (Rime) — 0 pests left", "night 11 heading: %s" % named.phase_text())
	named.wave = 9
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 10 (Frost)"), "planting before frost: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_flare_command"))
		print("  no hearth seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12], ignored[15], ignored[14]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the hearth rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 10, "seed %s dies on the frost night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the frost night" % run_seed)
		_expect(int(ignored[6]) == 32 and int(ignored[7]) == 32, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 42 and int(ignored[11]) == 42, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) == 26 and int(ignored[13]) == 26, "seed %s had already melted the pitch nights (%s/%s)" % [run_seed, ignored[13], ignored[12]])
		_expect(int(ignored[14]) > 0 and int(ignored[15]) == 0, "seed %s left every frost moth unthawed (%s spawned, %s killed)" % [run_seed, ignored[14], ignored[15]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 5 and int(ignored[9]) == 5, "seed %s never planted a hearth" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_hearth_command"))
		print("  corner hearth seed=%s outcome=%s night=%s hp=%s tick=%s frosts=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[15], missed[14]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when hearth light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 10 or int(missed[1]) == 11, "seed %s dies on night 10 or 11 with a corner hearth (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 6 and int(missed[9]) == 6, "seed %s planted the hearth, just not where the night arrives" % run_seed)
		_expect(int(missed[14]) > int(missed[15]), "seed %s left frost moths unthawed (%s spawned, %s killed)" % [run_seed, missed[14], missed[15]])
		var held := _play(run_seed, Callable(self, "_hearth_command"), 11)
		print("  hearth through night 11 seed=%s outcome=%s night=%s phase=%s hp=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s" % [run_seed, held[0], held[1], held[2], held[4], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[16]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 11 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 11 with lantern, pea, wick, briar, flare, and hearth" % run_seed)
		_expect(int(held[4]) > 0, "seed %s still has health after night 11 (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 40 and int(held[7]) == 40, "seed %s burned every shroud moth through night 11 (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 58 and int(held[11]) == 58, "seed %s cracked every rind moth through night 11 (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 42 and int(held[13]) == 42, "seed %s melted every pitch moth through night 11 (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 26 and int(held[15]) == 26, "seed %s thawed every frost moth through night 11 (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 0 and int(held[17]) == 0, "seed %s meets no web moth before night 12" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 6 and int(held[9]) == 6, "seed %s spent lantern, pea, wick, briar, flare, and hearth" % run_seed)
	var again := _play(42, Callable(self, "_hearth_command"), 11)
	var replay := _play(42, Callable(self, "_hearth_command"), 11)
	_expect(str(again) == str(replay), "same seed and hearth plan replay through night 11")


func _test_web_rule() -> void:
	print("shear web rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 5) and placed.tile_cracks_rind(7, 5) and placed.tile_melts_pitch(7, 5) and placed.tile_thaws_frost(7, 5), "wick, briar, flare, and hearth already cover the gardener")
	_expect(not placed.tile_cuts_web(7, 5), "wick, briar, flare, and hearth light does not cut web")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.SHEAR
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_cuts_web(7, 5), "a corner shear does not cut the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.SHEAR
	beside.tile = Vector2i(7, 6)
	placed.step(beside)
	_expect(placed.tile_cuts_web(7, 6), "a shear on its own tile cuts it")
	_expect(placed.tile_cuts_web(7, 5), "that shear also cuts the gardener tile")
	var shear_plant = placed.plant_of_kind(Catalog.SHEAR)
	_expect(shear_plant != null and shear_plant.cuts_web and not shear_plant.burns_shroud and not shear_plant.cracks_rind and not shear_plant.melts_pitch and not shear_plant.thaws_frost, "the shear cuts web and does not burn, crack, melt, or thaw")
	_expect(not placed.plant_of_kind(Catalog.WICK).cuts_web, "the wick does not cut web")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).cuts_web, "the briar does not cut web")
	_expect(not placed.plant_of_kind(Catalog.FLARE).cuts_web, "the flare does not cut web")
	_expect(not placed.plant_of_kind(Catalog.HEARTH).cuts_web, "the hearth does not cut web")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(7, 4)
	sim.step(sow_flare)
	var sow_hearth = Sim.Command.new()
	sow_hearth.plant_kind = Catalog.HEARTH
	sow_hearth.tile = Vector2i(5, 5)
	sim.step(sow_hearth)
	var web = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false, false, false)
	var rind = sim.spawn_pest(sim.tile_center(8, 6), false, true, false, false, false)
	var pitch = sim.spawn_pest(sim.tile_center(8, 4), false, false, true, false, false)
	var frost = sim.spawn_pest(sim.tile_center(5, 4), false, false, false, true, false)
	var web_id := int(web.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var rind_id := int(rind.id)
	var pitch_id := int(pitch.id)
	var frost_id := int(frost.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and sim.tile_melts_pitch(7, 4) and sim.tile_thaws_frost(7, 4) and web.hidden, "wick, briar, flare, and hearth light leaves the web hidden")
	_expect(not frost.hidden, "hearth light still reveals a frost")
	var normal_hit := false
	var web_hit := false
	var shroud_hit := false
	var rind_hit := false
	var pitch_hit := false
	var frost_hit := false
	var guard := 0
	while guard < 40 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == web_id:
				web_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == rind_id:
				rind_hit = true
			if int(event["pest_id"]) == pitch_id:
				pitch_hit = true
			if int(event["pest_id"]) == frost_id:
				frost_hit = true
	var web_now = sim.pest_by_id(web_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not web_hit and web_now != null and int(web_now.hp) == Sim.PEST_HP, "pea does not damage a web outside shear light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(rind_hit, "briar light still lets a rind take damage")
	_expect(pitch_hit, "flare light still lets a pitch take damage")
	_expect(frost_hit, "hearth light still lets a frost take damage")
	var sow_shear = Sim.Command.new()
	sow_shear.plant_kind = Catalog.SHEAR
	sow_shear.tile = Vector2i(7, 6)
	sim.step(sow_shear)
	var revealed = sim.pest_by_id(web_id)
	_expect(revealed != null and not revealed.hidden, "shear light beside the web reveals it")
	var parked = sim.spawn_pest(sim.tile_center(7, 8), true, false, false, false, false)
	_expect(sim.tile_cuts_web(7, 8) and not sim.tile_burns_shroud(7, 8), "the shear covers that shroud tile without burning it")
	_expect(parked != null and parked.hidden, "shear light does not reveal a shroud")
	var cut := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not cut:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == web_id:
				cut = true
	_expect(cut, "the revealed web takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the web")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a web outside shear light")

	var snare = Sim.new(9)
	var snare_lamp = Sim.Command.new()
	snare_lamp.plant_kind = Catalog.LANTERN
	snare_lamp.tile = Vector2i(7, 5)
	snare.step(snare_lamp)
	var snare_wick = Sim.Command.new()
	snare_wick.plant_kind = Catalog.WICK
	snare_wick.tile = Vector2i(6, 5)
	snare.step(snare_wick)
	var snare_briar = Sim.Command.new()
	snare_briar.plant_kind = Catalog.BRIAR
	snare_briar.tile = Vector2i(6, 4)
	snare.step(snare_briar)
	var snare_flare = Sim.Command.new()
	snare_flare.plant_kind = Catalog.FLARE
	snare_flare.tile = Vector2i(7, 4)
	snare.step(snare_flare)
	var snare_pea = Sim.Command.new()
	snare_pea.plant_kind = Catalog.PEA
	snare_pea.tile = Vector2i(8, 5)
	snare.step(snare_pea)
	var snare_hearth = Sim.Command.new()
	snare_hearth.plant_kind = Catalog.HEARTH
	snare_hearth.tile = Vector2i(5, 5)
	snare.step(snare_hearth)
	var sealed = snare.spawn_pest(snare.tile_center(7, 4), true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(snare.tile_burns_shroud(7, 4) and snare.tile_cracks_rind(7, 4) and snare.tile_melts_pitch(7, 4) and snare.tile_thaws_frost(7, 4) and not snare.tile_cuts_web(7, 4) and sealed.hidden, "wick, briar, flare, and hearth leave a snare moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and snare.outcome == Sim.OUTCOME_RUNNING:
		snare.step(idle)
		guard += 1
		for event in snare.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = snare.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a snare moth ignores shots until the shear cuts it")
	var snare_shear = Sim.Command.new()
	snare_shear.plant_kind = Catalog.SHEAR
	snare_shear.tile = Vector2i(7, 6)
	snare.step(snare_shear)
	var opened = snare.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, flare, hearth, and shear together reveal a snare moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and snare.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		snare.step(idle)
		guard += 1
		for event in snare.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened snare moth takes a hit")


func _test_twelfth_nights() -> void:
	print("nights 12 and 13")
	_expect(int(Sim.WAVES[11]["count"]) == 10 and int(Sim.WAVES[11]["interval"]) == 72 and int(Sim.WAVES[11]["shroud_every"]) == 0 and int(Sim.WAVES[11]["rind_every"]) == 0 and int(Sim.WAVES[11]["pitch_every"]) == 0 and int(Sim.WAVES[11]["frost_every"]) == 0 and int(Sim.WAVES[11]["web_every"]) == 1 and int(Sim.WAVES[11]["glass_every"]) == 0 and int(Sim.WAVES[11]["scale_every"]) == 0 and str(Sim.WAVES[11]["name"]) == "Web", "night 12 is all web")
	_expect(int(Sim.WAVES[12]["count"]) == 16 and int(Sim.WAVES[12]["interval"]) == 60 and int(Sim.WAVES[12]["shroud_every"]) == 2 and int(Sim.WAVES[12]["rind_every"]) == 1 and int(Sim.WAVES[12]["pitch_every"]) == 1 and int(Sim.WAVES[12]["frost_every"]) == 1 and int(Sim.WAVES[12]["web_every"]) == 1 and int(Sim.WAVES[12]["glass_every"]) == 0 and int(Sim.WAVES[12]["scale_every"]) == 0 and str(Sim.WAVES[12]["name"]) == "Snare", "night 13 is web, frost, pitch, and rind, every second also a shroud")
	var named = Sim.new(1)
	named.wave = 12
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 12 of 81 (Web) — 0 pests left", "night 12 heading: %s" % named.phase_text())
	named.wave = 13
	_expect(named.phase_text() == "Night 13 of 81 (Snare) — 0 pests left", "night 13 heading: %s" % named.phase_text())
	named.wave = 11
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 12 (Web)"), "planting before web: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_hearth_command"))
		print("  no shear seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12], ignored[15], ignored[14], ignored[17], ignored[16]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the shear rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 12, "seed %s dies on the web night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the web night" % run_seed)
		_expect(int(ignored[6]) == 40 and int(ignored[7]) == 40, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 58 and int(ignored[11]) == 58, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) == 42 and int(ignored[13]) == 42, "seed %s had already melted the pitch nights (%s/%s)" % [run_seed, ignored[13], ignored[12]])
		_expect(int(ignored[14]) == 26 and int(ignored[15]) == 26, "seed %s had already thawed the frost nights (%s/%s)" % [run_seed, ignored[15], ignored[14]])
		_expect(int(ignored[16]) > 0 and int(ignored[17]) == 0, "seed %s left every web moth uncut (%s spawned, %s killed)" % [run_seed, ignored[16], ignored[17]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 6 and int(ignored[9]) == 6, "seed %s never planted a shear" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_shear_command"))
		print("  corner shear seed=%s outcome=%s night=%s hp=%s tick=%s webs=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[17], missed[16]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when shear light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 12 or int(missed[1]) == 13, "seed %s dies on night 12 or 13 with a corner shear (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 7 and int(missed[9]) == 7, "seed %s planted the shear, just not where the night arrives" % run_seed)
		_expect(int(missed[16]) > int(missed[17]), "seed %s left web moths uncut (%s spawned, %s killed)" % [run_seed, missed[16], missed[17]])
		var held := _play(run_seed, Callable(self, "_shear_command"), 13)
		print("  shear through night 13 seed=%s outcome=%s night=%s phase=%s hp=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s" % [run_seed, held[0], held[1], held[2], held[4], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[18]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 13 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 13 with the shear at (7, 6)" % run_seed)
		_expect(int(held[4]) > 0, "seed %s still has health after night 13 (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 48 and int(held[7]) == 48, "seed %s burned every shroud moth through night 13 (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 74 and int(held[11]) == 74, "seed %s cracked every rind moth through night 13 (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 58 and int(held[13]) == 58, "seed %s melted every pitch moth through night 13 (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 42 and int(held[15]) == 42, "seed %s thawed every frost moth through night 13 (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 26 and int(held[17]) == 26, "seed %s cut every web moth through night 13 (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 0 and int(held[19]) == 0, "seed %s meets no glass moth before night 14" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 7 and int(held[9]) == 7, "seed %s spent lantern, pea, wick, briar, flare, hearth, and shear" % run_seed)
	var again := _play(42, Callable(self, "_shear_command"), 13)
	var replay := _play(42, Callable(self, "_shear_command"), 13)
	_expect(str(again) == str(replay), "same seed and shear plan replay through night 13")


func _test_glass_rule() -> void:
	print("chime glass rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 5) and placed.tile_cracks_rind(7, 5) and placed.tile_melts_pitch(7, 5) and placed.tile_thaws_frost(7, 5) and placed.tile_cuts_web(7, 5), "wick, briar, flare, hearth, and shear already cover the gardener")
	_expect(not placed.tile_cracks_glass(7, 5), "wick, briar, flare, hearth, and shear light does not crack glass")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.CHIME
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_cracks_glass(7, 5), "a corner chime does not crack the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.CHIME
	beside.tile = Vector2i(8, 6)
	placed.step(beside)
	_expect(placed.tile_cracks_glass(8, 6), "a chime on its own tile cracks it")
	_expect(placed.tile_cracks_glass(7, 5), "that chime also cracks the gardener tile")
	var chime_plant = placed.plant_of_kind(Catalog.CHIME)
	_expect(chime_plant != null and chime_plant.cracks_glass and not chime_plant.burns_shroud and not chime_plant.cracks_rind and not chime_plant.melts_pitch and not chime_plant.thaws_frost and not chime_plant.cuts_web, "the chime cracks glass and does not burn, crack rind, melt, thaw, or cut web")
	_expect(not placed.plant_of_kind(Catalog.WICK).cracks_glass, "the wick does not crack glass")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).cracks_glass, "the briar does not crack glass")
	_expect(not placed.plant_of_kind(Catalog.FLARE).cracks_glass, "the flare does not crack glass")
	_expect(not placed.plant_of_kind(Catalog.HEARTH).cracks_glass, "the hearth does not crack glass")
	_expect(not placed.plant_of_kind(Catalog.SHEAR).cracks_glass, "the shear does not crack glass")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(7, 4)
	sim.step(sow_flare)
	var sow_hearth = Sim.Command.new()
	sow_hearth.plant_kind = Catalog.HEARTH
	sow_hearth.tile = Vector2i(5, 5)
	sim.step(sow_hearth)
	var sow_shear = Sim.Command.new()
	sow_shear.plant_kind = Catalog.SHEAR
	sow_shear.tile = Vector2i(7, 6)
	sim.step(sow_shear)
	var glass = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false, false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false, false, false, false)
	var rind = sim.spawn_pest(sim.tile_center(8, 6), false, true, false, false, false, false)
	var pitch = sim.spawn_pest(sim.tile_center(8, 4), false, false, true, false, false, false)
	var frost = sim.spawn_pest(sim.tile_center(5, 4), false, false, false, true, false, false)
	var web = sim.spawn_pest(sim.tile_center(7, 6), false, false, false, false, true, false)
	var glass_id := int(glass.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var rind_id := int(rind.id)
	var pitch_id := int(pitch.id)
	var frost_id := int(frost.id)
	var web_id := int(web.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and sim.tile_melts_pitch(7, 4) and sim.tile_thaws_frost(7, 4) and sim.tile_cuts_web(7, 4) and glass.hidden, "wick, briar, flare, hearth, and shear light leaves the glass hidden")
	_expect(not web.hidden, "shear light still reveals a web")
	var normal_hit := false
	var glass_hit := false
	var shroud_hit := false
	var rind_hit := false
	var pitch_hit := false
	var frost_hit := false
	var web_hit := false
	var guard := 0
	while guard < 50 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == glass_id:
				glass_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == rind_id:
				rind_hit = true
			if int(event["pest_id"]) == pitch_id:
				pitch_hit = true
			if int(event["pest_id"]) == frost_id:
				frost_hit = true
			if int(event["pest_id"]) == web_id:
				web_hit = true
	var glass_now = sim.pest_by_id(glass_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not glass_hit and glass_now != null and int(glass_now.hp) == Sim.PEST_HP, "pea does not damage a glass outside chime light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(rind_hit, "briar light still lets a rind take damage")
	_expect(pitch_hit, "flare light still lets a pitch take damage")
	_expect(frost_hit, "hearth light still lets a frost take damage")
	_expect(web_hit, "shear light still lets a web take damage")
	var sow_chime = Sim.Command.new()
	sow_chime.plant_kind = Catalog.CHIME
	sow_chime.tile = Vector2i(8, 6)
	sim.step(sow_chime)
	var revealed = sim.pest_by_id(glass_id)
	_expect(revealed != null and not revealed.hidden, "chime light beside the glass reveals it")
	var parked = sim.spawn_pest(sim.tile_center(8, 8), true, false, false, false, false, false)
	_expect(sim.tile_cracks_glass(8, 8) and not sim.tile_burns_shroud(8, 8), "the chime covers that shroud tile without burning it")
	_expect(parked != null and parked.hidden, "chime light does not reveal a shroud")
	var cracked := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not cracked:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == glass_id:
				cracked = true
	_expect(cracked, "the revealed glass takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the glass")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a glass outside chime light")

	var pane = Sim.new(9)
	var pane_lamp = Sim.Command.new()
	pane_lamp.plant_kind = Catalog.LANTERN
	pane_lamp.tile = Vector2i(7, 5)
	pane.step(pane_lamp)
	var pane_wick = Sim.Command.new()
	pane_wick.plant_kind = Catalog.WICK
	pane_wick.tile = Vector2i(6, 5)
	pane.step(pane_wick)
	var pane_briar = Sim.Command.new()
	pane_briar.plant_kind = Catalog.BRIAR
	pane_briar.tile = Vector2i(6, 4)
	pane.step(pane_briar)
	var pane_flare = Sim.Command.new()
	pane_flare.plant_kind = Catalog.FLARE
	pane_flare.tile = Vector2i(7, 4)
	pane.step(pane_flare)
	var pane_pea = Sim.Command.new()
	pane_pea.plant_kind = Catalog.PEA
	pane_pea.tile = Vector2i(8, 5)
	pane.step(pane_pea)
	var pane_hearth = Sim.Command.new()
	pane_hearth.plant_kind = Catalog.HEARTH
	pane_hearth.tile = Vector2i(5, 5)
	pane.step(pane_hearth)
	var pane_shear = Sim.Command.new()
	pane_shear.plant_kind = Catalog.SHEAR
	pane_shear.tile = Vector2i(7, 6)
	pane.step(pane_shear)
	var sealed = pane.spawn_pest(pane.tile_center(7, 4), true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(pane.tile_burns_shroud(7, 4) and pane.tile_cracks_rind(7, 4) and pane.tile_melts_pitch(7, 4) and pane.tile_thaws_frost(7, 4) and pane.tile_cuts_web(7, 4) and not pane.tile_cracks_glass(7, 4) and sealed.hidden, "wick, briar, flare, hearth, and shear leave a pane moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and pane.outcome == Sim.OUTCOME_RUNNING:
		pane.step(idle)
		guard += 1
		for event in pane.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = pane.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a pane moth ignores shots until the chime cracks it")
	var pane_chime = Sim.Command.new()
	pane_chime.plant_kind = Catalog.CHIME
	pane_chime.tile = Vector2i(8, 6)
	pane.step(pane_chime)
	var opened = pane.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, flare, hearth, shear, and chime together reveal a pane moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and pane.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		pane.step(idle)
		guard += 1
		for event in pane.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened pane moth takes a hit")


func _test_fourteenth_nights() -> void:
	print("nights 14 and 15")
	_expect(int(Sim.WAVES[13]["count"]) == 10 and int(Sim.WAVES[13]["interval"]) == 72 and int(Sim.WAVES[13]["shroud_every"]) == 0 and int(Sim.WAVES[13]["rind_every"]) == 0 and int(Sim.WAVES[13]["pitch_every"]) == 0 and int(Sim.WAVES[13]["frost_every"]) == 0 and int(Sim.WAVES[13]["web_every"]) == 0 and int(Sim.WAVES[13]["glass_every"]) == 1 and int(Sim.WAVES[13]["scale_every"]) == 0 and str(Sim.WAVES[13]["name"]) == "Glass", "night 14 is all glass")
	_expect(int(Sim.WAVES[14]["count"]) == 16 and int(Sim.WAVES[14]["interval"]) == 60 and int(Sim.WAVES[14]["shroud_every"]) == 2 and int(Sim.WAVES[14]["rind_every"]) == 1 and int(Sim.WAVES[14]["pitch_every"]) == 1 and int(Sim.WAVES[14]["frost_every"]) == 1 and int(Sim.WAVES[14]["web_every"]) == 1 and int(Sim.WAVES[14]["glass_every"]) == 1 and int(Sim.WAVES[14]["scale_every"]) == 0 and str(Sim.WAVES[14]["name"]) == "Pane", "night 15 is glass, web, frost, pitch, and rind, every second also a shroud")
	var named = Sim.new(1)
	named.wave = 14
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 14 of 81 (Glass) — 0 pests left", "night 14 heading: %s" % named.phase_text())
	named.wave = 15
	_expect(named.phase_text() == "Night 15 of 81 (Pane) — 0 pests left", "night 15 heading: %s" % named.phase_text())
	named.wave = 13
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 14 (Glass)"), "planting before glass: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_shear_command"))
		print("  no chime seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12], ignored[15], ignored[14], ignored[17], ignored[16], ignored[19], ignored[18]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the chime rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 14, "seed %s dies on the glass night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the glass night" % run_seed)
		_expect(int(ignored[6]) == 48 and int(ignored[7]) == 48, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 74 and int(ignored[11]) == 74, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) == 58 and int(ignored[13]) == 58, "seed %s had already melted the pitch nights (%s/%s)" % [run_seed, ignored[13], ignored[12]])
		_expect(int(ignored[14]) == 42 and int(ignored[15]) == 42, "seed %s had already thawed the frost nights (%s/%s)" % [run_seed, ignored[15], ignored[14]])
		_expect(int(ignored[16]) == 26 and int(ignored[17]) == 26, "seed %s had already cut the web nights (%s/%s)" % [run_seed, ignored[17], ignored[16]])
		_expect(int(ignored[18]) > 0 and int(ignored[19]) == 0, "seed %s left every glass moth uncracked (%s spawned, %s killed)" % [run_seed, ignored[18], ignored[19]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 7 and int(ignored[9]) == 7, "seed %s never planted a chime" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_chime_command"))
		print("  corner chime seed=%s outcome=%s night=%s hp=%s tick=%s glasses=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[19], missed[18]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when chime light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 14, "seed %s dies on night 14 with a corner chime (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 8 and int(missed[9]) == 8, "seed %s planted the chime, just not where the night arrives" % run_seed)
		_expect(int(missed[18]) > int(missed[19]), "seed %s left glass moths uncracked (%s spawned, %s killed)" % [run_seed, missed[18], missed[19]])
		var held := _play(run_seed, Callable(self, "_chime_command"), 15)
		print("  chime through night 15 seed=%s outcome=%s night=%s phase=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s" % [run_seed, held[0], held[1], held[2], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[20]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 15 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 15 with the chime at (8, 6)" % run_seed)
		_expect(int(held[4]) > 0, "seed %s finished night 15 with health %s" % [run_seed, held[4]])
		_expect(int(held[6]) == 56 and int(held[7]) == 56, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 90 and int(held[11]) == 90, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 74 and int(held[13]) == 74, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 58 and int(held[15]) == 58, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 42 and int(held[17]) == 42, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 26 and int(held[19]) == 26, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 0 and int(held[21]) == 0, "seed %s meets no scale moth before night 16" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 8 and int(held[9]) == 8, "seed %s spent lantern, pea, wick, briar, flare, hearth, shear, and chime" % run_seed)
	var again := _play(42, Callable(self, "_chime_command"), 15)
	var replay := _play(42, Callable(self, "_chime_command"), 15)
	_expect(str(again) == str(replay), "same seed and chime plan replay through night 15")


func _test_scale_rule() -> void:
	print("rasp scale rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 5) and placed.tile_cracks_rind(7, 5) and placed.tile_melts_pitch(7, 5) and placed.tile_thaws_frost(7, 5) and placed.tile_cuts_web(7, 5) and placed.tile_cracks_glass(7, 5), "wick, briar, flare, hearth, shear, and chime already cover the gardener")
	_expect(not placed.tile_strips_scale(7, 5), "wick, briar, flare, hearth, shear, and chime light does not strip scale")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.RASP
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_strips_scale(7, 5), "a corner rasp does not strip the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.RASP
	beside.tile = Vector2i(9, 5)
	placed.step(beside)
	_expect(placed.tile_strips_scale(9, 5), "a rasp on its own tile strips it")
	_expect(placed.tile_strips_scale(7, 5), "that rasp also strips the gardener tile")
	var rasp_plant = placed.plant_of_kind(Catalog.RASP)
	_expect(rasp_plant != null and rasp_plant.strips_scale and not rasp_plant.burns_shroud and not rasp_plant.cracks_rind and not rasp_plant.melts_pitch and not rasp_plant.thaws_frost and not rasp_plant.cuts_web and not rasp_plant.cracks_glass, "the rasp strips scale and does not burn, crack rind, melt, thaw, cut web, or crack glass")
	_expect(not placed.plant_of_kind(Catalog.WICK).strips_scale, "the wick does not strip scale")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).strips_scale, "the briar does not strip scale")
	_expect(not placed.plant_of_kind(Catalog.FLARE).strips_scale, "the flare does not strip scale")
	_expect(not placed.plant_of_kind(Catalog.HEARTH).strips_scale, "the hearth does not strip scale")
	_expect(not placed.plant_of_kind(Catalog.SHEAR).strips_scale, "the shear does not strip scale")
	_expect(not placed.plant_of_kind(Catalog.CHIME).strips_scale, "the chime does not strip scale")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(7, 4)
	sim.step(sow_flare)
	var sow_hearth = Sim.Command.new()
	sow_hearth.plant_kind = Catalog.HEARTH
	sow_hearth.tile = Vector2i(5, 5)
	sim.step(sow_hearth)
	var sow_shear = Sim.Command.new()
	sow_shear.plant_kind = Catalog.SHEAR
	sow_shear.tile = Vector2i(7, 6)
	sim.step(sow_shear)
	var sow_chime = Sim.Command.new()
	sow_chime.plant_kind = Catalog.CHIME
	sow_chime.tile = Vector2i(8, 6)
	sim.step(sow_chime)
	var scale = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false, false, false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false, false, false, false, false)
	var rind = sim.spawn_pest(sim.tile_center(8, 6), false, true, false, false, false, false, false)
	var pitch = sim.spawn_pest(sim.tile_center(8, 4), false, false, true, false, false, false, false)
	var frost = sim.spawn_pest(sim.tile_center(5, 4), false, false, false, true, false, false, false)
	var web = sim.spawn_pest(sim.tile_center(7, 6), false, false, false, false, true, false, false)
	var glass = sim.spawn_pest(sim.tile_center(7, 3), false, false, false, false, false, true, false)
	var scale_id := int(scale.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var rind_id := int(rind.id)
	var pitch_id := int(pitch.id)
	var frost_id := int(frost.id)
	var web_id := int(web.id)
	var glass_id := int(glass.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and sim.tile_melts_pitch(7, 4) and sim.tile_thaws_frost(7, 4) and sim.tile_cuts_web(7, 4) and sim.tile_cracks_glass(7, 4) and scale.hidden, "wick, briar, flare, hearth, shear, and chime light leaves the scale hidden")
	_expect(not glass.hidden, "chime light still reveals a glass")
	var normal_hit := false
	var scale_hit := false
	var shroud_hit := false
	var rind_hit := false
	var pitch_hit := false
	var frost_hit := false
	var web_hit := false
	var glass_hit := false
	var guard := 0
	while guard < 50 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == scale_id:
				scale_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == rind_id:
				rind_hit = true
			if int(event["pest_id"]) == pitch_id:
				pitch_hit = true
			if int(event["pest_id"]) == frost_id:
				frost_hit = true
			if int(event["pest_id"]) == web_id:
				web_hit = true
			if int(event["pest_id"]) == glass_id:
				glass_hit = true
	var scale_now = sim.pest_by_id(scale_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not scale_hit and scale_now != null and int(scale_now.hp) == Sim.PEST_HP, "pea does not damage a scale outside rasp light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(rind_hit, "briar light still lets a rind take damage")
	_expect(pitch_hit, "flare light still lets a pitch take damage")
	_expect(frost_hit, "hearth light still lets a frost take damage")
	_expect(web_hit, "shear light still lets a web take damage")
	_expect(glass_hit, "chime light still lets a glass take damage")
	var sow_rasp = Sim.Command.new()
	sow_rasp.plant_kind = Catalog.RASP
	sow_rasp.tile = Vector2i(9, 5)
	sim.step(sow_rasp)
	var revealed = sim.pest_by_id(scale_id)
	_expect(revealed != null and not revealed.hidden, "rasp light beside the scale reveals it")
	var parked = sim.spawn_pest(sim.tile_center(9, 8), true, false, false, false, false, false, false)
	_expect(sim.tile_strips_scale(9, 8) and not sim.tile_burns_shroud(9, 8), "the rasp covers that shroud tile without burning it")
	_expect(parked != null and parked.hidden, "rasp light does not reveal a shroud")
	var stripped := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not stripped:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == scale_id:
				stripped = true
	_expect(stripped, "the revealed scale takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the scale")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a scale outside rasp light")

	var plate = Sim.new(9)
	var plate_lamp = Sim.Command.new()
	plate_lamp.plant_kind = Catalog.LANTERN
	plate_lamp.tile = Vector2i(7, 5)
	plate.step(plate_lamp)
	var plate_wick = Sim.Command.new()
	plate_wick.plant_kind = Catalog.WICK
	plate_wick.tile = Vector2i(6, 5)
	plate.step(plate_wick)
	var plate_briar = Sim.Command.new()
	plate_briar.plant_kind = Catalog.BRIAR
	plate_briar.tile = Vector2i(6, 4)
	plate.step(plate_briar)
	var plate_flare = Sim.Command.new()
	plate_flare.plant_kind = Catalog.FLARE
	plate_flare.tile = Vector2i(7, 4)
	plate.step(plate_flare)
	var plate_pea = Sim.Command.new()
	plate_pea.plant_kind = Catalog.PEA
	plate_pea.tile = Vector2i(8, 5)
	plate.step(plate_pea)
	var plate_hearth = Sim.Command.new()
	plate_hearth.plant_kind = Catalog.HEARTH
	plate_hearth.tile = Vector2i(5, 5)
	plate.step(plate_hearth)
	var plate_shear = Sim.Command.new()
	plate_shear.plant_kind = Catalog.SHEAR
	plate_shear.tile = Vector2i(7, 6)
	plate.step(plate_shear)
	var plate_chime = Sim.Command.new()
	plate_chime.plant_kind = Catalog.CHIME
	plate_chime.tile = Vector2i(8, 6)
	plate.step(plate_chime)
	var sealed = plate.spawn_pest(plate.tile_center(7, 4), true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(plate.tile_burns_shroud(7, 4) and plate.tile_cracks_rind(7, 4) and plate.tile_melts_pitch(7, 4) and plate.tile_thaws_frost(7, 4) and plate.tile_cuts_web(7, 4) and plate.tile_cracks_glass(7, 4) and not plate.tile_strips_scale(7, 4) and sealed.hidden, "chime, shear, wick, briar, flare, and hearth leave a scale moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and plate.outcome == Sim.OUTCOME_RUNNING:
		plate.step(idle)
		guard += 1
		for event in plate.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = plate.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a plate moth ignores shots until the rasp strips it")
	var plate_rasp = Sim.Command.new()
	plate_rasp.plant_kind = Catalog.RASP
	plate_rasp.tile = Vector2i(9, 5)
	plate.step(plate_rasp)
	var opened = plate.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, flare, hearth, shear, chime, and rasp together reveal a plate moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and plate.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		plate.step(idle)
		guard += 1
		for event in plate.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened plate moth takes a hit")


func _test_sixteenth_nights() -> void:
	print("nights 16 and 17")
	_expect(int(Sim.WAVES[15]["count"]) == 10 and int(Sim.WAVES[15]["interval"]) == 72 and int(Sim.WAVES[15]["shroud_every"]) == 0 and int(Sim.WAVES[15]["rind_every"]) == 0 and int(Sim.WAVES[15]["pitch_every"]) == 0 and int(Sim.WAVES[15]["frost_every"]) == 0 and int(Sim.WAVES[15]["web_every"]) == 0 and int(Sim.WAVES[15]["glass_every"]) == 0 and int(Sim.WAVES[15]["scale_every"]) == 1 and int(Sim.WAVES[15]["mail_every"]) == 0 and str(Sim.WAVES[15]["name"]) == "Scale", "night 16 is all scale")
	_expect(int(Sim.WAVES[16]["count"]) == 16 and int(Sim.WAVES[16]["interval"]) == 60 and int(Sim.WAVES[16]["shroud_every"]) == 2 and int(Sim.WAVES[16]["rind_every"]) == 1 and int(Sim.WAVES[16]["pitch_every"]) == 1 and int(Sim.WAVES[16]["frost_every"]) == 1 and int(Sim.WAVES[16]["web_every"]) == 1 and int(Sim.WAVES[16]["glass_every"]) == 1 and int(Sim.WAVES[16]["scale_every"]) == 1 and int(Sim.WAVES[16]["mail_every"]) == 0 and str(Sim.WAVES[16]["name"]) == "Plate", "night 17 is scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 15:
		_expect(int(Sim.WAVES[i]["scale_every"]) == 0, "night %d still spawns no scale" % (i + 1))
	var named = Sim.new(1)
	named.wave = 16
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 16 of 81 (Scale) — 0 pests left", "night 16 heading: %s" % named.phase_text())
	named.wave = 17
	_expect(named.phase_text() == "Night 17 of 81 (Plate) — 0 pests left", "night 17 heading: %s" % named.phase_text())
	named.wave = 15
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 16 (Scale)"), "planting before scale: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_chime_command"))
		print("  no rasp seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12], ignored[15], ignored[14], ignored[17], ignored[16], ignored[19], ignored[18], ignored[21], ignored[20]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the rasp rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 16, "seed %s dies on the scale night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the scale night" % run_seed)
		_expect(int(ignored[6]) == 56 and int(ignored[7]) == 56, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 90 and int(ignored[11]) == 90, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) == 74 and int(ignored[13]) == 74, "seed %s had already melted the pitch nights (%s/%s)" % [run_seed, ignored[13], ignored[12]])
		_expect(int(ignored[14]) == 58 and int(ignored[15]) == 58, "seed %s had already thawed the frost nights (%s/%s)" % [run_seed, ignored[15], ignored[14]])
		_expect(int(ignored[16]) == 42 and int(ignored[17]) == 42, "seed %s had already cut the web nights (%s/%s)" % [run_seed, ignored[17], ignored[16]])
		_expect(int(ignored[18]) == 26 and int(ignored[19]) == 26, "seed %s had already cracked the glass nights (%s/%s)" % [run_seed, ignored[19], ignored[18]])
		_expect(int(ignored[20]) > 0 and int(ignored[21]) == 0, "seed %s left every scale moth unstripped (%s spawned, %s killed)" % [run_seed, ignored[20], ignored[21]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 8 and int(ignored[9]) == 8, "seed %s never planted a rasp" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_rasp_command"))
		print("  corner rasp seed=%s outcome=%s night=%s hp=%s tick=%s scales=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[21], missed[20]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when rasp light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 16, "seed %s dies on night 16 with a corner rasp (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 9 and int(missed[9]) == 9, "seed %s planted the rasp, just not where the night arrives" % run_seed)
		_expect(int(missed[20]) > int(missed[21]), "seed %s left scale moths unstripped (%s spawned, %s killed)" % [run_seed, missed[20], missed[21]])
		var held := _play(run_seed, Callable(self, "_rasp_command"), 17)
		print("  rasp through night 17 seed=%s outcome=%s night=%s phase=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s" % [run_seed, held[0], held[1], held[2], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[22]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 17 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 17 with the rasp at (9, 5)" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 17 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 64 and int(held[7]) == 64, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 106 and int(held[11]) == 106, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 90 and int(held[13]) == 90, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 74 and int(held[15]) == 74, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 58 and int(held[17]) == 58, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 42 and int(held[19]) == 42, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 26 and int(held[21]) == 26, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 0 and int(held[23]) == 0, "seed %s meets no mail moth before night 18" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 9 and int(held[9]) == 9, "seed %s spent lantern, pea, wick, briar, flare, hearth, shear, chime, and rasp" % run_seed)
	var again := _play(42, Callable(self, "_rasp_command"), 17)
	var replay := _play(42, Callable(self, "_rasp_command"), 17)
	_expect(str(again) == str(replay), "same seed and rasp plan replay through night 17")


func _test_mail_rule() -> void:
	print("maul mail rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 5) and placed.tile_cracks_rind(7, 5) and placed.tile_melts_pitch(7, 5) and placed.tile_thaws_frost(7, 5) and placed.tile_cuts_web(7, 5) and placed.tile_cracks_glass(7, 5) and placed.tile_strips_scale(7, 5), "rasp, chime, shear, wick, briar, flare, and hearth already cover the gardener")
	_expect(not placed.tile_cracks_mail(7, 5), "rasp, chime, shear, wick, briar, flare, and hearth light does not crack mail")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.MAUL
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_cracks_mail(7, 5), "a corner maul does not crack the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.MAUL
	beside.tile = Vector2i(9, 6)
	placed.step(beside)
	_expect(placed.tile_cracks_mail(9, 6), "a maul on its own tile cracks it")
	_expect(placed.tile_cracks_mail(7, 5), "that maul also cracks the gardener tile")
	var maul_plant = placed.plant_of_kind(Catalog.MAUL)
	_expect(maul_plant != null and maul_plant.cracks_mail and not maul_plant.burns_shroud and not maul_plant.cracks_rind and not maul_plant.melts_pitch and not maul_plant.thaws_frost and not maul_plant.cuts_web and not maul_plant.cracks_glass and not maul_plant.strips_scale, "the maul cracks mail and does not burn, crack rind, melt, thaw, cut web, crack glass, or strip scale")
	_expect(not placed.plant_of_kind(Catalog.WICK).cracks_mail, "the wick does not crack mail")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).cracks_mail, "the briar does not crack mail")
	_expect(not placed.plant_of_kind(Catalog.FLARE).cracks_mail, "the flare does not crack mail")
	_expect(not placed.plant_of_kind(Catalog.HEARTH).cracks_mail, "the hearth does not crack mail")
	_expect(not placed.plant_of_kind(Catalog.SHEAR).cracks_mail, "the shear does not crack mail")
	_expect(not placed.plant_of_kind(Catalog.CHIME).cracks_mail, "the chime does not crack mail")
	_expect(not placed.plant_of_kind(Catalog.RASP).cracks_mail, "the rasp does not crack mail")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(7, 4)
	sim.step(sow_flare)
	var sow_hearth = Sim.Command.new()
	sow_hearth.plant_kind = Catalog.HEARTH
	sow_hearth.tile = Vector2i(5, 5)
	sim.step(sow_hearth)
	var sow_shear = Sim.Command.new()
	sow_shear.plant_kind = Catalog.SHEAR
	sow_shear.tile = Vector2i(7, 6)
	sim.step(sow_shear)
	var sow_chime = Sim.Command.new()
	sow_chime.plant_kind = Catalog.CHIME
	sow_chime.tile = Vector2i(8, 6)
	sim.step(sow_chime)
	var sow_rasp = Sim.Command.new()
	sow_rasp.plant_kind = Catalog.RASP
	sow_rasp.tile = Vector2i(9, 5)
	sim.step(sow_rasp)
	var mail = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, false, false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false, false, false, false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false, false, false, false, false, false)
	var scale = sim.spawn_pest(sim.tile_center(8, 7), false, false, false, false, false, false, true, false)
	var mail_id := int(mail.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var scale_id := int(scale.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and sim.tile_melts_pitch(7, 4) and sim.tile_thaws_frost(7, 4) and sim.tile_cuts_web(7, 4) and sim.tile_cracks_glass(7, 4) and sim.tile_strips_scale(7, 4) and not sim.tile_cracks_mail(7, 4) and mail.hidden, "rasp, chime, shear, wick, briar, flare, and hearth light leaves the mail hidden")
	_expect(not scale.hidden, "rasp light still reveals a scale")
	var normal_hit := false
	var mail_hit := false
	var shroud_hit := false
	var scale_hit := false
	var guard := 0
	while guard < 50 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == mail_id:
				mail_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == scale_id:
				scale_hit = true
	var mail_now = sim.pest_by_id(mail_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not mail_hit and mail_now != null and int(mail_now.hp) == Sim.PEST_HP, "pea does not damage a mail outside maul light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(scale_hit, "rasp light still lets a scale take damage")
	var sow_maul = Sim.Command.new()
	sow_maul.plant_kind = Catalog.MAUL
	sow_maul.tile = Vector2i(9, 6)
	sim.step(sow_maul)
	var revealed = sim.pest_by_id(mail_id)
	_expect(revealed != null and not revealed.hidden, "maul light beside the mail reveals it")
	var parked = sim.spawn_pest(sim.tile_center(7, 9), true, false, false, false, false, false, false, false)
	_expect(sim.tile_cracks_mail(7, 9) and not sim.tile_strips_scale(7, 9) and not sim.tile_burns_shroud(7, 9), "the maul covers that shroud tile without stripping or burning it")
	_expect(parked != null and parked.hidden, "maul light does not reveal a shroud")
	var cracked := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not cracked:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == mail_id:
				cracked = true
	_expect(cracked, "the revealed mail takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the mail")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a mail outside maul light")

	var armor = Sim.new(9)
	var armor_lamp = Sim.Command.new()
	armor_lamp.plant_kind = Catalog.LANTERN
	armor_lamp.tile = Vector2i(7, 5)
	armor.step(armor_lamp)
	var armor_wick = Sim.Command.new()
	armor_wick.plant_kind = Catalog.WICK
	armor_wick.tile = Vector2i(6, 5)
	armor.step(armor_wick)
	var armor_briar = Sim.Command.new()
	armor_briar.plant_kind = Catalog.BRIAR
	armor_briar.tile = Vector2i(6, 4)
	armor.step(armor_briar)
	var armor_flare = Sim.Command.new()
	armor_flare.plant_kind = Catalog.FLARE
	armor_flare.tile = Vector2i(7, 4)
	armor.step(armor_flare)
	var armor_pea = Sim.Command.new()
	armor_pea.plant_kind = Catalog.PEA
	armor_pea.tile = Vector2i(8, 5)
	armor.step(armor_pea)
	var armor_hearth = Sim.Command.new()
	armor_hearth.plant_kind = Catalog.HEARTH
	armor_hearth.tile = Vector2i(5, 5)
	armor.step(armor_hearth)
	var armor_shear = Sim.Command.new()
	armor_shear.plant_kind = Catalog.SHEAR
	armor_shear.tile = Vector2i(7, 6)
	armor.step(armor_shear)
	var armor_chime = Sim.Command.new()
	armor_chime.plant_kind = Catalog.CHIME
	armor_chime.tile = Vector2i(8, 6)
	armor.step(armor_chime)
	var armor_rasp = Sim.Command.new()
	armor_rasp.plant_kind = Catalog.RASP
	armor_rasp.tile = Vector2i(9, 5)
	armor.step(armor_rasp)
	var sealed = armor.spawn_pest(armor.tile_center(7, 4), true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(armor.tile_burns_shroud(7, 4) and armor.tile_cracks_rind(7, 4) and armor.tile_melts_pitch(7, 4) and armor.tile_thaws_frost(7, 4) and armor.tile_cuts_web(7, 4) and armor.tile_cracks_glass(7, 4) and armor.tile_strips_scale(7, 4) and not armor.tile_cracks_mail(7, 4) and sealed.hidden, "rasp, chime, shear, wick, briar, flare, and hearth leave a mail moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and armor.outcome == Sim.OUTCOME_RUNNING:
		armor.step(idle)
		guard += 1
		for event in armor.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = armor.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "an armor moth ignores shots until the maul cracks it")
	var armor_maul = Sim.Command.new()
	armor_maul.plant_kind = Catalog.MAUL
	armor_maul.tile = Vector2i(9, 6)
	armor.step(armor_maul)
	var opened = armor.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, flare, hearth, shear, chime, rasp, and maul together reveal an armor moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and armor.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		armor.step(idle)
		guard += 1
		for event in armor.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened armor moth takes a hit")


func _test_eighteenth_nights() -> void:
	print("nights 18 and 19")
	_expect(int(Sim.WAVES[17]["count"]) == 10 and int(Sim.WAVES[17]["interval"]) == 72 and int(Sim.WAVES[17]["shroud_every"]) == 0 and int(Sim.WAVES[17]["rind_every"]) == 0 and int(Sim.WAVES[17]["pitch_every"]) == 0 and int(Sim.WAVES[17]["frost_every"]) == 0 and int(Sim.WAVES[17]["web_every"]) == 0 and int(Sim.WAVES[17]["glass_every"]) == 0 and int(Sim.WAVES[17]["scale_every"]) == 0 and int(Sim.WAVES[17]["mail_every"]) == 1 and str(Sim.WAVES[17]["name"]) == "Mail", "night 18 is all mail")
	_expect(int(Sim.WAVES[18]["count"]) == 16 and int(Sim.WAVES[18]["interval"]) == 60 and int(Sim.WAVES[18]["shroud_every"]) == 2 and int(Sim.WAVES[18]["rind_every"]) == 1 and int(Sim.WAVES[18]["pitch_every"]) == 1 and int(Sim.WAVES[18]["frost_every"]) == 1 and int(Sim.WAVES[18]["web_every"]) == 1 and int(Sim.WAVES[18]["glass_every"]) == 1 and int(Sim.WAVES[18]["scale_every"]) == 1 and int(Sim.WAVES[18]["mail_every"]) == 1 and str(Sim.WAVES[18]["name"]) == "Armor", "night 19 is mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 17:
		_expect(int(Sim.WAVES[i]["mail_every"]) == 0, "night %d still spawns no mail" % (i + 1))
	var named = Sim.new(1)
	named.wave = 18
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 18 of 81 (Mail) — 0 pests left", "night 18 heading: %s" % named.phase_text())
	named.wave = 19
	_expect(named.phase_text() == "Night 19 of 81 (Armor) — 0 pests left", "night 19 heading: %s" % named.phase_text())
	named.wave = 17
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 18 (Mail)"), "planting before mail: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_rasp_command"))
		print("  no maul seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12], ignored[15], ignored[14], ignored[17], ignored[16], ignored[19], ignored[18], ignored[21], ignored[20], ignored[23], ignored[22]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the maul rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 18, "seed %s dies on the mail night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the mail night" % run_seed)
		_expect(int(ignored[6]) == 64 and int(ignored[7]) == 64, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 106 and int(ignored[11]) == 106, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) == 90 and int(ignored[13]) == 90, "seed %s had already melted the pitch nights (%s/%s)" % [run_seed, ignored[13], ignored[12]])
		_expect(int(ignored[14]) == 74 and int(ignored[15]) == 74, "seed %s had already thawed the frost nights (%s/%s)" % [run_seed, ignored[15], ignored[14]])
		_expect(int(ignored[16]) == 58 and int(ignored[17]) == 58, "seed %s had already cut the web nights (%s/%s)" % [run_seed, ignored[17], ignored[16]])
		_expect(int(ignored[18]) == 42 and int(ignored[19]) == 42, "seed %s had already cracked the glass nights (%s/%s)" % [run_seed, ignored[19], ignored[18]])
		_expect(int(ignored[20]) == 26 and int(ignored[21]) == 26, "seed %s had already stripped the scale nights (%s/%s)" % [run_seed, ignored[21], ignored[20]])
		_expect(int(ignored[22]) > 0 and int(ignored[23]) == 0, "seed %s left every mail moth uncracked (%s spawned, %s killed)" % [run_seed, ignored[22], ignored[23]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 9 and int(ignored[9]) == 9, "seed %s never planted a maul" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_maul_command"))
		print("  corner maul seed=%s outcome=%s night=%s hp=%s tick=%s mails=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[23], missed[22]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when maul light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 18, "seed %s dies on night 18 with a corner maul (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 10 and int(missed[9]) == 10, "seed %s planted the maul, just not where the night arrives" % run_seed)
		_expect(int(missed[22]) > int(missed[23]), "seed %s left mail moths uncracked (%s spawned, %s killed)" % [run_seed, missed[22], missed[23]])
		var held := _play(run_seed, Callable(self, "_maul_command"), 19)
		print("  maul through night 19 seed=%s outcome=%s night=%s phase=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s" % [run_seed, held[0], held[1], held[2], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[24]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[1]) == 19 and int(held[2]) == Sim.PHASE_PLANT, "seed %s still clears night 19 with the maul at (9, 6)" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 19 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 72 and int(held[7]) == 72, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 122 and int(held[11]) == 122, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 106 and int(held[13]) == 106, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 90 and int(held[15]) == 90, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 74 and int(held[17]) == 74, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 58 and int(held[19]) == 58, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 42 and int(held[21]) == 42, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 26 and int(held[23]) == 26, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 0 and int(held[25]) == 0, "seed %s meets no hide moth before night 20" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 10 and int(held[9]) == 10, "seed %s spent lantern, pea, wick, briar, flare, hearth, shear, chime, rasp, and maul" % run_seed)
	var again := _play(42, Callable(self, "_maul_command"), 19)
	var replay := _play(42, Callable(self, "_maul_command"), 19)
	_expect(str(again) == str(replay), "same seed and maul plan replay through night 19")


func _test_hide_rule() -> void:
	print("bill hide rule")
	var placed = Sim.new(4)
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_burns_shroud(7, 5) and placed.tile_cracks_rind(7, 5) and placed.tile_melts_pitch(7, 5) and placed.tile_thaws_frost(7, 5) and placed.tile_cuts_web(7, 5) and placed.tile_cracks_glass(7, 5) and placed.tile_strips_scale(7, 5) and placed.tile_cracks_mail(7, 5), "maul, rasp, chime, shear, wick, briar, flare, and hearth already cover the gardener")
	_expect(not placed.tile_splits_hide(7, 5), "maul, rasp, chime, shear, wick, briar, flare, and hearth light does not split hide")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.BILL
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_splits_hide(7, 5), "a corner bill does not split the gardener tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.BILL
	beside.tile = Vector2i(8, 4)
	placed.step(beside)
	_expect(placed.tile_splits_hide(8, 4), "a bill on its own tile splits it")
	_expect(placed.tile_splits_hide(7, 5), "that bill also splits the gardener tile")
	var bill_plant = placed.plant_of_kind(Catalog.BILL)
	_expect(bill_plant != null and bill_plant.splits_hide and not bill_plant.burns_shroud and not bill_plant.cracks_rind and not bill_plant.melts_pitch and not bill_plant.thaws_frost and not bill_plant.cuts_web and not bill_plant.cracks_glass and not bill_plant.strips_scale and not bill_plant.cracks_mail, "the bill splits hide and does not burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.WICK).splits_hide, "the wick does not split hide")
	_expect(not placed.plant_of_kind(Catalog.BRIAR).splits_hide, "the briar does not split hide")
	_expect(not placed.plant_of_kind(Catalog.FLARE).splits_hide, "the flare does not split hide")
	_expect(not placed.plant_of_kind(Catalog.HEARTH).splits_hide, "the hearth does not split hide")
	_expect(not placed.plant_of_kind(Catalog.SHEAR).splits_hide, "the shear does not split hide")
	_expect(not placed.plant_of_kind(Catalog.CHIME).splits_hide, "the chime does not split hide")
	_expect(not placed.plant_of_kind(Catalog.RASP).splits_hide, "the rasp does not split hide")
	_expect(not placed.plant_of_kind(Catalog.MAUL).splits_hide, "the maul does not split hide")

	var sim = Sim.new(6)
	var sow_lantern = Sim.Command.new()
	sow_lantern.plant_kind = Catalog.LANTERN
	sow_lantern.tile = Vector2i(7, 5)
	sim.step(sow_lantern)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	sim.step(sow_wick)
	var sow_briar = Sim.Command.new()
	sow_briar.plant_kind = Catalog.BRIAR
	sow_briar.tile = Vector2i(6, 4)
	sim.step(sow_briar)
	var sow_flare = Sim.Command.new()
	sow_flare.plant_kind = Catalog.FLARE
	sow_flare.tile = Vector2i(7, 4)
	sim.step(sow_flare)
	var sow_hearth = Sim.Command.new()
	sow_hearth.plant_kind = Catalog.HEARTH
	sow_hearth.tile = Vector2i(5, 5)
	sim.step(sow_hearth)
	var sow_shear = Sim.Command.new()
	sow_shear.plant_kind = Catalog.SHEAR
	sow_shear.tile = Vector2i(7, 6)
	sim.step(sow_shear)
	var sow_chime = Sim.Command.new()
	sow_chime.plant_kind = Catalog.CHIME
	sow_chime.tile = Vector2i(8, 6)
	sim.step(sow_chime)
	var sow_rasp = Sim.Command.new()
	sow_rasp.plant_kind = Catalog.RASP
	sow_rasp.tile = Vector2i(9, 5)
	sim.step(sow_rasp)
	var sow_maul = Sim.Command.new()
	sow_maul.plant_kind = Catalog.MAUL
	sow_maul.tile = Vector2i(9, 6)
	sim.step(sow_maul)
	var hide = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, false, false, false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 8), false, false, false, false, false, false, false, false, false)
	var shroud = sim.spawn_pest(sim.tile_center(8, 2), true, false, false, false, false, false, false, false, false)
	var mail = sim.spawn_pest(sim.tile_center(8, 7), false, false, false, false, false, false, false, true, false)
	var hide_id := int(hide.id)
	var normal_id := int(normal.id)
	var shroud_id := int(shroud.id)
	var mail_id := int(mail.id)
	_expect(sim.tile_lit(7, 4) and sim.tile_burns_shroud(7, 4) and sim.tile_cracks_rind(7, 4) and sim.tile_melts_pitch(7, 4) and sim.tile_thaws_frost(7, 4) and sim.tile_cuts_web(7, 4) and sim.tile_cracks_glass(7, 4) and sim.tile_strips_scale(7, 4) and sim.tile_cracks_mail(7, 4) and not sim.tile_splits_hide(7, 4) and hide.hidden, "maul, rasp, chime, shear, wick, briar, flare, and hearth light leaves the hide hidden")
	_expect(not mail.hidden, "maul light still reveals a mail")
	var normal_hit := false
	var hide_hit := false
	var shroud_hit := false
	var mail_hit := false
	var guard := 0
	while guard < 50 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == hide_id:
				hide_hit = true
			if int(event["pest_id"]) == shroud_id:
				shroud_hit = true
			if int(event["pest_id"]) == mail_id:
				mail_hit = true
	var hide_now = sim.pest_by_id(hide_id)
	_expect(normal_hit, "pea still damages an ordinary moth")
	_expect(not hide_hit and hide_now != null and int(hide_now.hp) == Sim.PEST_HP, "pea does not damage a hide outside bill light")
	_expect(not shroud_hit, "wick rule still blocks a shroud outside wick light")
	_expect(mail_hit, "maul light still lets a mail take damage")
	var sow_bill = Sim.Command.new()
	sow_bill.plant_kind = Catalog.BILL
	sow_bill.tile = Vector2i(8, 4)
	sim.step(sow_bill)
	var revealed = sim.pest_by_id(hide_id)
	_expect(revealed != null and not revealed.hidden, "bill light beside the hide reveals it")
	var parked = sim.spawn_pest(sim.tile_center(4, 1), true, false, false, false, false, false, false, false, false)
	_expect(sim.tile_splits_hide(4, 1) and not sim.tile_strips_scale(4, 1) and not sim.tile_burns_shroud(4, 1), "the bill covers that shroud tile without stripping or burning it")
	_expect(parked != null and parked.hidden, "bill light does not reveal a shroud")
	var split := false
	guard = 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING and not split:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == hide_id:
				split = true
	_expect(split, "the revealed hide takes a hit (hp=%s outcome=%s)" % [sim.player_hp, sim.outcome])

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the hide")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a hide outside bill light")

	var coat = Sim.new(9)
	var coat_lamp = Sim.Command.new()
	coat_lamp.plant_kind = Catalog.LANTERN
	coat_lamp.tile = Vector2i(7, 5)
	coat.step(coat_lamp)
	var coat_wick = Sim.Command.new()
	coat_wick.plant_kind = Catalog.WICK
	coat_wick.tile = Vector2i(6, 5)
	coat.step(coat_wick)
	var coat_briar = Sim.Command.new()
	coat_briar.plant_kind = Catalog.BRIAR
	coat_briar.tile = Vector2i(6, 4)
	coat.step(coat_briar)
	var coat_flare = Sim.Command.new()
	coat_flare.plant_kind = Catalog.FLARE
	coat_flare.tile = Vector2i(7, 4)
	coat.step(coat_flare)
	var coat_pea = Sim.Command.new()
	coat_pea.plant_kind = Catalog.PEA
	coat_pea.tile = Vector2i(8, 5)
	coat.step(coat_pea)
	var coat_hearth = Sim.Command.new()
	coat_hearth.plant_kind = Catalog.HEARTH
	coat_hearth.tile = Vector2i(5, 5)
	coat.step(coat_hearth)
	var coat_shear = Sim.Command.new()
	coat_shear.plant_kind = Catalog.SHEAR
	coat_shear.tile = Vector2i(7, 6)
	coat.step(coat_shear)
	var coat_chime = Sim.Command.new()
	coat_chime.plant_kind = Catalog.CHIME
	coat_chime.tile = Vector2i(8, 6)
	coat.step(coat_chime)
	var coat_rasp = Sim.Command.new()
	coat_rasp.plant_kind = Catalog.RASP
	coat_rasp.tile = Vector2i(9, 5)
	coat.step(coat_rasp)
	var coat_maul = Sim.Command.new()
	coat_maul.plant_kind = Catalog.MAUL
	coat_maul.tile = Vector2i(9, 6)
	coat.step(coat_maul)
	var sealed = coat.spawn_pest(coat.tile_center(7, 4), true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(coat.tile_burns_shroud(7, 4) and coat.tile_cracks_rind(7, 4) and coat.tile_melts_pitch(7, 4) and coat.tile_thaws_frost(7, 4) and coat.tile_cuts_web(7, 4) and coat.tile_cracks_glass(7, 4) and coat.tile_strips_scale(7, 4) and coat.tile_cracks_mail(7, 4) and not coat.tile_splits_hide(7, 4) and sealed.hidden, "maul, rasp, chime, shear, wick, briar, flare, and hearth leave a hide moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and coat.outcome == Sim.OUTCOME_RUNNING:
		coat.step(idle)
		guard += 1
		for event in coat.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = coat.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a coat moth ignores shots until the bill splits it")
	var coat_bill = Sim.Command.new()
	coat_bill.plant_kind = Catalog.BILL
	coat_bill.tile = Vector2i(8, 4)
	coat.step(coat_bill)
	var opened = coat.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wick, briar, flare, hearth, shear, chime, rasp, maul, and bill together reveal a coat moth")
	var opened_hit := false
	guard = 0
	while guard < 80 and coat.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		coat.step(idle)
		guard += 1
		for event in coat.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened coat moth takes a hit")


func _test_twentieth_nights() -> void:
	print("nights 20 and 21")
	_expect(int(Sim.WAVES[19]["count"]) == 10 and int(Sim.WAVES[19]["interval"]) == 72 and int(Sim.WAVES[19]["shroud_every"]) == 0 and int(Sim.WAVES[19]["rind_every"]) == 0 and int(Sim.WAVES[19]["pitch_every"]) == 0 and int(Sim.WAVES[19]["frost_every"]) == 0 and int(Sim.WAVES[19]["web_every"]) == 0 and int(Sim.WAVES[19]["glass_every"]) == 0 and int(Sim.WAVES[19]["scale_every"]) == 0 and int(Sim.WAVES[19]["mail_every"]) == 0 and int(Sim.WAVES[19]["hide_every"]) == 1 and str(Sim.WAVES[19]["name"]) == "Hide", "night 20 is all hide")
	_expect(int(Sim.WAVES[20]["count"]) == 16 and int(Sim.WAVES[20]["interval"]) == 60 and int(Sim.WAVES[20]["shroud_every"]) == 2 and int(Sim.WAVES[20]["rind_every"]) == 1 and int(Sim.WAVES[20]["pitch_every"]) == 1 and int(Sim.WAVES[20]["frost_every"]) == 1 and int(Sim.WAVES[20]["web_every"]) == 1 and int(Sim.WAVES[20]["glass_every"]) == 1 and int(Sim.WAVES[20]["scale_every"]) == 1 and int(Sim.WAVES[20]["mail_every"]) == 1 and int(Sim.WAVES[20]["hide_every"]) == 1 and str(Sim.WAVES[20]["name"]) == "Coat", "night 21 is hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 19:
		_expect(int(Sim.WAVES[i]["hide_every"]) == 0, "night %d still spawns no hide" % (i + 1))
	var named = Sim.new(1)
	named.wave = 20
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 20 of 81 (Hide) — 0 pests left", "night 20 heading: %s" % named.phase_text())
	named.wave = 21
	_expect(named.phase_text() == "Night 21 of 81 (Coat) — 0 pests left", "night 21 heading: %s" % named.phase_text())
	named.wave = 19
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 20 (Hide)"), "planting before hide: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var ignored := _play(run_seed, Callable(self, "_maul_command"))
		print("  no bill seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s" % [run_seed, ignored[0], ignored[1], ignored[4], ignored[3], ignored[7], ignored[6], ignored[11], ignored[10], ignored[13], ignored[12], ignored[15], ignored[14], ignored[17], ignored[16], ignored[19], ignored[18], ignored[21], ignored[20], ignored[23], ignored[22], ignored[25], ignored[24]])
		_expect(int(ignored[0]) == Sim.OUTCOME_LOST, "seed %s dies when the bill rule is ignored" % run_seed)
		_expect(int(ignored[1]) == 20, "seed %s dies on the hide night (night %s)" % [run_seed, ignored[1]])
		_expect(int(ignored[4]) == 0, "seed %s health reached zero on the hide night" % run_seed)
		_expect(int(ignored[6]) == 72 and int(ignored[7]) == 72, "seed %s had already burned the shroud nights (%s/%s)" % [run_seed, ignored[7], ignored[6]])
		_expect(int(ignored[10]) == 122 and int(ignored[11]) == 122, "seed %s had already cracked the rind nights (%s/%s)" % [run_seed, ignored[11], ignored[10]])
		_expect(int(ignored[12]) == 106 and int(ignored[13]) == 106, "seed %s had already melted the pitch nights (%s/%s)" % [run_seed, ignored[13], ignored[12]])
		_expect(int(ignored[14]) == 90 and int(ignored[15]) == 90, "seed %s had already thawed the frost nights (%s/%s)" % [run_seed, ignored[15], ignored[14]])
		_expect(int(ignored[16]) == 74 and int(ignored[17]) == 74, "seed %s had already cut the web nights (%s/%s)" % [run_seed, ignored[17], ignored[16]])
		_expect(int(ignored[18]) == 58 and int(ignored[19]) == 58, "seed %s had already cracked the glass nights (%s/%s)" % [run_seed, ignored[19], ignored[18]])
		_expect(int(ignored[20]) == 42 and int(ignored[21]) == 42, "seed %s had already stripped the scale nights (%s/%s)" % [run_seed, ignored[21], ignored[20]])
		_expect(int(ignored[22]) == 26 and int(ignored[23]) == 26, "seed %s had already cracked the mail nights (%s/%s)" % [run_seed, ignored[23], ignored[22]])
		_expect(int(ignored[24]) > 0 and int(ignored[25]) == 0, "seed %s left every hide moth unsplit (%s spawned, %s killed)" % [run_seed, ignored[24], ignored[25]])
		_expect(int(ignored[8]) == Sim.START_SEEDS - 10 and int(ignored[9]) == 10, "seed %s never planted a bill" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_bill_command"))
		print("  corner bill seed=%s outcome=%s night=%s hp=%s tick=%s hides=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[25], missed[24]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when bill light misses the gardener" % run_seed)
		_expect(int(missed[1]) == 20, "seed %s dies on night 20 with a corner bill (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 11 and int(missed[9]) == 11, "seed %s planted the bill, just not where the night arrives" % run_seed)
		_expect(int(missed[24]) > int(missed[25]), "seed %s left hide moths unsplit (%s spawned, %s killed)" % [run_seed, missed[24], missed[25]])
		var held := _play(run_seed, Callable(self, "_bill_command"), 21)
		print("  bill seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 21" % run_seed)
		_expect(int(held[1]) == 21, "seed %s cleared through night 21" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 21 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 80 and int(held[7]) == 80, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 138 and int(held[11]) == 138, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 122 and int(held[13]) == 122, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 106 and int(held[15]) == 106, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 90 and int(held[17]) == 90, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 74 and int(held[19]) == 74, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 58 and int(held[21]) == 58, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 42 and int(held[23]) == 42, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 26 and int(held[25]) == 26, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 0 and int(held[27]) == 0, "seed %s meets no dusk moth before night 22" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 11 and int(held[9]) == 11, "seed %s spent lantern, pea, wick, briar, flare, hearth, shear, chime, rasp, maul, and bill" % run_seed)
		var fell := _play(run_seed, Callable(self, "_bill_command"))
		print("  bill into dusk seed=%s outcome=%s night=%s hp=%s dusk=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[27], fell[26]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when no shade is planted" % run_seed)
		_expect(int(fell[1]) == 22, "seed %s dies on the dusk night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the dusk night" % run_seed)
		_expect(int(fell[26]) > 0 and int(fell[27]) == 0, "seed %s left every dusk moth unshaded (%s spawned, %s killed)" % [run_seed, fell[26], fell[27]])
		_expect(int(fell[6]) == 80 and int(fell[7]) == 80, "seed %s had already burned the shroud nights before dusk (%s/%s)" % [run_seed, fell[7], fell[6]])
		_expect(int(fell[24]) == 26 and int(fell[25]) == 26, "seed %s had already split the hide nights before dusk (%s/%s)" % [run_seed, fell[25], fell[24]])
	var again := _play(42, Callable(self, "_bill_command"))
	var replay := _play(42, Callable(self, "_bill_command"))
	_expect(str(again) == str(replay), "same seed and bill plan replay")


func _test_dusk_rule() -> void:
	print("shade dusk rule")
	var placed = Sim.new(4)
	placed.seeds = 14
	var lantern = Sim.Command.new()
	lantern.plant_kind = Catalog.LANTERN
	lantern.tile = Vector2i(7, 5)
	placed.step(lantern)
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var bill = Sim.Command.new()
	bill.plant_kind = Catalog.BILL
	bill.tile = Vector2i(8, 4)
	placed.step(bill)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_lit(7, 5) and placed.tile_splits_hide(7, 5), "the night-21 garden still lights and splits the gardener")
	_expect(not placed.tile_shades_dusk(7, 5), "bill light does not shade dusk")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.SHADE
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_shades_dusk(7, 5), "a corner shade does not shade the gardener tile")
	_expect(placed.tile_shades_dusk(1, 1), "a shade on its own tile shades it")
	_expect(not placed.tile_lit(1, 1), "a shade does not light its own tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.SHADE
	beside.tile = Vector2i(6, 6)
	placed.step(beside)
	_expect(placed.tile_shades_dusk(6, 6), "the winning shade shades its own tile")
	_expect(placed.tile_shades_dusk(7, 5) and placed.tile_shades_dusk(8, 4) and placed.tile_shades_dusk(8, 5), "that shade covers the gardener, the bill, and the pea")
	var shade_plant = placed.plant_of_kind(Catalog.SHADE)
	_expect(shade_plant != null and shade_plant.shades_dusk and not shade_plant.casts_light and not shade_plant.cowls_veil and not shade_plant.splits_hide and not shade_plant.burns_shroud and not shade_plant.cracks_rind and not shade_plant.melts_pitch and not shade_plant.thaws_frost and not shade_plant.cuts_web and not shade_plant.cracks_glass and not shade_plant.strips_scale and not shade_plant.cracks_mail, "the shade shades dusk and does not light, cowl, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.BILL).shades_dusk, "the bill does not shade dusk")
	_expect(not placed.plant_of_kind(Catalog.WICK).shades_dusk, "the wick does not shade dusk")
	_expect(not placed.plant_of_kind(Catalog.MAUL).shades_dusk, "the maul does not shade dusk")

	var sim = Sim.new(6)
	var sow_bill = Sim.Command.new()
	sow_bill.plant_kind = Catalog.BILL
	sow_bill.tile = Vector2i(8, 4)
	sim.step(sow_bill)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var dusk = sim.spawn_pest(sim.tile_center(8, 4), false, false, false, false, false, false, false, false, false, true)
	var normal = sim.spawn_pest(sim.tile_center(8, 5), false, false, false, false, false, false, false, false, false, false)
	var hide = sim.spawn_pest(sim.tile_center(7, 4), false, false, false, false, false, false, false, false, true, false)
	var dusk_id := int(dusk.id)
	var normal_id := int(normal.id)
	var hide_id := int(hide.id)
	_expect(sim.tile_splits_hide(8, 4) and not sim.tile_shades_dusk(8, 4) and dusk.hidden, "bill light leaves the dusk moth sealed")
	_expect(not hide.hidden, "bill light still reveals a hide")
	var normal_hit := false
	var dusk_hit := false
	var hide_hit := false
	var guard := 0
	while guard < 50 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == normal_id:
				normal_hit = true
			if int(event["pest_id"]) == dusk_id:
				dusk_hit = true
			if int(event["pest_id"]) == hide_id:
				hide_hit = true
	var dusk_now = sim.pest_by_id(dusk_id)
	_expect(normal_hit, "pea still damages an ordinary moth beside a bill")
	_expect(hide_hit, "bill light still lets a hide take damage")
	_expect(not dusk_hit and dusk_now != null and int(dusk_now.hp) == Sim.PEST_HP, "a bill does not damage a dusk moth")

	var only = Sim.new(5)
	var sow_shade = Sim.Command.new()
	sow_shade.plant_kind = Catalog.SHADE
	sow_shade.tile = Vector2i(6, 6)
	only.step(sow_shade)
	var sealed_hide = only.spawn_pest(only.tile_center(6, 6), false, false, false, false, false, false, false, false, true, false)
	var opened_dusk = only.spawn_pest(only.tile_center(6, 6), false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(6, 6), false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_shades_dusk(6, 6) and not only.tile_lit(6, 6) and not only.tile_splits_hide(6, 6), "shade marks the tile without lighting it or splitting hide")
	_expect(sealed_hide.hidden, "a shade does not reveal a hide")
	_expect(not opened_dusk.hidden, "a shade reveals a dusk moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in shade with no light")
	var shade_hit := false
	var hide_hurt := false
	guard = 0
	while guard < 80 and only.outcome == Sim.OUTCOME_RUNNING and not shade_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_dusk.id):
				shade_hit = true
			if int(event["pest_id"]) == int(sealed_hide.id):
				hide_hurt = true
	var hide_left = only.pest_by_id(int(sealed_hide.id))
	_expect(shade_hit, "the revealed dusk moth takes a hit")
	_expect(not hide_hurt and hide_left != null and int(hide_left.hp) == Sim.PEST_HP, "shots do not hurt a hide standing in shade")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the dusk moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a dusk moth outside shade")

	var dim = Sim.new(9)
	dim.seeds = 14
	var dim_lamp = Sim.Command.new()
	dim_lamp.plant_kind = Catalog.LANTERN
	dim_lamp.tile = Vector2i(7, 5)
	dim.step(dim_lamp)
	var dim_wick = Sim.Command.new()
	dim_wick.plant_kind = Catalog.WICK
	dim_wick.tile = Vector2i(6, 5)
	dim.step(dim_wick)
	var dim_briar = Sim.Command.new()
	dim_briar.plant_kind = Catalog.BRIAR
	dim_briar.tile = Vector2i(6, 4)
	dim.step(dim_briar)
	var dim_flare = Sim.Command.new()
	dim_flare.plant_kind = Catalog.FLARE
	dim_flare.tile = Vector2i(7, 4)
	dim.step(dim_flare)
	var dim_pea = Sim.Command.new()
	dim_pea.plant_kind = Catalog.PEA
	dim_pea.tile = Vector2i(8, 5)
	dim.step(dim_pea)
	var dim_hearth = Sim.Command.new()
	dim_hearth.plant_kind = Catalog.HEARTH
	dim_hearth.tile = Vector2i(5, 5)
	dim.step(dim_hearth)
	var dim_shear = Sim.Command.new()
	dim_shear.plant_kind = Catalog.SHEAR
	dim_shear.tile = Vector2i(7, 6)
	dim.step(dim_shear)
	var dim_chime = Sim.Command.new()
	dim_chime.plant_kind = Catalog.CHIME
	dim_chime.tile = Vector2i(8, 6)
	dim.step(dim_chime)
	var dim_rasp = Sim.Command.new()
	dim_rasp.plant_kind = Catalog.RASP
	dim_rasp.tile = Vector2i(9, 5)
	dim.step(dim_rasp)
	var dim_maul = Sim.Command.new()
	dim_maul.plant_kind = Catalog.MAUL
	dim_maul.tile = Vector2i(9, 6)
	dim.step(dim_maul)
	var dim_bill = Sim.Command.new()
	dim_bill.plant_kind = Catalog.BILL
	dim_bill.tile = Vector2i(8, 4)
	dim.step(dim_bill)
	var sealed = dim.spawn_pest(dim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(dim.tile_burns_shroud(7, 4) and dim.tile_cracks_rind(7, 4) and dim.tile_melts_pitch(7, 4) and dim.tile_thaws_frost(7, 4) and dim.tile_cuts_web(7, 4) and dim.tile_cracks_glass(7, 4) and dim.tile_strips_scale(7, 4) and dim.tile_cracks_mail(7, 4) and dim.tile_splits_hide(7, 4) and not dim.tile_shades_dusk(7, 4) and sealed.hidden, "every older lock leaves a dusk moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and dim.outcome == Sim.OUTCOME_RUNNING:
		dim.step(idle)
		guard += 1
		for event in dim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = dim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a dim moth ignores shots until the shade covers it")
	var dim_shade = Sim.Command.new()
	dim_shade.plant_kind = Catalog.SHADE
	dim_shade.tile = Vector2i(6, 6)
	dim.step(dim_shade)
	var opened = dim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "shade plus the older locks together reveal a dim moth")
	var outside = dim.spawn_pest(dim.tile_center(1, 1), false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a dusk moth outside the shade seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and dim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		dim.step(idle)
		guard += 1
		for event in dim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened dim moth takes a hit")


func _test_twenty_second_nights() -> void:
	print("nights 22 and 23")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(int(Sim.WAVES[21]["count"]) == 10 and int(Sim.WAVES[21]["interval"]) == 72 and int(Sim.WAVES[21]["shroud_every"]) == 0 and int(Sim.WAVES[21]["rind_every"]) == 0 and int(Sim.WAVES[21]["pitch_every"]) == 0 and int(Sim.WAVES[21]["frost_every"]) == 0 and int(Sim.WAVES[21]["web_every"]) == 0 and int(Sim.WAVES[21]["glass_every"]) == 0 and int(Sim.WAVES[21]["scale_every"]) == 0 and int(Sim.WAVES[21]["mail_every"]) == 0 and int(Sim.WAVES[21]["hide_every"]) == 0 and int(Sim.WAVES[21]["dusk_every"]) == 1 and str(Sim.WAVES[21]["name"]) == "Dusk", "night 22 is all dusk")
	_expect(int(Sim.WAVES[22]["count"]) == 16 and int(Sim.WAVES[22]["interval"]) == 60 and int(Sim.WAVES[22]["shroud_every"]) == 2 and int(Sim.WAVES[22]["rind_every"]) == 1 and int(Sim.WAVES[22]["pitch_every"]) == 1 and int(Sim.WAVES[22]["frost_every"]) == 1 and int(Sim.WAVES[22]["web_every"]) == 1 and int(Sim.WAVES[22]["glass_every"]) == 1 and int(Sim.WAVES[22]["scale_every"]) == 1 and int(Sim.WAVES[22]["mail_every"]) == 1 and int(Sim.WAVES[22]["hide_every"]) == 1 and int(Sim.WAVES[22]["dusk_every"]) == 1 and str(Sim.WAVES[22]["name"]) == "Dim", "night 23 is dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 21:
		_expect(int(Sim.WAVES[i].get("dusk_every", 0)) == 0, "night %d still spawns no dusk" % (i + 1))
	var named = Sim.new(1)
	named.wave = 22
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 22 of 81 (Dusk) — 0 pests left", "night 22 heading: %s" % named.phase_text())
	named.wave = 23
	_expect(named.phase_text() == "Night 23 of 81 (Dim) — 0 pests left", "night 23 heading: %s" % named.phase_text())
	named.wave = 21
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 22 (Dusk)"), "planting before dusk: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_shade_command"))
		print("  corner shade seed=%s outcome=%s night=%s hp=%s tick=%s dusk=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[27], missed[26]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when the shade misses the kill tiles" % run_seed)
		_expect(int(missed[1]) == 22, "seed %s dies on night 22 with a corner shade (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 11 and int(missed[9]) == 11, "seed %s planted the shade, just not where the night arrives" % run_seed)
		_expect(int(missed[26]) > int(missed[27]), "seed %s left dusk moths unshaded (%s spawned, %s killed)" % [run_seed, missed[26], missed[27]])
		var held := _play(run_seed, Callable(self, "_shade_command"), 23)
		print("  shade seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veils=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 23" % run_seed)
		_expect(int(held[1]) == 23, "seed %s cleared through night 23" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 23 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 88 and int(held[7]) == 88, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 154 and int(held[11]) == 154, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 138 and int(held[13]) == 138, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 122 and int(held[15]) == 122, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 106 and int(held[17]) == 106, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 90 and int(held[19]) == 90, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 74 and int(held[21]) == 74, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 58 and int(held[23]) == 58, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 42 and int(held[25]) == 42, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 26 and int(held[27]) == 26, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 0 and int(held[29]) == 0, "seed %s meets no veil moth before night 24" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 11 and int(held[9]) == 11, "seed %s spent eleven seeds and left the twelfth unspent" % run_seed)
		_expect(not _shade_garden_plants_lantern(run_seed), "seed %s left the lantern unplanted so the shade fit" % run_seed)
		var fell := _play(run_seed, Callable(self, "_shade_command"))
		print("  shade into veil seed=%s outcome=%s night=%s hp=%s veil=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[29], fell[28]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when no cowl is planted" % run_seed)
		_expect(int(fell[1]) == 24, "seed %s dies on the veil night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the veil night" % run_seed)
		_expect(int(fell[28]) > 0 and int(fell[29]) == 0, "seed %s left every veil moth uncowled (%s spawned, %s killed)" % [run_seed, fell[28], fell[29]])
		_expect(int(fell[26]) == 26 and int(fell[27]) == 26, "seed %s had already shaded the dusk nights before veil (%s/%s)" % [run_seed, fell[27], fell[26]])
		_expect(int(fell[8]) == Sim.START_SEEDS - 11 and int(fell[9]) == 11, "seed %s still has the twelfth seed unspent when the veil arrives" % run_seed)
	var again := _play(42, Callable(self, "_shade_command"))
	var replay := _play(42, Callable(self, "_shade_command"))
	_expect(str(again) == str(replay), "same seed and shade plan replay")


func _shade_garden_plants_lantern(seed_value: int) -> bool:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_shade_command(sim))
		guard += 1
	return sim.has_plant(Catalog.LANTERN)


func _test_veil_rule() -> void:
	print("cowl veil rule")
	var placed = Sim.new(4)
	placed.seeds = 16
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var bill = Sim.Command.new()
	bill.plant_kind = Catalog.BILL
	bill.tile = Vector2i(8, 4)
	placed.step(bill)
	var shade = Sim.Command.new()
	shade.plant_kind = Catalog.SHADE
	shade.tile = Vector2i(6, 6)
	placed.step(shade)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_shades_dusk(7, 5) and placed.tile_splits_hide(7, 5) and placed.tile_lit(7, 5), "the night-23 garden still shades, splits, and lights the gardener")
	_expect(not placed.tile_cowls_veil(7, 5) and not placed.tile_cowls_veil(6, 6), "a shade does not cowl the gardener or its own tile")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.COWL
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_cowls_veil(7, 5), "a corner cowl does not cowl the gardener tile")
	_expect(placed.tile_cowls_veil(1, 1), "a cowl on its own tile cowls it")
	_expect(not placed.tile_lit(1, 1), "a cowl does not light its own tile")
	_expect(not placed.tile_shades_dusk(1, 1) and not placed.tile_splits_hide(1, 1), "a cowl does not shade dusk or split hide")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.COWL
	beside.tile = Vector2i(7, 5)
	placed.step(beside)
	_expect(placed.tile_cowls_veil(7, 5) and placed.tile_cowls_veil(6, 6) and placed.tile_cowls_veil(8, 4) and placed.tile_cowls_veil(8, 5), "the winning cowl covers the gardener, the shade, the bill, and the pea")
	_expect(placed.tile_cowls_veil(7, 4) and placed.tile_cowls_veil(6, 5) and placed.tile_cowls_veil(5, 5), "that cowl also covers the flare, the wick, and the hearth")
	var cowl_plant = placed.plant_of_kind(Catalog.COWL)
	_expect(cowl_plant != null and cowl_plant.cowls_veil and not cowl_plant.casts_light and not cowl_plant.shades_dusk and not cowl_plant.splits_hide and not cowl_plant.burns_shroud and not cowl_plant.cracks_rind and not cowl_plant.melts_pitch and not cowl_plant.thaws_frost and not cowl_plant.cuts_web and not cowl_plant.cracks_glass and not cowl_plant.strips_scale and not cowl_plant.cracks_mail, "the cowl cowls veil and does not light, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.SHADE).cowls_veil, "the shade does not cowl veil")
	_expect(not placed.plant_of_kind(Catalog.BILL).cowls_veil, "the bill does not cowl veil")
	_expect(not placed.plant_of_kind(Catalog.WICK).cowls_veil, "the wick does not cowl veil")

	var sim = Sim.new(6)
	var sow_shade = Sim.Command.new()
	sow_shade.plant_kind = Catalog.SHADE
	sow_shade.tile = Vector2i(6, 6)
	sim.step(sow_shade)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var veil = sim.spawn_pest(sim.tile_center(6, 6), false, false, false, false, false, false, false, false, false, false, true)
	var dusk = sim.spawn_pest(sim.tile_center(6, 6), false, false, false, false, false, false, false, false, false, true, false)
	var hide = sim.spawn_pest(sim.tile_center(8, 4), false, false, false, false, false, false, false, false, true, false, false)
	var sow_bill = Sim.Command.new()
	sow_bill.plant_kind = Catalog.BILL
	sow_bill.tile = Vector2i(8, 4)
	sim.step(sow_bill)
	var veil_id := int(veil.id)
	var dusk_id := int(dusk.id)
	var hide_id := int(hide.id)
	_expect(sim.tile_shades_dusk(6, 6) and not sim.tile_cowls_veil(6, 6) and veil.hidden and not dusk.hidden, "shade opens dusk and leaves the veil moth sealed")
	_expect(not hide.hidden, "bill light still reveals a hide")
	var veil_hit := false
	var dusk_hit := false
	var hide_hit := false
	var guard := 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == veil_id:
				veil_hit = true
			if int(event["pest_id"]) == dusk_id:
				dusk_hit = true
			if int(event["pest_id"]) == hide_id:
				hide_hit = true
	var veil_now = sim.pest_by_id(veil_id)
	_expect(dusk_hit, "a shade still lets a dusk moth take damage")
	_expect(hide_hit, "bill light still lets a hide take damage")
	_expect(not veil_hit and veil_now != null and int(veil_now.hp) == Sim.PEST_HP, "a shade does not damage a veil moth")

	var only = Sim.new(5)
	var sow_cowl = Sim.Command.new()
	sow_cowl.plant_kind = Catalog.COWL
	sow_cowl.tile = Vector2i(7, 5)
	only.step(sow_cowl)
	var sealed_dusk = only.spawn_pest(only.tile_center(7, 5), false, false, false, false, false, false, false, false, false, true, false)
	var sealed_hide = only.spawn_pest(only.tile_center(7, 5), false, false, false, false, false, false, false, false, true, false, false)
	var opened_veil = only.spawn_pest(only.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_cowls_veil(7, 5) and not only.tile_lit(7, 5) and not only.tile_shades_dusk(7, 5) and not only.tile_splits_hide(7, 5), "cowl marks the tile without lighting it, shading dusk, or splitting hide")
	_expect(sealed_dusk.hidden, "a cowl does not reveal a dusk moth")
	_expect(sealed_hide.hidden, "a cowl does not reveal a hide")
	_expect(not opened_veil.hidden, "a cowl reveals a veil moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a cowl with no light")
	var cowl_hit := false
	var dusk_hurt := false
	var hide_hurt := false
	guard = 0
	while guard < 80 and only.outcome == Sim.OUTCOME_RUNNING and not cowl_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_veil.id):
				cowl_hit = true
			if int(event["pest_id"]) == int(sealed_dusk.id):
				dusk_hurt = true
			if int(event["pest_id"]) == int(sealed_hide.id):
				hide_hurt = true
	var dusk_left = only.pest_by_id(int(sealed_dusk.id))
	var hide_left = only.pest_by_id(int(sealed_hide.id))
	_expect(cowl_hit, "the revealed veil moth takes a hit")
	_expect(not dusk_hurt and dusk_left != null and int(dusk_left.hp) == Sim.PEST_HP, "shots do not hurt a dusk moth standing in a cowl")
	_expect(not hide_hurt and hide_left != null and int(hide_left.hp) == Sim.PEST_HP, "shots do not hurt a hide standing in a cowl")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the veil moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a veil moth outside a cowl")

	var mask = Sim.new(9)
	mask.seeds = 16
	var mask_wick = Sim.Command.new()
	mask_wick.plant_kind = Catalog.WICK
	mask_wick.tile = Vector2i(6, 5)
	mask.step(mask_wick)
	var mask_briar = Sim.Command.new()
	mask_briar.plant_kind = Catalog.BRIAR
	mask_briar.tile = Vector2i(6, 4)
	mask.step(mask_briar)
	var mask_flare = Sim.Command.new()
	mask_flare.plant_kind = Catalog.FLARE
	mask_flare.tile = Vector2i(7, 4)
	mask.step(mask_flare)
	var mask_pea = Sim.Command.new()
	mask_pea.plant_kind = Catalog.PEA
	mask_pea.tile = Vector2i(8, 5)
	mask.step(mask_pea)
	var mask_hearth = Sim.Command.new()
	mask_hearth.plant_kind = Catalog.HEARTH
	mask_hearth.tile = Vector2i(5, 5)
	mask.step(mask_hearth)
	var mask_shear = Sim.Command.new()
	mask_shear.plant_kind = Catalog.SHEAR
	mask_shear.tile = Vector2i(7, 6)
	mask.step(mask_shear)
	var mask_chime = Sim.Command.new()
	mask_chime.plant_kind = Catalog.CHIME
	mask_chime.tile = Vector2i(8, 6)
	mask.step(mask_chime)
	var mask_rasp = Sim.Command.new()
	mask_rasp.plant_kind = Catalog.RASP
	mask_rasp.tile = Vector2i(9, 5)
	mask.step(mask_rasp)
	var mask_maul = Sim.Command.new()
	mask_maul.plant_kind = Catalog.MAUL
	mask_maul.tile = Vector2i(9, 6)
	mask.step(mask_maul)
	var mask_bill = Sim.Command.new()
	mask_bill.plant_kind = Catalog.BILL
	mask_bill.tile = Vector2i(8, 4)
	mask.step(mask_bill)
	var mask_shade = Sim.Command.new()
	mask_shade.plant_kind = Catalog.SHADE
	mask_shade.tile = Vector2i(6, 6)
	mask.step(mask_shade)
	var sealed = mask.spawn_pest(mask.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(mask.tile_burns_shroud(7, 4) and mask.tile_cracks_rind(7, 4) and mask.tile_melts_pitch(7, 4) and mask.tile_thaws_frost(7, 4) and mask.tile_cuts_web(7, 4) and mask.tile_cracks_glass(7, 4) and mask.tile_strips_scale(7, 4) and mask.tile_cracks_mail(7, 4) and mask.tile_splits_hide(7, 4) and mask.tile_shades_dusk(7, 4) and not mask.tile_cowls_veil(7, 4) and sealed.hidden, "every older lock leaves a veil moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and mask.outcome == Sim.OUTCOME_RUNNING:
		mask.step(idle)
		guard += 1
		for event in mask.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = mask.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a mask moth ignores shots until every lock, including the cowl, is open")
	var mask_cowl = Sim.Command.new()
	mask_cowl.plant_kind = Catalog.COWL
	mask_cowl.tile = Vector2i(7, 5)
	mask.step(mask_cowl)
	var opened = mask.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "cowl plus the older locks together reveal a mask moth")
	var outside = mask.spawn_pest(mask.tile_center(1, 1), false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a veil moth outside the cowl seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and mask.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		mask.step(idle)
		guard += 1
		for event in mask.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened mask moth takes a hit")


func _test_twenty_fourth_nights() -> void:
	print("nights 24 and 25")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[23]["count"]) == 10 and int(Sim.WAVES[23]["interval"]) == 72 and int(Sim.WAVES[23]["shroud_every"]) == 0 and int(Sim.WAVES[23]["rind_every"]) == 0 and int(Sim.WAVES[23]["pitch_every"]) == 0 and int(Sim.WAVES[23]["frost_every"]) == 0 and int(Sim.WAVES[23]["web_every"]) == 0 and int(Sim.WAVES[23]["glass_every"]) == 0 and int(Sim.WAVES[23]["scale_every"]) == 0 and int(Sim.WAVES[23]["mail_every"]) == 0 and int(Sim.WAVES[23]["hide_every"]) == 0 and int(Sim.WAVES[23]["dusk_every"]) == 0 and int(Sim.WAVES[23]["veil_every"]) == 1 and str(Sim.WAVES[23]["name"]) == "Veil", "night 24 is all veil")
	_expect(int(Sim.WAVES[24]["count"]) == 16 and int(Sim.WAVES[24]["interval"]) == 60 and int(Sim.WAVES[24]["shroud_every"]) == 2 and int(Sim.WAVES[24]["rind_every"]) == 1 and int(Sim.WAVES[24]["pitch_every"]) == 1 and int(Sim.WAVES[24]["frost_every"]) == 1 and int(Sim.WAVES[24]["web_every"]) == 1 and int(Sim.WAVES[24]["glass_every"]) == 1 and int(Sim.WAVES[24]["scale_every"]) == 1 and int(Sim.WAVES[24]["mail_every"]) == 1 and int(Sim.WAVES[24]["hide_every"]) == 1 and int(Sim.WAVES[24]["dusk_every"]) == 1 and int(Sim.WAVES[24]["veil_every"]) == 1 and str(Sim.WAVES[24]["name"]) == "Mask", "night 25 is veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 23:
		_expect(int(Sim.WAVES[i].get("veil_every", 0)) == 0, "night %d still spawns no veil" % (i + 1))
	_expect(int(Sim.WAVES[21]["dusk_every"]) == 1 and str(Sim.WAVES[21]["name"]) == "Dusk" and int(Sim.WAVES[21]["count"]) == 10, "night 22 is still the dusk wave")
	_expect(int(Sim.WAVES[22]["dusk_every"]) == 1 and int(Sim.WAVES[22].get("veil_every", 0)) == 0 and str(Sim.WAVES[22]["name"]) == "Dim" and int(Sim.WAVES[22]["count"]) == 16, "night 23 is still the dim wave and spawns no veil")
	var named = Sim.new(1)
	named.wave = 24
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 24 of 81 (Veil) — 0 pests left", "night 24 heading: %s" % named.phase_text())
	named.wave = 25
	_expect(named.phase_text() == "Night 25 of 81 (Mask) — 0 pests left", "night 25 heading: %s" % named.phase_text())
	named.wave = 23
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 24 (Veil)"), "planting before veil: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_cowl_command"))
		print("  corner cowl seed=%s outcome=%s night=%s hp=%s tick=%s veil=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[29], missed[28]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when the cowl misses the kill tiles" % run_seed)
		_expect(int(missed[1]) == 24, "seed %s dies on night 24 with a corner cowl (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 12 and int(missed[9]) == 12, "seed %s planted the cowl, just not where the night arrives" % run_seed)
		_expect(int(missed[28]) > int(missed[29]), "seed %s left veil moths uncowled (%s spawned, %s killed)" % [run_seed, missed[28], missed[29]])
		_expect(int(missed[26]) == 26 and int(missed[27]) == 26, "seed %s had already shaded dusk before the corner cowl failed (%s/%s)" % [run_seed, missed[27], missed[26]])
		var held := _play(run_seed, Callable(self, "_cowl_command"), 25)
		print("  cowl seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 25" % run_seed)
		_expect(int(held[1]) == 25, "seed %s cleared through night 25" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 25 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 96 and int(held[7]) == 96, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 170 and int(held[11]) == 170, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 154 and int(held[13]) == 154, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 138 and int(held[15]) == 138, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 122 and int(held[17]) == 122, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 106 and int(held[19]) == 106, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 90 and int(held[21]) == 90, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 74 and int(held[23]) == 74, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 58 and int(held[25]) == 58, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 42 and int(held[27]) == 42, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 26 and int(held[29]) == 26, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 0 and int(held[31]) == 0, "seed %s meets no pall moth before night 26" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 12 and int(held[9]) == 12, "seed %s spent twelve seeds and left the thirteenth unspent" % run_seed)
		var layout := _cowl_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shade"] == Vector2i(6, 6), "seed %s kept the shade at (6, 6)" % run_seed)
		_expect(layout["cowl"] == Vector2i(7, 5), "seed %s planted the cowl at (7, 5)" % run_seed)
		_expect(not bool(layout["hood"]), "seed %s left the hood unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_cowl_command"))
		print("  cowl into pall seed=%s outcome=%s night=%s hp=%s pall=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[31], fell[30]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when no hood is planted" % run_seed)
		_expect(int(fell[1]) == 26, "seed %s dies on the pall night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the pall night" % run_seed)
		_expect(int(fell[30]) > 0 and int(fell[31]) == 0, "seed %s left every pall moth unhooded (%s spawned, %s killed)" % [run_seed, fell[30], fell[31]])
		_expect(int(fell[28]) == 26 and int(fell[29]) == 26, "seed %s had already cowled the veil nights before pall (%s/%s)" % [run_seed, fell[29], fell[28]])
		_expect(int(fell[8]) == Sim.START_SEEDS - 12 and int(fell[9]) == 12, "seed %s still has the thirteenth seed unspent when the pall arrives" % run_seed)
	var again := _play(42, Callable(self, "_cowl_command"))
	var replay := _play(42, Callable(self, "_cowl_command"))
	_expect(str(again) == str(replay), "same seed and cowl plan replay")


func _cowl_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_cowl_command(sim))
		guard += 1
	var cowl = sim.plant_of_kind(Catalog.COWL)
	var shade = sim.plant_of_kind(Catalog.SHADE)
	var cowl_cell := Vector2i(-1, -1)
	var shade_cell := Vector2i(-1, -1)
	if cowl != null:
		cowl_cell = cowl.cell
	if shade != null:
		shade_cell = shade.cell
	return {"lantern": sim.has_plant(Catalog.LANTERN), "cowl": cowl_cell, "shade": shade_cell, "hood": sim.has_plant(Catalog.HOOD)}


func _test_pall_rule() -> void:
	print("hood pall rule")
	var placed = Sim.new(4)
	placed.seeds = 16
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var bill = Sim.Command.new()
	bill.plant_kind = Catalog.BILL
	bill.tile = Vector2i(8, 4)
	placed.step(bill)
	var shade = Sim.Command.new()
	shade.plant_kind = Catalog.SHADE
	shade.tile = Vector2i(6, 6)
	placed.step(shade)
	var cowl = Sim.Command.new()
	cowl.plant_kind = Catalog.COWL
	cowl.tile = Vector2i(7, 5)
	placed.step(cowl)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_cowls_veil(7, 5) and placed.tile_shades_dusk(7, 5) and placed.tile_lit(7, 5), "the night-25 garden still cowls, shades, and lights the gardener")
	_expect(not placed.tile_hoods_pall(7, 5) and not placed.tile_hoods_pall(6, 6) and not placed.tile_hoods_pall(5, 5), "a cowl and a shade do not hood the gardener, the shade, or the hearth")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.HOOD
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_hoods_pall(7, 5), "a corner hood does not hood the gardener tile")
	_expect(placed.tile_hoods_pall(1, 1), "a hood on its own tile hoods it")
	_expect(not placed.tile_lit(1, 1), "a hood does not light its own tile")
	_expect(not placed.tile_cowls_veil(1, 1) and not placed.tile_shades_dusk(1, 1) and not placed.tile_splits_hide(1, 1), "a hood does not cowl veil, shade dusk, or split hide")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.HOOD
	beside.tile = Vector2i(5, 6)
	placed.step(beside)
	_expect(placed.tile_hoods_pall(7, 5) and placed.tile_hoods_pall(6, 6) and placed.tile_hoods_pall(5, 5) and placed.tile_hoods_pall(8, 5), "the winning hood covers the gardener, the shade, the hearth, and the pea")
	_expect(placed.tile_hoods_pall(7, 4) and placed.tile_hoods_pall(6, 5) and placed.tile_hoods_pall(8, 4), "that hood also covers the flare, the wick, and the bill")
	_expect(not placed.tile_hoods_pall(13, 9), "the winning hood leaves the far orchard edge sealed")
	var hood_plant = placed.plant_of_kind(Catalog.HOOD)
	_expect(hood_plant != null and hood_plant.hoods_pall and not hood_plant.casts_light and not hood_plant.cowls_veil and not hood_plant.shades_dusk and not hood_plant.splits_hide and not hood_plant.burns_shroud and not hood_plant.cracks_rind and not hood_plant.melts_pitch and not hood_plant.thaws_frost and not hood_plant.cuts_web and not hood_plant.cracks_glass and not hood_plant.strips_scale and not hood_plant.cracks_mail, "the hood hoods pall and does not light, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.COWL).hoods_pall, "the cowl does not hood pall")
	_expect(not placed.plant_of_kind(Catalog.SHADE).hoods_pall, "the shade does not hood pall")
	_expect(not placed.plant_of_kind(Catalog.BILL).hoods_pall, "the bill does not hood pall")
	_expect(not placed.plant_of_kind(Catalog.WICK).hoods_pall, "the wick does not hood pall")

	var sim = Sim.new(6)
	var sow_cowl = Sim.Command.new()
	sow_cowl.plant_kind = Catalog.COWL
	sow_cowl.tile = Vector2i(7, 5)
	sim.step(sow_cowl)
	var sow_shade = Sim.Command.new()
	sow_shade.plant_kind = Catalog.SHADE
	sow_shade.tile = Vector2i(6, 6)
	sim.step(sow_shade)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var pall = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, true)
	var veil = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, true, false)
	var dusk = sim.spawn_pest(sim.tile_center(6, 6), false, false, false, false, false, false, false, false, false, true, false, false)
	var pall_id := int(pall.id)
	var veil_id := int(veil.id)
	var dusk_id := int(dusk.id)
	_expect(sim.tile_cowls_veil(7, 5) and sim.tile_shades_dusk(6, 6) and not sim.tile_hoods_pall(7, 5) and pall.hidden and not veil.hidden and not dusk.hidden, "cowl opens veil and shade opens dusk while the pall moth stays sealed")
	var pall_hit := false
	var veil_hit := false
	var dusk_hit := false
	var guard := 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == pall_id:
				pall_hit = true
			if int(event["pest_id"]) == veil_id:
				veil_hit = true
			if int(event["pest_id"]) == dusk_id:
				dusk_hit = true
	var pall_now = sim.pest_by_id(pall_id)
	_expect(veil_hit, "a cowl still lets a veil moth take damage")
	_expect(dusk_hit, "a shade still lets a dusk moth take damage")
	_expect(not pall_hit and pall_now != null and int(pall_now.hp) == Sim.PEST_HP, "a cowl and a shade do not damage a pall moth")

	var only = Sim.new(5)
	var sow_hood = Sim.Command.new()
	sow_hood.plant_kind = Catalog.HOOD
	sow_hood.tile = Vector2i(5, 6)
	only.step(sow_hood)
	var sealed_veil = only.spawn_pest(only.tile_center(5, 6), false, false, false, false, false, false, false, false, false, false, true, false)
	var sealed_dusk = only.spawn_pest(only.tile_center(5, 6), false, false, false, false, false, false, false, false, false, true, false, false)
	var sealed_hide = only.spawn_pest(only.tile_center(5, 6), false, false, false, false, false, false, false, false, true, false, false, false)
	var opened_pall = only.spawn_pest(only.tile_center(5, 6), false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(5, 6), false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_hoods_pall(5, 6) and only.tile_hoods_pall(7, 5) and not only.tile_lit(5, 6) and not only.tile_cowls_veil(5, 6) and not only.tile_shades_dusk(5, 6), "hood marks the tile without lighting it, cowling veil, or shading dusk")
	_expect(sealed_veil.hidden, "a hood does not reveal a veil moth")
	_expect(sealed_dusk.hidden, "a hood does not reveal a dusk moth")
	_expect(sealed_hide.hidden, "a hood does not reveal a hide")
	_expect(not opened_pall.hidden, "a hood reveals a pall moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a hood with no light")
	var hood_hit := false
	var veil_hurt := false
	var dusk_hurt := false
	var hide_hurt := false
	guard = 0
	while guard < 80 and only.outcome == Sim.OUTCOME_RUNNING and not hood_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_pall.id):
				hood_hit = true
			if int(event["pest_id"]) == int(sealed_veil.id):
				veil_hurt = true
			if int(event["pest_id"]) == int(sealed_dusk.id):
				dusk_hurt = true
			if int(event["pest_id"]) == int(sealed_hide.id):
				hide_hurt = true
	var veil_left = only.pest_by_id(int(sealed_veil.id))
	var dusk_left = only.pest_by_id(int(sealed_dusk.id))
	var hide_left = only.pest_by_id(int(sealed_hide.id))
	_expect(hood_hit, "the revealed pall moth takes a hit")
	_expect(not veil_hurt and veil_left != null and int(veil_left.hp) == Sim.PEST_HP, "shots do not hurt a veil moth standing in a hood")
	_expect(not dusk_hurt and dusk_left != null and int(dusk_left.hp) == Sim.PEST_HP, "shots do not hurt a dusk moth standing in a hood")
	_expect(not hide_hurt and hide_left != null and int(hide_left.hp) == Sim.PEST_HP, "shots do not hurt a hide standing in a hood")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the pall moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a pall moth outside a hood")

	var mantle = Sim.new(9)
	mantle.seeds = 16
	var mantle_wick = Sim.Command.new()
	mantle_wick.plant_kind = Catalog.WICK
	mantle_wick.tile = Vector2i(6, 5)
	mantle.step(mantle_wick)
	var mantle_briar = Sim.Command.new()
	mantle_briar.plant_kind = Catalog.BRIAR
	mantle_briar.tile = Vector2i(6, 4)
	mantle.step(mantle_briar)
	var mantle_flare = Sim.Command.new()
	mantle_flare.plant_kind = Catalog.FLARE
	mantle_flare.tile = Vector2i(7, 4)
	mantle.step(mantle_flare)
	var mantle_pea = Sim.Command.new()
	mantle_pea.plant_kind = Catalog.PEA
	mantle_pea.tile = Vector2i(8, 5)
	mantle.step(mantle_pea)
	var mantle_hearth = Sim.Command.new()
	mantle_hearth.plant_kind = Catalog.HEARTH
	mantle_hearth.tile = Vector2i(5, 5)
	mantle.step(mantle_hearth)
	var mantle_shear = Sim.Command.new()
	mantle_shear.plant_kind = Catalog.SHEAR
	mantle_shear.tile = Vector2i(7, 6)
	mantle.step(mantle_shear)
	var mantle_chime = Sim.Command.new()
	mantle_chime.plant_kind = Catalog.CHIME
	mantle_chime.tile = Vector2i(8, 6)
	mantle.step(mantle_chime)
	var mantle_rasp = Sim.Command.new()
	mantle_rasp.plant_kind = Catalog.RASP
	mantle_rasp.tile = Vector2i(9, 5)
	mantle.step(mantle_rasp)
	var mantle_maul = Sim.Command.new()
	mantle_maul.plant_kind = Catalog.MAUL
	mantle_maul.tile = Vector2i(9, 6)
	mantle.step(mantle_maul)
	var mantle_bill = Sim.Command.new()
	mantle_bill.plant_kind = Catalog.BILL
	mantle_bill.tile = Vector2i(8, 4)
	mantle.step(mantle_bill)
	var mantle_shade = Sim.Command.new()
	mantle_shade.plant_kind = Catalog.SHADE
	mantle_shade.tile = Vector2i(6, 6)
	mantle.step(mantle_shade)
	var mantle_cowl = Sim.Command.new()
	mantle_cowl.plant_kind = Catalog.COWL
	mantle_cowl.tile = Vector2i(7, 5)
	mantle.step(mantle_cowl)
	var sealed = mantle.spawn_pest(mantle.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(mantle.tile_burns_shroud(7, 4) and mantle.tile_cracks_rind(7, 4) and mantle.tile_melts_pitch(7, 4) and mantle.tile_thaws_frost(7, 4) and mantle.tile_cuts_web(7, 4) and mantle.tile_cracks_glass(7, 4) and mantle.tile_strips_scale(7, 4) and mantle.tile_cracks_mail(7, 4) and mantle.tile_splits_hide(7, 4) and mantle.tile_shades_dusk(7, 4) and mantle.tile_cowls_veil(7, 4) and not mantle.tile_hoods_pall(7, 4) and sealed.hidden, "every older lock leaves a pall moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and mantle.outcome == Sim.OUTCOME_RUNNING:
		mantle.step(idle)
		guard += 1
		for event in mantle.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = mantle.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a mantle moth ignores shots until every lock, including the hood, is open")
	var mantle_hood = Sim.Command.new()
	mantle_hood.plant_kind = Catalog.HOOD
	mantle_hood.tile = Vector2i(5, 6)
	mantle.step(mantle_hood)
	var opened = mantle.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "hood plus the older locks together reveal a mantle moth")
	var outside = mantle.spawn_pest(mantle.tile_center(1, 1), false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a pall moth outside the hood seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and mantle.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		mantle.step(idle)
		guard += 1
		for event in mantle.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened mantle moth takes a hit")


func _test_twenty_sixth_nights() -> void:
	print("nights 26 and 27")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[25]["count"]) == 10 and int(Sim.WAVES[25]["interval"]) == 72 and int(Sim.WAVES[25]["shroud_every"]) == 0 and int(Sim.WAVES[25]["rind_every"]) == 0 and int(Sim.WAVES[25]["pitch_every"]) == 0 and int(Sim.WAVES[25]["frost_every"]) == 0 and int(Sim.WAVES[25]["web_every"]) == 0 and int(Sim.WAVES[25]["glass_every"]) == 0 and int(Sim.WAVES[25]["scale_every"]) == 0 and int(Sim.WAVES[25]["mail_every"]) == 0 and int(Sim.WAVES[25]["hide_every"]) == 0 and int(Sim.WAVES[25]["dusk_every"]) == 0 and int(Sim.WAVES[25]["veil_every"]) == 0 and int(Sim.WAVES[25]["pall_every"]) == 1 and str(Sim.WAVES[25]["name"]) == "Pall", "night 26 is all pall")
	_expect(int(Sim.WAVES[26]["count"]) == 16 and int(Sim.WAVES[26]["interval"]) == 60 and int(Sim.WAVES[26]["shroud_every"]) == 2 and int(Sim.WAVES[26]["rind_every"]) == 1 and int(Sim.WAVES[26]["pitch_every"]) == 1 and int(Sim.WAVES[26]["frost_every"]) == 1 and int(Sim.WAVES[26]["web_every"]) == 1 and int(Sim.WAVES[26]["glass_every"]) == 1 and int(Sim.WAVES[26]["scale_every"]) == 1 and int(Sim.WAVES[26]["mail_every"]) == 1 and int(Sim.WAVES[26]["hide_every"]) == 1 and int(Sim.WAVES[26]["dusk_every"]) == 1 and int(Sim.WAVES[26]["veil_every"]) == 1 and int(Sim.WAVES[26]["pall_every"]) == 1 and str(Sim.WAVES[26]["name"]) == "Mantle", "night 27 is pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 25:
		_expect(int(Sim.WAVES[i].get("pall_every", 0)) == 0, "night %d still spawns no pall" % (i + 1))
	_expect(int(Sim.WAVES[23]["veil_every"]) == 1 and str(Sim.WAVES[23]["name"]) == "Veil" and int(Sim.WAVES[23]["count"]) == 10, "night 24 is still the veil wave")
	_expect(int(Sim.WAVES[24]["veil_every"]) == 1 and int(Sim.WAVES[24].get("pall_every", 0)) == 0 and str(Sim.WAVES[24]["name"]) == "Mask" and int(Sim.WAVES[24]["count"]) == 16, "night 25 is still the mask wave and spawns no pall")
	_expect(int(Sim.WAVES[25].get("gloom_every", 0)) == 0 and int(Sim.WAVES[26].get("gloom_every", 0)) == 0, "nights 26 and 27 spawn no gloom")
	var named = Sim.new(1)
	named.wave = 26
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 26 of 81 (Pall) — 0 pests left", "night 26 heading: %s" % named.phase_text())
	named.wave = 27
	_expect(named.phase_text() == "Night 27 of 81 (Mantle) — 0 pests left", "night 27 heading: %s" % named.phase_text())
	named.wave = 25
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 26 (Pall)"), "planting before pall: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_hood_command"))
		print("  corner hood seed=%s outcome=%s night=%s hp=%s tick=%s pall=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[31], missed[30]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when the hood misses the kill tiles" % run_seed)
		_expect(int(missed[1]) == 26, "seed %s dies on night 26 with a corner hood (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 13 and int(missed[9]) == 13, "seed %s planted the hood and left the fourteenth seed unspent" % run_seed)
		_expect(int(missed[30]) > int(missed[31]), "seed %s left pall moths unhooded (%s spawned, %s killed)" % [run_seed, missed[30], missed[31]])
		_expect(int(missed[28]) == 26 and int(missed[29]) == 26, "seed %s had already cowled veil before the corner hood failed (%s/%s)" % [run_seed, missed[29], missed[28]])
		var held := _play(run_seed, Callable(self, "_hood_command"), 27)
		print("  hood seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 27" % run_seed)
		_expect(int(held[1]) == 27, "seed %s cleared through night 27" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 27 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 104 and int(held[7]) == 104, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 186 and int(held[11]) == 186, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 170 and int(held[13]) == 170, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 154 and int(held[15]) == 154, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 138 and int(held[17]) == 138, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 122 and int(held[19]) == 122, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 106 and int(held[21]) == 106, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 90 and int(held[23]) == 90, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 74 and int(held[25]) == 74, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 58 and int(held[27]) == 58, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 42 and int(held[29]) == 42, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 26 and int(held[31]) == 26, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 0 and int(held[33]) == 0, "seed %s meets no gloom moth before night 28" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 13 and int(held[9]) == 13, "seed %s spent thirteen seeds and left the fourteenth unspent" % run_seed)
		var layout := _hood_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shade"] == Vector2i(6, 6), "seed %s kept the shade at (6, 6)" % run_seed)
		_expect(layout["cowl"] == Vector2i(7, 5), "seed %s kept the cowl at (7, 5)" % run_seed)
		_expect(layout["bill"] == Vector2i(8, 4), "seed %s kept the bill at (8, 4)" % run_seed)
		_expect(layout["hearth"] == Vector2i(5, 5), "seed %s kept the hearth at (5, 5)" % run_seed)
		_expect(layout["hood"] == Vector2i(5, 6), "seed %s planted the hood at (5, 6)" % run_seed)
		_expect(not bool(layout["cloak"]), "seed %s left the cloak unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_hood_command"))
		print("  unspent cloak seed=%s outcome=%s night=%s hp=%s gloom=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[33], fell[32]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the fourteenth seed stays unspent" % run_seed)
		_expect(int(fell[1]) == 28, "seed %s dies on the gloom night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the gloom night" % run_seed)
		_expect(int(fell[32]) > 0 and int(fell[33]) == 0, "seed %s left every gloom moth uncloaked (%s spawned, %s killed)" % [run_seed, fell[32], fell[33]])
		_expect(int(fell[30]) == 26 and int(fell[31]) == 26, "seed %s had already hooded the pall nights before gloom (%s/%s)" % [run_seed, fell[31], fell[30]])
		_expect(int(fell[8]) == Sim.START_SEEDS - 13 and int(fell[9]) == 13, "seed %s still has the fourteenth seed unspent when the gloom arrives" % run_seed)
	var again := _play(42, Callable(self, "_hood_command"), 27)
	var replay := _play(42, Callable(self, "_hood_command"), 27)
	_expect(str(again) == str(replay), "same seed and hood plan replay through night 27")


func _hood_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_hood_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shade": _plant_cell(sim, Catalog.SHADE),
		"cowl": _plant_cell(sim, Catalog.COWL),
		"bill": _plant_cell(sim, Catalog.BILL),
		"hearth": _plant_cell(sim, Catalog.HEARTH),
		"hood": _plant_cell(sim, Catalog.HOOD),
		"cloak": sim.has_plant(Catalog.CLOAK),
	}


func _test_gloom_rule() -> void:
	print("cloak gloom rule")
	var placed = Sim.new(4)
	placed.seeds = 16
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var bill = Sim.Command.new()
	bill.plant_kind = Catalog.BILL
	bill.tile = Vector2i(8, 4)
	placed.step(bill)
	var shade = Sim.Command.new()
	shade.plant_kind = Catalog.SHADE
	shade.tile = Vector2i(6, 6)
	placed.step(shade)
	var cowl = Sim.Command.new()
	cowl.plant_kind = Catalog.COWL
	cowl.tile = Vector2i(7, 5)
	placed.step(cowl)
	var hood = Sim.Command.new()
	hood.plant_kind = Catalog.HOOD
	hood.tile = Vector2i(5, 6)
	placed.step(hood)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_hoods_pall(7, 5) and placed.tile_cowls_veil(7, 5) and placed.tile_shades_dusk(7, 5) and placed.tile_lit(7, 5), "the night-27 garden still hoods, cowls, shades, and lights the gardener")
	_expect(not placed.tile_cloaks_gloom(7, 5) and not placed.tile_cloaks_gloom(5, 6) and not placed.tile_cloaks_gloom(6, 6), "a hood, a cowl, and a shade do not cloak the gardener, the hood, or the shade")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.CLOAK
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_cloaks_gloom(7, 5), "a corner cloak does not cloak the gardener tile")
	_expect(placed.tile_cloaks_gloom(1, 1), "a cloak on its own tile cloaks it")
	_expect(not placed.tile_lit(1, 1), "a cloak does not light its own tile")
	_expect(not placed.tile_hoods_pall(1, 1) and not placed.tile_cowls_veil(1, 1) and not placed.tile_shades_dusk(1, 1), "a cloak does not hood pall, cowl veil, or shade dusk")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.CLOAK
	beside.tile = Vector2i(4, 6)
	placed.step(beside)
	_expect(placed.tile_cloaks_gloom(7, 5) and placed.tile_cloaks_gloom(6, 6) and placed.tile_cloaks_gloom(5, 5) and placed.tile_cloaks_gloom(8, 5), "the winning cloak covers the gardener, the shade, the hearth, and the pea")
	_expect(placed.tile_cloaks_gloom(7, 4) and placed.tile_cloaks_gloom(6, 5) and placed.tile_cloaks_gloom(8, 4) and placed.tile_cloaks_gloom(5, 6), "that cloak also covers the flare, the wick, the bill, and the hood")
	_expect(not placed.tile_cloaks_gloom(13, 9), "the winning cloak leaves the far orchard edge sealed")
	var cloak_plant = placed.plant_of_kind(Catalog.CLOAK)
	_expect(cloak_plant != null and cloak_plant.cloaks_gloom and not cloak_plant.casts_light and not cloak_plant.hoods_pall and not cloak_plant.cowls_veil and not cloak_plant.shades_dusk and not cloak_plant.splits_hide and not cloak_plant.burns_shroud and not cloak_plant.cracks_rind and not cloak_plant.melts_pitch and not cloak_plant.thaws_frost and not cloak_plant.cuts_web and not cloak_plant.cracks_glass and not cloak_plant.strips_scale and not cloak_plant.cracks_mail, "the cloak cloaks gloom and does not light, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.HOOD).cloaks_gloom, "the hood does not cloak gloom")
	_expect(not placed.plant_of_kind(Catalog.COWL).cloaks_gloom, "the cowl does not cloak gloom")
	_expect(not placed.plant_of_kind(Catalog.SHADE).cloaks_gloom, "the shade does not cloak gloom")
	_expect(not placed.plant_of_kind(Catalog.BILL).cloaks_gloom, "the bill does not cloak gloom")
	_expect(not placed.plant_of_kind(Catalog.WICK).cloaks_gloom, "the wick does not cloak gloom")

	var sim = Sim.new(6)
	var sow_hood = Sim.Command.new()
	sow_hood.plant_kind = Catalog.HOOD
	sow_hood.tile = Vector2i(5, 6)
	sim.step(sow_hood)
	var sow_cowl = Sim.Command.new()
	sow_cowl.plant_kind = Catalog.COWL
	sow_cowl.tile = Vector2i(7, 5)
	sim.step(sow_cowl)
	var sow_shade = Sim.Command.new()
	sow_shade.plant_kind = Catalog.SHADE
	sow_shade.tile = Vector2i(6, 6)
	sim.step(sow_shade)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var gloom = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var pall = sim.spawn_pest(sim.tile_center(5, 6), false, false, false, false, false, false, false, false, false, false, false, true, false)
	var veil = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, true, false, false)
	var dusk = sim.spawn_pest(sim.tile_center(6, 6), false, false, false, false, false, false, false, false, false, true, false, false, false)
	var gloom_id := int(gloom.id)
	var pall_id := int(pall.id)
	_expect(sim.tile_hoods_pall(5, 6) and sim.tile_cowls_veil(7, 5) and sim.tile_shades_dusk(6, 6) and not sim.tile_cloaks_gloom(7, 5) and gloom.hidden and not pall.hidden and not veil.hidden and not dusk.hidden, "hood opens pall, cowl opens veil, and shade opens dusk while the gloom moth stays sealed")
	var gloom_hit := false
	var pall_hit := false
	var guard := 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == gloom_id:
				gloom_hit = true
			if int(event["pest_id"]) == pall_id:
				pall_hit = true
	var gloom_now = sim.pest_by_id(gloom_id)
	_expect(pall_hit, "a hood still lets a pall moth take damage")
	_expect(not gloom_hit and gloom_now != null and int(gloom_now.hp) == Sim.PEST_HP, "a hood, a cowl, and a shade do not damage a gloom moth")

	var only = Sim.new(5)
	var sow_cloak = Sim.Command.new()
	sow_cloak.plant_kind = Catalog.CLOAK
	sow_cloak.tile = Vector2i(4, 6)
	only.step(sow_cloak)
	var sealed_pall = only.spawn_pest(only.tile_center(4, 6), false, false, false, false, false, false, false, false, false, false, false, true, false)
	var sealed_veil = only.spawn_pest(only.tile_center(4, 6), false, false, false, false, false, false, false, false, false, false, true, false, false)
	var sealed_dusk = only.spawn_pest(only.tile_center(4, 6), false, false, false, false, false, false, false, false, false, true, false, false, false)
	var sealed_hide = only.spawn_pest(only.tile_center(4, 6), false, false, false, false, false, false, false, false, true, false, false, false, false)
	var opened_gloom = only.spawn_pest(only.tile_center(4, 6), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(4, 6), false, false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_cloaks_gloom(4, 6) and only.tile_cloaks_gloom(5, 6) and not only.tile_lit(4, 6) and not only.tile_hoods_pall(4, 6) and not only.tile_cowls_veil(4, 6) and not only.tile_shades_dusk(4, 6), "cloak marks the tile without lighting it, hooding pall, cowling veil, or shading dusk")
	_expect(sealed_pall.hidden, "a cloak does not reveal a pall moth")
	_expect(sealed_veil.hidden, "a cloak does not reveal a veil moth")
	_expect(sealed_dusk.hidden, "a cloak does not reveal a dusk moth")
	_expect(sealed_hide.hidden, "a cloak does not reveal a hide")
	_expect(not opened_gloom.hidden, "a cloak reveals a gloom moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a cloak with no light")
	var cloak_hit := false
	var pall_hurt := false
	var veil_hurt := false
	var dusk_hurt := false
	var hide_hurt := false
	guard = 0
	while guard < 120 and only.outcome == Sim.OUTCOME_RUNNING and not cloak_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_gloom.id):
				cloak_hit = true
			if int(event["pest_id"]) == int(sealed_pall.id):
				pall_hurt = true
			if int(event["pest_id"]) == int(sealed_veil.id):
				veil_hurt = true
			if int(event["pest_id"]) == int(sealed_dusk.id):
				dusk_hurt = true
			if int(event["pest_id"]) == int(sealed_hide.id):
				hide_hurt = true
	var pall_left = only.pest_by_id(int(sealed_pall.id))
	var veil_left = only.pest_by_id(int(sealed_veil.id))
	var dusk_left = only.pest_by_id(int(sealed_dusk.id))
	var hide_left = only.pest_by_id(int(sealed_hide.id))
	_expect(cloak_hit, "the revealed gloom moth takes a hit")
	_expect(not pall_hurt and pall_left != null and int(pall_left.hp) == Sim.PEST_HP, "shots do not hurt a pall moth standing in a cloak")
	_expect(not veil_hurt and veil_left != null and int(veil_left.hp) == Sim.PEST_HP, "shots do not hurt a veil moth standing in a cloak")
	_expect(not dusk_hurt and dusk_left != null and int(dusk_left.hp) == Sim.PEST_HP, "shots do not hurt a dusk moth standing in a cloak")
	_expect(not hide_hurt and hide_left != null and int(hide_left.hp) == Sim.PEST_HP, "shots do not hurt a hide standing in a cloak")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the gloom moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a gloom moth outside a cloak")

	var cope = Sim.new(9)
	cope.seeds = 16
	var cope_wick = Sim.Command.new()
	cope_wick.plant_kind = Catalog.WICK
	cope_wick.tile = Vector2i(6, 5)
	cope.step(cope_wick)
	var cope_briar = Sim.Command.new()
	cope_briar.plant_kind = Catalog.BRIAR
	cope_briar.tile = Vector2i(6, 4)
	cope.step(cope_briar)
	var cope_flare = Sim.Command.new()
	cope_flare.plant_kind = Catalog.FLARE
	cope_flare.tile = Vector2i(7, 4)
	cope.step(cope_flare)
	var cope_pea = Sim.Command.new()
	cope_pea.plant_kind = Catalog.PEA
	cope_pea.tile = Vector2i(8, 5)
	cope.step(cope_pea)
	var cope_hearth = Sim.Command.new()
	cope_hearth.plant_kind = Catalog.HEARTH
	cope_hearth.tile = Vector2i(5, 5)
	cope.step(cope_hearth)
	var cope_shear = Sim.Command.new()
	cope_shear.plant_kind = Catalog.SHEAR
	cope_shear.tile = Vector2i(7, 6)
	cope.step(cope_shear)
	var cope_chime = Sim.Command.new()
	cope_chime.plant_kind = Catalog.CHIME
	cope_chime.tile = Vector2i(8, 6)
	cope.step(cope_chime)
	var cope_rasp = Sim.Command.new()
	cope_rasp.plant_kind = Catalog.RASP
	cope_rasp.tile = Vector2i(9, 5)
	cope.step(cope_rasp)
	var cope_maul = Sim.Command.new()
	cope_maul.plant_kind = Catalog.MAUL
	cope_maul.tile = Vector2i(9, 6)
	cope.step(cope_maul)
	var cope_bill = Sim.Command.new()
	cope_bill.plant_kind = Catalog.BILL
	cope_bill.tile = Vector2i(8, 4)
	cope.step(cope_bill)
	var cope_shade = Sim.Command.new()
	cope_shade.plant_kind = Catalog.SHADE
	cope_shade.tile = Vector2i(6, 6)
	cope.step(cope_shade)
	var cope_cowl = Sim.Command.new()
	cope_cowl.plant_kind = Catalog.COWL
	cope_cowl.tile = Vector2i(7, 5)
	cope.step(cope_cowl)
	var cope_hood = Sim.Command.new()
	cope_hood.plant_kind = Catalog.HOOD
	cope_hood.tile = Vector2i(5, 6)
	cope.step(cope_hood)
	var sealed = cope.spawn_pest(cope.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(cope.tile_burns_shroud(7, 4) and cope.tile_cracks_rind(7, 4) and cope.tile_melts_pitch(7, 4) and cope.tile_thaws_frost(7, 4) and cope.tile_cuts_web(7, 4) and cope.tile_cracks_glass(7, 4) and cope.tile_strips_scale(7, 4) and cope.tile_cracks_mail(7, 4) and cope.tile_splits_hide(7, 4) and cope.tile_shades_dusk(7, 4) and cope.tile_cowls_veil(7, 4) and cope.tile_hoods_pall(7, 4) and not cope.tile_cloaks_gloom(7, 4) and sealed.hidden, "every older lock leaves a gloom moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and cope.outcome == Sim.OUTCOME_RUNNING:
		cope.step(idle)
		guard += 1
		for event in cope.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = cope.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a cope moth ignores shots until every lock, including the cloak, is open")
	var cope_cloak = Sim.Command.new()
	cope_cloak.plant_kind = Catalog.CLOAK
	cope_cloak.tile = Vector2i(4, 6)
	cope.step(cope_cloak)
	var opened = cope.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "cloak plus the older locks together reveal a cope moth")
	var outside = cope.spawn_pest(cope.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a gloom moth outside the cloak seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and cope.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		cope.step(idle)
		guard += 1
		for event in cope.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened cope moth takes a hit")


func _test_twenty_eighth_nights() -> void:
	print("nights 28 and 29")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[27]["count"]) == 10 and int(Sim.WAVES[27]["interval"]) == 72 and int(Sim.WAVES[27]["shroud_every"]) == 0 and int(Sim.WAVES[27]["rind_every"]) == 0 and int(Sim.WAVES[27]["pitch_every"]) == 0 and int(Sim.WAVES[27]["frost_every"]) == 0 and int(Sim.WAVES[27]["web_every"]) == 0 and int(Sim.WAVES[27]["glass_every"]) == 0 and int(Sim.WAVES[27]["scale_every"]) == 0 and int(Sim.WAVES[27]["mail_every"]) == 0 and int(Sim.WAVES[27]["hide_every"]) == 0 and int(Sim.WAVES[27]["dusk_every"]) == 0 and int(Sim.WAVES[27]["veil_every"]) == 0 and int(Sim.WAVES[27]["pall_every"]) == 0 and int(Sim.WAVES[27]["gloom_every"]) == 1 and int(Sim.WAVES[27].get("murk_every", 0)) == 0 and str(Sim.WAVES[27]["name"]) == "Gloom", "night 28 is all gloom")
	_expect(int(Sim.WAVES[28]["count"]) == 16 and int(Sim.WAVES[28]["interval"]) == 60 and int(Sim.WAVES[28]["shroud_every"]) == 2 and int(Sim.WAVES[28]["rind_every"]) == 1 and int(Sim.WAVES[28]["pitch_every"]) == 1 and int(Sim.WAVES[28]["frost_every"]) == 1 and int(Sim.WAVES[28]["web_every"]) == 1 and int(Sim.WAVES[28]["glass_every"]) == 1 and int(Sim.WAVES[28]["scale_every"]) == 1 and int(Sim.WAVES[28]["mail_every"]) == 1 and int(Sim.WAVES[28]["hide_every"]) == 1 and int(Sim.WAVES[28]["dusk_every"]) == 1 and int(Sim.WAVES[28]["veil_every"]) == 1 and int(Sim.WAVES[28]["pall_every"]) == 1 and int(Sim.WAVES[28]["gloom_every"]) == 1 and int(Sim.WAVES[28].get("murk_every", 0)) == 0 and str(Sim.WAVES[28]["name"]) == "Cope", "night 29 is gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud, and no murk")
	for i in 27:
		_expect(int(Sim.WAVES[i].get("gloom_every", 0)) == 0, "night %d still spawns no gloom" % (i + 1))
	_expect(int(Sim.WAVES[25]["pall_every"]) == 1 and str(Sim.WAVES[25]["name"]) == "Pall" and int(Sim.WAVES[25]["count"]) == 10, "night 26 is still the pall wave")
	_expect(int(Sim.WAVES[26]["pall_every"]) == 1 and int(Sim.WAVES[26].get("gloom_every", 0)) == 0 and str(Sim.WAVES[26]["name"]) == "Mantle" and int(Sim.WAVES[26]["count"]) == 16, "night 27 is still the mantle wave and spawns no gloom")
	var named = Sim.new(1)
	named.wave = 28
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 28 of 81 (Gloom) — 0 pests left", "night 28 heading: %s" % named.phase_text())
	named.wave = 29
	_expect(named.phase_text() == "Night 29 of 81 (Cope) — 0 pests left", "night 29 heading: %s" % named.phase_text())
	named.wave = 27
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 28 (Gloom)"), "planting before gloom: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_cloak_command"))
		print("  corner cloak seed=%s outcome=%s night=%s hp=%s tick=%s gloom=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[33], missed[32]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when the cloak misses the kill tiles" % run_seed)
		_expect(int(missed[1]) == 28, "seed %s dies on night 28 with a corner cloak (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 14 and int(missed[9]) == 14, "seed %s planted the cloak and left the fifteenth seed unspent" % run_seed)
		_expect(int(missed[32]) > int(missed[33]), "seed %s left gloom moths uncloaked (%s spawned, %s killed)" % [run_seed, missed[32], missed[33]])
		_expect(int(missed[30]) == 26 and int(missed[31]) == 26, "seed %s had already hooded pall before the corner cloak failed (%s/%s)" % [run_seed, missed[31], missed[30]])
		var held := _play(run_seed, Callable(self, "_cloak_command"), 29)
		print("  cloak seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s murk=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32], held[35], held[34]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 29" % run_seed)
		_expect(int(held[1]) == 29, "seed %s cleared through night 29" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 29 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 112 and int(held[7]) == 112, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 202 and int(held[11]) == 202, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 186 and int(held[13]) == 186, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 170 and int(held[15]) == 170, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 154 and int(held[17]) == 154, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 138 and int(held[19]) == 138, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 122 and int(held[21]) == 122, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 106 and int(held[23]) == 106, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 90 and int(held[25]) == 90, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 74 and int(held[27]) == 74, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 58 and int(held[29]) == 58, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 42 and int(held[31]) == 42, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 26 and int(held[33]) == 26, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 0 and int(held[35]) == 0, "seed %s meets no murk moth before night 30" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 14 and int(held[9]) == 14, "seed %s spent fourteen seeds and left the fifteenth unspent" % run_seed)
		var layout := _cloak_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shade"] == Vector2i(6, 6), "seed %s kept the shade at (6, 6)" % run_seed)
		_expect(layout["cowl"] == Vector2i(7, 5), "seed %s kept the cowl at (7, 5)" % run_seed)
		_expect(layout["hood"] == Vector2i(5, 6), "seed %s kept the hood at (5, 6)" % run_seed)
		_expect(layout["cloak"] == Vector2i(4, 6), "seed %s planted the cloak at (4, 6)" % run_seed)
		_expect(not bool(layout["cape"]), "seed %s left the cape unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_cloak_command"))
		print("  unspent cape seed=%s outcome=%s night=%s hp=%s murk=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[35], fell[34]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the fifteenth seed stays unspent" % run_seed)
		_expect(int(fell[1]) == 30, "seed %s dies on the murk night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the murk night" % run_seed)
		_expect(int(fell[34]) > 0 and int(fell[35]) == 0, "seed %s left every murk moth uncaped (%s spawned, %s killed)" % [run_seed, fell[34], fell[35]])
		_expect(int(fell[32]) == 26 and int(fell[33]) == 26, "seed %s had already cloaked the gloom nights before murk (%s/%s)" % [run_seed, fell[33], fell[32]])
		_expect(int(fell[8]) == Sim.START_SEEDS - 14 and int(fell[9]) == 14, "seed %s still has the fifteenth seed unspent when the murk arrives" % run_seed)
	var again := _play(42, Callable(self, "_cloak_command"), 29)
	var replay := _play(42, Callable(self, "_cloak_command"), 29)
	_expect(str(again) == str(replay), "same seed and cloak plan replay through night 29")


func _cloak_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_cloak_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shade": _plant_cell(sim, Catalog.SHADE),
		"cowl": _plant_cell(sim, Catalog.COWL),
		"hood": _plant_cell(sim, Catalog.HOOD),
		"cloak": _plant_cell(sim, Catalog.CLOAK),
		"cape": sim.has_plant(Catalog.CAPE),
	}


func _plant_cell(sim, kind: int) -> Vector2i:
	var plant = sim.plant_of_kind(kind)
	if plant == null:
		return Vector2i(-1, -1)
	return plant.cell


func _test_murk_rule() -> void:
	print("cape murk rule")
	var placed = Sim.new(4)
	placed.seeds = 18
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var bill = Sim.Command.new()
	bill.plant_kind = Catalog.BILL
	bill.tile = Vector2i(8, 4)
	placed.step(bill)
	var shade = Sim.Command.new()
	shade.plant_kind = Catalog.SHADE
	shade.tile = Vector2i(6, 6)
	placed.step(shade)
	var cowl = Sim.Command.new()
	cowl.plant_kind = Catalog.COWL
	cowl.tile = Vector2i(7, 5)
	placed.step(cowl)
	var hood = Sim.Command.new()
	hood.plant_kind = Catalog.HOOD
	hood.tile = Vector2i(5, 6)
	placed.step(hood)
	var cloak = Sim.Command.new()
	cloak.plant_kind = Catalog.CLOAK
	cloak.tile = Vector2i(4, 6)
	placed.step(cloak)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_cloaks_gloom(7, 5) and placed.tile_hoods_pall(7, 5) and placed.tile_cowls_veil(7, 5) and placed.tile_shades_dusk(7, 5) and placed.tile_lit(7, 5), "the night-29 garden still cloaks, hoods, cowls, shades, and lights the gardener")
	_expect(not placed.tile_capes_murk(7, 5) and not placed.tile_capes_murk(4, 6) and not placed.tile_capes_murk(5, 6) and not placed.tile_capes_murk(6, 6), "a cloak, a hood, a cowl, and a shade do not cape the gardener, the cloak, the hood, or the shade")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.CAPE
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_capes_murk(7, 5), "a corner cape does not cape the gardener tile")
	_expect(placed.tile_capes_murk(1, 1), "a cape on its own tile capes it")
	_expect(not placed.tile_lit(1, 1), "a cape does not light its own tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.CAPE
	beside.tile = Vector2i(3, 6)
	placed.step(beside)
	_expect(placed.tile_capes_murk(7, 5) and placed.tile_capes_murk(6, 6) and placed.tile_capes_murk(5, 5) and placed.tile_capes_murk(8, 5), "the winning cape covers the gardener, the shade, the hearth, and the pea")
	_expect(placed.tile_capes_murk(7, 4) and placed.tile_capes_murk(6, 5) and placed.tile_capes_murk(8, 4) and placed.tile_capes_murk(5, 6) and placed.tile_capes_murk(4, 6), "that cape also covers the flare, the wick, the bill, the hood, and the cloak")
	_expect(not placed.tile_capes_murk(13, 9), "the winning cape leaves the far orchard edge sealed")
	var cape_plant = placed.plant_of_kind(Catalog.CAPE)
	_expect(cape_plant != null and cape_plant.capes_murk and not cape_plant.casts_light and not cape_plant.cloaks_gloom and not cape_plant.hoods_pall and not cape_plant.cowls_veil and not cape_plant.shades_dusk and not cape_plant.splits_hide and not cape_plant.burns_shroud and not cape_plant.cracks_rind and not cape_plant.melts_pitch and not cape_plant.thaws_frost and not cape_plant.cuts_web and not cape_plant.cracks_glass and not cape_plant.strips_scale and not cape_plant.cracks_mail, "the cape capes murk and does not light, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.CLOAK).capes_murk, "the cloak does not cape murk")
	_expect(not placed.plant_of_kind(Catalog.HOOD).capes_murk, "the hood does not cape murk")
	_expect(not placed.plant_of_kind(Catalog.COWL).capes_murk, "the cowl does not cape murk")
	_expect(not placed.plant_of_kind(Catalog.SHADE).capes_murk, "the shade does not cape murk")
	_expect(not placed.plant_of_kind(Catalog.BILL).capes_murk, "the bill does not cape murk")
	_expect(not placed.plant_of_kind(Catalog.WICK).capes_murk, "the wick does not cape murk")

	var sim = Sim.new(6)
	var sow_cloak = Sim.Command.new()
	sow_cloak.plant_kind = Catalog.CLOAK
	sow_cloak.tile = Vector2i(4, 6)
	sim.step(sow_cloak)
	var sow_hood = Sim.Command.new()
	sow_hood.plant_kind = Catalog.HOOD
	sow_hood.tile = Vector2i(5, 6)
	sim.step(sow_hood)
	var sow_cowl = Sim.Command.new()
	sow_cowl.plant_kind = Catalog.COWL
	sow_cowl.tile = Vector2i(7, 5)
	sim.step(sow_cowl)
	var sow_shade = Sim.Command.new()
	sow_shade.plant_kind = Catalog.SHADE
	sow_shade.tile = Vector2i(6, 6)
	sim.step(sow_shade)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var murk = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var gloom = sim.spawn_pest(sim.tile_center(4, 6), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var pall = sim.spawn_pest(sim.tile_center(5, 6), false, false, false, false, false, false, false, false, false, false, false, true, false)
	var veil = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, true, false, false)
	var dusk = sim.spawn_pest(sim.tile_center(6, 6), false, false, false, false, false, false, false, false, false, true, false, false, false)
	var murk_id := int(murk.id)
	var gloom_id := int(gloom.id)
	_expect(sim.tile_cloaks_gloom(4, 6) and sim.tile_hoods_pall(5, 6) and sim.tile_cowls_veil(7, 5) and sim.tile_shades_dusk(6, 6) and not sim.tile_capes_murk(7, 5) and murk.hidden and not gloom.hidden and not pall.hidden and not veil.hidden and not dusk.hidden, "cloak opens gloom, hood opens pall, cowl opens veil, and shade opens dusk while the murk moth stays sealed")
	var murk_hit := false
	var gloom_hit := false
	var guard := 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == murk_id:
				murk_hit = true
			if int(event["pest_id"]) == gloom_id:
				gloom_hit = true
	var murk_now = sim.pest_by_id(murk_id)
	_expect(gloom_hit, "a cloak still lets a gloom moth take damage")
	_expect(not murk_hit and murk_now != null and int(murk_now.hp) == Sim.PEST_HP, "a cloak, a hood, a cowl, and a shade do not damage a murk moth")

	var only = Sim.new(5)
	var sow_cape = Sim.Command.new()
	sow_cape.plant_kind = Catalog.CAPE
	sow_cape.tile = Vector2i(3, 6)
	only.step(sow_cape)
	var sealed_gloom = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_pall = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, false, false, false, true, false)
	var sealed_veil = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, false, false, true, false, false)
	var sealed_dusk = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, false, true, false, false, false)
	var sealed_hide = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, true, false, false, false, false)
	var opened_murk = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(3, 6), false, false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_capes_murk(3, 6) and only.tile_capes_murk(4, 6) and not only.tile_lit(3, 6) and not only.tile_cloaks_gloom(3, 6) and not only.tile_hoods_pall(3, 6) and not only.tile_cowls_veil(3, 6) and not only.tile_shades_dusk(3, 6), "cape marks the tile without lighting it, cloaking gloom, hooding pall, cowling veil, or shading dusk")
	_expect(sealed_gloom.hidden, "a cape does not reveal a gloom moth")
	_expect(sealed_pall.hidden, "a cape does not reveal a pall moth")
	_expect(sealed_veil.hidden, "a cape does not reveal a veil moth")
	_expect(sealed_dusk.hidden, "a cape does not reveal a dusk moth")
	_expect(sealed_hide.hidden, "a cape does not reveal a hide")
	_expect(not opened_murk.hidden, "a cape reveals a murk moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a cape with no light")
	var cape_hit := false
	var gloom_hurt := false
	var pall_hurt := false
	var veil_hurt := false
	var dusk_hurt := false
	var hide_hurt := false
	guard = 0
	while guard < 120 and only.outcome == Sim.OUTCOME_RUNNING and not cape_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_murk.id):
				cape_hit = true
			if int(event["pest_id"]) == int(sealed_gloom.id):
				gloom_hurt = true
			if int(event["pest_id"]) == int(sealed_pall.id):
				pall_hurt = true
			if int(event["pest_id"]) == int(sealed_veil.id):
				veil_hurt = true
			if int(event["pest_id"]) == int(sealed_dusk.id):
				dusk_hurt = true
			if int(event["pest_id"]) == int(sealed_hide.id):
				hide_hurt = true
	var gloom_left = only.pest_by_id(int(sealed_gloom.id))
	var pall_left = only.pest_by_id(int(sealed_pall.id))
	var veil_left = only.pest_by_id(int(sealed_veil.id))
	var dusk_left = only.pest_by_id(int(sealed_dusk.id))
	var hide_left = only.pest_by_id(int(sealed_hide.id))
	_expect(cape_hit, "the revealed murk moth takes a hit")
	_expect(not gloom_hurt and gloom_left != null and int(gloom_left.hp) == Sim.PEST_HP, "shots do not hurt a gloom moth standing in a cape")
	_expect(not pall_hurt and pall_left != null and int(pall_left.hp) == Sim.PEST_HP, "shots do not hurt a pall moth standing in a cape")
	_expect(not veil_hurt and veil_left != null and int(veil_left.hp) == Sim.PEST_HP, "shots do not hurt a veil moth standing in a cape")
	_expect(not dusk_hurt and dusk_left != null and int(dusk_left.hp) == Sim.PEST_HP, "shots do not hurt a dusk moth standing in a cape")
	_expect(not hide_hurt and hide_left != null and int(hide_left.hp) == Sim.PEST_HP, "shots do not hurt a hide standing in a cape")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the murk moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a murk moth outside a cape")

	var fell = Sim.new(9)
	fell.seeds = 18
	var fell_wick = Sim.Command.new()
	fell_wick.plant_kind = Catalog.WICK
	fell_wick.tile = Vector2i(6, 5)
	fell.step(fell_wick)
	var fell_briar = Sim.Command.new()
	fell_briar.plant_kind = Catalog.BRIAR
	fell_briar.tile = Vector2i(6, 4)
	fell.step(fell_briar)
	var fell_flare = Sim.Command.new()
	fell_flare.plant_kind = Catalog.FLARE
	fell_flare.tile = Vector2i(7, 4)
	fell.step(fell_flare)
	var fell_pea = Sim.Command.new()
	fell_pea.plant_kind = Catalog.PEA
	fell_pea.tile = Vector2i(8, 5)
	fell.step(fell_pea)
	var fell_hearth = Sim.Command.new()
	fell_hearth.plant_kind = Catalog.HEARTH
	fell_hearth.tile = Vector2i(5, 5)
	fell.step(fell_hearth)
	var fell_shear = Sim.Command.new()
	fell_shear.plant_kind = Catalog.SHEAR
	fell_shear.tile = Vector2i(7, 6)
	fell.step(fell_shear)
	var fell_chime = Sim.Command.new()
	fell_chime.plant_kind = Catalog.CHIME
	fell_chime.tile = Vector2i(8, 6)
	fell.step(fell_chime)
	var fell_rasp = Sim.Command.new()
	fell_rasp.plant_kind = Catalog.RASP
	fell_rasp.tile = Vector2i(9, 5)
	fell.step(fell_rasp)
	var fell_maul = Sim.Command.new()
	fell_maul.plant_kind = Catalog.MAUL
	fell_maul.tile = Vector2i(9, 6)
	fell.step(fell_maul)
	var fell_bill = Sim.Command.new()
	fell_bill.plant_kind = Catalog.BILL
	fell_bill.tile = Vector2i(8, 4)
	fell.step(fell_bill)
	var fell_shade = Sim.Command.new()
	fell_shade.plant_kind = Catalog.SHADE
	fell_shade.tile = Vector2i(6, 6)
	fell.step(fell_shade)
	var fell_cowl = Sim.Command.new()
	fell_cowl.plant_kind = Catalog.COWL
	fell_cowl.tile = Vector2i(7, 5)
	fell.step(fell_cowl)
	var fell_hood = Sim.Command.new()
	fell_hood.plant_kind = Catalog.HOOD
	fell_hood.tile = Vector2i(5, 6)
	fell.step(fell_hood)
	var fell_cloak = Sim.Command.new()
	fell_cloak.plant_kind = Catalog.CLOAK
	fell_cloak.tile = Vector2i(4, 6)
	fell.step(fell_cloak)
	var sealed = fell.spawn_pest(fell.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(fell.tile_burns_shroud(7, 4) and fell.tile_cracks_rind(7, 4) and fell.tile_melts_pitch(7, 4) and fell.tile_thaws_frost(7, 4) and fell.tile_cuts_web(7, 4) and fell.tile_cracks_glass(7, 4) and fell.tile_strips_scale(7, 4) and fell.tile_cracks_mail(7, 4) and fell.tile_splits_hide(7, 4) and fell.tile_shades_dusk(7, 4) and fell.tile_cowls_veil(7, 4) and fell.tile_hoods_pall(7, 4) and fell.tile_cloaks_gloom(7, 4) and not fell.tile_capes_murk(7, 4) and sealed.hidden, "every older lock leaves a murk moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and fell.outcome == Sim.OUTCOME_RUNNING:
		fell.step(idle)
		guard += 1
		for event in fell.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = fell.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a fell moth ignores shots until every lock, including the cape, is open")
	var fell_cape = Sim.Command.new()
	fell_cape.plant_kind = Catalog.CAPE
	fell_cape.tile = Vector2i(3, 6)
	fell.step(fell_cape)
	var opened = fell.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "cape plus the older locks together reveal a fell moth")
	var outside = fell.spawn_pest(fell.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a murk moth outside the cape seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and fell.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		fell.step(idle)
		guard += 1
		for event in fell.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened fell moth takes a hit")


func _test_thirtieth_nights() -> void:
	print("nights 30 and 31")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[29]["count"]) == 10 and int(Sim.WAVES[29]["interval"]) == 72 and int(Sim.WAVES[29]["shroud_every"]) == 0 and int(Sim.WAVES[29]["rind_every"]) == 0 and int(Sim.WAVES[29]["pitch_every"]) == 0 and int(Sim.WAVES[29]["frost_every"]) == 0 and int(Sim.WAVES[29]["web_every"]) == 0 and int(Sim.WAVES[29]["glass_every"]) == 0 and int(Sim.WAVES[29]["scale_every"]) == 0 and int(Sim.WAVES[29]["mail_every"]) == 0 and int(Sim.WAVES[29]["hide_every"]) == 0 and int(Sim.WAVES[29]["dusk_every"]) == 0 and int(Sim.WAVES[29]["veil_every"]) == 0 and int(Sim.WAVES[29]["pall_every"]) == 0 and int(Sim.WAVES[29]["gloom_every"]) == 0 and int(Sim.WAVES[29]["murk_every"]) == 1 and str(Sim.WAVES[29]["name"]) == "Murk", "night 30 is all murk")
	_expect(int(Sim.WAVES[30]["count"]) == 16 and int(Sim.WAVES[30]["interval"]) == 60 and int(Sim.WAVES[30]["shroud_every"]) == 2 and int(Sim.WAVES[30]["rind_every"]) == 1 and int(Sim.WAVES[30]["pitch_every"]) == 1 and int(Sim.WAVES[30]["frost_every"]) == 1 and int(Sim.WAVES[30]["web_every"]) == 1 and int(Sim.WAVES[30]["glass_every"]) == 1 and int(Sim.WAVES[30]["scale_every"]) == 1 and int(Sim.WAVES[30]["mail_every"]) == 1 and int(Sim.WAVES[30]["hide_every"]) == 1 and int(Sim.WAVES[30]["dusk_every"]) == 1 and int(Sim.WAVES[30]["veil_every"]) == 1 and int(Sim.WAVES[30]["pall_every"]) == 1 and int(Sim.WAVES[30]["gloom_every"]) == 1 and int(Sim.WAVES[30]["murk_every"]) == 1 and int(Sim.WAVES[30].get("dread_every", 0)) == 0 and str(Sim.WAVES[30]["name"]) == "Fell", "night 31 is still Fell: murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud, and no dread")
	for i in 29:
		_expect(int(Sim.WAVES[i].get("murk_every", 0)) == 0, "night %d still spawns no murk" % (i + 1))
	_expect(int(Sim.WAVES[27]["gloom_every"]) == 1 and str(Sim.WAVES[27]["name"]) == "Gloom" and int(Sim.WAVES[27]["count"]) == 10, "night 28 is still the gloom wave")
	_expect(int(Sim.WAVES[28]["gloom_every"]) == 1 and int(Sim.WAVES[28].get("murk_every", 0)) == 0 and str(Sim.WAVES[28]["name"]) == "Cope" and int(Sim.WAVES[28]["count"]) == 16, "night 29 is still the cope wave and spawns no murk")
	_expect(int(Sim.WAVES[26]["pall_every"]) == 1 and int(Sim.WAVES[26].get("murk_every", 0)) == 0 and str(Sim.WAVES[26]["name"]) == "Mantle" and int(Sim.WAVES[26]["count"]) == 16, "night 27 is still the mantle wave and spawns no murk")
	var named = Sim.new(1)
	named.wave = 30
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 30 of 81 (Murk) — 0 pests left", "night 30 heading: %s" % named.phase_text())
	named.wave = 31
	_expect(named.phase_text() == "Night 31 of 81 (Fell) — 0 pests left", "night 31 heading: %s" % named.phase_text())
	named.wave = 29
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 30 (Murk)"), "planting before murk: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_cape_command"))
		print("  corner cape seed=%s outcome=%s night=%s hp=%s tick=%s murk=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[35], missed[34]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when the cape misses the kill tiles" % run_seed)
		_expect(int(missed[1]) == 30, "seed %s dies on night 30 with a corner cape (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 15 and int(missed[9]) == 15, "seed %s planted the cape, just not where the night arrives" % run_seed)
		_expect(int(missed[34]) > int(missed[35]), "seed %s left murk moths uncaped (%s spawned, %s killed)" % [run_seed, missed[34], missed[35]])
		_expect(int(missed[32]) == 26 and int(missed[33]) == 26, "seed %s had already cloaked gloom before the corner cape failed (%s/%s)" % [run_seed, missed[33], missed[32]])
		var held := _play(run_seed, Callable(self, "_cape_command"), 31)
		print("  cape seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s murk=%s/%s dread=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32], held[35], held[34], held[37], held[36]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 31" % run_seed)
		_expect(int(held[1]) == 31, "seed %s cleared through night 31" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 31 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 120 and int(held[7]) == 120, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 218 and int(held[11]) == 218, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 202 and int(held[13]) == 202, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 186 and int(held[15]) == 186, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 170 and int(held[17]) == 170, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 154 and int(held[19]) == 154, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 138 and int(held[21]) == 138, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 122 and int(held[23]) == 122, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 106 and int(held[25]) == 106, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 90 and int(held[27]) == 90, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 74 and int(held[29]) == 74, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 58 and int(held[31]) == 58, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 42 and int(held[33]) == 42, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 26 and int(held[35]) == 26, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 0 and int(held[37]) == 0, "seed %s meets no dread moth before night 32" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 15 and int(held[9]) == 15, "seed %s spent fifteen seeds and left the sixteenth unspent" % run_seed)
		var layout := _cape_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shade"] == Vector2i(6, 6), "seed %s kept the shade at (6, 6)" % run_seed)
		_expect(layout["cowl"] == Vector2i(7, 5), "seed %s kept the cowl at (7, 5)" % run_seed)
		_expect(layout["hood"] == Vector2i(5, 6), "seed %s kept the hood at (5, 6)" % run_seed)
		_expect(layout["cloak"] == Vector2i(4, 6), "seed %s kept the cloak at (4, 6)" % run_seed)
		_expect(layout["cape"] == Vector2i(3, 6), "seed %s planted the cape at (3, 6)" % run_seed)
		_expect(not bool(layout["shawl"]), "seed %s left the shawl unplanted" % run_seed)
		var dread_night := _play(run_seed, Callable(self, "_cape_command"))
		print("  unspent shawl seed=%s outcome=%s night=%s hp=%s dread=%s/%s" % [run_seed, dread_night[0], dread_night[1], dread_night[4], dread_night[37], dread_night[36]])
		_expect(int(dread_night[0]) == Sim.OUTCOME_LOST, "seed %s dies when the sixteenth seed stays unspent" % run_seed)
		_expect(int(dread_night[1]) == 32, "seed %s dies on the dread night (night %s)" % [run_seed, dread_night[1]])
		_expect(int(dread_night[4]) == 0, "seed %s health reached zero on the dread night" % run_seed)
		_expect(int(dread_night[36]) > 0 and int(dread_night[37]) == 0, "seed %s left every dread moth unshawled (%s spawned, %s killed)" % [run_seed, dread_night[36], dread_night[37]])
		_expect(int(dread_night[34]) == 26 and int(dread_night[35]) == 26, "seed %s had already caped the murk nights before dread (%s/%s)" % [run_seed, dread_night[35], dread_night[34]])
		_expect(int(dread_night[8]) == Sim.START_SEEDS - 15 and int(dread_night[9]) == 15, "seed %s still has the sixteenth seed unspent when the dread arrives" % run_seed)
	var again := _play(42, Callable(self, "_cape_command"), 31)
	var replay := _play(42, Callable(self, "_cape_command"), 31)
	_expect(str(again) == str(replay), "same seed and cape plan replay through night 31")


func _cape_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_cape_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shade": _plant_cell(sim, Catalog.SHADE),
		"cowl": _plant_cell(sim, Catalog.COWL),
		"hood": _plant_cell(sim, Catalog.HOOD),
		"cloak": _plant_cell(sim, Catalog.CLOAK),
		"cape": _plant_cell(sim, Catalog.CAPE),
		"shawl": sim.has_plant(Catalog.SHAWL),
	}


func _test_dread_rule() -> void:
	print("shawl dread rule")
	var placed = Sim.new(4)
	placed.seeds = 20
	var wick = Sim.Command.new()
	wick.plant_kind = Catalog.WICK
	wick.tile = Vector2i(6, 5)
	placed.step(wick)
	var briar = Sim.Command.new()
	briar.plant_kind = Catalog.BRIAR
	briar.tile = Vector2i(6, 4)
	placed.step(briar)
	var flare = Sim.Command.new()
	flare.plant_kind = Catalog.FLARE
	flare.tile = Vector2i(7, 4)
	placed.step(flare)
	var hearth = Sim.Command.new()
	hearth.plant_kind = Catalog.HEARTH
	hearth.tile = Vector2i(5, 5)
	placed.step(hearth)
	var shear = Sim.Command.new()
	shear.plant_kind = Catalog.SHEAR
	shear.tile = Vector2i(7, 6)
	placed.step(shear)
	var chime = Sim.Command.new()
	chime.plant_kind = Catalog.CHIME
	chime.tile = Vector2i(8, 6)
	placed.step(chime)
	var rasp = Sim.Command.new()
	rasp.plant_kind = Catalog.RASP
	rasp.tile = Vector2i(9, 5)
	placed.step(rasp)
	var maul = Sim.Command.new()
	maul.plant_kind = Catalog.MAUL
	maul.tile = Vector2i(9, 6)
	placed.step(maul)
	var bill = Sim.Command.new()
	bill.plant_kind = Catalog.BILL
	bill.tile = Vector2i(8, 4)
	placed.step(bill)
	var shade = Sim.Command.new()
	shade.plant_kind = Catalog.SHADE
	shade.tile = Vector2i(6, 6)
	placed.step(shade)
	var cowl = Sim.Command.new()
	cowl.plant_kind = Catalog.COWL
	cowl.tile = Vector2i(7, 5)
	placed.step(cowl)
	var hood = Sim.Command.new()
	hood.plant_kind = Catalog.HOOD
	hood.tile = Vector2i(5, 6)
	placed.step(hood)
	var cloak = Sim.Command.new()
	cloak.plant_kind = Catalog.CLOAK
	cloak.tile = Vector2i(4, 6)
	placed.step(cloak)
	var cape = Sim.Command.new()
	cape.plant_kind = Catalog.CAPE
	cape.tile = Vector2i(3, 6)
	placed.step(cape)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_capes_murk(7, 5) and placed.tile_cloaks_gloom(7, 5) and placed.tile_hoods_pall(7, 5) and placed.tile_cowls_veil(7, 5) and placed.tile_shades_dusk(7, 5) and placed.tile_lit(7, 5), "the night-31 garden still capes, cloaks, hoods, cowls, shades, and lights the gardener")
	_expect(not placed.tile_shawls_dread(7, 5) and not placed.tile_shawls_dread(3, 6) and not placed.tile_shawls_dread(4, 6) and not placed.tile_shawls_dread(5, 6), "a cape, a cloak, a hood, and a shade do not shawl the gardener, the cape, the cloak, or the hood")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.SHAWL
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(not placed.tile_shawls_dread(7, 5), "a corner shawl does not shawl the gardener tile")
	_expect(placed.tile_shawls_dread(1, 1), "a shawl on its own tile shawls it")
	_expect(not placed.tile_lit(1, 1), "a shawl does not light its own tile")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.SHAWL
	beside.tile = Vector2i(2, 6)
	placed.step(beside)
	_expect(placed.tile_shawls_dread(7, 5) and placed.tile_shawls_dread(6, 6) and placed.tile_shawls_dread(5, 5) and placed.tile_shawls_dread(8, 5), "the winning shawl covers the gardener, the shade, the hearth, and the pea")
	_expect(placed.tile_shawls_dread(7, 4) and placed.tile_shawls_dread(6, 5) and placed.tile_shawls_dread(8, 4) and placed.tile_shawls_dread(5, 6) and placed.tile_shawls_dread(4, 6) and placed.tile_shawls_dread(3, 6), "that shawl also covers the flare, the wick, the bill, the hood, the cloak, and the cape")
	_expect(not placed.tile_shawls_dread(13, 9), "the winning shawl leaves the far orchard edge sealed")
	var shawl_plant = placed.plant_of_kind(Catalog.SHAWL)
	_expect(shawl_plant != null and shawl_plant.shawls_dread and not shawl_plant.casts_light and not shawl_plant.capes_murk and not shawl_plant.cloaks_gloom and not shawl_plant.hoods_pall and not shawl_plant.cowls_veil and not shawl_plant.shades_dusk and not shawl_plant.splits_hide and not shawl_plant.burns_shroud and not shawl_plant.cracks_rind and not shawl_plant.melts_pitch and not shawl_plant.thaws_frost and not shawl_plant.cuts_web and not shawl_plant.cracks_glass and not shawl_plant.strips_scale and not shawl_plant.cracks_mail, "the shawl shawls dread and does not light, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	_expect(not placed.plant_of_kind(Catalog.CAPE).shawls_dread, "the cape does not shawl dread")
	_expect(not placed.plant_of_kind(Catalog.CLOAK).shawls_dread, "the cloak does not shawl dread")
	_expect(not placed.plant_of_kind(Catalog.HOOD).shawls_dread, "the hood does not shawl dread")
	_expect(not placed.plant_of_kind(Catalog.COWL).shawls_dread, "the cowl does not shawl dread")
	_expect(not placed.plant_of_kind(Catalog.SHADE).shawls_dread, "the shade does not shawl dread")
	_expect(not placed.plant_of_kind(Catalog.BILL).shawls_dread, "the bill does not shawl dread")
	_expect(not placed.plant_of_kind(Catalog.WICK).shawls_dread, "the wick does not shawl dread")

	var sim = Sim.new(6)
	var sow_cape = Sim.Command.new()
	sow_cape.plant_kind = Catalog.CAPE
	sow_cape.tile = Vector2i(3, 6)
	sim.step(sow_cape)
	var sow_cloak = Sim.Command.new()
	sow_cloak.plant_kind = Catalog.CLOAK
	sow_cloak.tile = Vector2i(4, 6)
	sim.step(sow_cloak)
	var sow_hood = Sim.Command.new()
	sow_hood.plant_kind = Catalog.HOOD
	sow_hood.tile = Vector2i(5, 6)
	sim.step(sow_hood)
	var sow_cowl = Sim.Command.new()
	sow_cowl.plant_kind = Catalog.COWL
	sow_cowl.tile = Vector2i(7, 5)
	sim.step(sow_cowl)
	var sow_shade = Sim.Command.new()
	sow_shade.plant_kind = Catalog.SHADE
	sow_shade.tile = Vector2i(6, 6)
	sim.step(sow_shade)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	sim.step(sow_pea)
	var dread = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var murk = sim.spawn_pest(sim.tile_center(3, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var gloom = sim.spawn_pest(sim.tile_center(4, 6), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var pall = sim.spawn_pest(sim.tile_center(5, 6), false, false, false, false, false, false, false, false, false, false, false, true, false)
	var veil = sim.spawn_pest(sim.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, true, false, false)
	var dusk = sim.spawn_pest(sim.tile_center(6, 6), false, false, false, false, false, false, false, false, false, true, false, false, false)
	var dread_id := int(dread.id)
	var murk_id := int(murk.id)
	_expect(sim.tile_capes_murk(3, 6) and sim.tile_cloaks_gloom(4, 6) and sim.tile_hoods_pall(5, 6) and sim.tile_cowls_veil(7, 5) and sim.tile_shades_dusk(6, 6) and not sim.tile_shawls_dread(7, 5) and dread.hidden and not murk.hidden and not gloom.hidden and not pall.hidden and not veil.hidden and not dusk.hidden, "cape opens murk, cloak opens gloom, hood opens pall, cowl opens veil, and shade opens dusk while the dread moth stays sealed")
	var dread_hit := false
	var murk_hit := false
	var guard := 0
	while guard < 80 and sim.outcome == Sim.OUTCOME_RUNNING:
		sim.step(idle)
		guard += 1
		for event in sim.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == dread_id:
				dread_hit = true
			if int(event["pest_id"]) == murk_id:
				murk_hit = true
	var dread_now = sim.pest_by_id(dread_id)
	_expect(murk_hit, "a cape still lets a murk moth take damage")
	_expect(not dread_hit and dread_now != null and int(dread_now.hp) == Sim.PEST_HP, "a cape, a cloak, a hood, a cowl, and a shade do not damage a dread moth")

	var only = Sim.new(5)
	var sow_shawl = Sim.Command.new()
	sow_shawl.plant_kind = Catalog.SHAWL
	sow_shawl.tile = Vector2i(2, 6)
	only.step(sow_shawl)
	var sealed_murk = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_gloom = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_pall = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, false, true, false)
	var sealed_veil = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, true, false, false)
	var sealed_dusk = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, true, false, false, false)
	var sealed_hide = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, true, false, false, false, false)
	var opened_dread = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_shawls_dread(2, 6) and only.tile_shawls_dread(3, 6) and not only.tile_lit(2, 6) and not only.tile_capes_murk(2, 6) and not only.tile_cloaks_gloom(2, 6) and not only.tile_hoods_pall(2, 6) and not only.tile_cowls_veil(2, 6) and not only.tile_shades_dusk(2, 6), "shawl marks the tile without lighting it, caping murk, cloaking gloom, hooding pall, cowling veil, or shading dusk")
	_expect(sealed_murk.hidden, "a shawl does not reveal a murk moth")
	_expect(sealed_gloom.hidden, "a shawl does not reveal a gloom moth")
	_expect(sealed_pall.hidden, "a shawl does not reveal a pall moth")
	_expect(sealed_veil.hidden, "a shawl does not reveal a veil moth")
	_expect(sealed_dusk.hidden, "a shawl does not reveal a dusk moth")
	_expect(sealed_hide.hidden, "a shawl does not reveal a hide")
	_expect(not opened_dread.hidden, "a shawl reveals a dread moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a shawl with no light")
	var shawl_hit := false
	var murk_hurt := false
	var gloom_hurt := false
	var pall_hurt := false
	var veil_hurt := false
	var dusk_hurt := false
	var hide_hurt := false
	guard = 0
	while guard < 120 and only.outcome == Sim.OUTCOME_RUNNING and not shawl_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_dread.id):
				shawl_hit = true
			if int(event["pest_id"]) == int(sealed_murk.id):
				murk_hurt = true
			if int(event["pest_id"]) == int(sealed_gloom.id):
				gloom_hurt = true
			if int(event["pest_id"]) == int(sealed_pall.id):
				pall_hurt = true
			if int(event["pest_id"]) == int(sealed_veil.id):
				veil_hurt = true
			if int(event["pest_id"]) == int(sealed_dusk.id):
				dusk_hurt = true
			if int(event["pest_id"]) == int(sealed_hide.id):
				hide_hurt = true
	var murk_left = only.pest_by_id(int(sealed_murk.id))
	var gloom_left = only.pest_by_id(int(sealed_gloom.id))
	var pall_left = only.pest_by_id(int(sealed_pall.id))
	var veil_left = only.pest_by_id(int(sealed_veil.id))
	var dusk_left = only.pest_by_id(int(sealed_dusk.id))
	var hide_left = only.pest_by_id(int(sealed_hide.id))
	_expect(shawl_hit, "the revealed dread moth takes a hit")
	_expect(not murk_hurt and murk_left != null and int(murk_left.hp) == Sim.PEST_HP, "shots do not hurt a murk moth standing in a shawl")
	_expect(not gloom_hurt and gloom_left != null and int(gloom_left.hp) == Sim.PEST_HP, "shots do not hurt a gloom moth standing in a shawl")
	_expect(not pall_hurt and pall_left != null and int(pall_left.hp) == Sim.PEST_HP, "shots do not hurt a pall moth standing in a shawl")
	_expect(not veil_hurt and veil_left != null and int(veil_left.hp) == Sim.PEST_HP, "shots do not hurt a veil moth standing in a shawl")
	_expect(not dusk_hurt and dusk_left != null and int(dusk_left.hp) == Sim.PEST_HP, "shots do not hurt a dusk moth standing in a shawl")
	_expect(not hide_hurt and hide_left != null and int(hide_left.hp) == Sim.PEST_HP, "shots do not hurt a hide standing in a shawl")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false)
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the dread moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a dread moth outside a shawl")

	var bane = Sim.new(9)
	bane.seeds = 20
	var bane_wick = Sim.Command.new()
	bane_wick.plant_kind = Catalog.WICK
	bane_wick.tile = Vector2i(6, 5)
	bane.step(bane_wick)
	var bane_briar = Sim.Command.new()
	bane_briar.plant_kind = Catalog.BRIAR
	bane_briar.tile = Vector2i(6, 4)
	bane.step(bane_briar)
	var bane_flare = Sim.Command.new()
	bane_flare.plant_kind = Catalog.FLARE
	bane_flare.tile = Vector2i(7, 4)
	bane.step(bane_flare)
	var bane_pea = Sim.Command.new()
	bane_pea.plant_kind = Catalog.PEA
	bane_pea.tile = Vector2i(8, 5)
	bane.step(bane_pea)
	var bane_hearth = Sim.Command.new()
	bane_hearth.plant_kind = Catalog.HEARTH
	bane_hearth.tile = Vector2i(5, 5)
	bane.step(bane_hearth)
	var bane_shear = Sim.Command.new()
	bane_shear.plant_kind = Catalog.SHEAR
	bane_shear.tile = Vector2i(7, 6)
	bane.step(bane_shear)
	var bane_chime = Sim.Command.new()
	bane_chime.plant_kind = Catalog.CHIME
	bane_chime.tile = Vector2i(8, 6)
	bane.step(bane_chime)
	var bane_rasp = Sim.Command.new()
	bane_rasp.plant_kind = Catalog.RASP
	bane_rasp.tile = Vector2i(9, 5)
	bane.step(bane_rasp)
	var bane_maul = Sim.Command.new()
	bane_maul.plant_kind = Catalog.MAUL
	bane_maul.tile = Vector2i(9, 6)
	bane.step(bane_maul)
	var bane_bill = Sim.Command.new()
	bane_bill.plant_kind = Catalog.BILL
	bane_bill.tile = Vector2i(8, 4)
	bane.step(bane_bill)
	var bane_shade = Sim.Command.new()
	bane_shade.plant_kind = Catalog.SHADE
	bane_shade.tile = Vector2i(6, 6)
	bane.step(bane_shade)
	var bane_cowl = Sim.Command.new()
	bane_cowl.plant_kind = Catalog.COWL
	bane_cowl.tile = Vector2i(7, 5)
	bane.step(bane_cowl)
	var bane_hood = Sim.Command.new()
	bane_hood.plant_kind = Catalog.HOOD
	bane_hood.tile = Vector2i(5, 6)
	bane.step(bane_hood)
	var bane_cloak = Sim.Command.new()
	bane_cloak.plant_kind = Catalog.CLOAK
	bane_cloak.tile = Vector2i(4, 6)
	bane.step(bane_cloak)
	var bane_cape = Sim.Command.new()
	bane_cape.plant_kind = Catalog.CAPE
	bane_cape.tile = Vector2i(3, 6)
	bane.step(bane_cape)
	var sealed = bane.spawn_pest(bane.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(bane.tile_burns_shroud(7, 4) and bane.tile_cracks_rind(7, 4) and bane.tile_melts_pitch(7, 4) and bane.tile_thaws_frost(7, 4) and bane.tile_cuts_web(7, 4) and bane.tile_cracks_glass(7, 4) and bane.tile_strips_scale(7, 4) and bane.tile_cracks_mail(7, 4) and bane.tile_splits_hide(7, 4) and bane.tile_shades_dusk(7, 4) and bane.tile_cowls_veil(7, 4) and bane.tile_hoods_pall(7, 4) and bane.tile_cloaks_gloom(7, 4) and bane.tile_capes_murk(7, 4) and not bane.tile_shawls_dread(7, 4) and sealed.hidden, "every older lock leaves a dread moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and bane.outcome == Sim.OUTCOME_RUNNING:
		bane.step(idle)
		guard += 1
		for event in bane.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = bane.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a bane moth ignores shots until every lock, including the shawl, is open")
	var bane_shawl = Sim.Command.new()
	bane_shawl.plant_kind = Catalog.SHAWL
	bane_shawl.tile = Vector2i(2, 6)
	bane.step(bane_shawl)
	var opened = bane.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "shawl plus the older locks together reveal a bane moth")
	var outside = bane.spawn_pest(bane.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a dread moth outside the shawl seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and bane.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		bane.step(idle)
		guard += 1
		for event in bane.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened bane moth takes a hit")


func _test_thirty_second_nights() -> void:
	print("nights 32 and 33")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[31]["count"]) == 10 and int(Sim.WAVES[31]["interval"]) == 72 and int(Sim.WAVES[31]["shroud_every"]) == 0 and int(Sim.WAVES[31]["rind_every"]) == 0 and int(Sim.WAVES[31]["pitch_every"]) == 0 and int(Sim.WAVES[31]["frost_every"]) == 0 and int(Sim.WAVES[31]["web_every"]) == 0 and int(Sim.WAVES[31]["glass_every"]) == 0 and int(Sim.WAVES[31]["scale_every"]) == 0 and int(Sim.WAVES[31]["mail_every"]) == 0 and int(Sim.WAVES[31]["hide_every"]) == 0 and int(Sim.WAVES[31]["dusk_every"]) == 0 and int(Sim.WAVES[31]["veil_every"]) == 0 and int(Sim.WAVES[31]["pall_every"]) == 0 and int(Sim.WAVES[31]["gloom_every"]) == 0 and int(Sim.WAVES[31]["murk_every"]) == 0 and int(Sim.WAVES[31]["dread_every"]) == 1 and str(Sim.WAVES[31]["name"]) == "Dread", "night 32 is all dread")
	_expect(int(Sim.WAVES[32]["count"]) == 16 and int(Sim.WAVES[32]["interval"]) == 60 and int(Sim.WAVES[32]["shroud_every"]) == 2 and int(Sim.WAVES[32]["rind_every"]) == 1 and int(Sim.WAVES[32]["pitch_every"]) == 1 and int(Sim.WAVES[32]["frost_every"]) == 1 and int(Sim.WAVES[32]["web_every"]) == 1 and int(Sim.WAVES[32]["glass_every"]) == 1 and int(Sim.WAVES[32]["scale_every"]) == 1 and int(Sim.WAVES[32]["mail_every"]) == 1 and int(Sim.WAVES[32]["hide_every"]) == 1 and int(Sim.WAVES[32]["dusk_every"]) == 1 and int(Sim.WAVES[32]["veil_every"]) == 1 and int(Sim.WAVES[32]["pall_every"]) == 1 and int(Sim.WAVES[32]["gloom_every"]) == 1 and int(Sim.WAVES[32]["murk_every"]) == 1 and int(Sim.WAVES[32]["dread_every"]) == 1 and int(Sim.WAVES[32].get("woe_every", 0)) == 0 and str(Sim.WAVES[32]["name"]) == "Bane", "night 33 is still Bane and carries no woe")
	_expect(int(Sim.WAVES[31].get("woe_every", 0)) == 0, "night 32 is still Dread and carries no woe")
	for i in 31:
		_expect(int(Sim.WAVES[i].get("dread_every", 0)) == 0, "night %d still spawns no dread" % (i + 1))
	_expect(int(Sim.WAVES[29]["murk_every"]) == 1 and str(Sim.WAVES[29]["name"]) == "Murk" and int(Sim.WAVES[29]["count"]) == 10 and int(Sim.WAVES[29].get("dread_every", 0)) == 0, "night 30 is still the murk wave and spawns no dread")
	_expect(int(Sim.WAVES[30]["murk_every"]) == 1 and int(Sim.WAVES[30].get("dread_every", 0)) == 0 and str(Sim.WAVES[30]["name"]) == "Fell" and int(Sim.WAVES[30]["count"]) == 16, "night 31 is still the fell wave and spawns no dread")
	_expect(int(Sim.WAVES[28]["gloom_every"]) == 1 and int(Sim.WAVES[28].get("dread_every", 0)) == 0 and str(Sim.WAVES[28]["name"]) == "Cope" and int(Sim.WAVES[28]["count"]) == 16, "night 29 is still the cope wave and spawns no dread")
	var named = Sim.new(1)
	named.wave = 32
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 32 of 81 (Dread) — 0 pests left", "night 32 heading: %s" % named.phase_text())
	named.wave = 33
	_expect(named.phase_text() == "Night 33 of 81 (Bane) — 0 pests left", "night 33 heading: %s" % named.phase_text())
	named.wave = 31
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 32 (Dread)"), "planting before dread: %s" % named.phase_text())

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var missed := _play(run_seed, Callable(self, "_corner_shawl_command"))
		print("  corner shawl seed=%s outcome=%s night=%s hp=%s tick=%s dread=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[3], missed[37], missed[36]])
		_expect(int(missed[0]) == Sim.OUTCOME_LOST, "seed %s dies when the shawl misses the kill tiles" % run_seed)
		_expect(int(missed[1]) == 32, "seed %s dies on night 32 with a corner shawl (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) == 0, "seed %s health reached zero" % run_seed)
		_expect(int(missed[8]) == Sim.START_SEEDS - 16 and int(missed[9]) == 16, "seed %s planted the shawl, just not where the night arrives" % run_seed)
		_expect(int(missed[36]) > int(missed[37]), "seed %s left dread moths unshawled (%s spawned, %s killed)" % [run_seed, missed[36], missed[37]])
		_expect(int(missed[34]) == 26 and int(missed[35]) == 26, "seed %s had already caped murk before the corner shawl failed (%s/%s)" % [run_seed, missed[35], missed[34]])
		var held := _play(run_seed, Callable(self, "_shawl_command"), 33)
		print("  shawl seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s murk=%s/%s dread=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32], held[35], held[34], held[37], held[36]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 33" % run_seed)
		_expect(int(held[1]) == 33, "seed %s cleared through night 33" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 33 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 128 and int(held[7]) == 128, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 234 and int(held[11]) == 234, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 218 and int(held[13]) == 218, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 202 and int(held[15]) == 202, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 186 and int(held[17]) == 186, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 170 and int(held[19]) == 170, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 154 and int(held[21]) == 154, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 138 and int(held[23]) == 138, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 122 and int(held[25]) == 122, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 106 and int(held[27]) == 106, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 90 and int(held[29]) == 90, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 74 and int(held[31]) == 74, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 58 and int(held[33]) == 58, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 42 and int(held[35]) == 42, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 26 and int(held[37]) == 26, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 0 and int(held[39]) == 0, "seed %s meets no woe moth before night 34" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 16 and int(held[9]) == 16, "seed %s spent sixteen seeds and left the seventeenth unspent" % run_seed)
		var layout := _shawl_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shade"] == Vector2i(6, 6), "seed %s kept the shade at (6, 6)" % run_seed)
		_expect(layout["cowl"] == Vector2i(7, 5), "seed %s kept the cowl at (7, 5)" % run_seed)
		_expect(layout["hood"] == Vector2i(5, 6), "seed %s kept the hood at (5, 6)" % run_seed)
		_expect(layout["cloak"] == Vector2i(4, 6), "seed %s kept the cloak at (4, 6)" % run_seed)
		_expect(layout["cape"] == Vector2i(3, 6), "seed %s kept the cape at (3, 6)" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s planted the shawl at (2, 6)" % run_seed)
		_expect(not bool(layout["stole"]), "seed %s left the seventeenth seed unspent and the stole unplanted" % run_seed)
	var again := _play(42, Callable(self, "_shawl_command"), 33)
	var replay := _play(42, Callable(self, "_shawl_command"), 33)
	_expect(str(again) == str(replay), "same seed and shawl plan replay through night 33")


func _shawl_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_shawl_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shade": _plant_cell(sim, Catalog.SHADE),
		"cowl": _plant_cell(sim, Catalog.COWL),
		"hood": _plant_cell(sim, Catalog.HOOD),
		"cloak": _plant_cell(sim, Catalog.CLOAK),
		"cape": _plant_cell(sim, Catalog.CAPE),
		"shawl": _plant_cell(sim, Catalog.SHAWL),
		"stole": sim.has_plant(Catalog.STOLE),
	}


func _test_woe_rule() -> void:
	print("stole woe rule")
	var placed = Sim.new(4)
	placed.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		placed.step(sow)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_shawls_dread(7, 5) and not placed.tile_stoles_woe(7, 5), "the shawl covers the gardener and does not stole woe")
	_expect(not placed.plant_of_kind(Catalog.SHAWL).stoles_woe, "a shawl does not stole woe")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.STOLE
	at_west.tile = Vector2i(1, 6)
	west.step(at_west)
	_expect(west.tile_stoles_woe(2, 6) and west.tile_stoles_woe(7, 5) and not west.tile_stoles_woe(8, 4), "a stole at (1, 6) overlaps the shawl and the gardener and misses the bill")
	_expect(not west.tile_lit(1, 6) and not west.tile_shawls_dread(1, 6), "a lone stole does not light its tile and does not shawl dread")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.STOLE
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(placed.tile_stoles_woe(1, 1), "a stole on its own tile stoles it")
	_expect(not placed.tile_lit(1, 1), "a stole does not light its own tile")
	_expect(placed.tile_stoles_woe(7, 5), "a 320px stole at (1, 1) reaches the gardener tile")
	_expect(not placed.tile_stoles_woe(8, 5) and not placed.tile_stoles_woe(8, 4), "that corner stole misses the pea and the bill")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.STOLE
	beside.tile = STOLE_TILE
	placed.step(beside)
	_expect(placed.tile_stoles_woe(7, 5) and placed.tile_stoles_woe(6, 6) and placed.tile_stoles_woe(5, 5) and placed.tile_stoles_woe(8, 5), "the winning stole covers the gardener, the shade, the hearth, and the pea")
	_expect(placed.tile_stoles_woe(7, 4) and placed.tile_stoles_woe(6, 5) and placed.tile_stoles_woe(8, 4) and placed.tile_stoles_woe(5, 6) and placed.tile_stoles_woe(4, 6) and placed.tile_stoles_woe(3, 6) and placed.tile_stoles_woe(2, 6), "that stole also covers the flare, the wick, the bill, the hood, the cloak, the cape, and the shawl")
	_expect(not placed.tile_stoles_woe(13, 9), "the winning stole leaves the far orchard edge sealed")
	var stole_plant = placed.plant_of_kind(Catalog.STOLE)
	_expect(stole_plant != null and stole_plant.stoles_woe and not stole_plant.casts_light and not stole_plant.shawls_dread and not stole_plant.capes_murk and not stole_plant.cloaks_gloom and not stole_plant.hoods_pall and not stole_plant.cowls_veil and not stole_plant.shades_dusk and not stole_plant.splits_hide and not stole_plant.burns_shroud and not stole_plant.cracks_rind and not stole_plant.melts_pitch and not stole_plant.thaws_frost and not stole_plant.cuts_web and not stole_plant.cracks_glass and not stole_plant.strips_scale and not stole_plant.cracks_mail, "the stole stoles woe and does not light, shawl, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	var winning_stole = null
	for plant in placed.plants:
		if plant.alive and plant.kind == Catalog.STOLE and plant.cell == STOLE_TILE:
			winning_stole = plant
	_expect(winning_stole != null and winning_stole.stoles_woe and not winning_stole.shawls_dread, "the stole at (1, 5) stoles woe and does not shawl dread")

	var only = Sim.new(5)
	var sow_stole = Sim.Command.new()
	sow_stole.plant_kind = Catalog.STOLE
	sow_stole.tile = STOLE_TILE
	only.step(sow_stole)
	var sealed_dread = only.spawn_pest(only.tile_center(1, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_woe = only.spawn_pest(only.tile_center(1, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(1, 5), false, false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_stoles_woe(1, 5) and only.tile_stoles_woe(2, 6) and not only.tile_lit(1, 5) and not only.tile_shawls_dread(1, 5), "stole marks the tile without lighting it or shawling dread")
	_expect(sealed_dread.hidden, "a stole does not reveal a dread moth")
	_expect(not opened_woe.hidden, "a stole reveals a woe moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a stole with no light")
	var stole_hit := false
	var dread_hurt := false
	var guard := 0
	while guard < 160 and only.outcome == Sim.OUTCOME_RUNNING and not stole_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_woe.id):
				stole_hit = true
			if int(event["pest_id"]) == int(sealed_dread.id):
				dread_hurt = true
	var dread_left = only.pest_by_id(int(sealed_dread.id))
	_expect(stole_hit, "the revealed woe moth takes a hit")
	_expect(not dread_hurt and dread_left != null and int(dread_left.hp) == Sim.PEST_HP, "shots do not hurt a dread moth standing in a stole")

	var blocked = Sim.new(6)
	var sow_shawl = Sim.Command.new()
	sow_shawl.plant_kind = Catalog.SHAWL
	sow_shawl.tile = Vector2i(2, 6)
	blocked.step(sow_shawl)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	blocked.step(sow_pea)
	var hidden_woe = blocked.spawn_pest(blocked.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var shown_dread = blocked.spawn_pest(blocked.tile_center(2, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(hidden_woe.hidden and not shown_dread.hidden, "a shawl opens dread and leaves woe sealed")
	var woe_id := int(hidden_woe.id)
	var woe_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == woe_id:
				woe_hit = true
	var woe_now = blocked.pest_by_id(woe_id)
	_expect(not woe_hit and woe_now != null and int(woe_now.hp) == Sim.PEST_HP, "a shawl does not damage a woe moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the woe moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a woe moth outside a stole")

	var hex = Sim.new(9)
	hex.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		hex.step(sow)
	var sealed = hex.spawn_pest(hex.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(hex.tile_shawls_dread(7, 4) and not hex.tile_stoles_woe(7, 4) and sealed.hidden, "every older lock leaves a woe moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and hex.outcome == Sim.OUTCOME_RUNNING:
		hex.step(idle)
		guard += 1
		for event in hex.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = hex.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a hex moth ignores shots until every lock, including the stole, is open")
	var hex_stole = Sim.Command.new()
	hex_stole.plant_kind = Catalog.STOLE
	hex_stole.tile = STOLE_TILE
	hex.step(hex_stole)
	var opened = hex.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "stole plus the older locks together reveal a hex moth")
	var outside = hex.spawn_pest(hex.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a woe moth outside the stole seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and hex.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		hex.step(idle)
		guard += 1
		for event in hex.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened hex moth takes a hit")


func _test_thirty_fourth_nights() -> void:
	print("nights 34 and 35")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[33]["count"]) == 10 and int(Sim.WAVES[33]["interval"]) == 72 and int(Sim.WAVES[33]["shroud_every"]) == 0 and int(Sim.WAVES[33]["rind_every"]) == 0 and int(Sim.WAVES[33]["pitch_every"]) == 0 and int(Sim.WAVES[33]["frost_every"]) == 0 and int(Sim.WAVES[33]["web_every"]) == 0 and int(Sim.WAVES[33]["glass_every"]) == 0 and int(Sim.WAVES[33]["scale_every"]) == 0 and int(Sim.WAVES[33]["mail_every"]) == 0 and int(Sim.WAVES[33]["hide_every"]) == 0 and int(Sim.WAVES[33]["dusk_every"]) == 0 and int(Sim.WAVES[33]["veil_every"]) == 0 and int(Sim.WAVES[33]["pall_every"]) == 0 and int(Sim.WAVES[33]["gloom_every"]) == 0 and int(Sim.WAVES[33]["murk_every"]) == 0 and int(Sim.WAVES[33]["dread_every"]) == 0 and int(Sim.WAVES[33]["woe_every"]) == 1 and int(Sim.WAVES[33].get("blight_every", 0)) == 0 and str(Sim.WAVES[33]["name"]) == "Woe", "night 34 is all woe and carries no blight")
	_expect(int(Sim.WAVES[34]["count"]) == 16 and int(Sim.WAVES[34]["interval"]) == 60 and int(Sim.WAVES[34]["shroud_every"]) == 2 and int(Sim.WAVES[34]["rind_every"]) == 1 and int(Sim.WAVES[34]["pitch_every"]) == 1 and int(Sim.WAVES[34]["frost_every"]) == 1 and int(Sim.WAVES[34]["web_every"]) == 1 and int(Sim.WAVES[34]["glass_every"]) == 1 and int(Sim.WAVES[34]["scale_every"]) == 1 and int(Sim.WAVES[34]["mail_every"]) == 1 and int(Sim.WAVES[34]["hide_every"]) == 1 and int(Sim.WAVES[34]["dusk_every"]) == 1 and int(Sim.WAVES[34]["veil_every"]) == 1 and int(Sim.WAVES[34]["pall_every"]) == 1 and int(Sim.WAVES[34]["gloom_every"]) == 1 and int(Sim.WAVES[34]["murk_every"]) == 1 and int(Sim.WAVES[34]["dread_every"]) == 1 and int(Sim.WAVES[34]["woe_every"]) == 1 and int(Sim.WAVES[34].get("blight_every", 0)) == 0 and str(Sim.WAVES[34]["name"]) == "Hex", "night 35 is still Hex and carries no blight")
	for i in 33:
		_expect(int(Sim.WAVES[i].get("woe_every", 0)) == 0, "night %d still spawns no woe" % (i + 1))
	_expect(int(Sim.WAVES[30].get("dread_every", 0)) == 0 and int(Sim.WAVES[30].get("woe_every", 0)) == 0 and str(Sim.WAVES[30]["name"]) == "Fell", "night 31 is still Fell and carries no dread and no woe")
	_expect(int(Sim.WAVES[31].get("woe_every", 0)) == 0 and str(Sim.WAVES[31]["name"]) == "Dread", "night 32 stays Dread and carries no woe")
	_expect(int(Sim.WAVES[32].get("woe_every", 0)) == 0 and int(Sim.WAVES[32].get("blight_every", 0)) == 0 and str(Sim.WAVES[32]["name"]) == "Bane", "night 33 stays Bane and carries no woe and no blight")
	var named = Sim.new(1)
	named.wave = 34
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 34 of 81 (Woe) — 0 pests left", "night 34 heading: %s" % named.phase_text())
	named.wave = 35
	_expect(named.phase_text() == "Night 35 of 81 (Hex) — 0 pests left", "night 35 heading: %s" % named.phase_text())
	named.wave = 33
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 34 (Woe)"), "planting before woe: %s" % named.phase_text())
	_expect(STOLE_TILE == Vector2i(1, 5), "the stole landed at (1, 5) because (1, 6) misses the bill")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var bare := _play(run_seed, Callable(self, "_shawl_command"))
		print("  no stole seed=%s outcome=%s night=%s hp=%s woe=%s/%s dread=%s/%s" % [run_seed, bare[0], bare[1], bare[4], bare[39], bare[38], bare[37], bare[36]])
		_expect(int(bare[0]) == Sim.OUTCOME_LOST, "seed %s dies when the shawl has no stole" % run_seed)
		_expect(int(bare[1]) == 34, "seed %s dies on the woe night (night %s)" % [run_seed, bare[1]])
		_expect(int(bare[4]) == 0, "seed %s health reached zero on the woe night" % run_seed)
		_expect(int(bare[38]) > 0 and int(bare[39]) == 0, "seed %s left every woe moth unstoled (%s spawned, %s killed)" % [run_seed, bare[38], bare[39]])
		_expect(int(bare[36]) == 26 and int(bare[37]) == 26, "seed %s had already shawled dread before woe (%s/%s)" % [run_seed, bare[37], bare[36]])
		_expect(int(bare[8]) == Sim.START_SEEDS - 16 and int(bare[9]) == 16, "seed %s still has the seventeenth seed unspent when woe arrives" % run_seed)
		var held := _play(run_seed, Callable(self, "_stole_command"), 35)
		print("  stole seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s murk=%s/%s dread=%s/%s woe=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32], held[35], held[34], held[37], held[36], held[39], held[38]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 35" % run_seed)
		_expect(int(held[1]) == 35, "seed %s cleared through night 35" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 35 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 136 and int(held[7]) == 136, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 250 and int(held[11]) == 250, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 234 and int(held[13]) == 234, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 218 and int(held[15]) == 218, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 202 and int(held[17]) == 202, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 186 and int(held[19]) == 186, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 170 and int(held[21]) == 170, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 154 and int(held[23]) == 154, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 138 and int(held[25]) == 138, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 122 and int(held[27]) == 122, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 106 and int(held[29]) == 106, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 90 and int(held[31]) == 90, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 74 and int(held[33]) == 74, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 58 and int(held[35]) == 58, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 42 and int(held[37]) == 42, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 26 and int(held[39]) == 26, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 0 and int(held[41]) == 0, "seed %s meets no blight moth before night 36" % run_seed)
		_expect(int(held[8]) == Sim.START_SEEDS - 17 and int(held[9]) == 17, "seed %s spent seventeen seeds and left the eighteenth unspent" % run_seed)
		var layout := _stole_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s planted the stole at (1, 5)" % run_seed)
		_expect(not bool(layout["mantle"]), "seed %s left the eighteenth seed unspent and the mantle unplanted" % run_seed)
	var again := _play(42, Callable(self, "_stole_command"), 35)
	var replay := _play(42, Callable(self, "_stole_command"), 35)
	_expect(str(again) == str(replay), "same seed and stole plan replay through night 35")


func _stole_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_stole_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shawl": _plant_cell(sim, Catalog.SHAWL),
		"stole": _plant_cell(sim, Catalog.STOLE),
		"mantle": sim.has_plant(Catalog.MANTLE),
	}


func _test_blight_rule() -> void:
	print("mantle blight rule")
	var placed = Sim.new(4)
	placed.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		placed.step(sow)
	var idle = Sim.Command.new()
	placed.step(idle)
	_expect(placed.tile_stoles_woe(7, 5) and not placed.tile_mantles_blight(7, 5), "the stole covers the gardener and does not mantle blight")
	_expect(not placed.plant_of_kind(Catalog.STOLE).mantles_blight, "a stole does not mantle blight")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.MANTLE
	at_west.tile = MANTLE_TILE
	west.step(at_west)
	_expect(west.tile_mantles_blight(1, 5) and west.tile_mantles_blight(2, 6) and west.tile_mantles_blight(7, 5) and west.tile_mantles_blight(8, 4) and west.tile_mantles_blight(8, 5) and west.tile_mantles_blight(8, 6), "a mantle at (1, 6) covers the stole and the kill tiles")
	_expect(not west.tile_mantles_blight(9, 5) and not west.tile_mantles_blight(9, 6), "rasp and maul sit outside the kill intersection, so missing them is not a lock miss")
	_expect(not west.tile_lit(1, 6) and not west.tile_stoles_woe(1, 6), "a lone mantle does not light its tile and does not stole woe")
	var corner = Sim.Command.new()
	corner.plant_kind = Catalog.MANTLE
	corner.tile = Vector2i(1, 1)
	placed.step(corner)
	_expect(placed.tile_mantles_blight(1, 1), "a mantle on its own tile mantles it")
	_expect(not placed.tile_lit(1, 1), "a mantle does not light its own tile")
	_expect(placed.tile_mantles_blight(7, 5) and placed.tile_mantles_blight(1, 5), "a 336px mantle at (1, 1) reaches the gardener and the stole")
	_expect(not placed.tile_mantles_blight(8, 5) and not placed.tile_mantles_blight(7, 6) and not placed.tile_mantles_blight(8, 6), "that corner mantle misses the pea, the shear, and the chime")
	var beside = Sim.Command.new()
	beside.plant_kind = Catalog.MANTLE
	beside.tile = MANTLE_TILE
	placed.step(beside)
	_expect(placed.tile_mantles_blight(1, 5) and placed.tile_mantles_blight(2, 6) and placed.tile_mantles_blight(7, 5) and placed.tile_mantles_blight(6, 6) and placed.tile_mantles_blight(5, 5) and placed.tile_mantles_blight(8, 5), "the winning mantle covers the stole, the shawl, the gardener, the shade, the hearth, and the pea")
	_expect(placed.tile_mantles_blight(7, 4) and placed.tile_mantles_blight(6, 5) and placed.tile_mantles_blight(8, 4) and placed.tile_mantles_blight(5, 6) and placed.tile_mantles_blight(4, 6) and placed.tile_mantles_blight(3, 6) and placed.tile_mantles_blight(6, 4) and placed.tile_mantles_blight(7, 6) and placed.tile_mantles_blight(8, 6), "that mantle also covers the flare, the wick, the bill, the hood, the cloak, the cape, the briar, the shear, and the chime")
	_expect(not placed.tile_mantles_blight(13, 9), "the winning mantle leaves the far orchard edge sealed")
	var mantle_plant = placed.plant_of_kind(Catalog.MANTLE)
	_expect(mantle_plant != null and mantle_plant.mantles_blight and not mantle_plant.casts_light and not mantle_plant.stoles_woe and not mantle_plant.shawls_dread and not mantle_plant.capes_murk and not mantle_plant.cloaks_gloom and not mantle_plant.hoods_pall and not mantle_plant.cowls_veil and not mantle_plant.shades_dusk and not mantle_plant.splits_hide and not mantle_plant.burns_shroud and not mantle_plant.cracks_rind and not mantle_plant.melts_pitch and not mantle_plant.thaws_frost and not mantle_plant.cuts_web and not mantle_plant.cracks_glass and not mantle_plant.strips_scale and not mantle_plant.cracks_mail, "the mantle mantles blight and does not light, stole, shawl, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")
	var winning_mantle = null
	for plant in placed.plants:
		if plant.alive and plant.kind == Catalog.MANTLE and plant.cell == MANTLE_TILE:
			winning_mantle = plant
	_expect(winning_mantle != null and winning_mantle.mantles_blight and not winning_mantle.stoles_woe, "the mantle at (1, 6) mantles blight and does not stole woe")

	var only = Sim.new(5)
	var sow_mantle = Sim.Command.new()
	sow_mantle.plant_kind = Catalog.MANTLE
	sow_mantle.tile = MANTLE_TILE
	only.step(sow_mantle)
	var sealed_woe = only.spawn_pest(only.tile_center(1, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_blight = only.spawn_pest(only.tile_center(1, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(1, 6), false, false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_mantles_blight(1, 6) and only.tile_mantles_blight(1, 5) and not only.tile_lit(1, 6) and not only.tile_stoles_woe(1, 6), "mantle marks the tile without lighting it or stoling woe")
	_expect(sealed_woe.hidden, "a mantle does not reveal a woe moth")
	_expect(not opened_blight.hidden, "a mantle reveals a blight moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a mantle with no light")
	var mantle_hit := false
	var woe_hurt := false
	var guard := 0
	while guard < 160 and only.outcome == Sim.OUTCOME_RUNNING and not mantle_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_blight.id):
				mantle_hit = true
			if int(event["pest_id"]) == int(sealed_woe.id):
				woe_hurt = true
	var woe_left = only.pest_by_id(int(sealed_woe.id))
	_expect(mantle_hit, "the revealed blight moth takes a hit")
	_expect(not woe_hurt and woe_left != null and int(woe_left.hp) == Sim.PEST_HP, "shots do not hurt a woe moth standing in a mantle")

	var blocked = Sim.new(6)
	var sow_stole = Sim.Command.new()
	sow_stole.plant_kind = Catalog.STOLE
	sow_stole.tile = STOLE_TILE
	blocked.step(sow_stole)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	blocked.step(sow_pea)
	var hidden_blight = blocked.spawn_pest(blocked.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var shown_woe = blocked.spawn_pest(blocked.tile_center(1, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(hidden_blight.hidden and not shown_woe.hidden, "a stole opens woe and leaves blight sealed")
	var blight_id := int(hidden_blight.id)
	var blight_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == blight_id:
				blight_hit = true
	var blight_now = blocked.pest_by_id(blight_id)
	_expect(not blight_hit and blight_now != null and int(blight_now.hp) == Sim.PEST_HP, "a stole does not damage a blight moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the blight moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a blight moth outside a mantle")

	var canker = Sim.new(9)
	canker.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		canker.step(sow)
	var sealed = canker.spawn_pest(canker.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(canker.tile_stoles_woe(7, 4) and not canker.tile_mantles_blight(7, 4) and sealed.hidden, "every older lock leaves a blight moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and canker.outcome == Sim.OUTCOME_RUNNING:
		canker.step(idle)
		guard += 1
		for event in canker.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = canker.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a canker moth ignores shots until every lock, including the mantle, is open")
	var canker_mantle = Sim.Command.new()
	canker_mantle.plant_kind = Catalog.MANTLE
	canker_mantle.tile = MANTLE_TILE
	canker.step(canker_mantle)
	var opened = canker.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "mantle plus the older locks together reveal a canker moth")
	var outside = canker.spawn_pest(canker.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a blight moth outside the mantle seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and canker.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		canker.step(idle)
		guard += 1
		for event in canker.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened canker moth takes a hit")


func _test_thirty_sixth_nights() -> void:
	print("nights 36 and 37")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[35]["count"]) == 10 and int(Sim.WAVES[35]["interval"]) == 78 and int(Sim.WAVES[35]["shroud_every"]) == 0 and int(Sim.WAVES[35]["rind_every"]) == 0 and int(Sim.WAVES[35]["pitch_every"]) == 0 and int(Sim.WAVES[35]["frost_every"]) == 0 and int(Sim.WAVES[35]["web_every"]) == 0 and int(Sim.WAVES[35]["glass_every"]) == 0 and int(Sim.WAVES[35]["scale_every"]) == 0 and int(Sim.WAVES[35]["mail_every"]) == 0 and int(Sim.WAVES[35]["hide_every"]) == 0 and int(Sim.WAVES[35]["dusk_every"]) == 0 and int(Sim.WAVES[35]["veil_every"]) == 0 and int(Sim.WAVES[35]["pall_every"]) == 0 and int(Sim.WAVES[35]["gloom_every"]) == 0 and int(Sim.WAVES[35]["murk_every"]) == 0 and int(Sim.WAVES[35]["dread_every"]) == 0 and int(Sim.WAVES[35]["woe_every"]) == 0 and int(Sim.WAVES[35]["blight_every"]) == 1 and str(Sim.WAVES[35]["name"]) == "Gall", "night 36 is all blight and no other lock")
	_expect(int(Sim.WAVES[36]["count"]) == 16 and int(Sim.WAVES[36]["interval"]) == 60 and int(Sim.WAVES[36]["shroud_every"]) == 2 and int(Sim.WAVES[36]["rind_every"]) == 1 and int(Sim.WAVES[36]["pitch_every"]) == 1 and int(Sim.WAVES[36]["frost_every"]) == 1 and int(Sim.WAVES[36]["web_every"]) == 1 and int(Sim.WAVES[36]["glass_every"]) == 1 and int(Sim.WAVES[36]["scale_every"]) == 1 and int(Sim.WAVES[36]["mail_every"]) == 1 and int(Sim.WAVES[36]["hide_every"]) == 1 and int(Sim.WAVES[36]["dusk_every"]) == 1 and int(Sim.WAVES[36]["veil_every"]) == 1 and int(Sim.WAVES[36]["pall_every"]) == 1 and int(Sim.WAVES[36]["gloom_every"]) == 1 and int(Sim.WAVES[36]["murk_every"]) == 1 and int(Sim.WAVES[36]["dread_every"]) == 1 and int(Sim.WAVES[36]["woe_every"]) == 1 and int(Sim.WAVES[36]["blight_every"]) == 1 and str(Sim.WAVES[36]["name"]) == "Canker", "night 37 is blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 35:
		_expect(int(Sim.WAVES[i].get("blight_every", 0)) == 0, "night %d still spawns no blight" % (i + 1))
	_expect(int(Sim.WAVES[32].get("blight_every", 0)) == 0 and str(Sim.WAVES[32]["name"]) == "Bane", "night 33 stays Bane and carries no blight")
	_expect(int(Sim.WAVES[33].get("blight_every", 0)) == 0 and str(Sim.WAVES[33]["name"]) == "Woe", "night 34 stays Woe and carries no blight")
	_expect(int(Sim.WAVES[34].get("blight_every", 0)) == 0 and str(Sim.WAVES[34]["name"]) == "Hex", "night 35 stays Hex and carries no blight")
	_expect(int(Sim.WAVES[35].get("rot_every", 0)) == 0, "night 36 Gall carries no rot")
	_expect(int(Sim.WAVES[36].get("rot_every", 0)) == 0, "night 37 Canker carries no rot")
	_expect(int(Sim.WAVES[35].get("mildew_every", 0)) == 0, "night 36 Gall carries no mildew")
	_expect(int(Sim.WAVES[36].get("mildew_every", 0)) == 0, "night 37 Canker carries no mildew")
	var named = Sim.new(1)
	named.wave = 36
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 36 of 81 (Gall) — 0 pests left", "night 36 heading: %s" % named.phase_text())
	named.wave = 37
	_expect(named.phase_text() == "Night 37 of 81 (Canker) — 0 pests left", "night 37 heading: %s" % named.phase_text())
	named.wave = 35
	named.phase = Sim.PHASE_PLANT
	named.phase_ticks = 0
	_expect(named.phase_text().begins_with("Planting — night 36 (Gall)"), "planting before blight: %s" % named.phase_text())
	_expect(MANTLE_TILE == Vector2i(1, 6), "the mantle landed at (1, 6) because that radius covers the stole and every Canker lock tile")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var bare := _play(run_seed, Callable(self, "_stole_command"))
		print("  no mantle seed=%s outcome=%s night=%s hp=%s blight=%s/%s woe=%s/%s" % [run_seed, bare[0], bare[1], bare[4], bare[41], bare[40], bare[39], bare[38]])
		_expect(int(bare[0]) == Sim.OUTCOME_LOST, "seed %s dies when the stole has no mantle" % run_seed)
		_expect(int(bare[1]) == 36, "seed %s dies on the blight night (night %s)" % [run_seed, bare[1]])
		_expect(int(bare[4]) == 0, "seed %s health reached zero on the blight night" % run_seed)
		_expect(int(bare[40]) > 0 and int(bare[41]) == 0, "seed %s left every blight moth unmantled (%s spawned, %s killed)" % [run_seed, bare[40], bare[41]])
		_expect(int(bare[38]) == 26 and int(bare[39]) == 26, "seed %s had already stoled woe before blight (%s/%s)" % [run_seed, bare[39], bare[38]])
		_expect(int(bare[8]) == Sim.START_SEEDS - 17 and int(bare[9]) == 17, "seed %s still has the eighteenth seed unspent when blight arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_mantle_command"), 37)
		print("  corner mantle seed=%s outcome=%s night=%s hp=%s blight=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[41], missed[40]])
		# (1, 1) still mantles the gardener tile, so Gall is not a sealed night. It misses the pea, the shear, and the chime, and it finishes night 37 below full health.
		_expect(int(missed[1]) == 37, "seed %s reaches night 37 with a corner mantle (night %s)" % [run_seed, missed[1]])
		_expect(int(missed[4]) < 100, "seed %s finishes night 37 below full health with a corner mantle (%s)" % [run_seed, missed[4]])
		_expect(int(missed[8]) == 22 and int(missed[9]) == 18, "seed %s planted the mantle and left the nineteenth, twentieth, twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent" % run_seed)
		var held := _play(run_seed, Callable(self, "_mantle_command"), 37)
		print("  mantle seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s murk=%s/%s dread=%s/%s woe=%s/%s blight=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32], held[35], held[34], held[37], held[36], held[39], held[38], held[41], held[40]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 37" % run_seed)
		_expect(int(held[1]) == 37, "seed %s cleared through night 37" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 37 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 144 and int(held[7]) == 144, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 266 and int(held[11]) == 266, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 250 and int(held[13]) == 250, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 234 and int(held[15]) == 234, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 218 and int(held[17]) == 218, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 202 and int(held[19]) == 202, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 186 and int(held[21]) == 186, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 170 and int(held[23]) == 170, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 154 and int(held[25]) == 154, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 138 and int(held[27]) == 138, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 122 and int(held[29]) == 122, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 106 and int(held[31]) == 106, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 90 and int(held[33]) == 90, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 74 and int(held[35]) == 74, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 58 and int(held[37]) == 58, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 42 and int(held[39]) == 42, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 26 and int(held[41]) == 26, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 0 and int(held[43]) == 0, "seed %s meets no rot moth before night 38" % run_seed)
		_expect(int(held[8]) == 22 and int(held[9]) == 18, "seed %s spent eighteen seeds and left the nineteenth, twentieth, twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _mantle_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s planted the mantle at (1, 6)" % run_seed)
	var again := _play(42, Callable(self, "_mantle_command"), 37)
	var replay := _play(42, Callable(self, "_mantle_command"), 37)
	_expect(str(again) == str(replay), "same seed and mantle plan replay through night 37")


func _mantle_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_mantle_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shawl": _plant_cell(sim, Catalog.SHAWL),
		"stole": _plant_cell(sim, Catalog.STOLE),
		"mantle": _plant_cell(sim, Catalog.MANTLE),
	}


func _test_rot_rule() -> void:
	print("tippet rot rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.TIPPET
	at_west.tile = TIPPET_TILE
	west.step(at_west)
	_expect(west.tile_tippets_rot(1, 6) and west.tile_tippets_rot(1, 5) and west.tile_tippets_rot(2, 6) and west.tile_tippets_rot(7, 5), "a tippet at (1, 7) covers the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_tippets_rot(8, 4) and west.tile_tippets_rot(8, 5) and west.tile_tippets_rot(8, 6) and west.tile_tippets_rot(7, 4) and west.tile_tippets_rot(6, 4) and west.tile_tippets_rot(7, 6) and west.tile_tippets_rot(6, 5) and west.tile_tippets_rot(6, 6) and west.tile_tippets_rot(5, 4) and west.tile_tippets_rot(5, 5) and west.tile_tippets_rot(5, 6) and west.tile_tippets_rot(7, 3) and west.tile_tippets_rot(6, 3), "that tippet covers every tile a Smut moth needs all at once")
	_expect(not west.tile_tippets_rot(9, 5) and not west.tile_tippets_rot(9, 6), "rasp and maul sit outside the kill intersection, so missing them is not a lock miss")
	_expect(not west.tile_lit(1, 7) and not west.tile_mantles_blight(1, 7) and not west.tile_stoles_woe(1, 7), "a lone tippet does not light its tile, mantle blight, or stole woe")
	var corner = Sim.new(4)
	var at_corner = Sim.Command.new()
	at_corner.plant_kind = Catalog.TIPPET
	at_corner.tile = Vector2i(1, 1)
	corner.step(at_corner)
	_expect(corner.tile_tippets_rot(7, 5), "a tippet at (1, 1) reaches the gardener")
	_expect(not corner.tile_tippets_rot(8, 5) and not corner.tile_tippets_rot(8, 6), "that corner tippet misses the pea and the chime")
	var tippet_plant = west.plant_of_kind(Catalog.TIPPET)
	_expect(tippet_plant != null and tippet_plant.tippets_rot and not tippet_plant.wimples_mildew and not tippet_plant.casts_light and not tippet_plant.mantles_blight and not tippet_plant.stoles_woe and not tippet_plant.shawls_dread and not tippet_plant.capes_murk and not tippet_plant.cloaks_gloom and not tippet_plant.hoods_pall and not tippet_plant.cowls_veil and not tippet_plant.shades_dusk and not tippet_plant.splits_hide and not tippet_plant.burns_shroud and not tippet_plant.cracks_rind and not tippet_plant.melts_pitch and not tippet_plant.thaws_frost and not tippet_plant.cuts_web and not tippet_plant.cracks_glass and not tippet_plant.strips_scale and not tippet_plant.cracks_mail, "the tippet tippets rot and does not wimple mildew, light, mantle, stole, shawl, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")

	var idle = Sim.Command.new()
	var only = Sim.new(5)
	var sow_tippet = Sim.Command.new()
	sow_tippet.plant_kind = Catalog.TIPPET
	sow_tippet.tile = TIPPET_TILE
	only.step(sow_tippet)
	var sealed_blight = only.spawn_pest(only.tile_center(1, 7), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_rot = only.spawn_pest(only.tile_center(1, 7), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var plain = only.spawn_pest(only.tile_center(1, 7), false, false, false, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_tippets_rot(1, 7) and not only.tile_lit(1, 7) and not only.tile_mantles_blight(1, 7), "tippet marks the tile without lighting it or mantling blight")
	_expect(sealed_blight.hidden, "a tippet does not reveal a blight moth")
	_expect(not opened_rot.hidden, "a tippet reveals a rot moth on its tile")
	_expect(plain.hidden, "an ordinary moth stays hidden in a tippet with no light")
	var rot_hit := false
	var blight_hurt := false
	var guard := 0
	while guard < 200 and only.outcome == Sim.OUTCOME_RUNNING and not rot_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_rot.id):
				rot_hit = true
			if int(event["pest_id"]) == int(sealed_blight.id):
				blight_hurt = true
	var blight_left = only.pest_by_id(int(sealed_blight.id))
	_expect(rot_hit, "the revealed rot moth takes a hit")
	_expect(not blight_hurt and blight_left != null and int(blight_left.hp) == Sim.PEST_HP, "shots do not hurt a blight moth standing in a tippet")

	var blocked = Sim.new(6)
	var sow_mantle = Sim.Command.new()
	sow_mantle.plant_kind = Catalog.MANTLE
	sow_mantle.tile = MANTLE_TILE
	blocked.step(sow_mantle)
	var sow_pea = Sim.Command.new()
	sow_pea.plant_kind = Catalog.PEA
	sow_pea.tile = Vector2i(8, 5)
	blocked.step(sow_pea)
	var hidden_rot = blocked.spawn_pest(blocked.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var shown_blight = blocked.spawn_pest(blocked.tile_center(1, 6), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(hidden_rot.hidden and not shown_blight.hidden, "a mantle opens blight and leaves rot sealed")
	var rot_id := int(hidden_rot.id)
	var mantle_rot_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == rot_id:
				mantle_rot_hit = true
	var rot_now = blocked.pest_by_id(rot_id)
	_expect(not mantle_rot_hit and rot_now != null and int(rot_now.hp) == Sim.PEST_HP, "a mantle does not damage a rot moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	splash.step(sow_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the rot moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a rot moth outside a tippet")

	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a rot moth on the gardener stays closed with no tippet")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed rot moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")

	var smut = Sim.new(9)
	smut.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		smut.step(sow)
	var sealed = smut.spawn_pest(smut.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(smut.tile_mantles_blight(7, 4) and not smut.tile_tippets_rot(7, 4) and sealed.hidden, "every older lock leaves a rot moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and smut.outcome == Sim.OUTCOME_RUNNING:
		smut.step(idle)
		guard += 1
		for event in smut.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = smut.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a smut moth ignores shots until every lock, including the tippet, is open")
	var smut_tippet = Sim.Command.new()
	smut_tippet.plant_kind = Catalog.TIPPET
	smut_tippet.tile = TIPPET_TILE
	smut.step(smut_tippet)
	var opened = smut.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "tippet plus the older locks together reveal a smut moth")
	var outside = smut.spawn_pest(smut.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a rot moth outside the tippet seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and smut.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		smut.step(idle)
		guard += 1
		for event in smut.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened smut moth takes a hit")


func _test_thirty_eighth_nights() -> void:
	print("nights 38 and 39")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[37]["count"]) == 10 and int(Sim.WAVES[37]["interval"]) == 84 and int(Sim.WAVES[37]["shroud_every"]) == 0 and int(Sim.WAVES[37]["rind_every"]) == 0 and int(Sim.WAVES[37]["pitch_every"]) == 0 and int(Sim.WAVES[37]["frost_every"]) == 0 and int(Sim.WAVES[37]["web_every"]) == 0 and int(Sim.WAVES[37]["glass_every"]) == 0 and int(Sim.WAVES[37]["scale_every"]) == 0 and int(Sim.WAVES[37]["mail_every"]) == 0 and int(Sim.WAVES[37]["hide_every"]) == 0 and int(Sim.WAVES[37]["dusk_every"]) == 0 and int(Sim.WAVES[37]["veil_every"]) == 0 and int(Sim.WAVES[37]["pall_every"]) == 0 and int(Sim.WAVES[37]["gloom_every"]) == 0 and int(Sim.WAVES[37]["murk_every"]) == 0 and int(Sim.WAVES[37]["dread_every"]) == 0 and int(Sim.WAVES[37]["woe_every"]) == 0 and int(Sim.WAVES[37]["blight_every"]) == 0 and int(Sim.WAVES[37]["rot_every"]) == 1 and str(Sim.WAVES[37]["name"]) == "Rot", "night 38 is all rot and no other lock")
	_expect(int(Sim.WAVES[38]["count"]) == 16 and int(Sim.WAVES[38]["interval"]) == 60 and int(Sim.WAVES[38]["shroud_every"]) == 2 and int(Sim.WAVES[38]["rind_every"]) == 1 and int(Sim.WAVES[38]["pitch_every"]) == 1 and int(Sim.WAVES[38]["frost_every"]) == 1 and int(Sim.WAVES[38]["web_every"]) == 1 and int(Sim.WAVES[38]["glass_every"]) == 1 and int(Sim.WAVES[38]["scale_every"]) == 1 and int(Sim.WAVES[38]["mail_every"]) == 1 and int(Sim.WAVES[38]["hide_every"]) == 1 and int(Sim.WAVES[38]["dusk_every"]) == 1 and int(Sim.WAVES[38]["veil_every"]) == 1 and int(Sim.WAVES[38]["pall_every"]) == 1 and int(Sim.WAVES[38]["gloom_every"]) == 1 and int(Sim.WAVES[38]["murk_every"]) == 1 and int(Sim.WAVES[38]["dread_every"]) == 1 and int(Sim.WAVES[38]["woe_every"]) == 1 and int(Sim.WAVES[38]["blight_every"]) == 1 and int(Sim.WAVES[38]["rot_every"]) == 1 and str(Sim.WAVES[38]["name"]) == "Smut", "night 39 is rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 37:
		_expect(int(Sim.WAVES[i].get("rot_every", 0)) == 0, "night %d still spawns no rot" % (i + 1))
	_expect(int(Sim.WAVES[37].get("mildew_every", 0)) == 0, "night 38 Rot carries no mildew")
	_expect(int(Sim.WAVES[38].get("mildew_every", 0)) == 0, "night 39 Smut carries no mildew")
	var named = Sim.new(1)
	named.wave = 38
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 38 of 81 (Rot) — 0 pests left", "night 38 heading: %s" % named.phase_text())
	named.wave = 39
	_expect(named.phase_text() == "Night 39 of 81 (Smut) — 0 pests left", "night 39 heading: %s" % named.phase_text())
	_expect(TIPPET_TILE == Vector2i(1, 7), "the tippet landed at (1, 7) because that radius covers the mantle and every Smut lock tile")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var bare := _play(run_seed, Callable(self, "_mantle_command"))
		print("  no tippet seed=%s outcome=%s night=%s hp=%s rot=%s/%s" % [run_seed, bare[0], bare[1], bare[4], bare[43], bare[42]])
		_expect(int(bare[0]) == Sim.OUTCOME_LOST, "seed %s dies when the mantle has no tippet" % run_seed)
		_expect(int(bare[1]) == 38, "seed %s dies on the rot night (night %s)" % [run_seed, bare[1]])
		_expect(int(bare[4]) == 0, "seed %s health reached zero on the rot night" % run_seed)
		_expect(int(bare[42]) > 0 and int(bare[43]) == 0, "seed %s left every rot moth untippetted (%s spawned, %s killed)" % [run_seed, bare[42], bare[43]])
		_expect(int(bare[40]) == 26 and int(bare[41]) == 26, "seed %s had already mantled blight before rot (%s/%s)" % [run_seed, bare[41], bare[40]])
		_expect(int(bare[8]) == 22 and int(bare[9]) == 18, "seed %s still has the nineteenth, twentieth, twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when rot arrives" % run_seed)
		var held := _play(run_seed, Callable(self, "_tippet_command"), 39)
		print("  tippet seed=%s outcome=%s night=%s hp=%s tick=%s shrouds=%s/%s rinds=%s/%s pitches=%s/%s frosts=%s/%s webs=%s/%s glasses=%s/%s scales=%s/%s mails=%s/%s hides=%s/%s dusk=%s/%s veil=%s/%s pall=%s/%s gloom=%s/%s murk=%s/%s dread=%s/%s woe=%s/%s blight=%s/%s rot=%s/%s" % [run_seed, held[0], held[1], held[4], held[3], held[7], held[6], held[11], held[10], held[13], held[12], held[15], held[14], held[17], held[16], held[19], held[18], held[21], held[20], held[23], held[22], held[25], held[24], held[27], held[26], held[29], held[28], held[31], held[30], held[33], held[32], held[35], held[34], held[37], held[36], held[39], held[38], held[41], held[40], held[43], held[42]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 39" % run_seed)
		_expect(int(held[1]) == 39, "seed %s cleared through night 39" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 39 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 152 and int(held[7]) == 152, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 282 and int(held[11]) == 282, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 266 and int(held[13]) == 266, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 250 and int(held[15]) == 250, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 234 and int(held[17]) == 234, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 218 and int(held[19]) == 218, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 202 and int(held[21]) == 202, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 186 and int(held[23]) == 186, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 170 and int(held[25]) == 170, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 154 and int(held[27]) == 154, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 138 and int(held[29]) == 138, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 122 and int(held[31]) == 122, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 106 and int(held[33]) == 106, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 90 and int(held[35]) == 90, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 74 and int(held[37]) == 74, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 58 and int(held[39]) == 58, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 42 and int(held[41]) == 42, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 26 and int(held[43]) == 26, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 0 and int(held[45]) == 0, "seed %s meets no mildew moth before night 40" % run_seed)
		_expect(int(held[8]) == 21 and int(held[9]) == 19, "seed %s spent nineteen seeds and left the twentieth, twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var fell := _play(run_seed, Callable(self, "_tippet_command"))
		print("  no wimple seed=%s outcome=%s night=%s hp=%s mildew=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[45], fell[44]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the tippet has no wimple" % run_seed)
		_expect(int(fell[1]) == 40, "seed %s dies on the mildew night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the mildew night" % run_seed)
		_expect(int(fell[44]) > 0 and int(fell[45]) == 0, "seed %s left every mildew moth unwimpled (%s spawned, %s killed)" % [run_seed, fell[44], fell[45]])
		_expect(int(fell[42]) == 26 and int(fell[43]) == 26, "seed %s had already tippetted rot before mildew (%s/%s)" % [run_seed, fell[43], fell[42]])
		_expect(int(fell[8]) == 21 and int(fell[9]) == 19, "seed %s still has the twentieth, twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when mildew arrives" % run_seed)
		var layout := _tippet_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s planted the tippet at (1, 7)" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_tippet_command"), 39)
		print("  corner tippet seed=%s outcome=%s night=%s hp=%s rot=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[43], missed[42]])
		# (1, 1) still tippets the gardener, so night 38 is not a sealed death. It misses the pea and the chime. The other plants stay put. Seeds 1, 7, 99, 256, and 2026 finish night 39 damaged. Seed 42 still kills every rot moth before contact and finishes at full health. The run stops before mildew, which this tippet cannot open.
		var corner_hp := 100
		if run_seed == 1 or run_seed == 256:
			corner_hp = 60
		elif run_seed == 7 or run_seed == 99:
			corner_hp = 40
		elif run_seed == 2026:
			corner_hp = 80
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 39, "seed %s with a corner tippet finishes night 39 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == corner_hp, "seed %s corner tippet health is %s (got %s)" % [run_seed, corner_hp, missed[4]])
		_expect(int(missed[42]) == 26 and int(missed[43]) == 26, "seed %s corner tippet still tippetted every rot moth (%s/%s)" % [run_seed, missed[43], missed[42]])
	var again := _play(42, Callable(self, "_tippet_command"))
	var replay := _play(42, Callable(self, "_tippet_command"))
	_expect(str(again) == str(replay), "same seed and tippet plan replay")


func _tippet_garden_layout(seed_value: int) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(_tippet_command(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shawl": _plant_cell(sim, Catalog.SHAWL),
		"stole": _plant_cell(sim, Catalog.STOLE),
		"mantle": _plant_cell(sim, Catalog.MANTLE),
		"tippet": _plant_cell(sim, Catalog.TIPPET),
	}


func _test_mildew_rule() -> void:
	print("wimple mildew rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.WIMPLE
	at_west.tile = WIMPLE_TILE
	west.step(at_west)
	_expect(west.tile_wimples_mildew(1, 7) and west.tile_wimples_mildew(1, 6) and west.tile_wimples_mildew(1, 5) and west.tile_wimples_mildew(2, 6) and west.tile_wimples_mildew(7, 5), "a wimple at (1, 8) covers the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_wimples_mildew(8, 4) and west.tile_wimples_mildew(8, 5) and west.tile_wimples_mildew(8, 6) and west.tile_wimples_mildew(7, 4) and west.tile_wimples_mildew(6, 4) and west.tile_wimples_mildew(7, 6) and west.tile_wimples_mildew(6, 5) and west.tile_wimples_mildew(6, 6) and west.tile_wimples_mildew(5, 4) and west.tile_wimples_mildew(5, 5) and west.tile_wimples_mildew(5, 6) and west.tile_wimples_mildew(7, 3) and west.tile_wimples_mildew(6, 3), "that wimple covers every tile an Ergot moth needs all at once")
	_expect(not west.tile_wimples_mildew(9, 5), "rasp at (9, 5) sits outside the 368px wimple")
	_expect(not west.tile_lit(1, 8) and not west.tile_tippets_rot(1, 8) and not west.tile_mantles_blight(1, 8), "a lone wimple does not light its tile, tippet rot, or mantle blight")
	var tippet_only = Sim.new(4)
	var sow_tippet_only = Sim.Command.new()
	sow_tippet_only.plant_kind = Catalog.TIPPET
	sow_tippet_only.tile = TIPPET_TILE
	tippet_only.step(sow_tippet_only)
	_expect(tippet_only.tile_tippets_rot(1, 7) and not tippet_only.tile_wimples_mildew(1, 7), "a tippet does not wimple mildew")
	var corner = Sim.new(4)
	var at_corner = Sim.Command.new()
	at_corner.plant_kind = Catalog.WIMPLE
	at_corner.tile = Vector2i(1, 1)
	corner.step(at_corner)
	_expect(corner.tile_wimples_mildew(7, 5), "a wimple at (1, 1) reaches the gardener")
	var wimple_plant = west.plant_of_kind(Catalog.WIMPLE)
	_expect(wimple_plant != null and wimple_plant.wimples_mildew and not wimple_plant.albs_rust and not wimple_plant.casts_light and not wimple_plant.tippets_rot and not wimple_plant.mantles_blight and not wimple_plant.stoles_woe and not wimple_plant.shawls_dread and not wimple_plant.capes_murk and not wimple_plant.cloaks_gloom and not wimple_plant.hoods_pall and not wimple_plant.cowls_veil and not wimple_plant.shades_dusk and not wimple_plant.splits_hide and not wimple_plant.burns_shroud and not wimple_plant.cracks_rind and not wimple_plant.melts_pitch and not wimple_plant.thaws_frost and not wimple_plant.cuts_web and not wimple_plant.cracks_glass and not wimple_plant.strips_scale and not wimple_plant.cracks_mail, "the wimple wimples mildew and does not alb rust, light, tippet, mantle, stole, shawl, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")

	var idle = Sim.Command.new()
	var lamp = Sim.new(5)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_mildew = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_mildew.hidden, "ordinary light does not reveal a mildew moth")

	var only = Sim.new(6)
	var sow_wimple = Sim.Command.new()
	sow_wimple.plant_kind = Catalog.WIMPLE
	sow_wimple.tile = WIMPLE_TILE
	only.step(sow_wimple)
	var sealed_rot = only.spawn_pest(only.tile_center(1, 8), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_mildew = only.spawn_pest(only.tile_center(1, 8), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var both = only.spawn_pest(only.tile_center(1, 8), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	_expect(only.tile_wimples_mildew(1, 8) and not only.tile_lit(1, 8) and not only.tile_tippets_rot(1, 8), "wimple marks the tile without lighting it or tippeting rot")
	_expect(sealed_rot.hidden, "a wimple does not reveal a rot moth")
	_expect(not opened_mildew.hidden, "a wimple reveals a mildew moth on its tile")
	_expect(both.hidden, "mildew plus rot stays closed until the tippet is open too")
	var mildew_hit := false
	var rot_hurt := false
	var guard := 0
	while guard < 200 and only.outcome == Sim.OUTCOME_RUNNING and not mildew_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_mildew.id):
				mildew_hit = true
			if int(event["pest_id"]) == int(sealed_rot.id):
				rot_hurt = true
	var rot_left = only.pest_by_id(int(sealed_rot.id))
	_expect(mildew_hit, "the revealed mildew moth takes a hit")
	_expect(not rot_hurt and rot_left != null and int(rot_left.hp) == Sim.PEST_HP, "shots do not hurt a rot moth standing in a wimple")

	var blocked = Sim.new(7)
	var sow_tippet = Sim.Command.new()
	sow_tippet.plant_kind = Catalog.TIPPET
	sow_tippet.tile = TIPPET_TILE
	blocked.step(sow_tippet)
	var hidden_mildew = blocked.spawn_pest(blocked.tile_center(1, 7), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_tippets_rot(1, 7) and hidden_mildew.hidden, "a tippet opens rot and leaves mildew sealed")
	var mildew_id := int(hidden_mildew.id)
	var tippet_mildew_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == mildew_id:
				tippet_mildew_hit = true
	var mildew_now = blocked.pest_by_id(mildew_id)
	_expect(not tippet_mildew_hit and mildew_now != null and int(mildew_now.hp) == Sim.PEST_HP, "a tippet does not damage a mildew moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the mildew moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a mildew moth outside a wimple")

	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a mildew moth on the gardener stays closed with no wimple")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed mildew moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")

	var ergot = Sim.new(9)
	ergot.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		ergot.step(sow)
	var sealed = ergot.spawn_pest(ergot.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(ergot.tile_tippets_rot(7, 4) and not ergot.tile_wimples_mildew(7, 4) and sealed.hidden, "every older lock leaves a mildew moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and ergot.outcome == Sim.OUTCOME_RUNNING:
		ergot.step(idle)
		guard += 1
		for event in ergot.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = ergot.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "an ergot moth ignores shots until every lock, including the wimple, is open")
	var ergot_wimple = Sim.Command.new()
	ergot_wimple.plant_kind = Catalog.WIMPLE
	ergot_wimple.tile = WIMPLE_TILE
	ergot.step(ergot_wimple)
	var opened = ergot.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "wimple plus the older locks together reveal an ergot moth")
	var outside = ergot.spawn_pest(ergot.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a mildew moth outside the wimple seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and ergot.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		ergot.step(idle)
		guard += 1
		for event in ergot.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened ergot moth takes a hit")


func _test_fortieth_nights() -> void:
	print("nights 40 and 41")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[39]["count"]) == 10 and int(Sim.WAVES[39]["interval"]) == 90 and int(Sim.WAVES[39]["shroud_every"]) == 0 and int(Sim.WAVES[39]["rind_every"]) == 0 and int(Sim.WAVES[39]["pitch_every"]) == 0 and int(Sim.WAVES[39]["frost_every"]) == 0 and int(Sim.WAVES[39]["web_every"]) == 0 and int(Sim.WAVES[39]["glass_every"]) == 0 and int(Sim.WAVES[39]["scale_every"]) == 0 and int(Sim.WAVES[39]["mail_every"]) == 0 and int(Sim.WAVES[39]["hide_every"]) == 0 and int(Sim.WAVES[39]["dusk_every"]) == 0 and int(Sim.WAVES[39]["veil_every"]) == 0 and int(Sim.WAVES[39]["pall_every"]) == 0 and int(Sim.WAVES[39]["gloom_every"]) == 0 and int(Sim.WAVES[39]["murk_every"]) == 0 and int(Sim.WAVES[39]["dread_every"]) == 0 and int(Sim.WAVES[39]["woe_every"]) == 0 and int(Sim.WAVES[39]["blight_every"]) == 0 and int(Sim.WAVES[39]["rot_every"]) == 0 and int(Sim.WAVES[39]["mildew_every"]) == 1 and str(Sim.WAVES[39]["name"]) == "Mildew", "night 40 is all mildew and no other lock")
	_expect(int(Sim.WAVES[40]["count"]) == 16 and int(Sim.WAVES[40]["interval"]) == 60 and int(Sim.WAVES[40]["shroud_every"]) == 2 and int(Sim.WAVES[40]["rind_every"]) == 1 and int(Sim.WAVES[40]["pitch_every"]) == 1 and int(Sim.WAVES[40]["frost_every"]) == 1 and int(Sim.WAVES[40]["web_every"]) == 1 and int(Sim.WAVES[40]["glass_every"]) == 1 and int(Sim.WAVES[40]["scale_every"]) == 1 and int(Sim.WAVES[40]["mail_every"]) == 1 and int(Sim.WAVES[40]["hide_every"]) == 1 and int(Sim.WAVES[40]["dusk_every"]) == 1 and int(Sim.WAVES[40]["veil_every"]) == 1 and int(Sim.WAVES[40]["pall_every"]) == 1 and int(Sim.WAVES[40]["gloom_every"]) == 1 and int(Sim.WAVES[40]["murk_every"]) == 1 and int(Sim.WAVES[40]["dread_every"]) == 1 and int(Sim.WAVES[40]["woe_every"]) == 1 and int(Sim.WAVES[40]["blight_every"]) == 1 and int(Sim.WAVES[40]["rot_every"]) == 1 and int(Sim.WAVES[40]["mildew_every"]) == 1 and str(Sim.WAVES[40]["name"]) == "Ergot", "night 41 is mildew, rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 39:
		_expect(int(Sim.WAVES[i].get("mildew_every", 0)) == 0, "night %d still spawns no mildew" % (i + 1))
	_expect(int(Sim.WAVES[35].get("mildew_every", 0)) == 0 and int(Sim.WAVES[36].get("mildew_every", 0)) == 0, "Gall and Canker still carry no mildew")
	_expect(int(Sim.WAVES[37].get("mildew_every", 0)) == 0 and int(Sim.WAVES[38].get("mildew_every", 0)) == 0, "Rot and Smut still carry no mildew")
	_expect(int(Sim.WAVES[35].get("rot_every", 0)) == 0 and int(Sim.WAVES[36].get("rot_every", 0)) == 0, "Gall and Canker still carry no rot")
	for i in 41:
		_expect(int(Sim.WAVES[i].get("rust_every", 0)) == 0, "night %d still spawns no rust" % (i + 1))
	_expect(str(Sim.WAVES[39]["name"]) == "Mildew" and int(Sim.WAVES[39].get("rust_every", 0)) == 0, "night 40 stays Mildew and carries no rust")
	_expect(str(Sim.WAVES[40]["name"]) == "Ergot" and int(Sim.WAVES[40].get("rust_every", 0)) == 0, "night 41 stays Ergot and carries no rust")
	var named = Sim.new(1)
	named.wave = 40
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 40 of 81 (Mildew) — 0 pests left", "night 40 heading: %s" % named.phase_text())
	named.wave = 41
	_expect(named.phase_text() == "Night 41 of 81 (Ergot) — 0 pests left", "night 41 heading: %s" % named.phase_text())
	_expect(WIMPLE_TILE == Vector2i(1, 8), "the wimple landed at (1, 8) because that radius covers the tippet and every Ergot lock tile")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_wimple_command"), 41)
		print("  wimple seed=%s outcome=%s night=%s hp=%s mildew=%s/%s" % [run_seed, held[0], held[1], held[4], held[45], held[44]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 41" % run_seed)
		_expect(int(held[1]) == 41, "seed %s cleared through night 41" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 41 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 160 and int(held[7]) == 160, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 298 and int(held[11]) == 298, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 282 and int(held[13]) == 282, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 266 and int(held[15]) == 266, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 250 and int(held[17]) == 250, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 234 and int(held[19]) == 234, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 218 and int(held[21]) == 218, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 202 and int(held[23]) == 202, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 186 and int(held[25]) == 186, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 170 and int(held[27]) == 170, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 154 and int(held[29]) == 154, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 138 and int(held[31]) == 138, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 122 and int(held[33]) == 122, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 106 and int(held[35]) == 106, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 90 and int(held[37]) == 90, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 74 and int(held[39]) == 74, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 58 and int(held[41]) == 58, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 42 and int(held[43]) == 42, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 26 and int(held[45]) == 26, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 0 and int(held[47]) == 0, "seed %s meets no rust moth before night 42" % run_seed)
		_expect(int(held[8]) == 20 and int(held[9]) == 20, "seed %s spent twenty seeds and left the twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _wimple_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s planted the wimple at (1, 8)" % run_seed)
		var fell := _play(run_seed, Callable(self, "_wimple_command"))
		print("  no alb seed=%s outcome=%s night=%s hp=%s rust=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[47], fell[46]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the wimple has no alb" % run_seed)
		_expect(int(fell[1]) == 42, "seed %s dies on the rust night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the rust night" % run_seed)
		_expect(int(fell[46]) > 0 and int(fell[47]) == 0, "seed %s left every rust moth unalbed (%s spawned, %s killed)" % [run_seed, fell[46], fell[47]])
		_expect(int(fell[44]) == 26 and int(fell[45]) == 26, "seed %s had already wimpled mildew before rust (%s/%s)" % [run_seed, fell[45], fell[44]])
		_expect(int(fell[8]) == 20 and int(fell[9]) == 20, "seed %s still has the twenty-first, twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when rust arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_wimple_command"), 41)
		print("  corner wimple seed=%s outcome=%s night=%s hp=%s mildew=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[45], missed[44]])
		# (1, 1) still wimples the gardener, so night 40 is not a sealed death. The other plants stay put. The run stops before rust, which this wimple cannot open. Every seed finishes night 41 with every mildew moth killed.
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 41, "seed %s with a corner wimple finishes night 41 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner wimple health is 100 (got %s)" % [run_seed, missed[4]])
		_expect(int(missed[44]) == 26 and int(missed[45]) == 26, "seed %s corner wimple still wimpled every mildew moth (%s/%s)" % [run_seed, missed[45], missed[44]])
		var corner_layout := _corner_wimple_garden_layout(run_seed)
		_expect(corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == Vector2i(1, 1), "seed %s kept the tippet at (1, 7) and put the wimple at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE, "seed %s left the shawl, the stole, and the mantle where they were" % run_seed)
	var again := _play(42, Callable(self, "_wimple_command"))
	var replay := _play(42, Callable(self, "_wimple_command"))
	_expect(str(again) == str(replay), "same seed and wimple plan replay")


func _wimple_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_wimple_command"))


func _corner_wimple_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_wimple_command"))


func _layout_for(seed_value: int, command: Callable) -> Dictionary:
	var sim = Sim.new(seed_value)
	var guard := 0
	while sim.phase == Sim.PHASE_PLANT and sim.outcome == Sim.OUTCOME_RUNNING and guard < 400:
		sim.step(command.call(sim))
		guard += 1
	return {
		"lantern": sim.has_plant(Catalog.LANTERN),
		"shawl": _plant_cell(sim, Catalog.SHAWL),
		"stole": _plant_cell(sim, Catalog.STOLE),
		"mantle": _plant_cell(sim, Catalog.MANTLE),
		"tippet": _plant_cell(sim, Catalog.TIPPET),
		"wimple": _plant_cell(sim, Catalog.WIMPLE),
		"alb": _plant_cell(sim, Catalog.ALB),
		"amice": _plant_cell(sim, Catalog.AMICE),
		"orphrey": _plant_cell(sim, Catalog.ORPHREY),
		"maniple": _plant_cell(sim, Catalog.MANIPLE),
		"chasuble": _plant_cell(sim, Catalog.CHASUBLE),
		"dalmatic": _plant_cell(sim, Catalog.DALMATIC),
		"tunicle": _plant_cell(sim, Catalog.TUNICLE),
		"rochet": _plant_cell(sim, Catalog.ROCHET),
		"cope": _plant_cell(sim, Catalog.COPE),
		"surplice": _plant_cell(sim, Catalog.SURPLICE),
		"cotta": _plant_cell(sim, Catalog.COTTA),
		"chimere": _plant_cell(sim, Catalog.CHIMERE),
		"mozzetta": _plant_cell(sim, Catalog.MOZZETTA),
		"biretta": _plant_cell(sim, Catalog.BIRETTA),
		"zucchetto": _plant_cell(sim, Catalog.ZUCCHETTO),
		"cincture": _plant_cell(sim, Catalog.CINCTURE),
		"vimpa": _plant_cell(sim, Catalog.VIMPA),
		"sudarium": _plant_cell(sim, Catalog.SUDARIUM),
		"fanon": _plant_cell(sim, Catalog.FANON),
		"orale": _plant_cell(sim, Catalog.ORALE),
	}


func _alb_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE)


func _corner_alb_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, Vector2i(1, 1))


func _test_rust_rule() -> void:
	print("alb rust rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.ALB
	at_west.tile = ALB_TILE
	west.step(at_west)
	_expect(west.tile_albs_rust(1, 8) and west.tile_albs_rust(1, 7) and west.tile_albs_rust(1, 6) and west.tile_albs_rust(1, 5) and west.tile_albs_rust(2, 6) and west.tile_albs_rust(7, 5), "an alb at (1, 9) covers the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_albs_rust(8, 4) and west.tile_albs_rust(8, 5) and west.tile_albs_rust(8, 6) and west.tile_albs_rust(7, 4) and west.tile_albs_rust(6, 4) and west.tile_albs_rust(7, 6) and west.tile_albs_rust(6, 5) and west.tile_albs_rust(6, 6) and west.tile_albs_rust(5, 4) and west.tile_albs_rust(5, 5) and west.tile_albs_rust(5, 6) and west.tile_albs_rust(7, 3) and west.tile_albs_rust(6, 3), "that alb covers every tile a Brand moth needs all at once")
	_expect(not west.tile_albs_rust(9, 5), "rasp at (9, 5) sits outside the 384px alb")
	_expect(west.tile_albs_rust(9, 6), "maul at (9, 6) sits inside the 384px alb")
	_expect(not west.tile_lit(1, 9) and not west.tile_wimples_mildew(1, 9) and not west.tile_tippets_rot(1, 9), "a lone alb does not light its tile, wimple mildew, or tippet rot")
	var wick_and_alb = Sim.new(4)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_alb.step(sow_wick)
	var sow_alb_beside = Sim.Command.new()
	sow_alb_beside.plant_kind = Catalog.ALB
	sow_alb_beside.tile = ALB_TILE
	wick_and_alb.step(sow_alb_beside)
	_expect(wick_and_alb.tile_albs_rust(9, 6) and not wick_and_alb.tile_burns_shroud(9, 6), "maul is inside the alb and outside the shared kill intersection")
	var wimple_only = Sim.new(4)
	var sow_wimple_only = Sim.Command.new()
	sow_wimple_only.plant_kind = Catalog.WIMPLE
	sow_wimple_only.tile = WIMPLE_TILE
	wimple_only.step(sow_wimple_only)
	_expect(wimple_only.tile_wimples_mildew(1, 8) and not wimple_only.tile_albs_rust(1, 8), "a wimple does not alb rust")
	var corner = Sim.new(4)
	var at_corner = Sim.Command.new()
	at_corner.plant_kind = Catalog.ALB
	at_corner.tile = Vector2i(1, 1)
	corner.step(at_corner)
	_expect(corner.tile_albs_rust(7, 5), "an alb at (1, 1) reaches the gardener")
	var alb_plant = west.plant_of_kind(Catalog.ALB)
	_expect(alb_plant != null and alb_plant.albs_rust and not alb_plant.casts_light and not alb_plant.wimples_mildew and not alb_plant.tippets_rot and not alb_plant.mantles_blight and not alb_plant.stoles_woe and not alb_plant.shawls_dread and not alb_plant.capes_murk and not alb_plant.cloaks_gloom and not alb_plant.hoods_pall and not alb_plant.cowls_veil and not alb_plant.shades_dusk and not alb_plant.splits_hide and not alb_plant.burns_shroud and not alb_plant.cracks_rind and not alb_plant.melts_pitch and not alb_plant.thaws_frost and not alb_plant.cuts_web and not alb_plant.cracks_glass and not alb_plant.strips_scale and not alb_plant.cracks_mail, "the alb albs rust and does not light, wimple, tippet, mantle, stole, shawl, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, or crack mail")

	var idle = Sim.Command.new()
	var lamp = Sim.new(5)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_rust = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_rust.hidden, "ordinary light does not reveal a rust moth")

	var only = Sim.new(6)
	var sow_alb = Sim.Command.new()
	sow_alb.plant_kind = Catalog.ALB
	sow_alb.tile = ALB_TILE
	only.step(sow_alb)
	var sealed_mildew = only.spawn_pest(only.tile_center(1, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_rust = only.spawn_pest(only.tile_center(1, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var both = only.spawn_pest(only.tile_center(1, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	_expect(only.tile_albs_rust(1, 9) and not only.tile_lit(1, 9) and not only.tile_wimples_mildew(1, 9), "alb marks the tile without lighting it or wimpling mildew")
	_expect(sealed_mildew.hidden, "an alb does not reveal a mildew moth")
	_expect(not opened_rust.hidden, "an alb reveals a rust moth on its tile")
	_expect(both.hidden, "rust plus mildew stays closed until the wimple is open too")
	var rust_hit := false
	var mildew_hurt := false
	var guard := 0
	while guard < 200 and only.outcome == Sim.OUTCOME_RUNNING and not rust_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_rust.id):
				rust_hit = true
			if int(event["pest_id"]) == int(sealed_mildew.id):
				mildew_hurt = true
	var mildew_left = only.pest_by_id(int(sealed_mildew.id))
	_expect(rust_hit, "the revealed rust moth takes a hit")
	_expect(not mildew_hurt and mildew_left != null and int(mildew_left.hp) == Sim.PEST_HP, "shots do not hurt a mildew moth standing in an alb")

	var blocked = Sim.new(7)
	var sow_wimple = Sim.Command.new()
	sow_wimple.plant_kind = Catalog.WIMPLE
	sow_wimple.tile = WIMPLE_TILE
	blocked.step(sow_wimple)
	var hidden_rust = blocked.spawn_pest(blocked.tile_center(1, 8), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_wimples_mildew(1, 8) and hidden_rust.hidden, "a wimple opens mildew and leaves rust sealed")
	var rust_id := int(hidden_rust.id)
	var wimple_rust_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == rust_id:
				wimple_rust_hit = true
	var rust_now = blocked.pest_by_id(rust_id)
	_expect(not wimple_rust_hit and rust_now != null and int(rust_now.hp) == Sim.PEST_HP, "a wimple does not damage a rust moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the rust moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a rust moth outside an alb")

	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a rust moth on the gardener stays closed with no alb")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed rust moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")

	var brand = Sim.new(9)
	brand.seeds = 24
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		brand.step(sow)
	var sealed = brand.spawn_pest(brand.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(brand.tile_wimples_mildew(7, 4) and not brand.tile_albs_rust(7, 4) and sealed.hidden, "every older lock leaves a rust moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and brand.outcome == Sim.OUTCOME_RUNNING:
		brand.step(idle)
		guard += 1
		for event in brand.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = brand.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a brand moth ignores shots until every lock, including the alb, is open")
	var brand_alb = Sim.Command.new()
	brand_alb.plant_kind = Catalog.ALB
	brand_alb.tile = ALB_TILE
	brand.step(brand_alb)
	var opened = brand.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "alb plus the older locks together reveal a brand moth")
	var outside = brand.spawn_pest(brand.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a rust moth outside the alb seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and brand.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		brand.step(idle)
		guard += 1
		for event in brand.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened brand moth takes a hit")


func _test_forty_second_nights() -> void:
	print("nights 42 and 43")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[41]["count"]) == 10 and int(Sim.WAVES[41]["interval"]) == 96 and int(Sim.WAVES[41]["shroud_every"]) == 0 and int(Sim.WAVES[41]["rind_every"]) == 0 and int(Sim.WAVES[41]["pitch_every"]) == 0 and int(Sim.WAVES[41]["frost_every"]) == 0 and int(Sim.WAVES[41]["web_every"]) == 0 and int(Sim.WAVES[41]["glass_every"]) == 0 and int(Sim.WAVES[41]["scale_every"]) == 0 and int(Sim.WAVES[41]["mail_every"]) == 0 and int(Sim.WAVES[41]["hide_every"]) == 0 and int(Sim.WAVES[41]["dusk_every"]) == 0 and int(Sim.WAVES[41]["veil_every"]) == 0 and int(Sim.WAVES[41]["pall_every"]) == 0 and int(Sim.WAVES[41]["gloom_every"]) == 0 and int(Sim.WAVES[41]["murk_every"]) == 0 and int(Sim.WAVES[41]["dread_every"]) == 0 and int(Sim.WAVES[41]["woe_every"]) == 0 and int(Sim.WAVES[41]["blight_every"]) == 0 and int(Sim.WAVES[41]["rot_every"]) == 0 and int(Sim.WAVES[41]["mildew_every"]) == 0 and int(Sim.WAVES[41]["rust_every"]) == 1 and str(Sim.WAVES[41]["name"]) == "Rust", "night 42 is all rust and no other lock")
	_expect(int(Sim.WAVES[42]["count"]) == 16 and int(Sim.WAVES[42]["interval"]) == 60 and int(Sim.WAVES[42]["shroud_every"]) == 2 and int(Sim.WAVES[42]["rind_every"]) == 1 and int(Sim.WAVES[42]["pitch_every"]) == 1 and int(Sim.WAVES[42]["frost_every"]) == 1 and int(Sim.WAVES[42]["web_every"]) == 1 and int(Sim.WAVES[42]["glass_every"]) == 1 and int(Sim.WAVES[42]["scale_every"]) == 1 and int(Sim.WAVES[42]["mail_every"]) == 1 and int(Sim.WAVES[42]["hide_every"]) == 1 and int(Sim.WAVES[42]["dusk_every"]) == 1 and int(Sim.WAVES[42]["veil_every"]) == 1 and int(Sim.WAVES[42]["pall_every"]) == 1 and int(Sim.WAVES[42]["gloom_every"]) == 1 and int(Sim.WAVES[42]["murk_every"]) == 1 and int(Sim.WAVES[42]["dread_every"]) == 1 and int(Sim.WAVES[42]["woe_every"]) == 1 and int(Sim.WAVES[42]["blight_every"]) == 1 and int(Sim.WAVES[42]["rot_every"]) == 1 and int(Sim.WAVES[42]["mildew_every"]) == 1 and int(Sim.WAVES[42]["rust_every"]) == 1 and str(Sim.WAVES[42]["name"]) == "Brand", "night 43 is rust, mildew, rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	_expect(int(Sim.WAVES[41].get("scab_every", 0)) == 0, "night 42 stays Rust and carries no scab")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("scab_every", 0)) == 0, "night 43 stays Brand and carries no scab")
	for i in 41:
		_expect(int(Sim.WAVES[i].get("rust_every", 0)) == 0, "night %d still spawns no rust" % (i + 1))
	_expect(str(Sim.WAVES[39]["name"]) == "Mildew" and int(Sim.WAVES[39].get("rust_every", 0)) == 0, "night 40 stays Mildew and carries no rust")
	_expect(str(Sim.WAVES[40]["name"]) == "Ergot" and int(Sim.WAVES[40].get("rust_every", 0)) == 0, "night 41 stays Ergot and carries no rust")
	var named = Sim.new(1)
	named.wave = 42
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 42 of 81 (Rust) — 0 pests left", "night 42 heading: %s" % named.phase_text())
	named.wave = 43
	_expect(named.phase_text() == "Night 43 of 81 (Brand) — 0 pests left", "night 43 heading: %s" % named.phase_text())
	_expect(ALB_TILE == Vector2i(1, 9), "the alb landed at (1, 9) because that radius covers the wimple and every Brand lock tile")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_alb_command"), 43)
		print("  alb seed=%s outcome=%s night=%s hp=%s rust=%s/%s" % [run_seed, held[0], held[1], held[4], held[47], held[46]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 43" % run_seed)
		_expect(int(held[1]) == 43, "seed %s cleared through night 43" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 43 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 168 and int(held[7]) == 168, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 314 and int(held[11]) == 314, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 298 and int(held[13]) == 298, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 282 and int(held[15]) == 282, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 266 and int(held[17]) == 266, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 250 and int(held[19]) == 250, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 234 and int(held[21]) == 234, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 218 and int(held[23]) == 218, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 202 and int(held[25]) == 202, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 186 and int(held[27]) == 186, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 170 and int(held[29]) == 170, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 154 and int(held[31]) == 154, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 138 and int(held[33]) == 138, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 122 and int(held[35]) == 122, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 106 and int(held[37]) == 106, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 90 and int(held[39]) == 90, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 74 and int(held[41]) == 74, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 58 and int(held[43]) == 58, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 42 and int(held[45]) == 42, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 26 and int(held[47]) == 26, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 0 and int(held[49]) == 0, "seed %s meets no scab moth before night 44" % run_seed)
		_expect(int(held[8]) == 19 and int(held[9]) == 21, "seed %s spent twenty-one seeds and left the twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _alb_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s planted the alb at (1, 9)" % run_seed)
		var fell := _play(run_seed, Callable(self, "_alb_command"))
		print("  no amice seed=%s outcome=%s night=%s hp=%s scab=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[49], fell[48]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the alb has no amice" % run_seed)
		_expect(int(fell[1]) == 44, "seed %s dies on the scab night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the scab night" % run_seed)
		_expect(int(fell[48]) > 0 and int(fell[49]) == 0, "seed %s left every scab moth unamiced (%s spawned, %s killed)" % [run_seed, fell[48], fell[49]])
		_expect(int(fell[46]) == 26 and int(fell[47]) == 26, "seed %s had already albed rust before scab (%s/%s)" % [run_seed, fell[47], fell[46]])
		_expect(int(fell[8]) == 19 and int(fell[9]) == 21, "seed %s still has the twenty-second, twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when scab arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_alb_command"), 43)
		print("  corner alb seed=%s outcome=%s night=%s hp=%s rust=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[47], missed[46]])
		# (1, 1) still albs the gardener, so night 42 is not a sealed death. The other plants stay put. Every seed finishes night 43 with every rust moth killed.
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 43, "seed %s with a corner alb finishes night 43 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner alb health is 100 (got %s)" % [run_seed, missed[4]])
		_expect(int(missed[46]) == 26 and int(missed[47]) == 26, "seed %s corner alb still albed every rust moth (%s/%s)" % [run_seed, missed[47], missed[46]])
		var corner_layout := _corner_alb_garden_layout(run_seed)
		_expect(corner_layout["wimple"] == WIMPLE_TILE and corner_layout["alb"] == Vector2i(1, 1), "seed %s kept the wimple at (1, 8) and put the alb at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE, "seed %s left the shawl, the stole, the mantle, and the tippet where they were" % run_seed)
	var again := _play(42, Callable(self, "_alb_command"))
	var replay := _play(42, Callable(self, "_alb_command"))
	_expect(str(again) == str(replay), "same seed and alb plan replay")


func _alb_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_alb_command"))


func _corner_alb_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_alb_command"))


# (1, 10) is the south border, so it is not an open tile, and no plantable tile lies south of the alb. (2, 9) is the nearest open tile that covers the alb and every Blotch lock tile. A 400px radius there pulls rasp inside. No existing tower stays outside that radius. Maul sits inside the radius and outside the shared kill intersection.
const AMICE_TILE := Vector2i(2, 9)


func _amice_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE)


func _corner_amice_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, Vector2i(1, 1))


func _test_scab_rule() -> void:
	print("amice scab rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.AMICE
	at_west.tile = AMICE_TILE
	west.step(at_west)
	_expect(west.tile_amices_scab(1, 9) and west.tile_amices_scab(1, 8) and west.tile_amices_scab(1, 7) and west.tile_amices_scab(1, 6) and west.tile_amices_scab(1, 5) and west.tile_amices_scab(2, 6) and west.tile_amices_scab(7, 5), "an amice at (2, 9) covers the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_amices_scab(8, 4) and west.tile_amices_scab(8, 5) and west.tile_amices_scab(8, 6) and west.tile_amices_scab(7, 4) and west.tile_amices_scab(6, 4) and west.tile_amices_scab(7, 6) and west.tile_amices_scab(6, 5) and west.tile_amices_scab(6, 6) and west.tile_amices_scab(5, 4) and west.tile_amices_scab(5, 5) and west.tile_amices_scab(5, 6) and west.tile_amices_scab(7, 3) and west.tile_amices_scab(6, 3), "that amice covers every tile a Blotch moth needs all at once")
	_expect(west.tile_amices_scab(9, 5), "rasp at (9, 5) sits inside the 400px amice")
	_expect(west.tile_amices_scab(9, 6), "maul at (9, 6) sits inside the 400px amice")
	_expect(not west.tile_lit(2, 9) and not west.tile_albs_rust(2, 9) and not west.tile_wimples_mildew(2, 9), "a lone amice does not light its tile, alb rust, or wimple mildew")
	var wick_and_amice = Sim.new(4)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_amice.step(sow_wick)
	var sow_amice_beside = Sim.Command.new()
	sow_amice_beside.plant_kind = Catalog.AMICE
	sow_amice_beside.tile = AMICE_TILE
	wick_and_amice.step(sow_amice_beside)
	_expect(wick_and_amice.tile_amices_scab(9, 6) and not wick_and_amice.tile_burns_shroud(9, 6), "maul is inside the amice and outside the shared kill intersection")
	var alb_only = Sim.new(4)
	var sow_alb_only = Sim.Command.new()
	sow_alb_only.plant_kind = Catalog.ALB
	sow_alb_only.tile = ALB_TILE
	alb_only.step(sow_alb_only)
	_expect(alb_only.tile_albs_rust(1, 9) and not alb_only.tile_amices_scab(1, 9), "an alb does not amice scab")
	var corner = Sim.new(4)
	var at_corner = Sim.Command.new()
	at_corner.plant_kind = Catalog.AMICE
	at_corner.tile = Vector2i(1, 1)
	corner.step(at_corner)
	_expect(corner.tile_amices_scab(7, 5), "an amice at (1, 1) reaches the gardener")
	_expect(corner.tile_amices_scab(9, 5) and not corner.tile_amices_scab(9, 6), "an amice at (1, 1) pulls rasp inside and leaves maul outside")
	var amice_plant = west.plant_of_kind(Catalog.AMICE)
	_expect(amice_plant != null and amice_plant.amices_scab and not amice_plant.casts_light and not amice_plant.albs_rust and not amice_plant.wimples_mildew and not amice_plant.tippets_rot and not amice_plant.mantles_blight and not amice_plant.stoles_woe and not amice_plant.shawls_dread and not amice_plant.capes_murk and not amice_plant.cloaks_gloom and not amice_plant.hoods_pall and not amice_plant.cowls_veil and not amice_plant.shades_dusk and not amice_plant.splits_hide and not amice_plant.burns_shroud and not amice_plant.cracks_rind and not amice_plant.melts_pitch and not amice_plant.thaws_frost and not amice_plant.cuts_web and not amice_plant.cracks_glass and not amice_plant.strips_scale and not amice_plant.cracks_mail and not amice_plant.orphreys_spot, "the amice amices scab and does not light, alb, wimple, tippet, mantle, stole, shawl, cape, cloak, hood, cowl, shade, split, burn, crack rind, melt, thaw, cut web, crack glass, strip scale, crack mail, or orphrey spot")

	var idle = Sim.Command.new()
	var lamp = Sim.new(5)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_scab = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_scab.hidden, "ordinary light does not reveal a scab moth")

	var only = Sim.new(6)
	var sow_amice = Sim.Command.new()
	sow_amice.plant_kind = Catalog.AMICE
	sow_amice.tile = AMICE_TILE
	only.step(sow_amice)
	var sealed_rust = only.spawn_pest(only.tile_center(2, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_scab = only.spawn_pest(only.tile_center(2, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var both = only.spawn_pest(only.tile_center(2, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	_expect(only.tile_amices_scab(2, 9) and not only.tile_lit(2, 9) and not only.tile_albs_rust(2, 9), "amice marks the tile without lighting it or albing rust")
	_expect(sealed_rust.hidden, "an amice does not reveal a rust moth")
	_expect(not opened_scab.hidden, "an amice reveals a scab moth on its tile")
	_expect(both.hidden, "scab plus rust stays closed until the alb is open too")
	var scab_hit := false
	var rust_hurt := false
	var guard := 0
	while guard < 220 and only.outcome == Sim.OUTCOME_RUNNING and not scab_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_scab.id):
				scab_hit = true
			if int(event["pest_id"]) == int(sealed_rust.id):
				rust_hurt = true
	var rust_left = only.pest_by_id(int(sealed_rust.id))
	_expect(scab_hit, "the revealed scab moth takes a hit")
	_expect(not rust_hurt and rust_left != null and int(rust_left.hp) == Sim.PEST_HP, "shots do not hurt a rust moth standing in an amice")

	var blocked = Sim.new(7)
	var sow_alb = Sim.Command.new()
	sow_alb.plant_kind = Catalog.ALB
	sow_alb.tile = ALB_TILE
	blocked.step(sow_alb)
	var hidden_scab = blocked.spawn_pest(blocked.tile_center(1, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_albs_rust(1, 9) and hidden_scab.hidden, "an alb opens rust and leaves scab sealed")
	var scab_id := int(hidden_scab.id)
	var alb_scab_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == scab_id:
				alb_scab_hit = true
	var scab_now = blocked.pest_by_id(scab_id)
	_expect(not alb_scab_hit and scab_now != null and int(scab_now.hp) == Sim.PEST_HP, "an alb does not damage a scab moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the scab moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a scab moth outside an amice")

	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a scab moth on the gardener stays closed with no amice")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed scab moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")

	var blotch = Sim.new(9)
	blotch.seeds = 26
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		blotch.step(sow)
	var sealed = blotch.spawn_pest(blotch.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(blotch.tile_albs_rust(7, 4) and not blotch.tile_amices_scab(7, 4) and sealed.hidden, "every older lock leaves a scab moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and blotch.outcome == Sim.OUTCOME_RUNNING:
		blotch.step(idle)
		guard += 1
		for event in blotch.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = blotch.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a blotch moth ignores shots until every lock, including the amice, is open")
	var blotch_amice = Sim.Command.new()
	blotch_amice.plant_kind = Catalog.AMICE
	blotch_amice.tile = AMICE_TILE
	blotch.step(blotch_amice)
	var opened = blotch.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "amice plus the older locks together reveal a blotch moth")
	var outside = blotch.spawn_pest(blotch.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a scab moth outside the amice seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and blotch.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		blotch.step(idle)
		guard += 1
		for event in blotch.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened blotch moth takes a hit")


func _test_forty_fourth_nights() -> void:
	print("nights 44 and 45")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[43]["count"]) == 10 and int(Sim.WAVES[43]["interval"]) == 102 and int(Sim.WAVES[43]["shroud_every"]) == 0 and int(Sim.WAVES[43]["rind_every"]) == 0 and int(Sim.WAVES[43]["pitch_every"]) == 0 and int(Sim.WAVES[43]["frost_every"]) == 0 and int(Sim.WAVES[43]["web_every"]) == 0 and int(Sim.WAVES[43]["glass_every"]) == 0 and int(Sim.WAVES[43]["scale_every"]) == 0 and int(Sim.WAVES[43]["mail_every"]) == 0 and int(Sim.WAVES[43]["hide_every"]) == 0 and int(Sim.WAVES[43]["dusk_every"]) == 0 and int(Sim.WAVES[43]["veil_every"]) == 0 and int(Sim.WAVES[43]["pall_every"]) == 0 and int(Sim.WAVES[43]["gloom_every"]) == 0 and int(Sim.WAVES[43]["murk_every"]) == 0 and int(Sim.WAVES[43]["dread_every"]) == 0 and int(Sim.WAVES[43]["woe_every"]) == 0 and int(Sim.WAVES[43]["blight_every"]) == 0 and int(Sim.WAVES[43]["rot_every"]) == 0 and int(Sim.WAVES[43]["mildew_every"]) == 0 and int(Sim.WAVES[43]["rust_every"]) == 0 and int(Sim.WAVES[43]["scab_every"]) == 1 and str(Sim.WAVES[43]["name"]) == "Scab", "night 44 is all scab and no other lock")
	_expect(int(Sim.WAVES[44]["count"]) == 16 and int(Sim.WAVES[44]["interval"]) == 60 and int(Sim.WAVES[44]["shroud_every"]) == 2 and int(Sim.WAVES[44]["rind_every"]) == 1 and int(Sim.WAVES[44]["pitch_every"]) == 1 and int(Sim.WAVES[44]["frost_every"]) == 1 and int(Sim.WAVES[44]["web_every"]) == 1 and int(Sim.WAVES[44]["glass_every"]) == 1 and int(Sim.WAVES[44]["scale_every"]) == 1 and int(Sim.WAVES[44]["mail_every"]) == 1 and int(Sim.WAVES[44]["hide_every"]) == 1 and int(Sim.WAVES[44]["dusk_every"]) == 1 and int(Sim.WAVES[44]["veil_every"]) == 1 and int(Sim.WAVES[44]["pall_every"]) == 1 and int(Sim.WAVES[44]["gloom_every"]) == 1 and int(Sim.WAVES[44]["murk_every"]) == 1 and int(Sim.WAVES[44]["dread_every"]) == 1 and int(Sim.WAVES[44]["woe_every"]) == 1 and int(Sim.WAVES[44]["blight_every"]) == 1 and int(Sim.WAVES[44]["rot_every"]) == 1 and int(Sim.WAVES[44]["mildew_every"]) == 1 and int(Sim.WAVES[44]["rust_every"]) == 1 and int(Sim.WAVES[44]["scab_every"]) == 1 and str(Sim.WAVES[44]["name"]) == "Blotch", "night 45 is scab, rust, mildew, rot, blight, woe, dread, murk, gloom, pall, veil, dusk, hide, mail, scale, glass, web, frost, pitch, and rind, every second also a shroud")
	for i in 43:
		_expect(int(Sim.WAVES[i].get("scab_every", 0)) == 0, "night %d still spawns no scab" % (i + 1))
	_expect(str(Sim.WAVES[41]["name"]) == "Rust" and int(Sim.WAVES[41].get("scab_every", 0)) == 0, "night 42 stays Rust and carries no scab")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("scab_every", 0)) == 0, "night 43 stays Brand and carries no scab")
	for i in 45:
		_expect(int(Sim.WAVES[i].get("spot_every", 0)) == 0, "night %d spawns no spot" % (i + 1))
	_expect(int(Sim.WAVES[44].get("spot_every", 0)) == 0 and str(Sim.WAVES[44]["name"]) == "Blotch", "night 45 stays Blotch and still has no spot")
	var named = Sim.new(1)
	named.wave = 44
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 44 of 81 (Scab) — 0 pests left", "night 44 heading: %s" % named.phase_text())
	named.wave = 45
	_expect(named.phase_text() == "Night 45 of 81 (Blotch) — 0 pests left", "night 45 heading: %s" % named.phase_text())
	_expect(AMICE_TILE == Vector2i(2, 9), "the amice landed at (2, 9) because (1, 10) is not open and that radius covers the alb and every Blotch lock tile")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_amice_command"), 45)
		print("  amice seed=%s outcome=%s night=%s hp=%s scab=%s/%s" % [run_seed, held[0], held[1], held[4], held[49], held[48]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 45" % run_seed)
		_expect(int(held[1]) == 45, "seed %s cleared through night 45" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 45 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 176 and int(held[7]) == 176, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 330 and int(held[11]) == 330, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 314 and int(held[13]) == 314, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 298 and int(held[15]) == 298, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 282 and int(held[17]) == 282, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 266 and int(held[19]) == 266, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 250 and int(held[21]) == 250, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 234 and int(held[23]) == 234, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 218 and int(held[25]) == 218, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 202 and int(held[27]) == 202, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 186 and int(held[29]) == 186, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 170 and int(held[31]) == 170, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 154 and int(held[33]) == 154, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 138 and int(held[35]) == 138, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 122 and int(held[37]) == 122, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 106 and int(held[39]) == 106, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 90 and int(held[41]) == 90, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 74 and int(held[43]) == 74, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 58 and int(held[45]) == 58, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 42 and int(held[47]) == 42, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 26 and int(held[49]) == 26, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 0 and int(held[51]) == 0, "seed %s meets no spot moth before night 46" % run_seed)
		_expect(int(held[8]) == 18 and int(held[9]) == 22, "seed %s spent twenty-two seeds and left the twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _amice_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s kept the alb at (1, 9)" % run_seed)
		_expect(layout["amice"] == AMICE_TILE, "seed %s planted the amice at (2, 9)" % run_seed)
		_expect(layout["orphrey"] == Vector2i(-1, -1), "seed %s left the orphrey unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_amice_command"))
		print("  no orphrey seed=%s outcome=%s night=%s hp=%s spot=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[51], fell[50]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the amice has no orphrey" % run_seed)
		_expect(int(fell[1]) == 46, "seed %s dies on the spot night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the spot night" % run_seed)
		_expect(int(fell[50]) > 0 and int(fell[51]) == 0, "seed %s left every spot moth unorphreyed (%s spawned, %s killed)" % [run_seed, fell[50], fell[51]])
		_expect(int(fell[48]) == 26 and int(fell[49]) == 26, "seed %s had already amiced scab before spot (%s/%s)" % [run_seed, fell[49], fell[48]])
		_expect(int(fell[8]) == 18 and int(fell[9]) == 22, "seed %s still has the twenty-third, twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when spot arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_amice_command"), 45)
		print("  corner amice seed=%s outcome=%s night=%s hp=%s scab=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[49], missed[48]])
		# (1, 1) still amices the gardener, so night 44 is not a sealed death. The other plants stay put. The run stops before spot, which this amice cannot open. Every seed finishes night 45 with every scab moth killed.
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 45, "seed %s with a corner amice finishes night 45 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner amice finished night 45 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[48]) == 26 and int(missed[49]) == 26, "seed %s corner amice still amiced every scab moth (%s/%s)" % [run_seed, missed[49], missed[48]])
		_expect(int(missed[50]) == 0 and int(missed[51]) == 0, "seed %s corner amice meets no spot moth before night 46" % run_seed)
		var corner_layout := _corner_amice_garden_layout(run_seed)
		_expect(corner_layout["alb"] == ALB_TILE and corner_layout["amice"] == Vector2i(1, 1), "seed %s kept the alb at (1, 9) and put the amice at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == WIMPLE_TILE, "seed %s left the shawl, the stole, the mantle, the tippet, and the wimple where they were" % run_seed)
	var again := _play(42, Callable(self, "_amice_command"))
	var replay := _play(42, Callable(self, "_amice_command"))
	_expect(str(again) == str(replay), "same seed and amice plan replay")


func _amice_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_amice_command"))


func _corner_amice_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_amice_command"))



# (3, 9) is open, one tile east of the amice. A 416px radius there covers the amice and every tile a Scorch moth needs all at once. Every existing tower sits inside that radius, including rasp at (9, 5). Maul at (9, 6) sits inside the radius and outside the shared kill intersection.
const ORPHREY_TILE := Vector2i(3, 9)


func _orphrey_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE)


func _corner_orphrey_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, Vector2i(1, 1))


func _test_spot_rule() -> void:
	print("orphrey spot rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.ORPHREY
	at_west.tile = ORPHREY_TILE
	west.step(at_west)
	_expect(west.tile_orphreys_spot(2, 9) and west.tile_orphreys_spot(1, 9) and west.tile_orphreys_spot(1, 8) and west.tile_orphreys_spot(1, 7) and west.tile_orphreys_spot(1, 6) and west.tile_orphreys_spot(1, 5) and west.tile_orphreys_spot(2, 6) and west.tile_orphreys_spot(7, 5), "an orphrey at (3, 9) covers the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_orphreys_spot(8, 4) and west.tile_orphreys_spot(8, 5) and west.tile_orphreys_spot(8, 6) and west.tile_orphreys_spot(7, 4) and west.tile_orphreys_spot(6, 4) and west.tile_orphreys_spot(7, 6) and west.tile_orphreys_spot(6, 5) and west.tile_orphreys_spot(6, 6) and west.tile_orphreys_spot(5, 4) and west.tile_orphreys_spot(5, 5) and west.tile_orphreys_spot(5, 6) and west.tile_orphreys_spot(7, 3) and west.tile_orphreys_spot(6, 3) and west.tile_orphreys_spot(7, 5), "that orphrey covers every tile a Scorch moth needs all at once")
	_expect(west.tile_orphreys_spot(9, 5) and west.tile_orphreys_spot(8, 5) and west.tile_orphreys_spot(9, 6) and west.tile_orphreys_spot(8, 4) and west.tile_orphreys_spot(6, 5) and west.tile_orphreys_spot(6, 4) and west.tile_orphreys_spot(7, 4) and west.tile_orphreys_spot(5, 5) and west.tile_orphreys_spot(7, 6) and west.tile_orphreys_spot(8, 6) and west.tile_orphreys_spot(6, 6) and west.tile_orphreys_spot(5, 6), "every existing tower sits inside the 416px orphrey")
	_expect(not west.tile_lit(3, 9) and not west.tile_amices_scab(3, 9) and not west.tile_albs_rust(3, 9), "a lone orphrey does not light its tile, amice scab, or alb rust")
	var wick_and_orphrey = Sim.new(4)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_orphrey.step(sow_wick)
	var sow_beside = Sim.Command.new()
	sow_beside.plant_kind = Catalog.ORPHREY
	sow_beside.tile = ORPHREY_TILE
	wick_and_orphrey.step(sow_beside)
	_expect(wick_and_orphrey.tile_orphreys_spot(9, 6) and not wick_and_orphrey.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the orphrey and outside the shared kill intersection")
	var amice_only = Sim.new(4)
	var sow_amice_only = Sim.Command.new()
	sow_amice_only.plant_kind = Catalog.AMICE
	sow_amice_only.tile = AMICE_TILE
	amice_only.step(sow_amice_only)
	_expect(amice_only.tile_amices_scab(2, 9) and not amice_only.tile_orphreys_spot(2, 9), "an amice does not orphrey spot")
	var corner = Sim.new(4)
	var at_corner = Sim.Command.new()
	at_corner.plant_kind = Catalog.ORPHREY
	at_corner.tile = Vector2i(1, 1)
	corner.step(at_corner)
	_expect(corner.tile_orphreys_spot(7, 5), "an orphrey at (1, 1) reaches the gardener")
	_expect(corner.tile_orphreys_spot(9, 5) and not corner.tile_orphreys_spot(9, 6), "an orphrey at (1, 1) pulls rasp inside and leaves maul outside")
	var orphrey_plant = west.plant_of_kind(Catalog.ORPHREY)
	_expect(orphrey_plant != null and orphrey_plant.orphreys_spot and not orphrey_plant.casts_light and not orphrey_plant.amices_scab and not orphrey_plant.albs_rust and int(orphrey_plant.damage) == 2 and int(orphrey_plant.fire_ticks) == 108 and is_equal_approx(float(orphrey_plant.light_radius), 416.0) and is_equal_approx(float(orphrey_plant.weapon_range), 12.0) and is_equal_approx(float(orphrey_plant.projectile_speed), 80.0) and is_equal_approx(float(orphrey_plant.splash_radius), 0.0) and int(orphrey_plant.slow_ticks) == 0, "the orphrey orphreys spot, deals 2, fires every 108 ticks, and has a 416px radius, a 12px range, and an 80px shot")

	var idle = Sim.Command.new()
	var lamp = Sim.new(5)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_spot = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_spot.hidden, "ordinary light does not reveal a spot moth")

	var only = Sim.new(6)
	var sow_orphrey = Sim.Command.new()
	sow_orphrey.plant_kind = Catalog.ORPHREY
	sow_orphrey.tile = ORPHREY_TILE
	only.step(sow_orphrey)
	var sealed_scab = only.spawn_pest(only.tile_center(3, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_spot = only.spawn_pest(only.tile_center(3, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var both = only.spawn_pest(only.tile_center(3, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	_expect(only.tile_orphreys_spot(3, 9) and not only.tile_lit(3, 9) and not only.tile_amices_scab(3, 9), "orphrey marks the tile without lighting it or amicing scab")
	_expect(sealed_scab.hidden, "an orphrey does not reveal a scab moth")
	_expect(not opened_spot.hidden, "an orphrey reveals a spot moth on its tile")
	_expect(both.hidden, "spot plus scab stays closed until the amice is open too")
	var spot_hit := false
	var scab_hurt := false
	var guard := 0
	while guard < 260 and only.outcome == Sim.OUTCOME_RUNNING and not spot_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_spot.id):
				spot_hit = true
			if int(event["pest_id"]) == int(sealed_scab.id):
				scab_hurt = true
	var scab_left = only.pest_by_id(int(sealed_scab.id))
	_expect(spot_hit, "the revealed spot moth takes a hit")
	_expect(not scab_hurt and scab_left != null and int(scab_left.hp) == Sim.PEST_HP, "shots do not hurt a scab moth standing in an orphrey")

	var blocked = Sim.new(7)
	var sow_amice = Sim.Command.new()
	sow_amice.plant_kind = Catalog.AMICE
	sow_amice.tile = AMICE_TILE
	blocked.step(sow_amice)
	var hidden_spot = blocked.spawn_pest(blocked.tile_center(2, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_amices_scab(2, 9) and hidden_spot.hidden, "an amice opens scab and leaves spot sealed")
	var spot_id := int(hidden_spot.id)
	var amice_spot_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == spot_id:
				amice_spot_hit = true
	var spot_now = blocked.pest_by_id(spot_id)
	_expect(not amice_spot_hit and spot_now != null and int(spot_now.hp) == Sim.PEST_HP, "an amice does not damage a spot moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the spot moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a spot moth outside an orphrey")

	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a spot moth on the gardener stays closed with no orphrey")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed spot moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")

	var scorch = Sim.new(9)
	scorch.seeds = 30
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		scorch.step(sow)
	var sealed = scorch.spawn_pest(scorch.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(scorch.tile_amices_scab(7, 4) and not scorch.tile_orphreys_spot(7, 4) and sealed.hidden, "every older lock leaves a spot moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and scorch.outcome == Sim.OUTCOME_RUNNING:
		scorch.step(idle)
		guard += 1
		for event in scorch.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = scorch.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a scorch moth ignores shots until every lock, including the orphrey, is open")
	var scorch_orphrey = Sim.Command.new()
	scorch_orphrey.plant_kind = Catalog.ORPHREY
	scorch_orphrey.tile = ORPHREY_TILE
	scorch.step(scorch_orphrey)
	var opened = scorch.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "orphrey plus the older locks together reveal a scorch moth")
	var outside = scorch.spawn_pest(scorch.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a spot moth outside the orphrey seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and scorch.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		scorch.step(idle)
		guard += 1
		for event in scorch.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened scorch moth takes a hit")


func _test_forty_sixth_nights() -> void:
	print("nights 46 and 47")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[45]["count"]) == 10 and int(Sim.WAVES[45]["interval"]) == 108 and int(Sim.WAVES[45]["shroud_every"]) == 0 and int(Sim.WAVES[45]["rind_every"]) == 0 and int(Sim.WAVES[45]["pitch_every"]) == 0 and int(Sim.WAVES[45]["frost_every"]) == 0 and int(Sim.WAVES[45]["web_every"]) == 0 and int(Sim.WAVES[45]["glass_every"]) == 0 and int(Sim.WAVES[45]["scale_every"]) == 0 and int(Sim.WAVES[45]["mail_every"]) == 0 and int(Sim.WAVES[45]["hide_every"]) == 0 and int(Sim.WAVES[45]["dusk_every"]) == 0 and int(Sim.WAVES[45]["veil_every"]) == 0 and int(Sim.WAVES[45]["pall_every"]) == 0 and int(Sim.WAVES[45]["gloom_every"]) == 0 and int(Sim.WAVES[45]["murk_every"]) == 0 and int(Sim.WAVES[45]["dread_every"]) == 0 and int(Sim.WAVES[45]["woe_every"]) == 0 and int(Sim.WAVES[45]["blight_every"]) == 0 and int(Sim.WAVES[45]["rot_every"]) == 0 and int(Sim.WAVES[45]["mildew_every"]) == 0 and int(Sim.WAVES[45]["rust_every"]) == 0 and int(Sim.WAVES[45]["scab_every"]) == 0 and int(Sim.WAVES[45]["spot_every"]) == 1 and str(Sim.WAVES[45]["name"]) == "Spot", "night 46 is all spot and no other lock")
	_expect(int(Sim.WAVES[46]["count"]) == 16 and int(Sim.WAVES[46]["count"]) == int(Sim.WAVES[44]["count"]) and int(Sim.WAVES[46]["interval"]) == 60 and int(Sim.WAVES[46]["shroud_every"]) == 2 and int(Sim.WAVES[46]["rind_every"]) == 1 and int(Sim.WAVES[46]["pitch_every"]) == 1 and int(Sim.WAVES[46]["frost_every"]) == 1 and int(Sim.WAVES[46]["web_every"]) == 1 and int(Sim.WAVES[46]["glass_every"]) == 1 and int(Sim.WAVES[46]["scale_every"]) == 1 and int(Sim.WAVES[46]["mail_every"]) == 1 and int(Sim.WAVES[46]["hide_every"]) == 1 and int(Sim.WAVES[46]["dusk_every"]) == 1 and int(Sim.WAVES[46]["veil_every"]) == 1 and int(Sim.WAVES[46]["pall_every"]) == 1 and int(Sim.WAVES[46]["gloom_every"]) == 1 and int(Sim.WAVES[46]["murk_every"]) == 1 and int(Sim.WAVES[46]["dread_every"]) == 1 and int(Sim.WAVES[46]["woe_every"]) == 1 and int(Sim.WAVES[46]["blight_every"]) == 1 and int(Sim.WAVES[46]["rot_every"]) == 1 and int(Sim.WAVES[46]["mildew_every"]) == 1 and int(Sim.WAVES[46]["rust_every"]) == 1 and int(Sim.WAVES[46]["scab_every"]) == 1 and int(Sim.WAVES[46]["spot_every"]) == 1 and str(Sim.WAVES[46]["name"]) == "Scorch", "night 47 keeps Blotch's 16 moths and adds spot on every one")
	for i in 45:
		_expect(int(Sim.WAVES[i].get("spot_every", 0)) == 0, "night %d spawns no spot moth" % (i + 1))
	_expect(str(Sim.WAVES[41]["name"]) == "Rust", "night 42 stays Rust")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand", "night 43 stays Brand")
	_expect(str(Sim.WAVES[43]["name"]) == "Scab" and int(Sim.WAVES[43].get("spot_every", 0)) == 0, "night 44 stays Scab and carries no spot")
	_expect(str(Sim.WAVES[44]["name"]) == "Blotch" and int(Sim.WAVES[44].get("spot_every", 0)) == 0, "night 45 stays Blotch and carries no spot")
	for i in 47:
		_expect(int(Sim.WAVES[i].get("scald_every", 0)) == 0, "night %d spawns no scald moth" % (i + 1))
	_expect(str(Sim.WAVES[45]["name"]) == "Spot" and int(Sim.WAVES[45].get("scald_every", 0)) == 0, "night 46 stays Spot and carries no scald")
	_expect(str(Sim.WAVES[46]["name"]) == "Scorch" and int(Sim.WAVES[46].get("scald_every", 0)) == 0, "night 47 stays Scorch and carries no scald")
	var named = Sim.new(1)
	named.wave = 46
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 46 of 81 (Spot) — 0 pests left", "night 46 heading: %s" % named.phase_text())
	named.wave = 47
	_expect(named.phase_text() == "Night 47 of 81 (Scorch) — 0 pests left", "night 47 heading: %s" % named.phase_text())
	_expect(ORPHREY_TILE == Vector2i(3, 9), "the orphrey landed at (3, 9), one tile east of the amice")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_orphrey_command"), 47)
		print("  orphrey seed=%s outcome=%s night=%s hp=%s spot=%s/%s" % [run_seed, held[0], held[1], held[4], held[51], held[50]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 47" % run_seed)
		_expect(int(held[1]) == 47, "seed %s cleared through night 47" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 47 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 184 and int(held[7]) == 184, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 346 and int(held[11]) == 346, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 330 and int(held[13]) == 330, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 314 and int(held[15]) == 314, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 298 and int(held[17]) == 298, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 282 and int(held[19]) == 282, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 266 and int(held[21]) == 266, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 250 and int(held[23]) == 250, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 234 and int(held[25]) == 234, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 218 and int(held[27]) == 218, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 202 and int(held[29]) == 202, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 186 and int(held[31]) == 186, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 170 and int(held[33]) == 170, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 154 and int(held[35]) == 154, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 138 and int(held[37]) == 138, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 122 and int(held[39]) == 122, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 106 and int(held[41]) == 106, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 90 and int(held[43]) == 90, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 74 and int(held[45]) == 74, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 58 and int(held[47]) == 58, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 42 and int(held[49]) == 42, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 26 and int(held[51]) == 26, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 0 and int(held[53]) == 0, "seed %s meets no scald moth before night 48" % run_seed)
		_expect(int(held[8]) == 17 and int(held[9]) == 23, "seed %s spent twenty-three seeds and left the twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _orphrey_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s kept the alb at (1, 9)" % run_seed)
		_expect(layout["amice"] == AMICE_TILE, "seed %s kept the amice at (2, 9)" % run_seed)
		_expect(layout["orphrey"] == ORPHREY_TILE, "seed %s planted the orphrey at (3, 9)" % run_seed)
		_expect(layout["maniple"] == Vector2i(-1, -1), "seed %s left the maniple unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_orphrey_command"))
		print("  no maniple seed=%s outcome=%s night=%s hp=%s scald=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[53], fell[52]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST, "seed %s dies when the orphrey has no maniple" % run_seed)
		_expect(int(fell[1]) == 48, "seed %s dies on the scald night (night %s)" % [run_seed, fell[1]])
		_expect(int(fell[4]) == 0, "seed %s health reached zero on the scald night" % run_seed)
		_expect(int(fell[52]) > 0 and int(fell[53]) == 0, "seed %s left every scald moth unmaniplied (%s spawned, %s killed)" % [run_seed, fell[52], fell[53]])
		_expect(int(fell[50]) == 26 and int(fell[51]) == 26, "seed %s had already orphreyed spot before scald (%s/%s)" % [run_seed, fell[51], fell[50]])
		_expect(int(fell[8]) == 17 and int(fell[9]) == 23, "seed %s still has the twenty-fourth, twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when scald arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_orphrey_command"), 47)
		print("  CORNER_HP seed=%s outcome=%s night=%s hp=%s spot=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[51], missed[50]])
		# (1, 1) still orphreys the gardener, so night 46 is not a sealed death. The other plants stay put. The run stops before scald. Every seed finishes night 47 with every spot moth killed.
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 47, "seed %s with a corner orphrey finishes night 47 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner orphrey finished night 47 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[50]) == int(missed[51]) and int(missed[50]) > 0, "seed %s corner orphrey killed every spot moth (%s/%s)" % [run_seed, missed[51], missed[50]])
		_expect(int(missed[52]) == 0 and int(missed[53]) == 0, "seed %s corner orphrey meets no scald moth before night 48" % run_seed)
		var corner_layout := _corner_orphrey_garden_layout(run_seed)
		_expect(corner_layout["amice"] == AMICE_TILE and corner_layout["orphrey"] == Vector2i(1, 1), "seed %s kept the amice at (2, 9) and put the orphrey at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == WIMPLE_TILE and corner_layout["alb"] == ALB_TILE, "seed %s left the shawl, the stole, the mantle, the tippet, the wimple, and the alb where they were" % run_seed)
	var again := _play(42, Callable(self, "_orphrey_command"))
	var replay := _play(42, Callable(self, "_orphrey_command"))
	_expect(str(again) == str(replay), "same seed and orphrey plan replay")


func _orphrey_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_orphrey_command"))


func _corner_orphrey_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_orphrey_command"))


# (4, 9) is open, one tile east of the orphrey. A 432px radius there covers the orphrey and every tile a Sear moth needs all at once. Every existing tower sits inside that radius, including rasp at (9, 5). Maul at (9, 6) sits inside the radius and outside the shared kill intersection.
const MANIPLE_TILE := Vector2i(4, 9)


func _maniple_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE)


func _corner_maniple_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, Vector2i(1, 1))


func _test_scald_rule() -> void:
	print("maniple scald rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.MANIPLE
	at_west.tile = MANIPLE_TILE
	west.step(at_west)
	_expect(west.tile_maniples_scald(3, 9) and west.tile_maniples_scald(2, 9) and west.tile_maniples_scald(1, 9) and west.tile_maniples_scald(1, 8) and west.tile_maniples_scald(1, 7) and west.tile_maniples_scald(1, 6) and west.tile_maniples_scald(1, 5) and west.tile_maniples_scald(2, 6) and west.tile_maniples_scald(7, 5), "a maniple at (4, 9) covers the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_maniples_scald(8, 4) and west.tile_maniples_scald(8, 5) and west.tile_maniples_scald(8, 6) and west.tile_maniples_scald(7, 4) and west.tile_maniples_scald(6, 4) and west.tile_maniples_scald(7, 6) and west.tile_maniples_scald(6, 5) and west.tile_maniples_scald(6, 6) and west.tile_maniples_scald(5, 4) and west.tile_maniples_scald(5, 5) and west.tile_maniples_scald(5, 6) and west.tile_maniples_scald(7, 3) and west.tile_maniples_scald(6, 3) and west.tile_maniples_scald(7, 5), "that maniple covers every tile a Sear moth needs all at once")
	_expect(west.tile_maniples_scald(9, 5) and west.tile_maniples_scald(8, 5) and west.tile_maniples_scald(9, 6) and west.tile_maniples_scald(8, 4) and west.tile_maniples_scald(6, 5) and west.tile_maniples_scald(6, 4) and west.tile_maniples_scald(7, 4) and west.tile_maniples_scald(5, 5) and west.tile_maniples_scald(7, 6) and west.tile_maniples_scald(8, 6) and west.tile_maniples_scald(6, 6) and west.tile_maniples_scald(5, 6) and west.tile_maniples_scald(4, 6) and west.tile_maniples_scald(3, 6) and west.tile_maniples_scald(7, 5) and west.tile_maniples_scald(3, 9), "every existing tower sits inside the 432px maniple, including rasp at (9, 5)")
	_expect(not west.tile_lit(4, 9) and not west.tile_orphreys_spot(4, 9) and not west.tile_amices_scab(4, 9), "a lone maniple does not light, orphrey spot, or amice scab")
	var maniple_plant = west.plant_of_kind(Catalog.MANIPLE)
	_expect(maniple_plant != null and maniple_plant.maniples_scald and not maniple_plant.casts_light and not maniple_plant.orphreys_spot and not maniple_plant.amices_scab and int(maniple_plant.damage) == 2 and int(maniple_plant.fire_ticks) == 114 and is_equal_approx(float(maniple_plant.light_radius), 432.0) and is_equal_approx(float(maniple_plant.weapon_range), 12.0) and is_equal_approx(float(maniple_plant.projectile_speed), 60.0) and is_equal_approx(float(maniple_plant.splash_radius), 0.0) and int(maniple_plant.slow_ticks) == 0, "the maniple maniples scald, deals 2, fires every 114 ticks, and has a 432px radius, a 12px range, and a 60px shot")

	var wick_and_maniple = Sim.new(12)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_maniple.step(sow_wick)
	var sow_with = Sim.Command.new()
	sow_with.plant_kind = Catalog.MANIPLE
	sow_with.tile = MANIPLE_TILE
	wick_and_maniple.step(sow_with)
	_expect(wick_and_maniple.tile_maniples_scald(9, 6) and not wick_and_maniple.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the maniple and outside the shared kill intersection")

	var orphrey_only = Sim.new(13)
	var sow_orphrey_only = Sim.Command.new()
	sow_orphrey_only.plant_kind = Catalog.ORPHREY
	sow_orphrey_only.tile = ORPHREY_TILE
	orphrey_only.step(sow_orphrey_only)
	_expect(orphrey_only.tile_orphreys_spot(3, 9) and not orphrey_only.tile_maniples_scald(3, 9), "an orphrey does not maniple scald")

	var corner = Sim.new(14)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.MANIPLE
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_maniples_scald(7, 5), "a maniple at (1, 1) reaches the gardener")
	_expect(corner.tile_maniples_scald(9, 5) and corner.tile_maniples_scald(9, 6), "a maniple at (1, 1) covers rasp and maul")

	var idle = Sim.Command.new()
	var lamp = Sim.new(5)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_scald = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_scald.hidden, "ordinary light does not reveal a scald moth")

	var only = Sim.new(6)
	var sow_maniple = Sim.Command.new()
	sow_maniple.plant_kind = Catalog.MANIPLE
	sow_maniple.tile = MANIPLE_TILE
	only.step(sow_maniple)
	var sealed_spot = only.spawn_pest(only.tile_center(4, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var opened_scald = only.spawn_pest(only.tile_center(4, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var both = only.spawn_pest(only.tile_center(4, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	_expect(only.tile_maniples_scald(4, 9) and not only.tile_lit(4, 9) and not only.tile_orphreys_spot(4, 9), "maniple marks the tile without lighting it or orphreying spot")
	_expect(sealed_spot.hidden, "a maniple does not reveal a spot moth")
	_expect(not opened_scald.hidden, "a maniple reveals a scald moth on its tile")
	_expect(both.hidden, "scald plus spot stays closed until the orphrey is open too")
	var scald_hit := false
	var spot_hurt := false
	var guard := 0
	while guard < 280 and only.outcome == Sim.OUTCOME_RUNNING and not scald_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_scald.id):
				scald_hit = true
			if int(event["pest_id"]) == int(sealed_spot.id):
				spot_hurt = true
	var spot_left = only.pest_by_id(int(sealed_spot.id))
	_expect(scald_hit, "the revealed scald moth takes a hit")
	_expect(not spot_hurt and spot_left != null and int(spot_left.hp) == Sim.PEST_HP, "shots do not hurt a spot moth standing in a maniple")

	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.ORPHREY
	sow_block.tile = ORPHREY_TILE
	blocked.step(sow_block)
	var hidden_scald = blocked.spawn_pest(blocked.tile_center(3, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_orphreys_spot(3, 9) and hidden_scald.hidden, "an orphrey opens spot and leaves scald sealed")
	var scald_id := int(hidden_scald.id)
	var orphrey_scald_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == scald_id:
				orphrey_scald_hit = true
	var scald_now = blocked.pest_by_id(scald_id)
	_expect(not orphrey_scald_hit and scald_now != null and int(scald_now.hp) == Sim.PEST_HP, "an orphrey does not damage a scald moth")

	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the scald moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a scald moth outside a maniple")

	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a scald moth on the gardener stays closed with no maniple")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed scald moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")

	var sear = Sim.new(9)
	sear.seeds = 30
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		sear.step(sow)
	var sealed = sear.spawn_pest(sear.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(sear.tile_orphreys_spot(7, 4) and not sear.tile_maniples_scald(7, 4) and sealed.hidden, "every older lock leaves a scald moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and sear.outcome == Sim.OUTCOME_RUNNING:
		sear.step(idle)
		guard += 1
		for event in sear.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = sear.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a sear moth ignores shots until every lock, including the maniple, is open")
	var sear_maniple = Sim.Command.new()
	sear_maniple.plant_kind = Catalog.MANIPLE
	sear_maniple.tile = MANIPLE_TILE
	sear.step(sear_maniple)
	var opened = sear.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "maniple plus the older locks together reveal a sear moth")
	var outside = sear.spawn_pest(sear.tile_center(14, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a scald moth outside the maniple seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and sear.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		sear.step(idle)
		guard += 1
		for event in sear.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened sear moth takes a hit")


func _test_forty_eighth_nights() -> void:
	print("nights 48 and 49")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[47]["count"]) == 10 and int(Sim.WAVES[47]["interval"]) == 114 and int(Sim.WAVES[47]["shroud_every"]) == 0 and int(Sim.WAVES[47]["rind_every"]) == 0 and int(Sim.WAVES[47]["pitch_every"]) == 0 and int(Sim.WAVES[47]["frost_every"]) == 0 and int(Sim.WAVES[47]["web_every"]) == 0 and int(Sim.WAVES[47]["glass_every"]) == 0 and int(Sim.WAVES[47]["scale_every"]) == 0 and int(Sim.WAVES[47]["mail_every"]) == 0 and int(Sim.WAVES[47]["hide_every"]) == 0 and int(Sim.WAVES[47]["dusk_every"]) == 0 and int(Sim.WAVES[47]["veil_every"]) == 0 and int(Sim.WAVES[47]["pall_every"]) == 0 and int(Sim.WAVES[47]["gloom_every"]) == 0 and int(Sim.WAVES[47]["murk_every"]) == 0 and int(Sim.WAVES[47]["dread_every"]) == 0 and int(Sim.WAVES[47]["woe_every"]) == 0 and int(Sim.WAVES[47]["blight_every"]) == 0 and int(Sim.WAVES[47]["rot_every"]) == 0 and int(Sim.WAVES[47]["mildew_every"]) == 0 and int(Sim.WAVES[47]["rust_every"]) == 0 and int(Sim.WAVES[47]["scab_every"]) == 0 and int(Sim.WAVES[47]["spot_every"]) == 0 and int(Sim.WAVES[47]["scald_every"]) == 1 and str(Sim.WAVES[47]["name"]) == "Scald", "night 48 is all scald and no other lock")
	_expect(int(Sim.WAVES[48]["count"]) == 16 and int(Sim.WAVES[48]["count"]) == int(Sim.WAVES[46]["count"]) and int(Sim.WAVES[48]["interval"]) == 60 and int(Sim.WAVES[48]["shroud_every"]) == 2 and int(Sim.WAVES[48]["rind_every"]) == 1 and int(Sim.WAVES[48]["pitch_every"]) == 1 and int(Sim.WAVES[48]["frost_every"]) == 1 and int(Sim.WAVES[48]["web_every"]) == 1 and int(Sim.WAVES[48]["glass_every"]) == 1 and int(Sim.WAVES[48]["scale_every"]) == 1 and int(Sim.WAVES[48]["mail_every"]) == 1 and int(Sim.WAVES[48]["hide_every"]) == 1 and int(Sim.WAVES[48]["dusk_every"]) == 1 and int(Sim.WAVES[48]["veil_every"]) == 1 and int(Sim.WAVES[48]["pall_every"]) == 1 and int(Sim.WAVES[48]["gloom_every"]) == 1 and int(Sim.WAVES[48]["murk_every"]) == 1 and int(Sim.WAVES[48]["dread_every"]) == 1 and int(Sim.WAVES[48]["woe_every"]) == 1 and int(Sim.WAVES[48]["blight_every"]) == 1 and int(Sim.WAVES[48]["rot_every"]) == 1 and int(Sim.WAVES[48]["mildew_every"]) == 1 and int(Sim.WAVES[48]["rust_every"]) == 1 and int(Sim.WAVES[48]["scab_every"]) == 1 and int(Sim.WAVES[48]["spot_every"]) == 1 and int(Sim.WAVES[48]["scald_every"]) == 1 and str(Sim.WAVES[48]["name"]) == "Sear", "night 49 keeps Scorch's 16 moths and adds scald on every one")
	for i in 47:
		_expect(int(Sim.WAVES[i].get("scald_every", 0)) == 0, "night %d spawns no scald moth" % (i + 1))
	_expect(str(Sim.WAVES[45]["name"]) == "Spot" and int(Sim.WAVES[45].get("scald_every", 0)) == 0, "night 46 stays Spot and carries no scald")
	_expect(str(Sim.WAVES[46]["name"]) == "Scorch" and int(Sim.WAVES[46].get("scald_every", 0)) == 0, "night 47 stays Scorch and carries no scald")
	for i in 49:
		_expect(int(Sim.WAVES[i].get("blister_every", 0)) == 0, "night %d spawns no blister moth" % (i + 1))
	_expect(str(Sim.WAVES[47]["name"]) == "Scald" and int(Sim.WAVES[47].get("blister_every", 0)) == 0, "night 48 stays Scald and carries no blister")
	_expect(str(Sim.WAVES[48]["name"]) == "Sear" and int(Sim.WAVES[48].get("blister_every", 0)) == 0 and int(Sim.WAVES[48]["scald_every"]) == 1 and int(Sim.WAVES[48]["count"]) == 16, "night 49 stays Sear, keeps scald, count 16, and carries no blister")
	var named = Sim.new(1)
	named.wave = 48
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 48 of 81 (Scald) — 0 pests left", "night 48 heading: %s" % named.phase_text())
	named.wave = 49
	_expect(named.phase_text() == "Night 49 of 81 (Sear) — 0 pests left", "night 49 heading: %s" % named.phase_text())
	_expect(MANIPLE_TILE == Vector2i(4, 9), "the maniple landed at (4, 9), one tile east of the orphrey")

	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_maniple_command"), 49)
		print("  maniple seed=%s outcome=%s night=%s hp=%s scald=%s/%s blister=%s/%s" % [run_seed, held[0], held[1], held[4], held[53], held[52], held[55], held[54]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 49 with the maniple at (4, 9)" % run_seed)
		_expect(int(held[1]) == 49, "seed %s stopped on night 49" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 49 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 192 and int(held[7]) == 192, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 362 and int(held[11]) == 362, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 346 and int(held[13]) == 346, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 330 and int(held[15]) == 330, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 314 and int(held[17]) == 314, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 298 and int(held[19]) == 298, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 282 and int(held[21]) == 282, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 266 and int(held[23]) == 266, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 250 and int(held[25]) == 250, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 234 and int(held[27]) == 234, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 218 and int(held[29]) == 218, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 202 and int(held[31]) == 202, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 186 and int(held[33]) == 186, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 170 and int(held[35]) == 170, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 154 and int(held[37]) == 154, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 138 and int(held[39]) == 138, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 122 and int(held[41]) == 122, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 106 and int(held[43]) == 106, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 90 and int(held[45]) == 90, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 74 and int(held[47]) == 74, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 58 and int(held[49]) == 58, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 42 and int(held[51]) == 42, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 26 and int(held[53]) == 26, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 0 and int(held[55]) == 0, "seed %s spawned no blister through night 49" % run_seed)
		_expect(int(held[8]) == 16 and int(held[9]) == 24, "seed %s spent twenty-four seeds and left the twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _maniple_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s kept the alb at (1, 9)" % run_seed)
		_expect(layout["amice"] == AMICE_TILE, "seed %s kept the amice at (2, 9)" % run_seed)
		_expect(layout["orphrey"] == ORPHREY_TILE, "seed %s kept the orphrey at (3, 9)" % run_seed)
		_expect(layout["maniple"] == MANIPLE_TILE, "seed %s planted the maniple at (4, 9)" % run_seed)
		_expect(layout["chasuble"] == Vector2i(-1, -1), "seed %s left the chasuble unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_maniple_command"))
		print("  NO_CHASUBLE seed=%s outcome=%s night=%s hp=%s blister=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[55], fell[54]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 50, "seed %s dies on night 50 without a chasuble (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 50 death leaves no health" % run_seed)
		_expect(int(fell[54]) > 0 and int(fell[55]) == 0, "seed %s night 50 death kills no blister moth (%s/%s)" % [run_seed, fell[55], fell[54]])
		_expect(int(fell[52]) == 26 and int(fell[53]) == 26, "seed %s still manipled every scald moth before the blister night (%s/%s)" % [run_seed, fell[53], fell[52]])
		_expect(int(fell[8]) == 16 and int(fell[9]) == 24, "seed %s still has the twenty-fifth, twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when blister arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_maniple_command"), 49)
		print("  CORNER_HP seed=%s outcome=%s night=%s hp=%s scald=%s/%s blister=%s" % [run_seed, missed[0], missed[1], missed[4], missed[53], missed[52], missed[54]])
		# (1, 1) still maniples the gardener, so night 48 is not a sealed death. The other plants stay put. Every seed finishes night 49 with every scald moth killed and no blister spawned.
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 49, "seed %s with a corner maniple is still planting after night 49 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner maniple finished night 49 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[52]) == int(missed[53]) and int(missed[52]) > 0, "seed %s corner maniple killed every scald moth (%s/%s)" % [run_seed, missed[53], missed[52]])
		_expect(int(missed[54]) == 0, "seed %s corner maniple spawned no blister through night 49" % run_seed)
		var corner_layout := _corner_maniple_garden_layout(run_seed)
		_expect(corner_layout["orphrey"] == ORPHREY_TILE and corner_layout["maniple"] == Vector2i(1, 1), "seed %s kept the orphrey at (3, 9) and put the maniple at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == WIMPLE_TILE and corner_layout["alb"] == ALB_TILE and corner_layout["amice"] == AMICE_TILE, "seed %s left the shawl, the stole, the mantle, the tippet, the wimple, the alb, and the amice where they were" % run_seed)
	var again := _play(42, Callable(self, "_maniple_command"))
	var replay := _play(42, Callable(self, "_maniple_command"))
	_expect(str(again) == str(replay), "same seed and maniple plan replay")


func _maniple_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_maniple_command"))


func _corner_maniple_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_maniple_command"))



# (5, 9) is open, one tile east of the maniple. A 448px radius there covers the maniple and every tile a Weal moth needs all at once. Every existing tower sits inside that radius, including the maniple at (4, 9) and rasp at (9, 5). Maul at (9, 6) sits inside the radius and outside the shared kill intersection.
const CHASUBLE_TILE := Vector2i(5, 9)


func _chasuble_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE)


func _corner_chasuble_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, Vector2i(1, 1))


func _test_blister_rule() -> void:
	print("chasuble blister rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.CHASUBLE
	at_west.tile = CHASUBLE_TILE
	west.step(at_west)
	_expect(west.tile_chasubles_blister(4, 9) and west.tile_chasubles_blister(3, 9) and west.tile_chasubles_blister(2, 9) and west.tile_chasubles_blister(1, 9) and west.tile_chasubles_blister(1, 8) and west.tile_chasubles_blister(1, 7) and west.tile_chasubles_blister(1, 6) and west.tile_chasubles_blister(1, 5) and west.tile_chasubles_blister(2, 6) and west.tile_chasubles_blister(7, 5), "a chasuble at (5, 9) covers the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_chasubles_blister(8, 4) and west.tile_chasubles_blister(8, 5) and west.tile_chasubles_blister(8, 6) and west.tile_chasubles_blister(7, 4) and west.tile_chasubles_blister(6, 4) and west.tile_chasubles_blister(7, 6) and west.tile_chasubles_blister(6, 5) and west.tile_chasubles_blister(6, 6) and west.tile_chasubles_blister(5, 4) and west.tile_chasubles_blister(5, 5) and west.tile_chasubles_blister(5, 6) and west.tile_chasubles_blister(7, 3) and west.tile_chasubles_blister(6, 3) and west.tile_chasubles_blister(7, 5), "that chasuble covers every tile a Weal moth needs all at once")
	_expect(west.tile_chasubles_blister(9, 5) and west.tile_chasubles_blister(8, 5) and west.tile_chasubles_blister(9, 6) and west.tile_chasubles_blister(8, 4) and west.tile_chasubles_blister(6, 5) and west.tile_chasubles_blister(6, 4) and west.tile_chasubles_blister(7, 4) and west.tile_chasubles_blister(5, 5) and west.tile_chasubles_blister(7, 6) and west.tile_chasubles_blister(8, 6) and west.tile_chasubles_blister(6, 6) and west.tile_chasubles_blister(5, 6) and west.tile_chasubles_blister(4, 6) and west.tile_chasubles_blister(3, 6) and west.tile_chasubles_blister(7, 5) and west.tile_chasubles_blister(4, 9) and west.tile_chasubles_blister(3, 9), "every existing tower sits inside the 448px chasuble, including the maniple at (4, 9) and rasp at (9, 5)")
	var chasuble_plant = west.plant_of_kind(Catalog.CHASUBLE)
	_expect(chasuble_plant != null and chasuble_plant.chasubles_blister and not chasuble_plant.casts_light and not chasuble_plant.maniples_scald and not chasuble_plant.orphreys_spot and int(chasuble_plant.damage) == 2 and int(chasuble_plant.fire_ticks) == 120 and is_equal_approx(float(chasuble_plant.light_radius), 448.0) and is_equal_approx(float(chasuble_plant.weapon_range), 12.0) and is_equal_approx(float(chasuble_plant.projectile_speed), 40.0) and is_equal_approx(float(chasuble_plant.splash_radius), 0.0) and int(chasuble_plant.slow_ticks) == 0, "the chasuble chasubles blister, deals 2, fires every 120 ticks, and has a 448px radius, a 12px range, and a 40px shot")
	_expect(not west.tile_lit(5, 9) and not west.tile_maniples_scald(5, 9) and not west.tile_orphreys_spot(5, 9), "a lone chasuble does not light, maniple scald, or orphrey spot")
	var wick_and_chasuble = Sim.new(5)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_chasuble.step(sow_wick)
	var sow_chasuble = Sim.Command.new()
	sow_chasuble.plant_kind = Catalog.CHASUBLE
	sow_chasuble.tile = CHASUBLE_TILE
	wick_and_chasuble.step(sow_chasuble)
	_expect(wick_and_chasuble.tile_chasubles_blister(9, 6) and not wick_and_chasuble.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the chasuble and outside the shared kill intersection")
	var maniple_only = Sim.new(6)
	var sow_maniple_only = Sim.Command.new()
	sow_maniple_only.plant_kind = Catalog.MANIPLE
	sow_maniple_only.tile = MANIPLE_TILE
	maniple_only.step(sow_maniple_only)
	_expect(maniple_only.tile_maniples_scald(4, 9) and not maniple_only.tile_chasubles_blister(4, 9), "a maniple does not chasuble blister")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.CHASUBLE
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_chasubles_blister(7, 5), "a chasuble at (1, 1) reaches the gardener")
	_expect(corner.tile_chasubles_blister(9, 5) and corner.tile_chasubles_blister(9, 6), "a chasuble at (1, 1) covers rasp and maul")
	var idle = Sim.Command.new()
	var lamp = Sim.new(2)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_blister = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_blister.hidden, "ordinary light does not reveal a blister moth")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.CHASUBLE
	sow_only.tile = CHASUBLE_TILE
	only.step(sow_only)
	var sealed_scald = only.spawn_pest(only.tile_center(5, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_blister = only.spawn_pest(only.tile_center(5, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(5, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false)
	_expect(only.tile_chasubles_blister(5, 9) and not only.tile_lit(5, 9) and not only.tile_maniples_scald(5, 9), "chasuble marks the tile without lighting it or manipling scald")
	_expect(sealed_scald.hidden, "blister plus scald stays closed until the maniple is open too")
	_expect(not opened_blister.hidden, "a chasuble reveals a blister moth on its tile")
	_expect(sealed_spot.hidden, "a chasuble does not reveal a spot moth")
	var blister_hit := false
	var scald_hurt := false
	var guard := 0
	while guard < 400 and only.outcome == Sim.OUTCOME_RUNNING and not blister_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_blister.id):
				blister_hit = true
			if int(event["pest_id"]) == int(sealed_scald.id):
				scald_hurt = true
	var scald_left = only.pest_by_id(int(sealed_scald.id))
	_expect(blister_hit, "the revealed blister moth takes a hit")
	_expect(not scald_hurt and scald_left != null and int(scald_left.hp) == Sim.PEST_HP, "shots do not hurt a scald moth standing in a chasuble")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.MANIPLE
	sow_block.tile = MANIPLE_TILE
	blocked.step(sow_block)
	var hidden_blister = blocked.spawn_pest(blocked.tile_center(4, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_maniples_scald(4, 9) and hidden_blister.hidden, "a maniple opens scald and leaves blister sealed")
	var blister_id := int(hidden_blister.id)
	var maniple_blister_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == blister_id:
				maniple_blister_hit = true
	var blister_now = blocked.pest_by_id(blister_id)
	_expect(not maniple_blister_hit and blister_now != null and int(blister_now.hp) == Sim.PEST_HP, "a maniple does not damage a blister moth")
	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the blister moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a blister moth outside a chasuble")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a blister moth on the gardener stays closed with no chasuble")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed blister moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var weal_sim = Sim.new(9)
	weal_sim.seeds = 30
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		weal_sim.step(sow)
	var sealed = weal_sim.spawn_pest(weal_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(weal_sim.tile_maniples_scald(7, 4) and not weal_sim.tile_chasubles_blister(7, 4) and sealed.hidden, "every older lock leaves a blister moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and weal_sim.outcome == Sim.OUTCOME_RUNNING:
		weal_sim.step(idle)
		guard += 1
		for event in weal_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = weal_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a weal moth ignores shots until every lock, including the chasuble, is open")
	var open_chasuble = Sim.Command.new()
	open_chasuble.plant_kind = Catalog.CHASUBLE
	open_chasuble.tile = CHASUBLE_TILE
	weal_sim.step(open_chasuble)
	var opened = weal_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "chasuble plus the older locks together reveal a weal moth")
	var outside = weal_sim.spawn_pest(weal_sim.tile_center(14, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a blister moth outside the chasuble seals again")
	var opened_hit := false
	guard = 0
	while guard < 80 and weal_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		weal_sim.step(idle)
		guard += 1
		for event in weal_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened weal moth takes a hit")


func _test_fiftieth_nights() -> void:
	print("nights 50 and 51")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[49]["count"]) == 10 and int(Sim.WAVES[49]["interval"]) == 120 and int(Sim.WAVES[49]["shroud_every"]) == 0 and int(Sim.WAVES[49]["scab_every"]) == 0 and int(Sim.WAVES[49]["spot_every"]) == 0 and int(Sim.WAVES[49]["scald_every"]) == 0 and int(Sim.WAVES[49]["blister_every"]) == 1 and str(Sim.WAVES[49]["name"]) == "Blister", "night 50 is all blister and no other lock")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[49][key]) == 0, "night 50 drops %s" % key)
	_expect(int(Sim.WAVES[50]["count"]) == 16 and int(Sim.WAVES[50]["count"]) == int(Sim.WAVES[48]["count"]) and int(Sim.WAVES[50]["interval"]) == 60 and int(Sim.WAVES[50]["shroud_every"]) == 2 and int(Sim.WAVES[50]["spot_every"]) == 1 and int(Sim.WAVES[50]["scald_every"]) == 1 and int(Sim.WAVES[50]["blister_every"]) == 1 and str(Sim.WAVES[50]["name"]) == "Weal", "night 51 keeps Sear's 16 moths, keeps scald and spot, and adds blister on every one")
	for key in older:
		_expect(int(Sim.WAVES[50][key]) == 1 and int(Sim.WAVES[50][key]) == int(Sim.WAVES[48][key]), "night 51 keeps Sear's %s" % key)
	for i in 49:
		_expect(int(Sim.WAVES[i].get("blister_every", 0)) == 0, "night %d spawns no blister moth" % (i + 1))
	_expect(str(Sim.WAVES[47]["name"]) == "Scald" and int(Sim.WAVES[47].get("blister_every", 0)) == 0, "night 48 stays Scald and carries no blister")
	_expect(str(Sim.WAVES[48]["name"]) == "Sear" and int(Sim.WAVES[48].get("blister_every", 0)) == 0 and int(Sim.WAVES[48]["scald_every"]) == 1 and int(Sim.WAVES[48]["count"]) == 16, "night 49 stays Sear, keeps scald, count 16, and carries no blister")
	for i in 51:
		_expect(int(Sim.WAVES[i].get("char_every", 0)) == 0, "night %d spawns no char moth" % (i + 1))
	_expect(str(Sim.WAVES[49]["name"]) == "Blister" and int(Sim.WAVES[49].get("char_every", 0)) == 0, "night 50 stays Blister and carries no char")
	_expect(str(Sim.WAVES[50]["name"]) == "Weal" and int(Sim.WAVES[50].get("char_every", 0)) == 0 and int(Sim.WAVES[50]["blister_every"]) == 1 and int(Sim.WAVES[50]["count"]) == 16, "night 51 stays Weal, keeps blister, count 16, and carries no char")
	var named = Sim.new(1)
	named.wave = 50
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 50 of 81 (Blister) — 0 pests left", "night 50 heading: %s" % named.phase_text())
	named.wave = 51
	_expect(named.phase_text() == "Night 51 of 81 (Weal) — 0 pests left", "night 51 heading: %s" % named.phase_text())
	_expect(CHASUBLE_TILE == Vector2i(5, 9), "the chasuble landed at (5, 9), one tile east of the maniple")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_chasuble_command"), 51)
		print("  chasuble seed=%s outcome=%s night=%s hp=%s blister=%s/%s char=%s/%s" % [run_seed, held[0], held[1], held[4], held[55], held[54], held[57], held[56]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 51 with the chasuble at (5, 9)" % run_seed)
		_expect(int(held[1]) == 51, "seed %s stopped on night 51" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 51 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 200 and int(held[7]) == 200, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 378 and int(held[11]) == 378, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 362 and int(held[13]) == 362, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 346 and int(held[15]) == 346, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 330 and int(held[17]) == 330, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 314 and int(held[19]) == 314, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 298 and int(held[21]) == 298, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 282 and int(held[23]) == 282, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 266 and int(held[25]) == 266, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 250 and int(held[27]) == 250, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 234 and int(held[29]) == 234, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 218 and int(held[31]) == 218, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 202 and int(held[33]) == 202, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 186 and int(held[35]) == 186, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 170 and int(held[37]) == 170, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 154 and int(held[39]) == 154, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 138 and int(held[41]) == 138, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 122 and int(held[43]) == 122, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 106 and int(held[45]) == 106, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 90 and int(held[47]) == 90, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 74 and int(held[49]) == 74, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 58 and int(held[51]) == 58, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 42 and int(held[53]) == 42, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 26 and int(held[55]) == 26, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 0 and int(held[57]) == 0, "seed %s spawned no char through night 51" % run_seed)
		_expect(int(held[8]) == 15 and int(held[9]) == 25, "seed %s spent twenty-five seeds and left the twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _chasuble_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s kept the alb at (1, 9)" % run_seed)
		_expect(layout["amice"] == AMICE_TILE, "seed %s kept the amice at (2, 9)" % run_seed)
		_expect(layout["orphrey"] == ORPHREY_TILE, "seed %s kept the orphrey at (3, 9)" % run_seed)
		_expect(layout["maniple"] == MANIPLE_TILE, "seed %s kept the maniple at (4, 9)" % run_seed)
		_expect(layout["chasuble"] == CHASUBLE_TILE, "seed %s planted the chasuble at (5, 9)" % run_seed)
		_expect(layout["dalmatic"] == Vector2i(-1, -1), "seed %s left the dalmatic unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_chasuble_command"))
		print("  NO_DALMATIC seed=%s outcome=%s night=%s hp=%s char=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[57], fell[56]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 52, "seed %s dies on night 52 without a dalmatic (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 52 death leaves no health" % run_seed)
		_expect(int(fell[56]) > 0 and int(fell[57]) == 0, "seed %s night 52 death kills no char moth (%s/%s)" % [run_seed, fell[57], fell[56]])
		_expect(int(fell[54]) == 26 and int(fell[55]) == 26, "seed %s still chasubled every blister moth before the char night (%s/%s)" % [run_seed, fell[55], fell[54]])
		_expect(int(fell[8]) == 15 and int(fell[9]) == 25, "seed %s still has the twenty-sixth, twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when char arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_chasuble_command"), 51)
		print("  CORNER_CHASUBLE seed=%s outcome=%s night=%s hp=%s blister=%s/%s char=%s" % [run_seed, missed[0], missed[1], missed[4], missed[55], missed[54], missed[56]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 51, "seed %s with a corner chasuble is still planting after night 51 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner chasuble finished night 51 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[54]) == int(missed[55]) and int(missed[54]) > 0, "seed %s corner chasuble killed every blister moth (%s/%s)" % [run_seed, missed[55], missed[54]])
		_expect(int(missed[56]) == 0, "seed %s corner chasuble spawned no char through night 51" % run_seed)
		var corner_layout := _corner_chasuble_garden_layout(run_seed)
		_expect(corner_layout["maniple"] == MANIPLE_TILE and corner_layout["chasuble"] == Vector2i(1, 1), "seed %s kept the maniple at (4, 9) and put the chasuble at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == WIMPLE_TILE and corner_layout["alb"] == ALB_TILE and corner_layout["amice"] == AMICE_TILE and corner_layout["orphrey"] == ORPHREY_TILE, "seed %s left the shawl, the stole, the mantle, the tippet, the wimple, the alb, the amice, and the orphrey where they were" % run_seed)
	var again := _play(42, Callable(self, "_chasuble_command"))
	var replay := _play(42, Callable(self, "_chasuble_command"))
	_expect(str(again) == str(replay), "same seed and chasuble plan replay")


func _chasuble_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_chasuble_command"))


func _corner_chasuble_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_chasuble_command"))



# (6, 9) is open, one tile east of the chasuble. A 464px radius there covers the chasuble and every tile a Singe moth needs all at once. Every existing tower sits inside that radius, including the chasuble at (5, 9) and rasp at (9, 5). Maul at (9, 6) sits inside the radius and outside the shared kill intersection.
const DALMATIC_TILE := Vector2i(6, 9)


func _dalmatic_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE)


func _corner_dalmatic_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, Vector2i(1, 1))


func _test_char_rule() -> void:
	print("dalmatic char rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.DALMATIC
	at_west.tile = DALMATIC_TILE
	west.step(at_west)
	_expect(west.tile_dalmatics_char(5, 9) and west.tile_dalmatics_char(4, 9) and west.tile_dalmatics_char(3, 9) and west.tile_dalmatics_char(2, 9) and west.tile_dalmatics_char(1, 9) and west.tile_dalmatics_char(1, 8) and west.tile_dalmatics_char(1, 7) and west.tile_dalmatics_char(1, 6) and west.tile_dalmatics_char(1, 5) and west.tile_dalmatics_char(2, 6) and west.tile_dalmatics_char(7, 5), "a dalmatic at (6, 9) covers the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_dalmatics_char(8, 4) and west.tile_dalmatics_char(8, 5) and west.tile_dalmatics_char(8, 6) and west.tile_dalmatics_char(7, 4) and west.tile_dalmatics_char(6, 4) and west.tile_dalmatics_char(7, 6) and west.tile_dalmatics_char(6, 5) and west.tile_dalmatics_char(6, 6) and west.tile_dalmatics_char(5, 4) and west.tile_dalmatics_char(5, 5) and west.tile_dalmatics_char(5, 6) and west.tile_dalmatics_char(7, 3) and west.tile_dalmatics_char(6, 3) and west.tile_dalmatics_char(7, 5), "that dalmatic covers every tile a Singe moth needs all at once")
	_expect(west.tile_dalmatics_char(9, 5) and west.tile_dalmatics_char(8, 5) and west.tile_dalmatics_char(9, 6) and west.tile_dalmatics_char(8, 4) and west.tile_dalmatics_char(6, 5) and west.tile_dalmatics_char(6, 4) and west.tile_dalmatics_char(7, 4) and west.tile_dalmatics_char(5, 5) and west.tile_dalmatics_char(7, 6) and west.tile_dalmatics_char(8, 6) and west.tile_dalmatics_char(6, 6) and west.tile_dalmatics_char(5, 6) and west.tile_dalmatics_char(4, 6) and west.tile_dalmatics_char(3, 6) and west.tile_dalmatics_char(7, 5) and west.tile_dalmatics_char(5, 9) and west.tile_dalmatics_char(4, 9), "every existing tower sits inside the 464px dalmatic, including the chasuble at (5, 9) and rasp at (9, 5)")
	var dalmatic_plant = west.plant_of_kind(Catalog.DALMATIC)
	_expect(dalmatic_plant != null and dalmatic_plant.dalmatics_char and not dalmatic_plant.casts_light and not dalmatic_plant.chasubles_blister and not dalmatic_plant.maniples_scald and int(dalmatic_plant.damage) == 2 and int(dalmatic_plant.fire_ticks) == 126 and is_equal_approx(float(dalmatic_plant.light_radius), 464.0) and is_equal_approx(float(dalmatic_plant.weapon_range), 12.0) and is_equal_approx(float(dalmatic_plant.projectile_speed), 20.0) and is_equal_approx(float(dalmatic_plant.splash_radius), 0.0) and int(dalmatic_plant.slow_ticks) == 0, "the dalmatic dalmatics char, deals 2, fires every 126 ticks, and has a 464px radius, a 12px range, and a 20px shot")
	_expect(not west.tile_lit(6, 9) and not west.tile_chasubles_blister(6, 9) and not west.tile_maniples_scald(6, 9), "a lone dalmatic does not light, chasuble blister, or maniple scald")
	var wick_and_dalmatic = Sim.new(5)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_dalmatic.step(sow_wick)
	var sow_dalmatic = Sim.Command.new()
	sow_dalmatic.plant_kind = Catalog.DALMATIC
	sow_dalmatic.tile = DALMATIC_TILE
	wick_and_dalmatic.step(sow_dalmatic)
	_expect(wick_and_dalmatic.tile_dalmatics_char(9, 6) and not wick_and_dalmatic.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the dalmatic and outside the shared kill intersection")
	var chasuble_only = Sim.new(6)
	var sow_chasuble_only = Sim.Command.new()
	sow_chasuble_only.plant_kind = Catalog.CHASUBLE
	sow_chasuble_only.tile = CHASUBLE_TILE
	chasuble_only.step(sow_chasuble_only)
	_expect(chasuble_only.tile_chasubles_blister(5, 9) and not chasuble_only.tile_dalmatics_char(5, 9), "a chasuble does not dalmatic char")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.DALMATIC
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_dalmatics_char(7, 5), "a dalmatic at (1, 1) reaches the gardener")
	_expect(corner.tile_dalmatics_char(9, 5) and corner.tile_dalmatics_char(9, 6), "a dalmatic at (1, 1) covers rasp and maul")
	var idle = Sim.Command.new()
	var lamp = Sim.new(2)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_char = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_char.hidden, "ordinary light does not reveal a char moth")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.DALMATIC
	sow_only.tile = DALMATIC_TILE
	only.step(sow_only)
	var sealed_blister = only.spawn_pest(only.tile_center(6, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_char = only.spawn_pest(only.tile_center(6, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(6, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false)
	_expect(only.tile_dalmatics_char(6, 9) and not only.tile_lit(6, 9) and not only.tile_chasubles_blister(6, 9), "dalmatic marks the tile without lighting it or chasubling blister")
	_expect(sealed_blister.hidden, "char plus blister stays closed until the chasuble is open too")
	_expect(not opened_char.hidden, "a dalmatic reveals a char moth on its tile")
	_expect(sealed_spot.hidden, "a dalmatic does not reveal a spot moth")
	var char_hit := false
	var blister_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not char_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_char.id):
				char_hit = true
			if int(event["pest_id"]) == int(sealed_blister.id):
				blister_hurt = true
	var blister_left = only.pest_by_id(int(sealed_blister.id))
	_expect(char_hit, "the revealed char moth takes a hit")
	_expect(not blister_hurt and blister_left != null and int(blister_left.hp) == Sim.PEST_HP, "shots do not hurt a blister moth standing in a dalmatic")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.CHASUBLE
	sow_block.tile = CHASUBLE_TILE
	blocked.step(sow_block)
	var hidden_char = blocked.spawn_pest(blocked.tile_center(5, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_chasubles_blister(5, 9) and hidden_char.hidden, "a chasuble opens blister and leaves char sealed")
	var char_id := int(hidden_char.id)
	var chasuble_char_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == char_id:
				chasuble_char_hit = true
	var char_now = blocked.pest_by_id(char_id)
	_expect(not chasuble_char_hit and char_now != null and int(char_now.hp) == Sim.PEST_HP, "a chasuble does not damage a char moth")
	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the char moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a char moth outside a dalmatic")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a char moth on the gardener stays closed with no dalmatic")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed char moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var singe_sim = Sim.new(9)
	singe_sim.seeds = 30
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		singe_sim.step(sow)
	var sealed = singe_sim.spawn_pest(singe_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(singe_sim.tile_chasubles_blister(7, 4) and not singe_sim.tile_dalmatics_char(7, 4) and sealed.hidden, "every older lock leaves a char moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and singe_sim.outcome == Sim.OUTCOME_RUNNING:
		singe_sim.step(idle)
		guard += 1
		for event in singe_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = singe_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a singe moth ignores shots until every lock, including the dalmatic, is open")
	var open_dalmatic = Sim.Command.new()
	open_dalmatic.plant_kind = Catalog.DALMATIC
	open_dalmatic.tile = DALMATIC_TILE
	singe_sim.step(open_dalmatic)
	var opened = singe_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "dalmatic plus the older locks together reveal a singe moth")
	var outside = singe_sim.spawn_pest(singe_sim.tile_center(14, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a char moth outside the dalmatic seals again")
	var opened_hit := false
	guard = 0
	while guard < 120 and singe_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		singe_sim.step(idle)
		guard += 1
		for event in singe_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened singe moth takes a hit")


func _test_fifty_second_nights() -> void:
	print("nights 52 and 53")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[51]["count"]) == 10 and int(Sim.WAVES[51]["interval"]) == 126 and int(Sim.WAVES[51]["shroud_every"]) == 0 and int(Sim.WAVES[51]["scab_every"]) == 0 and int(Sim.WAVES[51]["spot_every"]) == 0 and int(Sim.WAVES[51]["scald_every"]) == 0 and int(Sim.WAVES[51]["blister_every"]) == 0 and int(Sim.WAVES[51]["char_every"]) == 1 and str(Sim.WAVES[51]["name"]) == "Char", "night 52 is all char and no other lock")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[51][key]) == 0, "night 52 drops %s" % key)
	_expect(int(Sim.WAVES[52]["count"]) == 16 and int(Sim.WAVES[52]["count"]) == int(Sim.WAVES[50]["count"]) and int(Sim.WAVES[52]["interval"]) == 60 and int(Sim.WAVES[52]["shroud_every"]) == 2 and int(Sim.WAVES[52]["spot_every"]) == 1 and int(Sim.WAVES[52]["scald_every"]) == 1 and int(Sim.WAVES[52]["blister_every"]) == 1 and int(Sim.WAVES[52]["char_every"]) == 1 and str(Sim.WAVES[52]["name"]) == "Singe", "night 53 keeps Weal's 16 moths, keeps blister and scald, and adds char on every one")
	for key in older:
		_expect(int(Sim.WAVES[52][key]) == 1 and int(Sim.WAVES[52][key]) == int(Sim.WAVES[50][key]), "night 53 keeps Weal's %s" % key)
	for i in 51:
		_expect(int(Sim.WAVES[i].get("char_every", 0)) == 0, "night %d spawns no char moth" % (i + 1))
	_expect(str(Sim.WAVES[49]["name"]) == "Blister" and int(Sim.WAVES[49].get("char_every", 0)) == 0, "night 50 stays Blister and carries no char")
	_expect(str(Sim.WAVES[50]["name"]) == "Weal" and int(Sim.WAVES[50].get("char_every", 0)) == 0 and int(Sim.WAVES[50]["blister_every"]) == 1 and int(Sim.WAVES[50]["count"]) == 16, "night 51 stays Weal, keeps blister, count 16, and carries no char")
	for i in 53:
		_expect(int(Sim.WAVES[i].get("scorch_every", 0)) == 0, "night %d spawns no scorch moth" % (i + 1))
	_expect(str(Sim.WAVES[46]["name"]) == "Scorch" and int(Sim.WAVES[46].get("scorch_every", 0)) == 0, "night 47 stays Scorch and carries no scorch")
	_expect(str(Sim.WAVES[51]["name"]) == "Char" and int(Sim.WAVES[51].get("scorch_every", 0)) == 0, "night 52 stays Char and carries no scorch")
	_expect(str(Sim.WAVES[52]["name"]) == "Singe" and int(Sim.WAVES[52].get("scorch_every", 0)) == 0 and int(Sim.WAVES[52]["char_every"]) == 1 and int(Sim.WAVES[52]["count"]) == 16, "night 53 stays Singe, keeps char, count 16, and carries no scorch")
	var named = Sim.new(1)
	named.wave = 52
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 52 of 81 (Char) — 0 pests left", "night 52 heading: %s" % named.phase_text())
	named.wave = 53
	_expect(named.phase_text() == "Night 53 of 81 (Singe) — 0 pests left", "night 53 heading: %s" % named.phase_text())
	_expect(DALMATIC_TILE == Vector2i(6, 9), "the dalmatic landed at (6, 9), one tile east of the chasuble")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_dalmatic_command"), 53)
		print("  dalmatic seed=%s outcome=%s night=%s hp=%s char=%s/%s scorch=%s/%s" % [run_seed, held[0], held[1], held[4], held[57], held[56], held[59], held[58]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 53 with the dalmatic at (6, 9)" % run_seed)
		_expect(int(held[1]) == 53, "seed %s stopped on night 53" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 53 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 208 and int(held[7]) == 208, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 394 and int(held[11]) == 394, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 378 and int(held[13]) == 378, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 362 and int(held[15]) == 362, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 346 and int(held[17]) == 346, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 330 and int(held[19]) == 330, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 314 and int(held[21]) == 314, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 298 and int(held[23]) == 298, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 282 and int(held[25]) == 282, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 266 and int(held[27]) == 266, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 250 and int(held[29]) == 250, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 234 and int(held[31]) == 234, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 218 and int(held[33]) == 218, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 202 and int(held[35]) == 202, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 186 and int(held[37]) == 186, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 170 and int(held[39]) == 170, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 154 and int(held[41]) == 154, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 138 and int(held[43]) == 138, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 122 and int(held[45]) == 122, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 106 and int(held[47]) == 106, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 90 and int(held[49]) == 90, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 74 and int(held[51]) == 74, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 58 and int(held[53]) == 58, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 42 and int(held[55]) == 42, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 26 and int(held[57]) == 26, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 0 and int(held[59]) == 0, "seed %s spawned no scorch through night 53" % run_seed)
		_expect(int(held[8]) == 14 and int(held[9]) == 26, "seed %s spent twenty-six seeds and left the twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _dalmatic_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s kept the alb at (1, 9)" % run_seed)
		_expect(layout["amice"] == AMICE_TILE, "seed %s kept the amice at (2, 9)" % run_seed)
		_expect(layout["orphrey"] == ORPHREY_TILE, "seed %s kept the orphrey at (3, 9)" % run_seed)
		_expect(layout["maniple"] == MANIPLE_TILE, "seed %s kept the maniple at (4, 9)" % run_seed)
		_expect(layout["chasuble"] == CHASUBLE_TILE, "seed %s kept the chasuble at (5, 9)" % run_seed)
		_expect(layout["dalmatic"] == DALMATIC_TILE, "seed %s planted the dalmatic at (6, 9)" % run_seed)
		_expect(layout["tunicle"] == Vector2i(-1, -1), "seed %s left the tunicle unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_dalmatic_command"))
		print("  NO_TUNICLE seed=%s outcome=%s night=%s hp=%s scorch=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[59], fell[58]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 54, "seed %s dies on night 54 without a tunicle (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 54 death leaves no health" % run_seed)
		_expect(int(fell[58]) > 0 and int(fell[59]) == 0, "seed %s night 54 death kills no scorch moth (%s/%s)" % [run_seed, fell[59], fell[58]])
		_expect(int(fell[56]) == 26 and int(fell[57]) == 26, "seed %s still dalmaticed every char moth before the scorch night (%s/%s)" % [run_seed, fell[57], fell[56]])
		_expect(int(fell[8]) == 14 and int(fell[9]) == 26, "seed %s still has the twenty-seventh, twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when scorch arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_dalmatic_command"), 53)
		print("  CORNER_DALMATIC seed=%s outcome=%s night=%s hp=%s char=%s/%s scorch=%s" % [run_seed, missed[0], missed[1], missed[4], missed[57], missed[56], missed[58]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 53, "seed %s with a corner dalmatic is still planting after night 53 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner dalmatic finished night 53 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[56]) == int(missed[57]) and int(missed[56]) > 0, "seed %s corner dalmatic killed every char moth (%s/%s)" % [run_seed, missed[57], missed[56]])
		_expect(int(missed[58]) == 0, "seed %s corner dalmatic spawned no scorch through night 53" % run_seed)
		var corner_layout := _corner_dalmatic_garden_layout(run_seed)
		_expect(corner_layout["chasuble"] == CHASUBLE_TILE and corner_layout["dalmatic"] == Vector2i(1, 1), "seed %s kept the chasuble at (5, 9) and put the dalmatic at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == WIMPLE_TILE and corner_layout["alb"] == ALB_TILE and corner_layout["amice"] == AMICE_TILE and corner_layout["orphrey"] == ORPHREY_TILE and corner_layout["maniple"] == MANIPLE_TILE, "seed %s left the shawl, the stole, the mantle, the tippet, the wimple, the alb, the amice, the orphrey, and the maniple where they were" % run_seed)
	var again := _play(42, Callable(self, "_dalmatic_command"))
	var replay := _play(42, Callable(self, "_dalmatic_command"))
	_expect(str(again) == str(replay), "same seed and dalmatic plan replay")


func _dalmatic_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_dalmatic_command"))


func _corner_dalmatic_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_dalmatic_command"))



# (7, 9) is open, one tile east of the dalmatic. A 480px radius there covers the dalmatic and every tile a Cinder moth needs all at once. Every existing tower sits inside that radius, including the dalmatic at (6, 9) and rasp at (9, 5). Maul at (9, 6) sits inside the radius and outside the shared kill intersection.
const TUNICLE_TILE := Vector2i(7, 9)


func _tunicle_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE)


func _corner_tunicle_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, Vector2i(1, 1))


func _test_scorch_rule() -> void:
	print("tunicle scorch rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.TUNICLE
	at_west.tile = TUNICLE_TILE
	west.step(at_west)
	_expect(west.tile_tunicles_scorch(6, 9) and west.tile_tunicles_scorch(5, 9) and west.tile_tunicles_scorch(4, 9) and west.tile_tunicles_scorch(3, 9) and west.tile_tunicles_scorch(2, 9) and west.tile_tunicles_scorch(1, 9) and west.tile_tunicles_scorch(1, 8) and west.tile_tunicles_scorch(1, 7) and west.tile_tunicles_scorch(1, 6) and west.tile_tunicles_scorch(1, 5) and west.tile_tunicles_scorch(2, 6) and west.tile_tunicles_scorch(7, 5), "a tunicle at (7, 9) covers the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_tunicles_scorch(8, 4) and west.tile_tunicles_scorch(8, 5) and west.tile_tunicles_scorch(8, 6) and west.tile_tunicles_scorch(7, 4) and west.tile_tunicles_scorch(6, 4) and west.tile_tunicles_scorch(7, 6) and west.tile_tunicles_scorch(6, 5) and west.tile_tunicles_scorch(6, 6) and west.tile_tunicles_scorch(5, 4) and west.tile_tunicles_scorch(5, 5) and west.tile_tunicles_scorch(5, 6) and west.tile_tunicles_scorch(7, 3) and west.tile_tunicles_scorch(6, 3) and west.tile_tunicles_scorch(7, 5), "that tunicle covers every tile a Cinder moth needs all at once")
	_expect(west.tile_tunicles_scorch(9, 5) and west.tile_tunicles_scorch(8, 5) and west.tile_tunicles_scorch(9, 6) and west.tile_tunicles_scorch(8, 4) and west.tile_tunicles_scorch(6, 5) and west.tile_tunicles_scorch(6, 4) and west.tile_tunicles_scorch(7, 4) and west.tile_tunicles_scorch(5, 5) and west.tile_tunicles_scorch(7, 6) and west.tile_tunicles_scorch(8, 6) and west.tile_tunicles_scorch(6, 6) and west.tile_tunicles_scorch(5, 6) and west.tile_tunicles_scorch(4, 6) and west.tile_tunicles_scorch(3, 6) and west.tile_tunicles_scorch(7, 5) and west.tile_tunicles_scorch(6, 9) and west.tile_tunicles_scorch(5, 9), "every existing tower sits inside the 480px tunicle, including the dalmatic at (6, 9) and rasp at (9, 5)")
	var tunicle_plant = west.plant_of_kind(Catalog.TUNICLE)
	_expect(tunicle_plant != null and tunicle_plant.tunicles_scorch and not tunicle_plant.casts_light and not tunicle_plant.dalmatics_char and not tunicle_plant.chasubles_blister and int(tunicle_plant.damage) == 2 and int(tunicle_plant.fire_ticks) == 132 and is_equal_approx(float(tunicle_plant.light_radius), 480.0) and is_equal_approx(float(tunicle_plant.weapon_range), 12.0) and is_equal_approx(float(tunicle_plant.projectile_speed), 10.0) and is_equal_approx(float(tunicle_plant.splash_radius), 0.0) and int(tunicle_plant.slow_ticks) == 0, "the tunicle tunicles scorch, deals 2, fires every 132 ticks, and has a 480px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(7, 9) and not west.tile_dalmatics_char(7, 9) and not west.tile_chasubles_blister(7, 9), "a lone tunicle does not light, dalmatic char, or chasuble blister")
	var wick_and_tunicle = Sim.new(5)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_tunicle.step(sow_wick)
	var sow_tunicle = Sim.Command.new()
	sow_tunicle.plant_kind = Catalog.TUNICLE
	sow_tunicle.tile = TUNICLE_TILE
	wick_and_tunicle.step(sow_tunicle)
	_expect(wick_and_tunicle.tile_tunicles_scorch(9, 6) and not wick_and_tunicle.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the tunicle and outside the shared kill intersection")
	var dalmatic_only = Sim.new(6)
	var sow_dalmatic_only = Sim.Command.new()
	sow_dalmatic_only.plant_kind = Catalog.DALMATIC
	sow_dalmatic_only.tile = DALMATIC_TILE
	dalmatic_only.step(sow_dalmatic_only)
	_expect(dalmatic_only.tile_dalmatics_char(6, 9) and not dalmatic_only.tile_tunicles_scorch(6, 9), "a dalmatic does not tunicle scorch")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.TUNICLE
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_tunicles_scorch(7, 5), "a tunicle at (1, 1) reaches the gardener")
	_expect(corner.tile_tunicles_scorch(9, 5) and corner.tile_tunicles_scorch(9, 6) and corner.tile_tunicles_scorch(6, 9), "a tunicle at (1, 1) covers rasp, maul, and the dalmatic")
	var idle = Sim.Command.new()
	var lamp = Sim.new(2)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_scorch = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_scorch.hidden, "ordinary light does not reveal a scorch moth")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.TUNICLE
	sow_only.tile = TUNICLE_TILE
	only.step(sow_only)
	var sealed_char = only.spawn_pest(only.tile_center(7, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_scorch = only.spawn_pest(only.tile_center(7, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(7, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false)
	_expect(only.tile_tunicles_scorch(7, 9) and not only.tile_lit(7, 9) and not only.tile_dalmatics_char(7, 9), "tunicle marks the tile without lighting it or dalmaticing char")
	_expect(sealed_char.hidden, "scorch plus char stays closed until the dalmatic is open too")
	_expect(not opened_scorch.hidden, "a tunicle reveals a scorch moth on its tile")
	_expect(sealed_spot.hidden, "a tunicle does not reveal a spot moth")
	var scorch_hit := false
	var char_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not scorch_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_scorch.id):
				scorch_hit = true
			if int(event["pest_id"]) == int(sealed_char.id):
				char_hurt = true
	var char_left = only.pest_by_id(int(sealed_char.id))
	_expect(scorch_hit, "the revealed scorch moth takes a hit")
	_expect(not char_hurt and char_left != null and int(char_left.hp) == Sim.PEST_HP, "shots do not hurt a char moth standing in a tunicle")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.DALMATIC
	sow_block.tile = DALMATIC_TILE
	blocked.step(sow_block)
	var hidden_scorch = blocked.spawn_pest(blocked.tile_center(6, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_dalmatics_char(6, 9) and hidden_scorch.hidden, "a dalmatic opens char and leaves scorch sealed")
	var scorch_id := int(hidden_scorch.id)
	var dalmatic_scorch_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == scorch_id:
				dalmatic_scorch_hit = true
	var scorch_now = blocked.pest_by_id(scorch_id)
	_expect(not dalmatic_scorch_hit and scorch_now != null and int(scorch_now.hp) == Sim.PEST_HP, "a dalmatic does not damage a scorch moth")
	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the scorch moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a scorch moth outside a tunicle")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a scorch moth on the gardener stays closed with no tunicle")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed scorch moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var cinder_sim = Sim.new(9)
	cinder_sim.seeds = 30
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		cinder_sim.step(sow)
	var sealed = cinder_sim.spawn_pest(cinder_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(cinder_sim.tile_dalmatics_char(7, 4) and not cinder_sim.tile_tunicles_scorch(7, 4) and sealed.hidden, "every older lock leaves a scorch moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and cinder_sim.outcome == Sim.OUTCOME_RUNNING:
		cinder_sim.step(idle)
		guard += 1
		for event in cinder_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = cinder_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a cinder moth ignores shots until every lock, including the tunicle, is open")
	var open_tunicle = Sim.Command.new()
	open_tunicle.plant_kind = Catalog.TUNICLE
	open_tunicle.tile = TUNICLE_TILE
	cinder_sim.step(open_tunicle)
	var opened = cinder_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "tunicle plus the older locks together reveal a cinder moth")
	var outside = cinder_sim.spawn_pest(cinder_sim.tile_center(14, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a scorch moth outside the tunicle seals again")
	var opened_hit := false
	guard = 0
	while guard < 120 and cinder_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		cinder_sim.step(idle)
		guard += 1
		for event in cinder_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened cinder moth takes a hit")


func _test_fifty_fourth_nights() -> void:
	print("nights 54 and 55")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[53]["count"]) == 10 and int(Sim.WAVES[53]["interval"]) == 132 and int(Sim.WAVES[53]["shroud_every"]) == 0 and int(Sim.WAVES[53]["scab_every"]) == 0 and int(Sim.WAVES[53]["spot_every"]) == 0 and int(Sim.WAVES[53]["scald_every"]) == 0 and int(Sim.WAVES[53]["blister_every"]) == 0 and int(Sim.WAVES[53]["char_every"]) == 0 and int(Sim.WAVES[53]["scorch_every"]) == 1 and str(Sim.WAVES[53]["name"]) == "Scorch", "night 54 is all scorch and no other lock")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[53][key]) == 0, "night 54 drops %s" % key)
	_expect(int(Sim.WAVES[54]["count"]) == 16 and int(Sim.WAVES[54]["count"]) == int(Sim.WAVES[52]["count"]) and int(Sim.WAVES[54]["interval"]) == 60 and int(Sim.WAVES[54]["shroud_every"]) == 2 and int(Sim.WAVES[54]["spot_every"]) == 1 and int(Sim.WAVES[54]["scald_every"]) == 1 and int(Sim.WAVES[54]["blister_every"]) == 1 and int(Sim.WAVES[54]["char_every"]) == 1 and int(Sim.WAVES[54]["scorch_every"]) == 1 and str(Sim.WAVES[54]["name"]) == "Cinder", "night 55 keeps Singe's 16 moths, keeps char and blister, and adds scorch on every one")
	for key in older:
		_expect(int(Sim.WAVES[54][key]) == 1 and int(Sim.WAVES[54][key]) == int(Sim.WAVES[52][key]), "night 55 keeps Singe's %s" % key)
	for i in 53:
		_expect(int(Sim.WAVES[i].get("scorch_every", 0)) == 0, "night %d spawns no scorch moth" % (i + 1))
	for i in 55:
		_expect(int(Sim.WAVES[i].get("sear_every", 0)) == 0, "night %d spawns no sear moth" % (i + 1))
	_expect(str(Sim.WAVES[46]["name"]) == "Scorch" and int(Sim.WAVES[46].get("scorch_every", 0)) == 0, "night 47 stays Scorch and carries no scorch")
	_expect(str(Sim.WAVES[48]["name"]) == "Sear" and int(Sim.WAVES[48].get("sear_every", 0)) == 0, "night 49 stays Sear and carries no sear")
	_expect(str(Sim.WAVES[49]["name"]) == "Blister" and int(Sim.WAVES[49].get("scorch_every", 0)) == 0 and int(Sim.WAVES[49].get("char_every", 0)) == 0, "night 50 stays Blister and carries no scorch")
	_expect(str(Sim.WAVES[53]["name"]) == "Scorch" and int(Sim.WAVES[53]["scorch_every"]) == 1 and int(Sim.WAVES[53].get("sear_every", 0)) == 0, "night 54 stays Scorch, keeps scorch, and carries no sear")
	_expect(str(Sim.WAVES[54]["name"]) == "Cinder" and int(Sim.WAVES[54]["scorch_every"]) == 1 and int(Sim.WAVES[54].get("sear_every", 0)) == 0 and int(Sim.WAVES[54]["count"]) == 16, "night 55 stays Cinder, keeps scorch, count 16, and carries no sear")
	_expect(str(Sim.WAVES[50]["name"]) == "Weal" and int(Sim.WAVES[50].get("char_every", 0)) == 0 and int(Sim.WAVES[50]["blister_every"]) == 1 and int(Sim.WAVES[50]["count"]) == 16, "night 51 stays Weal, keeps blister, count 16, and carries no char")
	_expect(str(Sim.WAVES[51]["name"]) == "Char" and int(Sim.WAVES[51].get("scorch_every", 0)) == 0, "night 52 stays Char and carries no scorch")
	_expect(str(Sim.WAVES[52]["name"]) == "Singe" and int(Sim.WAVES[52].get("scorch_every", 0)) == 0 and int(Sim.WAVES[52]["char_every"]) == 1 and int(Sim.WAVES[52]["count"]) == 16, "night 53 stays Singe, keeps char, count 16, and carries no scorch")
	var named = Sim.new(1)
	named.wave = 54
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 54 of 81 (Scorch) — 0 pests left", "night 54 heading: %s" % named.phase_text())
	named.wave = 55
	_expect(named.phase_text() == "Night 55 of 81 (Cinder) — 0 pests left", "night 55 heading: %s" % named.phase_text())
	_expect(TUNICLE_TILE == Vector2i(7, 9), "the tunicle landed at (7, 9), one tile east of the dalmatic")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_tunicle_command"), 55)
		print("  tunicle seed=%s outcome=%s night=%s hp=%s scorch=%s/%s" % [run_seed, held[0], held[1], held[4], held[59], held[58]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT and int(held[1]) == 55, "seed %s is still planting after night 55 (outcome %s night %s)" % [run_seed, held[0], held[1]])
		_expect(int(held[4]) == 100, "seed %s finished night 55 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 216 and int(held[7]) == 216, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 410 and int(held[11]) == 410, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 394 and int(held[13]) == 394, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 378 and int(held[15]) == 378, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 362 and int(held[17]) == 362, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 346 and int(held[19]) == 346, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 330 and int(held[21]) == 330, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 314 and int(held[23]) == 314, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 298 and int(held[25]) == 298, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 282 and int(held[27]) == 282, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 266 and int(held[29]) == 266, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 250 and int(held[31]) == 250, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 234 and int(held[33]) == 234, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 218 and int(held[35]) == 218, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 202 and int(held[37]) == 202, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 186 and int(held[39]) == 186, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 170 and int(held[41]) == 170, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 154 and int(held[43]) == 154, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 138 and int(held[45]) == 138, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 122 and int(held[47]) == 122, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 106 and int(held[49]) == 106, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 90 and int(held[51]) == 90, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 74 and int(held[53]) == 74, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 58 and int(held[55]) == 58, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 42 and int(held[57]) == 42, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 26 and int(held[59]) == 26, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 0 and int(held[61]) == 0, "seed %s spawned no sear through night 55" % run_seed)
		_expect(int(held[8]) == 13 and int(held[9]) == 27, "seed %s spent twenty-seven seeds and left the twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _tunicle_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["shawl"] == Vector2i(2, 6), "seed %s kept the shawl at (2, 6)" % run_seed)
		_expect(layout["stole"] == STOLE_TILE, "seed %s kept the stole at (1, 5)" % run_seed)
		_expect(layout["mantle"] == MANTLE_TILE, "seed %s kept the mantle at (1, 6)" % run_seed)
		_expect(layout["tippet"] == TIPPET_TILE, "seed %s kept the tippet at (1, 7)" % run_seed)
		_expect(layout["wimple"] == WIMPLE_TILE, "seed %s kept the wimple at (1, 8)" % run_seed)
		_expect(layout["alb"] == ALB_TILE, "seed %s kept the alb at (1, 9)" % run_seed)
		_expect(layout["amice"] == AMICE_TILE, "seed %s kept the amice at (2, 9)" % run_seed)
		_expect(layout["orphrey"] == ORPHREY_TILE, "seed %s kept the orphrey at (3, 9)" % run_seed)
		_expect(layout["maniple"] == MANIPLE_TILE, "seed %s kept the maniple at (4, 9)" % run_seed)
		_expect(layout["chasuble"] == CHASUBLE_TILE, "seed %s kept the chasuble at (5, 9)" % run_seed)
		_expect(layout["dalmatic"] == DALMATIC_TILE, "seed %s kept the dalmatic at (6, 9)" % run_seed)
		_expect(layout["tunicle"] == TUNICLE_TILE, "seed %s planted the tunicle at (7, 9)" % run_seed)
		_expect(layout["rochet"] == Vector2i(-1, -1), "seed %s left the rochet unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_tunicle_command"))
		print("  NO_ROCHET seed=%s outcome=%s night=%s hp=%s sear=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[61], fell[60]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 56, "seed %s dies on night 56 without a rochet (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 56 death leaves no health" % run_seed)
		_expect(int(fell[60]) > 0 and int(fell[61]) == 0, "seed %s night 56 death kills no sear moth (%s/%s)" % [run_seed, fell[61], fell[60]])
		_expect(int(fell[58]) == 26 and int(fell[59]) == 26, "seed %s still tunicled every scorch moth before the sear night (%s/%s)" % [run_seed, fell[59], fell[58]])
		_expect(int(fell[8]) == 13 and int(fell[9]) == 27, "seed %s still has the twenty-eighth, twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when sear arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_tunicle_command"), 55)
		print("  CORNER_TUNICLE seed=%s outcome=%s night=%s hp=%s scorch=%s/%s sear=%s" % [run_seed, missed[0], missed[1], missed[4], missed[59], missed[58], missed[60]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 55, "seed %s with a corner tunicle is still planting after night 55 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner tunicle finished night 55 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[58]) == int(missed[59]) and int(missed[58]) > 0, "seed %s corner tunicle killed every scorch moth (%s/%s)" % [run_seed, missed[59], missed[58]])
		_expect(int(missed[60]) == 0, "seed %s corner tunicle spawned no sear through night 55" % run_seed)
		var corner_layout := _corner_tunicle_garden_layout(run_seed)
		_expect(corner_layout["dalmatic"] == DALMATIC_TILE and corner_layout["tunicle"] == Vector2i(1, 1), "seed %s kept the dalmatic at (6, 9) and put the tunicle at (1, 1)" % run_seed)
		_expect(corner_layout["shawl"] == Vector2i(2, 6) and corner_layout["stole"] == STOLE_TILE and corner_layout["mantle"] == MANTLE_TILE and corner_layout["tippet"] == TIPPET_TILE and corner_layout["wimple"] == WIMPLE_TILE and corner_layout["alb"] == ALB_TILE and corner_layout["amice"] == AMICE_TILE and corner_layout["orphrey"] == ORPHREY_TILE and corner_layout["maniple"] == MANIPLE_TILE and corner_layout["chasuble"] == CHASUBLE_TILE, "seed %s left the shawl, the stole, the mantle, the tippet, the wimple, the alb, the amice, the orphrey, the maniple, and the chasuble where they were" % run_seed)
	var again := _play(42, Callable(self, "_tunicle_command"))
	var replay := _play(42, Callable(self, "_tunicle_command"))
	_expect(str(again) == str(replay), "same seed and tunicle plan replay")


func _tunicle_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_tunicle_command"))


func _corner_tunicle_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_tunicle_command"))


func _rochet_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE)


func _corner_rochet_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, Vector2i(1, 1))


# (8, 9) is open, one tile east of the tunicle. A 496px radius there covers the tunicle and every tile an Ember moth needs all at once.
const ROCHET_TILE := Vector2i(8, 9)


func _test_sear_rule() -> void:
	print("rochet sear rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.ROCHET
	at_west.tile = ROCHET_TILE
	west.step(at_west)
	_expect(west.tile_rochets_sear(7, 9) and west.tile_rochets_sear(6, 9) and west.tile_rochets_sear(5, 9) and west.tile_rochets_sear(4, 9) and west.tile_rochets_sear(3, 9) and west.tile_rochets_sear(2, 9) and west.tile_rochets_sear(1, 9) and west.tile_rochets_sear(1, 8) and west.tile_rochets_sear(1, 7) and west.tile_rochets_sear(1, 6) and west.tile_rochets_sear(1, 5) and west.tile_rochets_sear(2, 6) and west.tile_rochets_sear(7, 5), "a rochet at (8, 9) covers the tunicle, the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_rochets_sear(8, 4) and west.tile_rochets_sear(8, 5) and west.tile_rochets_sear(8, 6) and west.tile_rochets_sear(7, 4) and west.tile_rochets_sear(6, 4) and west.tile_rochets_sear(7, 6) and west.tile_rochets_sear(6, 5) and west.tile_rochets_sear(6, 6) and west.tile_rochets_sear(5, 4) and west.tile_rochets_sear(5, 5) and west.tile_rochets_sear(5, 6) and west.tile_rochets_sear(7, 3) and west.tile_rochets_sear(6, 3) and west.tile_rochets_sear(7, 5), "that rochet covers every tile an Ember moth needs all at once")
	_expect(west.tile_rochets_sear(9, 5) and west.tile_rochets_sear(9, 6) and west.tile_rochets_sear(7, 9) and west.tile_rochets_sear(6, 9), "every existing tower sits inside the 496px rochet, including the tunicle at (7, 9) and rasp at (9, 5)")
	var rochet_plant = west.plant_of_kind(Catalog.ROCHET)
	_expect(rochet_plant != null and rochet_plant.rochets_sear and not rochet_plant.casts_light and not rochet_plant.tunicles_scorch and not rochet_plant.dalmatics_char and int(rochet_plant.damage) == 2 and int(rochet_plant.fire_ticks) == 138 and is_equal_approx(float(rochet_plant.light_radius), 496.0) and is_equal_approx(float(rochet_plant.weapon_range), 12.0) and is_equal_approx(float(rochet_plant.projectile_speed), 10.0) and is_equal_approx(float(rochet_plant.splash_radius), 0.0) and int(rochet_plant.slow_ticks) == 0, "the rochet rochets sear, deals 2, fires every 138 ticks, and has a 496px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(8, 9) and not west.tile_tunicles_scorch(8, 9) and not west.tile_dalmatics_char(8, 9), "a lone rochet does not light, tunicle scorch, or dalmatic char")
	var wick_and_rochet = Sim.new(5)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_rochet.step(sow_wick)
	var sow_rochet = Sim.Command.new()
	sow_rochet.plant_kind = Catalog.ROCHET
	sow_rochet.tile = ROCHET_TILE
	wick_and_rochet.step(sow_rochet)
	_expect(wick_and_rochet.tile_rochets_sear(9, 6) and not wick_and_rochet.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the rochet and outside the shared kill intersection")
	var tunicle_only = Sim.new(6)
	var sow_tunicle_only = Sim.Command.new()
	sow_tunicle_only.plant_kind = Catalog.TUNICLE
	sow_tunicle_only.tile = TUNICLE_TILE
	tunicle_only.step(sow_tunicle_only)
	_expect(tunicle_only.tile_tunicles_scorch(7, 9) and not tunicle_only.tile_rochets_sear(7, 9), "a tunicle does not rochet sear")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.ROCHET
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_rochets_sear(7, 5), "a rochet at (1, 1) reaches the gardener")
	_expect(corner.tile_rochets_sear(9, 5) and corner.tile_rochets_sear(9, 6) and corner.tile_rochets_sear(7, 9), "a rochet at (1, 1) covers rasp, maul, and the tunicle")
	var idle = Sim.Command.new()
	var lamp = Sim.new(2)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_sear = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_sear.hidden, "ordinary light does not reveal a sear moth")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.ROCHET
	sow_only.tile = ROCHET_TILE
	only.step(sow_only)
	var sealed_scorch = only.spawn_pest(only.tile_center(8, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_sear = only.spawn_pest(only.tile_center(8, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(8, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false)
	_expect(only.tile_rochets_sear(8, 9) and not only.tile_lit(8, 9) and not only.tile_tunicles_scorch(8, 9), "rochet marks the tile without lighting it or tunicling scorch")
	_expect(sealed_scorch.hidden, "sear plus scorch stays closed until the tunicle is open too")
	_expect(not opened_sear.hidden, "a rochet reveals a sear moth on its tile")
	_expect(sealed_spot.hidden, "a rochet does not reveal a spot moth")
	var sear_hit := false
	var scorch_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not sear_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_sear.id):
				sear_hit = true
			if int(event["pest_id"]) == int(sealed_scorch.id):
				scorch_hurt = true
	var scorch_left = only.pest_by_id(int(sealed_scorch.id))
	_expect(sear_hit, "the revealed sear moth takes a hit")
	_expect(not scorch_hurt and scorch_left != null and int(scorch_left.hp) == Sim.PEST_HP, "shots do not hurt a scorch moth standing in a rochet")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.TUNICLE
	sow_block.tile = TUNICLE_TILE
	blocked.step(sow_block)
	var hidden_sear = blocked.spawn_pest(blocked.tile_center(7, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_tunicles_scorch(7, 9) and hidden_sear.hidden, "a tunicle opens scorch and leaves sear sealed")
	var sear_id := int(hidden_sear.id)
	var tunicle_sear_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sear_id:
				tunicle_sear_hit = true
	var sear_now = blocked.pest_by_id(sear_id)
	_expect(not tunicle_sear_hit and sear_now != null and int(sear_now.hp) == Sim.PEST_HP, "a tunicle does not damage a sear moth")
	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the sear moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a sear moth outside a rochet")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a sear moth on the gardener stays closed with no rochet")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed sear moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var ember_sim = Sim.new(9)
	ember_sim.seeds = 32
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		ember_sim.step(sow)
	var sealed = ember_sim.spawn_pest(ember_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(ember_sim.tile_tunicles_scorch(7, 4) and not ember_sim.tile_rochets_sear(7, 4) and sealed.hidden, "every older lock leaves a sear moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and ember_sim.outcome == Sim.OUTCOME_RUNNING:
		ember_sim.step(idle)
		guard += 1
		for event in ember_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = ember_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "an ember moth ignores shots until every lock, including the rochet, is open")
	var open_rochet = Sim.Command.new()
	open_rochet.plant_kind = Catalog.ROCHET
	open_rochet.tile = ROCHET_TILE
	ember_sim.step(open_rochet)
	var opened = ember_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "rochet plus the older locks together reveal an ember moth")
	var outside = ember_sim.spawn_pest(ember_sim.tile_center(0, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a sear moth outside the rochet seals again")
	var opened_hit := false
	guard = 0
	while guard < 120 and ember_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		ember_sim.step(idle)
		guard += 1
		for event in ember_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened ember moth takes a hit")


func _test_fifty_sixth_nights() -> void:
	print("nights 56 and 57")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[55]["count"]) == 10 and int(Sim.WAVES[55]["interval"]) == 138 and int(Sim.WAVES[55]["shroud_every"]) == 0 and int(Sim.WAVES[55]["scab_every"]) == 0 and int(Sim.WAVES[55]["spot_every"]) == 0 and int(Sim.WAVES[55]["scald_every"]) == 0 and int(Sim.WAVES[55]["blister_every"]) == 0 and int(Sim.WAVES[55]["char_every"]) == 0 and int(Sim.WAVES[55]["scorch_every"]) == 0 and int(Sim.WAVES[55]["sear_every"]) == 1 and str(Sim.WAVES[55]["name"]) == "Parch", "night 56 is all sear and no other lock, and it is named Parch because Sear is already night 49")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[55][key]) == 0, "night 56 drops %s" % key)
	_expect(int(Sim.WAVES[56]["count"]) == 16 and int(Sim.WAVES[56]["count"]) == int(Sim.WAVES[54]["count"]) and int(Sim.WAVES[56]["interval"]) == 60 and int(Sim.WAVES[56]["shroud_every"]) == 2 and int(Sim.WAVES[56]["spot_every"]) == 1 and int(Sim.WAVES[56]["scald_every"]) == 1 and int(Sim.WAVES[56]["blister_every"]) == 1 and int(Sim.WAVES[56]["char_every"]) == 1 and int(Sim.WAVES[56]["scorch_every"]) == 1 and int(Sim.WAVES[56]["sear_every"]) == 1 and str(Sim.WAVES[56]["name"]) == "Ember", "night 57 keeps Cinder's 16 moths, keeps scorch, char, and blister, and adds sear on every one")
	for key in older:
		_expect(int(Sim.WAVES[56][key]) == 1 and int(Sim.WAVES[56][key]) == int(Sim.WAVES[54][key]), "night 57 keeps Cinder's %s" % key)
	for i in 55:
		_expect(int(Sim.WAVES[i].get("sear_every", 0)) == 0, "night %d spawns no sear moth" % (i + 1))
	for i in 57:
		_expect(int(Sim.WAVES[i].get("singe_every", 0)) == 0, "night %d spawns no singe moth" % (i + 1))
	_expect(str(Sim.WAVES[48]["name"]) == "Sear" and int(Sim.WAVES[48].get("sear_every", 0)) == 0 and int(Sim.WAVES[48]["scald_every"]) == 1, "night 49 stays Sear and carries no sear lock")
	_expect(str(Sim.WAVES[4]["name"]) == "Ash" and int(Sim.WAVES[4].get("singe_every", 0)) == 0, "night 5 stays Ash and carries no singe")
	_expect(str(Sim.WAVES[52]["name"]) == "Singe" and int(Sim.WAVES[52].get("singe_every", 0)) == 0 and int(Sim.WAVES[52]["char_every"]) == 1, "night 53 stays Singe and carries no singe")
	_expect(str(Sim.WAVES[55]["name"]) == "Parch" and int(Sim.WAVES[55]["sear_every"]) == 1 and int(Sim.WAVES[55].get("singe_every", 0)) == 0, "night 56 stays Parch, keeps sear, and carries no singe")
	_expect(str(Sim.WAVES[56]["name"]) == "Ember" and int(Sim.WAVES[56]["sear_every"]) == 1 and int(Sim.WAVES[56].get("singe_every", 0)) == 0 and int(Sim.WAVES[56]["count"]) == 16, "night 57 stays Ember, keeps sear, count 16, and carries no singe")
	_expect(str(Sim.WAVES[54]["name"]) == "Cinder" and int(Sim.WAVES[54]["scorch_every"]) == 1 and int(Sim.WAVES[54].get("sear_every", 0)) == 0 and int(Sim.WAVES[54].get("singe_every", 0)) == 0, "night 55 stays Cinder, with scorch and without sear and without singe")
	_expect(str(Sim.WAVES[53]["name"]) == "Scorch" and int(Sim.WAVES[53]["scorch_every"]) == 1 and int(Sim.WAVES[53].get("sear_every", 0)) == 0, "night 54 stays Scorch and keeps its scorch lock")
	_expect(str(Sim.WAVES[54]["name"]) == "Cinder" and int(Sim.WAVES[54]["scorch_every"]) == 1 and int(Sim.WAVES[54].get("sear_every", 0)) == 0 and int(Sim.WAVES[54]["count"]) == 16, "night 55 stays Cinder, with scorch and without sear")
	var named = Sim.new(1)
	named.wave = 56
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 56 of 81 (Parch) — 0 pests left", "night 56 heading: %s" % named.phase_text())
	named.wave = 57
	_expect(named.phase_text() == "Night 57 of 81 (Ember) — 0 pests left", "night 57 heading: %s" % named.phase_text())
	_expect(ROCHET_TILE == Vector2i(8, 9), "the rochet landed at (8, 9), one tile east of the tunicle")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_rochet_command"), 57)
		print("  rochet seed=%s outcome=%s night=%s hp=%s sear=%s/%s" % [run_seed, held[0], held[1], held[4], held[61], held[60]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT and int(held[1]) == 57, "seed %s is still planting after night 57 (outcome %s night %s)" % [run_seed, held[0], held[1]])
		_expect(int(held[4]) == 100, "seed %s finished night 57 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 224 and int(held[7]) == 224, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 426 and int(held[11]) == 426, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 410 and int(held[13]) == 410, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 394 and int(held[15]) == 394, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 378 and int(held[17]) == 378, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 362 and int(held[19]) == 362, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 346 and int(held[21]) == 346, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 330 and int(held[23]) == 330, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 314 and int(held[25]) == 314, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 298 and int(held[27]) == 298, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 282 and int(held[29]) == 282, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 266 and int(held[31]) == 266, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 250 and int(held[33]) == 250, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 234 and int(held[35]) == 234, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 218 and int(held[37]) == 218, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 202 and int(held[39]) == 202, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 186 and int(held[41]) == 186, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 170 and int(held[43]) == 170, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 154 and int(held[45]) == 154, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 138 and int(held[47]) == 138, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 122 and int(held[49]) == 122, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 106 and int(held[51]) == 106, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 90 and int(held[53]) == 90, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 74 and int(held[55]) == 74, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 58 and int(held[57]) == 58, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 42 and int(held[59]) == 42, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 26 and int(held[61]) == 26, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 0 and int(held[63]) == 0, "seed %s spawned no singe through night 57" % run_seed)
		_expect(int(held[8]) == 12 and int(held[9]) == 28, "seed %s spent twenty-eight seeds and left the twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _rochet_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["dalmatic"] == DALMATIC_TILE, "seed %s kept the dalmatic at (6, 9)" % run_seed)
		_expect(layout["tunicle"] == TUNICLE_TILE, "seed %s kept the tunicle at (7, 9)" % run_seed)
		_expect(layout["rochet"] == ROCHET_TILE, "seed %s planted the rochet at (8, 9)" % run_seed)
		_expect(layout["cope"] == Vector2i(-1, -1), "seed %s left the cope unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_rochet_command"))
		print("  NO_COPE seed=%s outcome=%s night=%s hp=%s singe=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[63], fell[62]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 58, "seed %s dies on night 58 without a cope (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 58 death leaves no health" % run_seed)
		_expect(int(fell[62]) > 0 and int(fell[63]) == 0, "seed %s night 58 death kills no singe moth (%s/%s)" % [run_seed, fell[63], fell[62]])
		_expect(int(fell[60]) == 26 and int(fell[61]) == 26, "seed %s still rocheted every sear moth before the singe night (%s/%s)" % [run_seed, fell[61], fell[60]])
		_expect(int(fell[8]) == 12 and int(fell[9]) == 28, "seed %s still has the twenty-ninth, thirtieth, thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when singe arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_rochet_command"), 57)
		print("  CORNER_ROCHET seed=%s outcome=%s night=%s hp=%s sear=%s/%s singe=%s" % [run_seed, missed[0], missed[1], missed[4], missed[61], missed[60], missed[62]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 57, "seed %s with a corner rochet is still planting after night 57 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner rochet finished night 57 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[60]) == int(missed[61]) and int(missed[60]) > 0, "seed %s corner rochet killed every sear moth (%s/%s)" % [run_seed, missed[61], missed[60]])
		_expect(int(missed[62]) == 0, "seed %s corner rochet spawned no singe through night 57" % run_seed)
		var corner_layout := _corner_rochet_garden_layout(run_seed)
		_expect(corner_layout["tunicle"] == TUNICLE_TILE and corner_layout["rochet"] == Vector2i(1, 1), "seed %s kept the tunicle at (7, 9) and put the rochet at (1, 1)" % run_seed)
		_expect(corner_layout["dalmatic"] == DALMATIC_TILE and corner_layout["chasuble"] == CHASUBLE_TILE and corner_layout["maniple"] == MANIPLE_TILE, "seed %s left the dalmatic, the chasuble, and the maniple where they were" % run_seed)
		_expect(corner_layout["cope"] == Vector2i(-1, -1), "seed %s left the cope unplanted beside the corner rochet" % run_seed)
	var again := _play(42, Callable(self, "_rochet_command"))
	var replay := _play(42, Callable(self, "_rochet_command"))
	_expect(str(again) == str(replay), "same seed and rochet plan replay")


func _rochet_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_rochet_command"))


func _corner_rochet_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_rochet_command"))


func _cope_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE)


func _corner_cope_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, Vector2i(1, 1))


# (9, 9) is open, one tile east of the rochet. A 512px radius there covers the rochet and every tile a Coal moth needs all at once.
const COPE_TILE := Vector2i(9, 9)


func _test_singe_rule() -> void:
	print("cope singe rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.COPE
	at_west.tile = COPE_TILE
	west.step(at_west)
	_expect(west.tile_copes_singe(8, 9) and west.tile_copes_singe(7, 9) and west.tile_copes_singe(6, 9) and west.tile_copes_singe(5, 9) and west.tile_copes_singe(4, 9) and west.tile_copes_singe(3, 9) and west.tile_copes_singe(2, 9) and west.tile_copes_singe(1, 9) and west.tile_copes_singe(1, 8) and west.tile_copes_singe(1, 7) and west.tile_copes_singe(1, 6) and west.tile_copes_singe(1, 5) and west.tile_copes_singe(2, 6) and west.tile_copes_singe(7, 5), "a cope at (9, 9) covers the rochet, the tunicle, the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_copes_singe(8, 4) and west.tile_copes_singe(8, 5) and west.tile_copes_singe(8, 6) and west.tile_copes_singe(7, 4) and west.tile_copes_singe(6, 4) and west.tile_copes_singe(7, 6) and west.tile_copes_singe(6, 5) and west.tile_copes_singe(6, 6) and west.tile_copes_singe(5, 4) and west.tile_copes_singe(5, 5) and west.tile_copes_singe(5, 6) and west.tile_copes_singe(7, 3) and west.tile_copes_singe(6, 3) and west.tile_copes_singe(7, 5), "that cope covers every tile a Coal moth needs all at once")
	_expect(west.tile_copes_singe(9, 5) and west.tile_copes_singe(9, 6) and west.tile_copes_singe(8, 9) and west.tile_copes_singe(7, 9), "every existing tower sits inside the 512px cope, including the rochet at (8, 9) and rasp at (9, 5)")
	var cope_plant = west.plant_of_kind(Catalog.COPE)
	_expect(cope_plant != null and cope_plant.copes_singe and not cope_plant.casts_light and not cope_plant.rochets_sear and not cope_plant.tunicles_scorch and int(cope_plant.damage) == 2 and int(cope_plant.fire_ticks) == 144 and is_equal_approx(float(cope_plant.light_radius), 512.0) and is_equal_approx(float(cope_plant.weapon_range), 12.0) and is_equal_approx(float(cope_plant.projectile_speed), 10.0) and is_equal_approx(float(cope_plant.splash_radius), 0.0) and int(cope_plant.slow_ticks) == 0, "the cope copes singe, deals 2, fires every 144 ticks, and has a 512px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(9, 9) and not west.tile_rochets_sear(9, 9) and not west.tile_tunicles_scorch(9, 9), "a lone cope does not light, rochet sear, or tunicle scorch")
	var wick_and_cope = Sim.new(5)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and_cope.step(sow_wick)
	var sow_cope = Sim.Command.new()
	sow_cope.plant_kind = Catalog.COPE
	sow_cope.tile = COPE_TILE
	wick_and_cope.step(sow_cope)
	_expect(wick_and_cope.tile_copes_singe(9, 6) and not wick_and_cope.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the cope and outside the shared kill intersection")
	var rochet_only = Sim.new(6)
	var sow_rochet_only = Sim.Command.new()
	sow_rochet_only.plant_kind = Catalog.ROCHET
	sow_rochet_only.tile = ROCHET_TILE
	rochet_only.step(sow_rochet_only)
	_expect(rochet_only.tile_rochets_sear(8, 9) and not rochet_only.tile_copes_singe(8, 9), "a rochet does not cope singe")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.COPE
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_copes_singe(7, 5), "a cope at (1, 1) reaches the gardener")
	_expect(corner.tile_copes_singe(9, 5) and corner.tile_copes_singe(9, 6) and corner.tile_copes_singe(8, 9), "a cope at (1, 1) covers rasp, maul, and the rochet")
	var idle = Sim.Command.new()
	var lamp = Sim.new(2)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_singe = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_singe.hidden, "ordinary light does not reveal a singe moth")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.COPE
	sow_only.tile = COPE_TILE
	only.step(sow_only)
	var sealed_sear = only.spawn_pest(only.tile_center(9, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_singe = only.spawn_pest(only.tile_center(9, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(9, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false)
	_expect(only.tile_copes_singe(9, 9) and not only.tile_lit(9, 9) and not only.tile_rochets_sear(9, 9), "cope marks the tile without lighting it or rocheting sear")
	_expect(sealed_sear.hidden, "singe plus sear stays closed until the rochet is open too")
	_expect(not opened_singe.hidden, "a cope reveals a singe moth on its tile")
	_expect(sealed_spot.hidden, "a cope does not reveal a spot moth")
	var singe_hit := false
	var sear_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not singe_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_singe.id):
				singe_hit = true
			if int(event["pest_id"]) == int(sealed_sear.id):
				sear_hurt = true
	var sear_left = only.pest_by_id(int(sealed_sear.id))
	_expect(singe_hit, "the revealed singe moth takes a hit")
	_expect(not sear_hurt and sear_left != null and int(sear_left.hp) == Sim.PEST_HP, "shots do not hurt a sear moth standing in a cope")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.ROCHET
	sow_block.tile = ROCHET_TILE
	blocked.step(sow_block)
	var hidden_singe = blocked.spawn_pest(blocked.tile_center(8, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_rochets_sear(8, 9) and hidden_singe.hidden, "a rochet opens sear and leaves singe sealed")
	var singe_id := int(hidden_singe.id)
	var rochet_singe_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == singe_id:
				rochet_singe_hit = true
	var singe_now = blocked.pest_by_id(singe_id)
	_expect(not rochet_singe_hit and singe_now != null and int(singe_now.hp) == Sim.PEST_HP, "a rochet does not damage a singe moth")
	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the singe moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a singe moth outside a cope")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a singe moth on the gardener stays closed with no cope")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed singe moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var coal_sim = Sim.new(9)
	coal_sim.seeds = 40
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
		[Catalog.ROCHET, ROCHET_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		coal_sim.step(sow)
	var sealed = coal_sim.spawn_pest(coal_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(coal_sim.tile_rochets_sear(7, 4) and not coal_sim.tile_copes_singe(7, 4) and sealed.hidden, "every older lock leaves a singe moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and coal_sim.outcome == Sim.OUTCOME_RUNNING:
		coal_sim.step(idle)
		guard += 1
		for event in coal_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = coal_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a coal moth ignores shots until every lock, including the cope, is open")
	var open_cope = Sim.Command.new()
	open_cope.plant_kind = Catalog.COPE
	open_cope.tile = COPE_TILE
	coal_sim.step(open_cope)
	var opened = coal_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "cope plus the older locks together reveal a coal moth")
	var outside = coal_sim.spawn_pest(coal_sim.tile_center(0, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a singe moth outside the cope seals again")
	var opened_hit := false
	guard = 0
	while guard < 160 and coal_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		coal_sim.step(idle)
		guard += 1
		for event in coal_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened coal moth takes a hit")


func _test_fifty_eighth_nights() -> void:
	print("nights 58 and 59")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[57]["count"]) == 10 and int(Sim.WAVES[57]["interval"]) == 144 and int(Sim.WAVES[57]["shroud_every"]) == 0 and int(Sim.WAVES[57]["scab_every"]) == 0 and int(Sim.WAVES[57]["spot_every"]) == 0 and int(Sim.WAVES[57]["scald_every"]) == 0 and int(Sim.WAVES[57]["blister_every"]) == 0 and int(Sim.WAVES[57]["char_every"]) == 0 and int(Sim.WAVES[57]["scorch_every"]) == 0 and int(Sim.WAVES[57]["sear_every"]) == 0 and int(Sim.WAVES[57]["singe_every"]) == 1 and str(Sim.WAVES[57]["name"]) == "Soot", "night 58 is all singe and no other lock, and it is named Soot because Ash is already night 5")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[57][key]) == 0, "night 58 drops %s" % key)
	_expect(int(Sim.WAVES[58]["count"]) == 16 and int(Sim.WAVES[58]["count"]) == int(Sim.WAVES[56]["count"]) and int(Sim.WAVES[58]["interval"]) == 60 and int(Sim.WAVES[58]["shroud_every"]) == 2 and int(Sim.WAVES[58]["spot_every"]) == 1 and int(Sim.WAVES[58]["scald_every"]) == 1 and int(Sim.WAVES[58]["blister_every"]) == 1 and int(Sim.WAVES[58]["char_every"]) == 1 and int(Sim.WAVES[58]["scorch_every"]) == 1 and int(Sim.WAVES[58]["sear_every"]) == 1 and int(Sim.WAVES[58]["singe_every"]) == 1 and str(Sim.WAVES[58]["name"]) == "Coal", "night 59 keeps Ember's 16 moths, keeps sear, scorch, char, and blister, and adds singe on every one")
	for key in older:
		_expect(int(Sim.WAVES[58][key]) == 1 and int(Sim.WAVES[58][key]) == int(Sim.WAVES[56][key]), "night 59 keeps Ember's %s" % key)
	for i in 57:
		_expect(int(Sim.WAVES[i].get("singe_every", 0)) == 0, "night %d spawns no singe moth" % (i + 1))
	_expect(str(Sim.WAVES[4]["name"]) == "Ash" and int(Sim.WAVES[4].get("singe_every", 0)) == 0, "night 5 stays Ash and carries no singe lock")
	_expect(str(Sim.WAVES[52]["name"]) == "Singe" and int(Sim.WAVES[52].get("singe_every", 0)) == 0 and int(Sim.WAVES[52]["char_every"]) == 1, "night 53 stays Singe and carries no singe lock")
	_expect(str(Sim.WAVES[55]["name"]) == "Parch" and int(Sim.WAVES[55]["sear_every"]) == 1 and int(Sim.WAVES[55].get("singe_every", 0)) == 0, "night 56 stays Parch and keeps sear with no singe")
	_expect(str(Sim.WAVES[56]["name"]) == "Ember" and int(Sim.WAVES[56]["sear_every"]) == 1 and int(Sim.WAVES[56].get("singe_every", 0)) == 0 and int(Sim.WAVES[56]["count"]) == 16, "night 57 stays Ember")
	_expect(str(Sim.WAVES[54]["name"]) == "Cinder" and int(Sim.WAVES[54]["scorch_every"]) == 1 and int(Sim.WAVES[54].get("sear_every", 0)) == 0 and int(Sim.WAVES[54].get("singe_every", 0)) == 0 and int(Sim.WAVES[54]["count"]) == 16, "night 55 stays Cinder, with scorch and without sear and without singe")
	var named = Sim.new(1)
	named.wave = 58
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 58 of 81 (Soot) — 0 pests left", "night 58 heading: %s" % named.phase_text())
	named.wave = 59
	_expect(named.phase_text() == "Night 59 of 81 (Coal) — 0 pests left", "night 59 heading: %s" % named.phase_text())
	_expect(COPE_TILE == Vector2i(9, 9), "the cope landed at (9, 9), one tile east of the rochet")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_cope_command"), 59)
		print("  cope seed=%s outcome=%s night=%s hp=%s singe=%s/%s" % [run_seed, held[0], held[1], held[4], held[63], held[62]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT and int(held[1]) == 59, "seed %s is still planting after night 59 (outcome %s night %s)" % [run_seed, held[0], held[1]])
		_expect(int(held[4]) == 100, "seed %s finished night 59 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 232 and int(held[7]) == 232, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 442 and int(held[11]) == 442, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 426 and int(held[13]) == 426, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 410 and int(held[15]) == 410, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 394 and int(held[17]) == 394, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 378 and int(held[19]) == 378, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 362 and int(held[21]) == 362, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 346 and int(held[23]) == 346, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 330 and int(held[25]) == 330, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 314 and int(held[27]) == 314, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 298 and int(held[29]) == 298, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 282 and int(held[31]) == 282, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 266 and int(held[33]) == 266, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 250 and int(held[35]) == 250, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 234 and int(held[37]) == 234, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 218 and int(held[39]) == 218, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 202 and int(held[41]) == 202, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 186 and int(held[43]) == 186, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 170 and int(held[45]) == 170, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 154 and int(held[47]) == 154, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 138 and int(held[49]) == 138, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 122 and int(held[51]) == 122, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 106 and int(held[53]) == 106, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 90 and int(held[55]) == 90, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 74 and int(held[57]) == 74, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 58 and int(held[59]) == 58, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 42 and int(held[61]) == 42, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 26 and int(held[63]) == 26, "seed %s coped every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 0 and int(held[65]) == 0, "seed %s spawned no brand through night 59" % run_seed)
		_expect(int(held[8]) == 11 and int(held[9]) == 29, "seed %s spent twenty-nine seeds and left the thirtieth thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _cope_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["dalmatic"] == DALMATIC_TILE, "seed %s kept the dalmatic at (6, 9)" % run_seed)
		_expect(layout["tunicle"] == TUNICLE_TILE, "seed %s kept the tunicle at (7, 9)" % run_seed)
		_expect(layout["rochet"] == ROCHET_TILE, "seed %s kept the rochet at (8, 9)" % run_seed)
		_expect(layout["cope"] == COPE_TILE, "seed %s planted the cope at (9, 9)" % run_seed)
		_expect(layout["surplice"] == Vector2i(-1, -1), "seed %s left the surplice unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_cope_command"))
		print("  NO_SURPLICE seed=%s outcome=%s night=%s hp=%s brand=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[65], fell[64]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 60, "seed %s dies on night 60 without a surplice (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 60 death leaves no health" % run_seed)
		_expect(int(fell[64]) > 0 and int(fell[65]) == 0, "seed %s night 60 death kills no brand moth (%s/%s)" % [run_seed, fell[65], fell[64]])
		_expect(int(fell[62]) == 26 and int(fell[63]) == 26, "seed %s still coped every singe moth before the brand night (%s/%s)" % [run_seed, fell[63], fell[62]])
		_expect(int(fell[8]) == 11 and int(fell[9]) == 29, "seed %s still has the thirtieth thirty-first, thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when brand arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_cope_command"), 59)
		print("  CORNER_COPE seed=%s outcome=%s night=%s hp=%s singe=%s/%s brand=%s" % [run_seed, missed[0], missed[1], missed[4], missed[63], missed[62], missed[64]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 59, "seed %s with a corner cope is still planting after night 59 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner cope finished night 59 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[62]) == int(missed[63]) and int(missed[62]) > 0, "seed %s corner cope killed every singe moth (%s/%s)" % [run_seed, missed[63], missed[62]])
		_expect(int(missed[64]) == 0, "seed %s corner cope spawned no brand through night 59" % run_seed)
		var corner_layout := _corner_cope_garden_layout(run_seed)
		_expect(corner_layout["rochet"] == ROCHET_TILE and corner_layout["cope"] == Vector2i(1, 1), "seed %s kept the rochet at (8, 9) and put the cope at (1, 1)" % run_seed)
		_expect(corner_layout["tunicle"] == TUNICLE_TILE and corner_layout["dalmatic"] == DALMATIC_TILE and corner_layout["chasuble"] == CHASUBLE_TILE and corner_layout["maniple"] == MANIPLE_TILE, "seed %s left the tunicle, the dalmatic, the chasuble, and the maniple where they were" % run_seed)
		_expect(corner_layout["surplice"] == Vector2i(-1, -1), "seed %s left the surplice unplanted beside the corner cope" % run_seed)
	var again := _play(42, Callable(self, "_cope_command"))
	var replay := _play(42, Callable(self, "_cope_command"))
	_expect(str(again) == str(replay), "same seed and cope plan replay")


func _cope_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_cope_command"))


func _corner_cope_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_cope_command"))


func _surplice_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE)


func _corner_surplice_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, Vector2i(1, 1))


# (10, 9) is open, one column east of the cope. A 528px radius there covers the cope and every tile a Slag moth needs all at once.
const SURPLICE_TILE := Vector2i(10, 9)


func _test_brand_rule() -> void:
	print("surplice brand rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.SURPLICE
	at_west.tile = SURPLICE_TILE
	west.step(at_west)
	_expect(west.tile_surplices_brand(9, 9) and west.tile_surplices_brand(8, 9) and west.tile_surplices_brand(7, 9) and west.tile_surplices_brand(6, 9) and west.tile_surplices_brand(5, 9) and west.tile_surplices_brand(4, 9) and west.tile_surplices_brand(3, 9) and west.tile_surplices_brand(2, 9) and west.tile_surplices_brand(1, 9) and west.tile_surplices_brand(1, 8) and west.tile_surplices_brand(1, 7) and west.tile_surplices_brand(1, 6) and west.tile_surplices_brand(1, 5) and west.tile_surplices_brand(2, 6) and west.tile_surplices_brand(7, 5), "a surplice at (10, 9) covers the cope, the rochet, the tunicle, the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_surplices_brand(8, 4) and west.tile_surplices_brand(8, 5) and west.tile_surplices_brand(8, 6) and west.tile_surplices_brand(7, 4) and west.tile_surplices_brand(6, 4) and west.tile_surplices_brand(7, 6) and west.tile_surplices_brand(6, 5) and west.tile_surplices_brand(6, 6) and west.tile_surplices_brand(5, 4) and west.tile_surplices_brand(5, 5) and west.tile_surplices_brand(5, 6) and west.tile_surplices_brand(7, 3) and west.tile_surplices_brand(6, 3) and west.tile_surplices_brand(7, 5), "that surplice covers every tile a Slag moth needs all at once")
	_expect(west.tile_surplices_brand(9, 5) and west.tile_surplices_brand(9, 6) and west.tile_surplices_brand(9, 9) and west.tile_surplices_brand(8, 9), "every existing tower sits inside the 528px surplice, including the cope at (9, 9) and rasp at (9, 5)")
	var planted = west.plant_of_kind(Catalog.SURPLICE)
	_expect(planted != null and planted.surplices_brand and not planted.casts_light and not planted.copes_singe and not planted.rochets_sear and int(planted.damage) == 2 and int(planted.fire_ticks) == 150 and is_equal_approx(float(planted.light_radius), 528.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the surplice surplices brand, deals 2, fires every 150 ticks, and has a 528px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(10, 9) and not west.tile_copes_singe(10, 9) and not west.tile_rochets_sear(10, 9), "a lone surplice does not light, cope singe, or rochet sear")
	var wick_and = Sim.new(5)
	var sow_wick = Sim.Command.new()
	sow_wick.plant_kind = Catalog.WICK
	sow_wick.tile = Vector2i(6, 5)
	wick_and.step(sow_wick)
	var sow_surplice = Sim.Command.new()
	sow_surplice.plant_kind = Catalog.SURPLICE
	sow_surplice.tile = SURPLICE_TILE
	wick_and.step(sow_surplice)
	_expect(wick_and.tile_surplices_brand(9, 6) and not wick_and.tile_burns_shroud(9, 6), "maul at (9, 6) is inside the surplice and outside the shared kill intersection")
	var cope_only = Sim.new(6)
	var sow_cope_only = Sim.Command.new()
	sow_cope_only.plant_kind = Catalog.COPE
	sow_cope_only.tile = COPE_TILE
	cope_only.step(sow_cope_only)
	_expect(cope_only.tile_copes_singe(9, 9) and not cope_only.tile_surplices_brand(9, 9), "a cope does not surplice brand")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.SURPLICE
	sow_corner.tile = Vector2i(1, 1)
	corner.step(sow_corner)
	_expect(corner.tile_surplices_brand(7, 5), "a surplice at (1, 1) reaches the gardener")
	_expect(corner.tile_surplices_brand(9, 5) and corner.tile_surplices_brand(9, 6) and corner.tile_surplices_brand(9, 9), "a surplice at (1, 1) covers rasp, maul, and the cope")
	var idle = Sim.Command.new()
	var lamp = Sim.new(2)
	var sow_lamp = Sim.Command.new()
	sow_lamp.plant_kind = Catalog.LANTERN
	sow_lamp.tile = Vector2i(7, 5)
	lamp.step(sow_lamp)
	var lamp_brand = lamp.spawn_pest(lamp.tile_center(7, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(lamp.tile_lit(7, 5) and lamp_brand.hidden, "ordinary light does not reveal a brand moth")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.SURPLICE
	sow_only.tile = SURPLICE_TILE
	only.step(sow_only)
	var sealed_singe = only.spawn_pest(only.tile_center(10, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_brand = only.spawn_pest(only.tile_center(10, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(10, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false)
	_expect(only.tile_surplices_brand(10, 9) and not only.tile_lit(10, 9) and not only.tile_copes_singe(10, 9), "surplice marks the tile without lighting it or coping singe")
	_expect(sealed_singe.hidden, "brand plus singe stays closed until the cope is open too")
	_expect(not opened_brand.hidden, "a surplice reveals a brand moth on its tile")
	_expect(sealed_spot.hidden, "a surplice does not reveal a spot moth")
	var brand_hit := false
	var singe_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not brand_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_brand.id):
				brand_hit = true
			if int(event["pest_id"]) == int(sealed_singe.id):
				singe_hurt = true
	var singe_left = only.pest_by_id(int(sealed_singe.id))
	_expect(brand_hit, "the revealed brand moth takes a hit")
	_expect(not singe_hurt and singe_left != null and int(singe_left.hp) == Sim.PEST_HP, "shots do not hurt a singe moth standing in a surplice")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.COPE
	sow_block.tile = COPE_TILE
	blocked.step(sow_block)
	var hidden_brand = blocked.spawn_pest(blocked.tile_center(9, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_copes_singe(9, 9) and hidden_brand.hidden, "a cope opens singe and leaves brand sealed")
	var brand_id := int(hidden_brand.id)
	var cope_brand_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == brand_id:
				cope_brand_hit = true
	var brand_now = blocked.pest_by_id(brand_id)
	_expect(not cope_brand_hit and brand_now != null and int(brand_now.hp) == Sim.PEST_HP, "a cope does not damage a brand moth")
	var splash = Sim.new(8)
	var sow_gourd = Sim.Command.new()
	sow_gourd.plant_kind = Catalog.GOURD
	sow_gourd.tile = Vector2i(5, 5)
	splash.step(sow_gourd)
	var sow_splash_lamp = Sim.Command.new()
	sow_splash_lamp.plant_kind = Catalog.LANTERN
	sow_splash_lamp.tile = Vector2i(7, 5)
	splash.step(sow_splash_lamp)
	var victim = splash.spawn_pest(splash.tile_center(10, 5))
	var ghost = splash.spawn_pest(splash.tile_center(10, 5), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var ghost_id := int(ghost.id)
	var saw_splash_target := false
	guard = 0
	while guard < 80 and splash.outcome == Sim.OUTCOME_RUNNING and not saw_splash_target:
		splash.step(idle)
		guard += 1
		for event in splash.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == int(victim.id):
				saw_splash_target = true
	var ghost_now = splash.pest_by_id(ghost_id)
	_expect(saw_splash_target, "gourd hit the visible moth beside the brand moth")
	_expect(ghost_now != null and ghost_now.alive and int(ghost_now.hp) == Sim.PEST_HP, "gourd splash does not hurt a brand moth outside a surplice")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a brand moth on the gardener stays closed with no surplice")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed brand moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var slag_sim = Sim.new(9)
	slag_sim.seeds = 40
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
		[Catalog.ROCHET, ROCHET_TILE],
		[Catalog.COPE, COPE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		slag_sim.step(sow)
	var sealed = slag_sim.spawn_pest(slag_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(slag_sim.tile_copes_singe(7, 4) and not slag_sim.tile_surplices_brand(7, 4) and sealed.hidden, "every older lock leaves a brand moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and slag_sim.outcome == Sim.OUTCOME_RUNNING:
		slag_sim.step(idle)
		guard += 1
		for event in slag_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = slag_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a slag moth ignores shots until every lock, including the surplice, is open")
	var open_surplice = Sim.Command.new()
	open_surplice.plant_kind = Catalog.SURPLICE
	open_surplice.tile = SURPLICE_TILE
	slag_sim.step(open_surplice)
	var opened = slag_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "surplice plus the older locks together reveal a slag moth")
	var outside = slag_sim.spawn_pest(slag_sim.tile_center(0, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a brand moth outside the surplice seals again")
	var opened_hit := false
	guard = 0
	while guard < 160 and slag_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		slag_sim.step(idle)
		guard += 1
		for event in slag_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened slag moth takes a hit")


func _test_sixtieth_nights() -> void:
	print("nights 60 and 61")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[59]["count"]) == 10 and int(Sim.WAVES[59]["interval"]) == 150 and int(Sim.WAVES[59]["shroud_every"]) == 0 and int(Sim.WAVES[59]["scab_every"]) == 0 and int(Sim.WAVES[59]["spot_every"]) == 0 and int(Sim.WAVES[59]["scald_every"]) == 0 and int(Sim.WAVES[59]["blister_every"]) == 0 and int(Sim.WAVES[59]["char_every"]) == 0 and int(Sim.WAVES[59]["scorch_every"]) == 0 and int(Sim.WAVES[59]["sear_every"]) == 0 and int(Sim.WAVES[59]["singe_every"]) == 0 and int(Sim.WAVES[59]["brand_every"]) == 1 and str(Sim.WAVES[59]["name"]) == "Flake", "night 60 is all brand and no other lock, and it is named Flake")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[59][key]) == 0, "night 60 drops %s" % key)
	_expect(int(Sim.WAVES[60]["count"]) == 16 and int(Sim.WAVES[60]["count"]) == int(Sim.WAVES[58]["count"]) and int(Sim.WAVES[60]["interval"]) == 60 and int(Sim.WAVES[60]["shroud_every"]) == 2 and int(Sim.WAVES[60]["spot_every"]) == 1 and int(Sim.WAVES[60]["scald_every"]) == 1 and int(Sim.WAVES[60]["blister_every"]) == 1 and int(Sim.WAVES[60]["char_every"]) == 1 and int(Sim.WAVES[60]["scorch_every"]) == 1 and int(Sim.WAVES[60]["sear_every"]) == 1 and int(Sim.WAVES[60]["singe_every"]) == 1 and int(Sim.WAVES[60]["brand_every"]) == 1 and str(Sim.WAVES[60]["name"]) == "Slag", "night 61 keeps Coal's 16 moths, keeps sear, scorch, char, blister, and singe, and adds brand on every one")
	for key in older:
		_expect(int(Sim.WAVES[60][key]) == 1 and int(Sim.WAVES[60][key]) == int(Sim.WAVES[58][key]), "night 61 keeps Coal's %s" % key)
	for i in 59:
		_expect(int(Sim.WAVES[i].get("brand_every", 0)) == 0, "night %d spawns no brand moth" % (i + 1))
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0 and int(Sim.WAVES[42]["rust_every"]) == 1, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[28]["name"]) == "Cope" and int(Sim.WAVES[28].get("singe_every", 0)) == 0 and int(Sim.WAVES[28].get("brand_every", 0)) == 0, "night 29 stays Cope and carries no singe")
	_expect(str(Sim.WAVES[52]["name"]) == "Singe" and int(Sim.WAVES[52].get("singe_every", 0)) == 0 and int(Sim.WAVES[52].get("brand_every", 0)) == 0, "night 53 stays Singe and carries no singe lock")
	_expect(str(Sim.WAVES[57]["name"]) == "Soot" and int(Sim.WAVES[57]["count"]) == 10 and int(Sim.WAVES[57]["interval"]) == 144 and int(Sim.WAVES[57]["singe_every"]) == 1 and int(Sim.WAVES[57]["brand_every"]) == 0 and int(Sim.WAVES[57]["sear_every"]) == 0, "night 58 stays Soot: ten singe moths every 144 ticks and no other lock")
	_expect(str(Sim.WAVES[58]["name"]) == "Coal" and int(Sim.WAVES[58]["count"]) == 16 and int(Sim.WAVES[58]["interval"]) == 60 and int(Sim.WAVES[58]["shroud_every"]) == 2 and int(Sim.WAVES[58]["singe_every"]) == 1 and int(Sim.WAVES[58]["brand_every"]) == 0 and int(Sim.WAVES[58]["sear_every"]) == 1, "night 59 stays Coal, keeps singe, and carries no brand")
	_expect(str(Sim.WAVES[55]["name"]) == "Parch" and int(Sim.WAVES[55]["sear_every"]) == 1 and int(Sim.WAVES[55].get("brand_every", 0)) == 0, "night 56 stays Parch and keeps sear")
	_expect(str(Sim.WAVES[56]["name"]) == "Ember" and int(Sim.WAVES[56]["sear_every"]) == 1 and int(Sim.WAVES[56].get("singe_every", 0)) == 0 and int(Sim.WAVES[56]["count"]) == 16, "night 57 stays Ember")
	_expect(str(Sim.WAVES[54]["name"]) == "Cinder" and int(Sim.WAVES[54]["scorch_every"]) == 1 and int(Sim.WAVES[54].get("sear_every", 0)) == 0 and int(Sim.WAVES[54].get("singe_every", 0)) == 0 and int(Sim.WAVES[54].get("brand_every", 0)) == 0, "night 55 stays Cinder, with scorch and without sear and without singe")
	var named = Sim.new(1)
	named.wave = 60
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 60 of 81 (Flake) — 0 pests left", "night 60 heading: %s" % named.phase_text())
	named.wave = 61
	_expect(named.phase_text() == "Night 61 of 81 (Slag) — 0 pests left", "night 61 heading: %s" % named.phase_text())
	_expect(SURPLICE_TILE == Vector2i(10, 9), "the surplice landed at (10, 9), one column east of the cope")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_surplice_command"), 61)
		print("  surplice seed=%s outcome=%s night=%s hp=%s brand=%s/%s" % [run_seed, held[0], held[1], held[4], held[65], held[64]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT and int(held[1]) == 61, "seed %s is still planting after night 61 (outcome %s night %s)" % [run_seed, held[0], held[1]])
		_expect(int(held[4]) == 100, "seed %s finished night 61 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 240 and int(held[7]) == 240, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 458 and int(held[11]) == 458, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 442 and int(held[13]) == 442, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 426 and int(held[15]) == 426, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 410 and int(held[17]) == 410, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 394 and int(held[19]) == 394, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 378 and int(held[21]) == 378, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 362 and int(held[23]) == 362, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 346 and int(held[25]) == 346, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 330 and int(held[27]) == 330, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 314 and int(held[29]) == 314, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 298 and int(held[31]) == 298, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 282 and int(held[33]) == 282, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 266 and int(held[35]) == 266, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 250 and int(held[37]) == 250, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 234 and int(held[39]) == 234, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 218 and int(held[41]) == 218, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 202 and int(held[43]) == 202, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 186 and int(held[45]) == 186, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 170 and int(held[47]) == 170, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 154 and int(held[49]) == 154, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 138 and int(held[51]) == 138, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 122 and int(held[53]) == 122, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 106 and int(held[55]) == 106, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 90 and int(held[57]) == 90, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 74 and int(held[59]) == 74, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 58 and int(held[61]) == 58, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 42 and int(held[63]) == 42, "seed %s coped every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 26 and int(held[65]) == 26, "seed %s surpliced every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 0 and int(held[67]) == 0, "seed %s spawned no scathe through night 61" % run_seed)
		_expect(int(held[8]) == 10 and int(held[9]) == 30, "seed %s spent thirty seeds and left the thirty-first the thirty-second, the thirty-third, and the thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _surplice_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["rochet"] == ROCHET_TILE, "seed %s kept the rochet at (8, 9)" % run_seed)
		_expect(layout["cope"] == COPE_TILE, "seed %s kept the cope at (9, 9)" % run_seed)
		_expect(layout["surplice"] == SURPLICE_TILE, "seed %s planted the surplice at (10, 9)" % run_seed)
		_expect(layout["cotta"] == Vector2i(-1, -1), "seed %s left the cotta unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_surplice_command"))
		print("  NO_COTTA seed=%s outcome=%s night=%s hp=%s scathe=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[67], fell[66]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 62, "seed %s dies on night 62 without a cotta (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 62 death leaves no health" % run_seed)
		_expect(int(fell[66]) > 0 and int(fell[67]) == 0, "seed %s night 62 death kills no scathe moth (%s/%s)" % [run_seed, fell[67], fell[66]])
		_expect(int(fell[64]) == 26 and int(fell[65]) == 26, "seed %s still surpliced every brand moth before the scathe night (%s/%s)" % [run_seed, fell[65], fell[64]])
		_expect(int(fell[8]) == 10 and int(fell[9]) == 30, "seed %s still has the thirty-first thirty-second, thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when scathe arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_surplice_command"), 61)
		print("  CORNER_SURPLICE seed=%s outcome=%s night=%s hp=%s brand=%s/%s scathe=%s" % [run_seed, missed[0], missed[1], missed[4], missed[65], missed[64], missed[66]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 61, "seed %s with a corner surplice is still planting after night 61 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner surplice finished night 61 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[64]) == int(missed[65]) and int(missed[64]) > 0, "seed %s corner surplice killed every brand moth (%s/%s)" % [run_seed, missed[65], missed[64]])
		_expect(int(missed[66]) == 0, "seed %s corner surplice spawned no scathe through night 61" % run_seed)
		var corner_layout := _corner_surplice_garden_layout(run_seed)
		_expect(corner_layout["cope"] == COPE_TILE and corner_layout["surplice"] == Vector2i(1, 1), "seed %s kept the cope at (9, 9) and put the surplice at (1, 1)" % run_seed)
		_expect(corner_layout["rochet"] == ROCHET_TILE and corner_layout["tunicle"] == TUNICLE_TILE and corner_layout["dalmatic"] == DALMATIC_TILE and corner_layout["chasuble"] == CHASUBLE_TILE and corner_layout["maniple"] == MANIPLE_TILE, "seed %s left the rochet, the tunicle, the dalmatic, the chasuble, and the maniple where they were" % run_seed)
		_expect(corner_layout["cotta"] == Vector2i(-1, -1), "seed %s left the cotta unplanted beside the corner surplice" % run_seed)
	var again := _play(42, Callable(self, "_surplice_command"))
	var replay := _play(42, Callable(self, "_surplice_command"))
	_expect(str(again) == str(replay), "same seed and surplice plan replay")


func _surplice_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_surplice_command"))


func _corner_surplice_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_surplice_command"))


func _cotta_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE)


func _corner_cotta_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, Vector2i(2, 2))


# (11, 9) is open, one column east of the surplice. A 544px radius there covers the surplice and every tile a Dross moth needs. (1, 1) misses the surplice tile, so the corner cotta is (2, 2).
const COTTA_TILE := Vector2i(11, 9)


func _test_scathe_rule() -> void:
	print("cotta scathe rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.COTTA
	at_west.tile = COTTA_TILE
	west.step(at_west)
	_expect(west.tile_cottas_scathe(10, 9) and west.tile_cottas_scathe(9, 9) and west.tile_cottas_scathe(8, 9) and west.tile_cottas_scathe(7, 9) and west.tile_cottas_scathe(6, 9) and west.tile_cottas_scathe(5, 9) and west.tile_cottas_scathe(4, 9) and west.tile_cottas_scathe(3, 9) and west.tile_cottas_scathe(2, 9) and west.tile_cottas_scathe(1, 9) and west.tile_cottas_scathe(1, 8) and west.tile_cottas_scathe(1, 7) and west.tile_cottas_scathe(1, 6) and west.tile_cottas_scathe(1, 5) and west.tile_cottas_scathe(2, 6) and west.tile_cottas_scathe(7, 5), "a cotta at (11, 9) covers the surplice, the cope, the rochet, the tunicle, the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_cottas_scathe(8, 4) and west.tile_cottas_scathe(8, 5) and west.tile_cottas_scathe(8, 6) and west.tile_cottas_scathe(7, 4) and west.tile_cottas_scathe(6, 4) and west.tile_cottas_scathe(7, 6) and west.tile_cottas_scathe(6, 5) and west.tile_cottas_scathe(6, 6) and west.tile_cottas_scathe(5, 4) and west.tile_cottas_scathe(5, 5) and west.tile_cottas_scathe(5, 6) and west.tile_cottas_scathe(7, 3) and west.tile_cottas_scathe(6, 3), "that cotta covers every tile a Dross moth needs all at once")
	_expect(west.tile_cottas_scathe(9, 5) and west.tile_cottas_scathe(9, 6) and west.tile_cottas_scathe(10, 9) and west.tile_cottas_scathe(9, 9), "every existing tower sits inside the 544px cotta, including the surplice at (10, 9)")
	var planted = west.plant_of_kind(Catalog.COTTA)
	_expect(planted != null and planted.cottas_scathe and not planted.casts_light and not planted.surplices_brand and not planted.copes_singe and int(planted.damage) == 2 and int(planted.fire_ticks) == 156 and is_equal_approx(float(planted.light_radius), 544.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the cotta cottas scathe, deals 2, fires every 156 ticks, and has a 544px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(11, 9) and not west.tile_surplices_brand(11, 9) and not west.tile_copes_singe(11, 9), "a lone cotta does not light, surplice brand, or cope singe")
	var surplice_only = Sim.new(6)
	var sow_surplice_only = Sim.Command.new()
	sow_surplice_only.plant_kind = Catalog.SURPLICE
	sow_surplice_only.tile = SURPLICE_TILE
	surplice_only.step(sow_surplice_only)
	_expect(surplice_only.tile_surplices_brand(10, 9) and not surplice_only.tile_cottas_scathe(10, 9), "a surplice does not cotta scathe")
	var missed_corner = Sim.new(3)
	var sow_miss = Sim.Command.new()
	sow_miss.plant_kind = Catalog.COTTA
	sow_miss.tile = Vector2i(1, 1)
	missed_corner.step(sow_miss)
	_expect(not missed_corner.tile_cottas_scathe(10, 9), "a cotta at (1, 1) does not reach the surplice")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.COTTA
	sow_corner.tile = Vector2i(2, 2)
	corner.step(sow_corner)
	_expect(corner.tile_cottas_scathe(7, 5) and corner.tile_cottas_scathe(9, 5) and corner.tile_cottas_scathe(9, 6) and corner.tile_cottas_scathe(9, 9) and corner.tile_cottas_scathe(10, 9), "a cotta at (2, 2) covers the gardener, rasp, maul, the cope, and the surplice")
	var idle = Sim.Command.new()
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.COTTA
	sow_only.tile = COTTA_TILE
	only.step(sow_only)
	var sealed_brand = only.spawn_pest(only.tile_center(11, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_scathe = only.spawn_pest(only.tile_center(11, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(11, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false)
	_expect(only.tile_cottas_scathe(11, 9) and not only.tile_lit(11, 9) and not only.tile_surplices_brand(11, 9), "cotta marks the tile without lighting it or surplicing brand")
	_expect(sealed_brand.hidden, "scathe plus brand stays closed until the surplice is open too")
	_expect(not opened_scathe.hidden, "a cotta reveals a scathe moth on its tile")
	_expect(sealed_spot.hidden, "a cotta does not reveal a spot moth")
	var scathe_hit := false
	var brand_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not scathe_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_scathe.id):
				scathe_hit = true
			if int(event["pest_id"]) == int(sealed_brand.id):
				brand_hurt = true
	var brand_left = only.pest_by_id(int(sealed_brand.id))
	_expect(scathe_hit, "the revealed scathe moth takes a hit")
	_expect(not brand_hurt and brand_left != null and int(brand_left.hp) == Sim.PEST_HP, "shots do not hurt a brand moth standing in a cotta")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.SURPLICE
	sow_block.tile = SURPLICE_TILE
	blocked.step(sow_block)
	var hidden_scathe = blocked.spawn_pest(blocked.tile_center(10, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_surplices_brand(10, 9) and hidden_scathe.hidden, "a surplice opens brand and leaves scathe sealed")
	var scathe_id := int(hidden_scathe.id)
	var surplice_scathe_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == scathe_id:
				surplice_scathe_hit = true
	var scathe_now = blocked.pest_by_id(scathe_id)
	_expect(not surplice_scathe_hit and scathe_now != null and int(scathe_now.hp) == Sim.PEST_HP, "a surplice does not damage a scathe moth")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a scathe moth on the gardener stays closed with no cotta")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed scathe moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var dross_sim = Sim.new(9)
	dross_sim.seeds = 41
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
		[Catalog.ROCHET, ROCHET_TILE],
		[Catalog.COPE, COPE_TILE],
		[Catalog.SURPLICE, SURPLICE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		dross_sim.step(sow)
	var sealed = dross_sim.spawn_pest(dross_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(dross_sim.tile_surplices_brand(7, 4) and not dross_sim.tile_cottas_scathe(7, 4) and sealed.hidden, "every older lock leaves a scathe moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and dross_sim.outcome == Sim.OUTCOME_RUNNING:
		dross_sim.step(idle)
		guard += 1
		for event in dross_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = dross_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a dross moth ignores shots until every lock, including the cotta, is open")
	var open_cotta = Sim.Command.new()
	open_cotta.plant_kind = Catalog.COTTA
	open_cotta.tile = COTTA_TILE
	dross_sim.step(open_cotta)
	var opened = dross_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "cotta plus the older locks together reveal a dross moth")
	var outside = dross_sim.spawn_pest(dross_sim.tile_center(0, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a scathe moth outside the cotta seals again")
	var opened_hit := false
	guard = 0
	while guard < 160 and dross_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		dross_sim.step(idle)
		guard += 1
		for event in dross_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened dross moth takes a hit")


func _test_sixty_second_nights() -> void:
	print("nights 62 and 63")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-three nights")
	_expect(int(Sim.WAVES[61]["count"]) == 10 and int(Sim.WAVES[61]["interval"]) == 156 and int(Sim.WAVES[61]["shroud_every"]) == 0 and int(Sim.WAVES[61]["scab_every"]) == 0 and int(Sim.WAVES[61]["spot_every"]) == 0 and int(Sim.WAVES[61]["scald_every"]) == 0 and int(Sim.WAVES[61]["blister_every"]) == 0 and int(Sim.WAVES[61]["char_every"]) == 0 and int(Sim.WAVES[61]["scorch_every"]) == 0 and int(Sim.WAVES[61]["sear_every"]) == 0 and int(Sim.WAVES[61]["singe_every"]) == 0 and int(Sim.WAVES[61]["brand_every"]) == 0 and int(Sim.WAVES[61]["scathe_every"]) == 1 and str(Sim.WAVES[61]["name"]) == "Clinker", "night 62 is all scathe and no other lock, and it is named Clinker")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[61][key]) == 0, "night 62 drops %s" % key)
	_expect(int(Sim.WAVES[62]["count"]) == 16 and int(Sim.WAVES[62]["count"]) == int(Sim.WAVES[60]["count"]) and int(Sim.WAVES[62]["interval"]) == 60 and int(Sim.WAVES[62]["shroud_every"]) == 2 and int(Sim.WAVES[62]["spot_every"]) == 1 and int(Sim.WAVES[62]["scald_every"]) == 1 and int(Sim.WAVES[62]["blister_every"]) == 1 and int(Sim.WAVES[62]["char_every"]) == 1 and int(Sim.WAVES[62]["scorch_every"]) == 1 and int(Sim.WAVES[62]["sear_every"]) == 1 and int(Sim.WAVES[62]["singe_every"]) == 1 and int(Sim.WAVES[62]["brand_every"]) == 1 and int(Sim.WAVES[62]["scathe_every"]) == 1 and str(Sim.WAVES[62]["name"]) == "Dross", "night 63 keeps Slag's 16 moths, keeps brand, singe, sear, scorch, char, and blister, and adds scathe on every one")
	for key in older:
		_expect(int(Sim.WAVES[62][key]) == 1 and int(Sim.WAVES[62][key]) == int(Sim.WAVES[60][key]), "night 63 keeps Slag's %s" % key)
	for i in 61:
		_expect(int(Sim.WAVES[i].get("scathe_every", 0)) == 0, "night %d spawns no scathe moth" % (i + 1))
	_expect(str(Sim.WAVES[59]["name"]) == "Flake" and int(Sim.WAVES[59]["count"]) == 10 and int(Sim.WAVES[59]["interval"]) == 150 and int(Sim.WAVES[59]["brand_every"]) == 1 and int(Sim.WAVES[59]["scathe_every"]) == 0, "night 60 stays Flake: ten brand moths every 150 ticks and no scathe")
	_expect(str(Sim.WAVES[60]["name"]) == "Slag" and int(Sim.WAVES[60]["count"]) == 16 and int(Sim.WAVES[60]["interval"]) == 60 and int(Sim.WAVES[60]["shroud_every"]) == 2 and int(Sim.WAVES[60]["brand_every"]) == 1 and int(Sim.WAVES[60]["scathe_every"]) == 0, "night 61 stays Slag, keeps brand, and carries no scathe")
	_expect(str(Sim.WAVES[57]["name"]) == "Soot" and int(Sim.WAVES[57]["singe_every"]) == 1 and int(Sim.WAVES[57].get("scathe_every", 0)) == 0, "night 58 stays Soot")
	_expect(str(Sim.WAVES[58]["name"]) == "Coal" and int(Sim.WAVES[58]["singe_every"]) == 1 and int(Sim.WAVES[58].get("scathe_every", 0)) == 0 and int(Sim.WAVES[58]["brand_every"]) == 0, "night 59 stays Coal")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0 and int(Sim.WAVES[42].get("scathe_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale, so night 62 is Clinker")
	var named = Sim.new(1)
	named.wave = 62
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 62 of 81 (Clinker) — 0 pests left", "night 62 heading: %s" % named.phase_text())
	named.wave = 63
	_expect(named.phase_text() == "Night 63 of 81 (Dross) — 0 pests left", "night 63 heading: %s" % named.phase_text())
	_expect(COTTA_TILE == Vector2i(11, 9), "the cotta landed at (11, 9), one column east of the surplice")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_cotta_command"), 63)
		print("  cotta seed=%s outcome=%s night=%s hp=%s scathe=%s/%s" % [run_seed, held[0], held[1], held[4], held[67], held[66]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT and int(held[1]) == 63, "seed %s is still planting after night 63 (outcome %s night %s)" % [run_seed, held[0], held[1]])
		_expect(int(held[4]) == 100, "seed %s finished night 63 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 248 and int(held[7]) == 248, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 474 and int(held[11]) == 474, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 458 and int(held[13]) == 458, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 442 and int(held[15]) == 442, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 426 and int(held[17]) == 426, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 410 and int(held[19]) == 410, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 394 and int(held[21]) == 394, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 378 and int(held[23]) == 378, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 362 and int(held[25]) == 362, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 346 and int(held[27]) == 346, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 330 and int(held[29]) == 330, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 314 and int(held[31]) == 314, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 298 and int(held[33]) == 298, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 282 and int(held[35]) == 282, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 266 and int(held[37]) == 266, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 250 and int(held[39]) == 250, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 234 and int(held[41]) == 234, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 218 and int(held[43]) == 218, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 202 and int(held[45]) == 202, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 186 and int(held[47]) == 186, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 170 and int(held[49]) == 170, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 154 and int(held[51]) == 154, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 138 and int(held[53]) == 138, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 122 and int(held[55]) == 122, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 106 and int(held[57]) == 106, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 90 and int(held[59]) == 90, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 74 and int(held[61]) == 74, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 58 and int(held[63]) == 58, "seed %s coped every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 42 and int(held[65]) == 42, "seed %s surpliced every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 26 and int(held[67]) == 26, "seed %s cottaed every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 0 and int(held[69]) == 0, "seed %s spawned no cauter through night 63" % run_seed)
		_expect(int(held[8]) == 9 and int(held[9]) == 31, "seed %s spent thirty-one seeds and left the thirty-second the thirty-third, and the thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _cotta_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["surplice"] == SURPLICE_TILE, "seed %s kept the surplice at (10, 9)" % run_seed)
		_expect(layout["cope"] == COPE_TILE, "seed %s kept the cope at (9, 9)" % run_seed)
		_expect(layout["cotta"] == COTTA_TILE, "seed %s planted the cotta at (11, 9)" % run_seed)
		_expect(layout["chimere"] == Vector2i(-1, -1), "seed %s left the chimere unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_cotta_command"))
		print("  NO_CHIMERE seed=%s outcome=%s night=%s hp=%s cauter=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[69], fell[68]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 64, "seed %s dies on night 64 without a chimere (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s night 64 death leaves no health" % run_seed)
		_expect(int(fell[68]) > 0 and int(fell[69]) == 0, "seed %s night 64 death kills no cauter moth (%s/%s)" % [run_seed, fell[69], fell[68]])
		_expect(int(fell[66]) == 26 and int(fell[67]) == 26, "seed %s still cottaed every scathe moth before the cauter night (%s/%s)" % [run_seed, fell[67], fell[66]])
		_expect(int(fell[8]) == 9 and int(fell[9]) == 31, "seed %s still has the thirty-second thirty-third, and thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when cauter arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_cotta_command"), 63)
		print("  CORNER_COTTA seed=%s outcome=%s night=%s hp=%s scathe=%s/%s cauter=%s" % [run_seed, missed[0], missed[1], missed[4], missed[67], missed[66], missed[68]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 63, "seed %s with a corner cotta is still planting after night 63 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner cotta finished night 63 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[66]) == int(missed[67]) and int(missed[66]) > 0, "seed %s corner cotta killed every scathe moth (%s/%s)" % [run_seed, missed[67], missed[66]])
		_expect(int(missed[68]) == 0, "seed %s corner cotta spawned no cauter through night 63" % run_seed)
		var corner_layout := _corner_cotta_garden_layout(run_seed)
		_expect(corner_layout["surplice"] == SURPLICE_TILE and corner_layout["cotta"] == Vector2i(2, 2), "seed %s kept the surplice at (10, 9) and put the cotta at (2, 2)" % run_seed)
		_expect(corner_layout["cope"] == COPE_TILE and corner_layout["rochet"] == ROCHET_TILE and corner_layout["tunicle"] == TUNICLE_TILE and corner_layout["dalmatic"] == DALMATIC_TILE and corner_layout["chasuble"] == CHASUBLE_TILE and corner_layout["maniple"] == MANIPLE_TILE, "seed %s left the cope, the rochet, the tunicle, the dalmatic, the chasuble, and the maniple where they were" % run_seed)
		_expect(corner_layout["chimere"] == Vector2i(-1, -1), "seed %s left the chimere unplanted beside the corner cotta" % run_seed)
	var again := _play(42, Callable(self, "_cotta_command"))
	var replay := _play(42, Callable(self, "_cotta_command"))
	_expect(str(again) == str(replay), "same seed and cotta plan replay")


func _cotta_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_cotta_command"))


func _corner_cotta_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_cotta_command"))


func _chimere_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE)


func _corner_chimere_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, Vector2i(2, 2))


# (12, 9) is open, one column east of the cotta. A 560px radius there covers the cotta and every tile a Sinter moth needs. (1, 1) misses the cotta tile, so the corner chimere is (2, 2).
const CHIMERE_TILE := Vector2i(12, 9)


func _test_cauter_rule() -> void:
	print("chimere cauter rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.CHIMERE
	at_west.tile = CHIMERE_TILE
	west.step(at_west)
	_expect(west.tile_chimeres_cauter(11, 9) and west.tile_chimeres_cauter(10, 9) and west.tile_chimeres_cauter(9, 9) and west.tile_chimeres_cauter(8, 9) and west.tile_chimeres_cauter(7, 9) and west.tile_chimeres_cauter(6, 9) and west.tile_chimeres_cauter(5, 9) and west.tile_chimeres_cauter(4, 9) and west.tile_chimeres_cauter(3, 9) and west.tile_chimeres_cauter(2, 9) and west.tile_chimeres_cauter(1, 9) and west.tile_chimeres_cauter(1, 8) and west.tile_chimeres_cauter(1, 7) and west.tile_chimeres_cauter(1, 6) and west.tile_chimeres_cauter(1, 5) and west.tile_chimeres_cauter(2, 6) and west.tile_chimeres_cauter(7, 5), "a chimere at (12, 9) covers the cotta, the surplice, the cope, the rochet, the tunicle, the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the stole, the shawl, and the gardener")
	_expect(west.tile_chimeres_cauter(8, 4) and west.tile_chimeres_cauter(8, 5) and west.tile_chimeres_cauter(8, 6) and west.tile_chimeres_cauter(7, 4) and west.tile_chimeres_cauter(6, 4) and west.tile_chimeres_cauter(7, 6) and west.tile_chimeres_cauter(6, 5) and west.tile_chimeres_cauter(6, 6) and west.tile_chimeres_cauter(5, 4) and west.tile_chimeres_cauter(5, 5) and west.tile_chimeres_cauter(5, 6) and west.tile_chimeres_cauter(7, 3) and west.tile_chimeres_cauter(6, 3), "that chimere covers every tile a Sinter moth needs all at once")
	_expect(west.tile_chimeres_cauter(9, 5) and west.tile_chimeres_cauter(9, 6) and west.tile_chimeres_cauter(11, 9) and west.tile_chimeres_cauter(10, 9), "every existing tower sits inside the 560px chimere, including the cotta at (11, 9)")
	var planted = west.plant_of_kind(Catalog.CHIMERE)
	_expect(planted != null and planted.chimeres_cauter and not planted.casts_light and not planted.cottas_scathe and not planted.surplices_brand and int(planted.damage) == 2 and int(planted.fire_ticks) == 162 and is_equal_approx(float(planted.light_radius), 560.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the chimere chimeres cauter, deals 2, fires every 162 ticks, and has a 560px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(12, 9) and not west.tile_cottas_scathe(12, 9) and not west.tile_surplices_brand(12, 9), "a lone chimere does not light, cotta scathe, or surplice brand")
	var cotta_only = Sim.new(6)
	var sow_cotta_only = Sim.Command.new()
	sow_cotta_only.plant_kind = Catalog.COTTA
	sow_cotta_only.tile = COTTA_TILE
	cotta_only.step(sow_cotta_only)
	_expect(cotta_only.tile_cottas_scathe(11, 9) and not cotta_only.tile_chimeres_cauter(11, 9), "a cotta does not chimere cauter")
	var missed_corner = Sim.new(3)
	var sow_miss = Sim.Command.new()
	sow_miss.plant_kind = Catalog.CHIMERE
	sow_miss.tile = Vector2i(1, 1)
	missed_corner.step(sow_miss)
	_expect(not missed_corner.tile_chimeres_cauter(11, 9), "a chimere at (1, 1) does not reach the cotta")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.CHIMERE
	sow_corner.tile = Vector2i(2, 2)
	corner.step(sow_corner)
	_expect(corner.tile_chimeres_cauter(7, 5) and corner.tile_chimeres_cauter(9, 5) and corner.tile_chimeres_cauter(9, 6) and corner.tile_chimeres_cauter(9, 9) and corner.tile_chimeres_cauter(10, 9) and corner.tile_chimeres_cauter(11, 9), "a chimere at (2, 2) covers the gardener, rasp, maul, the cope, the surplice, and the cotta")
	var idle = Sim.Command.new()
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.CHIMERE
	sow_only.tile = CHIMERE_TILE
	only.step(sow_only)
	var sealed_scathe = only.spawn_pest(only.tile_center(12, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_cauter = only.spawn_pest(only.tile_center(12, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(12, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_chimeres_cauter(12, 9) and not only.tile_lit(12, 9) and not only.tile_cottas_scathe(12, 9), "chimere marks the tile without lighting it or cottaing scathe")
	_expect(sealed_scathe.hidden, "cauter plus scathe stays closed until the cotta is open too")
	_expect(not opened_cauter.hidden, "a chimere reveals a cauter moth on its tile")
	_expect(sealed_spot.hidden, "a chimere does not reveal a spot moth")
	var cauter_hit := false
	var scathe_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not cauter_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_cauter.id):
				cauter_hit = true
			if int(event["pest_id"]) == int(sealed_scathe.id):
				scathe_hurt = true
	var scathe_left = only.pest_by_id(int(sealed_scathe.id))
	_expect(cauter_hit, "the revealed cauter moth takes a hit")
	_expect(not scathe_hurt and scathe_left != null and int(scathe_left.hp) == Sim.PEST_HP, "shots do not hurt a scathe moth standing in a chimere")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.COTTA
	sow_block.tile = COTTA_TILE
	blocked.step(sow_block)
	var hidden_cauter = blocked.spawn_pest(blocked.tile_center(11, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_cottas_scathe(11, 9) and hidden_cauter.hidden, "a cotta opens scathe and leaves cauter sealed")
	var cauter_id := int(hidden_cauter.id)
	var cotta_cauter_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == cauter_id:
				cotta_cauter_hit = true
	var cauter_now = blocked.pest_by_id(cauter_id)
	_expect(not cotta_cauter_hit and cauter_now != null and int(cauter_now.hp) == Sim.PEST_HP, "a cotta does not damage a cauter moth")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a cauter moth on the gardener stays closed with no chimere")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed cauter moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var sinter_sim = Sim.new(9)
	sinter_sim.seeds = 42
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
		[Catalog.ROCHET, ROCHET_TILE],
		[Catalog.COPE, COPE_TILE],
		[Catalog.SURPLICE, SURPLICE_TILE],
		[Catalog.COTTA, COTTA_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		sinter_sim.step(sow)
	var sealed = sinter_sim.spawn_pest(sinter_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(sinter_sim.tile_cottas_scathe(7, 4) and not sinter_sim.tile_chimeres_cauter(7, 4) and sealed.hidden, "every older lock leaves a cauter moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and sinter_sim.outcome == Sim.OUTCOME_RUNNING:
		sinter_sim.step(idle)
		guard += 1
		for event in sinter_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = sinter_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a sinter moth ignores shots until every lock, including the chimere, is open")
	var open_chimere = Sim.Command.new()
	open_chimere.plant_kind = Catalog.CHIMERE
	open_chimere.tile = CHIMERE_TILE
	sinter_sim.step(open_chimere)
	var opened = sinter_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "chimere plus the older locks together reveal a sinter moth")
	var outside = sinter_sim.spawn_pest(sinter_sim.tile_center(0, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a cauter moth outside the chimere seals again")
	var opened_hit := false
	guard = 0
	while guard < 160 and sinter_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		sinter_sim.step(idle)
		guard += 1
		for event in sinter_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened sinter moth takes a hit")


func _test_sixty_fourth_nights() -> void:
	print("nights 64 and 65")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-five nights")
	_expect(int(Sim.WAVES[63]["count"]) == 10 and int(Sim.WAVES[63]["interval"]) == 162 and int(Sim.WAVES[63]["shroud_every"]) == 0 and int(Sim.WAVES[63]["scab_every"]) == 0 and int(Sim.WAVES[63]["spot_every"]) == 0 and int(Sim.WAVES[63]["scald_every"]) == 0 and int(Sim.WAVES[63]["blister_every"]) == 0 and int(Sim.WAVES[63]["char_every"]) == 0 and int(Sim.WAVES[63]["scorch_every"]) == 0 and int(Sim.WAVES[63]["sear_every"]) == 0 and int(Sim.WAVES[63]["singe_every"]) == 0 and int(Sim.WAVES[63]["brand_every"]) == 0 and int(Sim.WAVES[63]["scathe_every"]) == 0 and int(Sim.WAVES[63]["cauter_every"]) == 1 and str(Sim.WAVES[63]["name"]) == "Skim", "night 64 is all cauter and no other lock, and it is named Skim")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every"]
	for key in older:
		_expect(int(Sim.WAVES[63][key]) == 0, "night 64 drops %s" % key)
	_expect(int(Sim.WAVES[64]["count"]) == 16 and int(Sim.WAVES[64]["count"]) == int(Sim.WAVES[62]["count"]) and int(Sim.WAVES[64]["interval"]) == 60 and int(Sim.WAVES[64]["shroud_every"]) == 2 and int(Sim.WAVES[64]["spot_every"]) == 1 and int(Sim.WAVES[64]["scald_every"]) == 1 and int(Sim.WAVES[64]["blister_every"]) == 1 and int(Sim.WAVES[64]["char_every"]) == 1 and int(Sim.WAVES[64]["scorch_every"]) == 1 and int(Sim.WAVES[64]["sear_every"]) == 1 and int(Sim.WAVES[64]["singe_every"]) == 1 and int(Sim.WAVES[64]["brand_every"]) == 1 and int(Sim.WAVES[64]["scathe_every"]) == 1 and int(Sim.WAVES[64]["cauter_every"]) == 1 and str(Sim.WAVES[64]["name"]) == "Sinter", "night 65 keeps Dross's 16 moths, keeps scathe, brand, singe, sear, scorch, char, and blister, and adds cauter on every one")
	for key in older:
		_expect(int(Sim.WAVES[64][key]) == 1 and int(Sim.WAVES[64][key]) == int(Sim.WAVES[62][key]), "night 65 keeps Dross's %s" % key)
	for i in 63:
		_expect(int(Sim.WAVES[i].get("cauter_every", 0)) == 0, "night %d spawns no cauter moth" % (i + 1))
	_expect(str(Sim.WAVES[61]["name"]) == "Clinker" and int(Sim.WAVES[61]["count"]) == 10 and int(Sim.WAVES[61]["interval"]) == 156 and int(Sim.WAVES[61]["scathe_every"]) == 1 and int(Sim.WAVES[61]["cauter_every"]) == 0 and int(Sim.WAVES[61]["brand_every"]) == 0, "night 62 stays Clinker: ten scathe moths every 156 ticks and no cauter")
	_expect(str(Sim.WAVES[62]["name"]) == "Dross" and int(Sim.WAVES[62]["count"]) == 16 and int(Sim.WAVES[62]["interval"]) == 60 and int(Sim.WAVES[62]["shroud_every"]) == 2 and int(Sim.WAVES[62]["scathe_every"]) == 1 and int(Sim.WAVES[62]["cauter_every"]) == 0, "night 63 stays Dross, keeps scathe, and carries no cauter")
	_expect(str(Sim.WAVES[59]["name"]) == "Flake" and int(Sim.WAVES[59]["brand_every"]) == 1 and int(Sim.WAVES[59].get("cauter_every", 0)) == 0 and int(Sim.WAVES[59]["scathe_every"]) == 0, "night 60 stays Flake")
	_expect(str(Sim.WAVES[60]["name"]) == "Slag" and int(Sim.WAVES[60]["brand_every"]) == 1 and int(Sim.WAVES[60].get("cauter_every", 0)) == 0 and int(Sim.WAVES[60]["scathe_every"]) == 0, "night 61 stays Slag")
	_expect(str(Sim.WAVES[57]["name"]) == "Soot" and int(Sim.WAVES[57].get("cauter_every", 0)) == 0, "night 58 stays Soot")
	_expect(str(Sim.WAVES[58]["name"]) == "Coal" and int(Sim.WAVES[58].get("cauter_every", 0)) == 0 and int(Sim.WAVES[58]["brand_every"]) == 0, "night 59 stays Coal")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0 and int(Sim.WAVES[42].get("cauter_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale")
	var named = Sim.new(1)
	named.wave = 64
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 64 of 81 (Skim) — 0 pests left", "night 64 heading: %s" % named.phase_text())
	named.wave = 65
	_expect(named.phase_text() == "Night 65 of 81 (Sinter) — 0 pests left", "night 65 heading: %s" % named.phase_text())
	_expect(CHIMERE_TILE == Vector2i(12, 9), "the chimere landed at (12, 9), one column east of the cotta")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_chimere_command"), 65)
		print("  chimere seed=%s outcome=%s night=%s hp=%s cauter=%s/%s" % [run_seed, held[0], held[1], held[4], held[69], held[68]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s is still planting after night 65" % run_seed)
		_expect(int(held[1]) == 65, "seed %s stops after night 65" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 65 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 256 and int(held[7]) == 256, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 490 and int(held[11]) == 490, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 474 and int(held[13]) == 474, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 458 and int(held[15]) == 458, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 442 and int(held[17]) == 442, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 426 and int(held[19]) == 426, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 410 and int(held[21]) == 410, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 394 and int(held[23]) == 394, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 378 and int(held[25]) == 378, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 362 and int(held[27]) == 362, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 346 and int(held[29]) == 346, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 330 and int(held[31]) == 330, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 314 and int(held[33]) == 314, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 298 and int(held[35]) == 298, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 282 and int(held[37]) == 282, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 266 and int(held[39]) == 266, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 250 and int(held[41]) == 250, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 234 and int(held[43]) == 234, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 218 and int(held[45]) == 218, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 202 and int(held[47]) == 202, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 186 and int(held[49]) == 186, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 170 and int(held[51]) == 170, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 154 and int(held[53]) == 154, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 138 and int(held[55]) == 138, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 122 and int(held[57]) == 122, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 106 and int(held[59]) == 106, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 90 and int(held[61]) == 90, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 74 and int(held[63]) == 74, "seed %s coped every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 58 and int(held[65]) == 58, "seed %s surpliced every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 42 and int(held[67]) == 42, "seed %s cottaed every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 26 and int(held[69]) == 26, "seed %s chimered every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 0 and int(held[71]) == 0, "seed %s spawned no blain moth through night 65" % run_seed)
		_expect(int(held[8]) == 8 and int(held[9]) == 32, "seed %s spent thirty-two seeds and left the thirty-third and the thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth unspent" % run_seed)
		var layout := _chimere_garden_layout(run_seed)
		_expect(not bool(layout["lantern"]), "seed %s left the lantern unplanted" % run_seed)
		_expect(layout["cotta"] == COTTA_TILE, "seed %s kept the cotta at (11, 9)" % run_seed)
		_expect(layout["surplice"] == SURPLICE_TILE, "seed %s kept the surplice at (10, 9)" % run_seed)
		_expect(layout["chimere"] == CHIMERE_TILE, "seed %s planted the chimere at (12, 9)" % run_seed)
		_expect(layout["mozzetta"] == Vector2i(-1, -1), "seed %s left the mozzetta unplanted" % run_seed)
		var fell := _play(run_seed, Callable(self, "_chimere_command"))
		print("  chimere dies seed=%s outcome=%s night=%s hp=%s blain=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[71], fell[70]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 66 and int(fell[4]) == 0, "seed %s chimere garden dies on night 66" % run_seed)
		_expect(int(fell[70]) > 0 and int(fell[71]) == 0, "seed %s killed no blain moth (%s/%s)" % [run_seed, fell[71], fell[70]])
		_expect(int(fell[68]) == 26 and int(fell[69]) == 26, "seed %s still chimered every cauter moth before night 66" % run_seed)
		_expect(int(fell[8]) == 8 and int(fell[9]) == 32, "seed %s still has the thirty-third and the thirty-fourth and the thirty-fifth and the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when blain arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_chimere_command"), 65)
		print("  CORNER_CHIMERE seed=%s outcome=%s night=%s hp=%s cauter=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[69], missed[68]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 65, "seed %s with a corner chimere finishes night 65 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner chimere finished night 65 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[68]) == int(missed[69]) and int(missed[68]) > 0, "seed %s corner chimere killed every cauter moth (%s/%s)" % [run_seed, missed[69], missed[68]])
		_expect(int(missed[70]) == 0, "seed %s corner chimere spawned no blain moth" % run_seed)
		var corner_layout := _corner_chimere_garden_layout(run_seed)
		_expect(corner_layout["cotta"] == COTTA_TILE and corner_layout["chimere"] == Vector2i(2, 2), "seed %s kept the cotta at (11, 9) and put the chimere at (2, 2)" % run_seed)
		_expect(corner_layout["surplice"] == SURPLICE_TILE and corner_layout["cope"] == COPE_TILE and corner_layout["rochet"] == ROCHET_TILE and corner_layout["tunicle"] == TUNICLE_TILE and corner_layout["dalmatic"] == DALMATIC_TILE and corner_layout["chasuble"] == CHASUBLE_TILE and corner_layout["maniple"] == MANIPLE_TILE, "seed %s left the surplice, the cope, the rochet, the tunicle, the dalmatic, the chasuble, and the maniple where they were" % run_seed)
	var again := _play(42, Callable(self, "_chimere_command"))
	var replay := _play(42, Callable(self, "_chimere_command"))
	_expect(str(again) == str(replay), "same seed and chimere plan replay")


func _chimere_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_chimere_command"))


func _corner_chimere_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_chimere_command"))


func _mozzetta_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE)


func _corner_mozzetta_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, Vector2i(2, 2))


# (13, 9) is open, one column east of the chimere. A 576px radius there covers the chimere. The stole tile is just outside that radius. (2, 2) reaches the chimere, so the corner mozzetta stays (2, 2). (1, 1) does not.
const MOZZETTA_TILE := Vector2i(13, 9)


func _test_blain_rule() -> void:
	print("mozzetta blain rule")
	var west = Sim.new(4)
	var at_west = Sim.Command.new()
	at_west.plant_kind = Catalog.MOZZETTA
	at_west.tile = MOZZETTA_TILE
	west.step(at_west)
	_expect(west.tile_mozzettas_blain(12, 9) and west.tile_mozzettas_blain(11, 9) and west.tile_mozzettas_blain(10, 9) and west.tile_mozzettas_blain(9, 9) and west.tile_mozzettas_blain(8, 9) and west.tile_mozzettas_blain(7, 9) and west.tile_mozzettas_blain(6, 9) and west.tile_mozzettas_blain(5, 9) and west.tile_mozzettas_blain(4, 9) and west.tile_mozzettas_blain(3, 9) and west.tile_mozzettas_blain(2, 9) and west.tile_mozzettas_blain(1, 9) and west.tile_mozzettas_blain(1, 8) and west.tile_mozzettas_blain(1, 7) and west.tile_mozzettas_blain(1, 6) and west.tile_mozzettas_blain(2, 6) and west.tile_mozzettas_blain(7, 5) and west.tile_mozzettas_blain(13, 9), "a mozzetta at (13, 9) covers the chimere, the cotta, the surplice, the cope, the rochet, the tunicle, the dalmatic, the chasuble, the maniple, the orphrey, the amice, the alb, the wimple, the tippet, the mantle, the shawl, and the gardener")
	_expect(not west.tile_mozzettas_blain(1, 5), "the stole tile is just outside the 576px mozzetta")
	_expect(west.tile_mozzettas_blain(8, 4) and west.tile_mozzettas_blain(8, 5) and west.tile_mozzettas_blain(8, 6) and west.tile_mozzettas_blain(7, 4) and west.tile_mozzettas_blain(6, 4) and west.tile_mozzettas_blain(7, 6) and west.tile_mozzettas_blain(6, 5) and west.tile_mozzettas_blain(6, 6) and west.tile_mozzettas_blain(5, 4) and west.tile_mozzettas_blain(5, 5) and west.tile_mozzettas_blain(5, 6) and west.tile_mozzettas_blain(7, 3) and west.tile_mozzettas_blain(6, 3), "that mozzetta covers every shared kill tile a Chaff moth uses")
	_expect(west.tile_mozzettas_blain(9, 5) and west.tile_mozzettas_blain(9, 6) and west.tile_mozzettas_blain(12, 9), "every existing tower sits inside the 576px mozzetta, including the chimere at (12, 9)")
	var planted = west.plant_of_kind(Catalog.MOZZETTA)
	_expect(planted != null and planted.mozzettas_blain and not planted.casts_light and not planted.chimeres_cauter and not planted.cottas_scathe and int(planted.damage) == 2 and int(planted.fire_ticks) == 168 and is_equal_approx(float(planted.light_radius), 576.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the mozzetta mozzettas blain, deals 2, fires every 168 ticks, and has a 576px radius, a 12px range, and a 10px shot")
	_expect(not west.tile_lit(13, 9) and not west.tile_chimeres_cauter(13, 9), "a lone mozzetta does not light or chimere cauter")
	var chimere_only = Sim.new(6)
	var sow_chimere_only = Sim.Command.new()
	sow_chimere_only.plant_kind = Catalog.CHIMERE
	sow_chimere_only.tile = CHIMERE_TILE
	chimere_only.step(sow_chimere_only)
	_expect(chimere_only.tile_chimeres_cauter(12, 9) and not chimere_only.tile_mozzettas_blain(12, 9), "a chimere does not mozzetta blain")
	var missed_corner = Sim.new(3)
	var sow_miss = Sim.Command.new()
	sow_miss.plant_kind = Catalog.MOZZETTA
	sow_miss.tile = Vector2i(1, 1)
	missed_corner.step(sow_miss)
	_expect(not missed_corner.tile_mozzettas_blain(12, 9), "a mozzetta at (1, 1) does not reach the chimere")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.MOZZETTA
	sow_corner.tile = Vector2i(2, 2)
	corner.step(sow_corner)
	_expect(corner.tile_mozzettas_blain(7, 5) and corner.tile_mozzettas_blain(9, 5) and corner.tile_mozzettas_blain(9, 6) and corner.tile_mozzettas_blain(9, 9) and corner.tile_mozzettas_blain(10, 9) and corner.tile_mozzettas_blain(11, 9) and corner.tile_mozzettas_blain(12, 9), "a mozzetta at (2, 2) covers the gardener, rasp, maul, the cope, the surplice, the cotta, and the chimere")
	var idle = Sim.Command.new()
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.MOZZETTA
	sow_only.tile = MOZZETTA_TILE
	only.step(sow_only)
	var sealed_cauter = only.spawn_pest(only.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true)
	var opened_blain = only.spawn_pest(only.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	var sealed_spot = only.spawn_pest(only.tile_center(13, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false)
	_expect(only.tile_mozzettas_blain(13, 9) and not only.tile_lit(13, 9) and not only.tile_chimeres_cauter(13, 9), "mozzetta marks the tile without lighting it or chimering cauter")
	_expect(sealed_cauter.hidden, "blain plus cauter stays closed until the chimere is open too")
	_expect(not opened_blain.hidden, "a mozzetta reveals a blain moth on its tile")
	_expect(sealed_spot.hidden, "a mozzetta does not reveal a spot moth")
	var blain_hit := false
	var cauter_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not blain_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_blain.id):
				blain_hit = true
			if int(event["pest_id"]) == int(sealed_cauter.id):
				cauter_hurt = true
	var cauter_left = only.pest_by_id(int(sealed_cauter.id))
	_expect(blain_hit, "the revealed blain moth takes a hit")
	_expect(not cauter_hurt and cauter_left != null and int(cauter_left.hp) == Sim.PEST_HP, "shots do not hurt a cauter moth standing in a mozzetta")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.CHIMERE
	sow_block.tile = CHIMERE_TILE
	blocked.step(sow_block)
	var hidden_blain = blocked.spawn_pest(blocked.tile_center(12, 9), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(blocked.tile_chimeres_cauter(12, 9) and hidden_blain.hidden, "a chimere opens cauter and leaves blain sealed")
	var blain_id := int(hidden_blain.id)
	var chimere_blain_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == blain_id:
				chimere_blain_hit = true
	var blain_now = blocked.pest_by_id(blain_id)
	_expect(not chimere_blain_hit and blain_now != null and int(blain_now.hp) == Sim.PEST_HP, "a chimere does not damage a blain moth")
	var touch = Sim.new(11)
	var sealed_touch = touch.spawn_pest(touch.player_pos, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(sealed_touch.hidden, "a blain moth on the gardener stays closed with no mozzetta")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed blain moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var chaff_sim = Sim.new(9)
	chaff_sim.seeds = 42
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
		[Catalog.ROCHET, ROCHET_TILE],
		[Catalog.COPE, COPE_TILE],
		[Catalog.SURPLICE, SURPLICE_TILE],
		[Catalog.COTTA, COTTA_TILE],
		[Catalog.CHIMERE, CHIMERE_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		chaff_sim.step(sow)
	var sealed = chaff_sim.spawn_pest(chaff_sim.tile_center(7, 4), true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true)
	var sealed_id := int(sealed.id)
	_expect(chaff_sim.tile_chimeres_cauter(7, 4) and not chaff_sim.tile_mozzettas_blain(7, 4) and sealed.hidden, "every older lock leaves a blain moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and chaff_sim.outcome == Sim.OUTCOME_RUNNING:
		chaff_sim.step(idle)
		guard += 1
		for event in chaff_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = chaff_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a chaff moth ignores shots until every lock, including the mozzetta, is open")
	var open_mozzetta = Sim.Command.new()
	open_mozzetta.plant_kind = Catalog.MOZZETTA
	open_mozzetta.tile = MOZZETTA_TILE
	chaff_sim.step(open_mozzetta)
	var opened = chaff_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "mozzetta plus the older locks together reveal a chaff moth")
	var outside = chaff_sim.spawn_pest(chaff_sim.tile_center(0, 0), false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true)
	_expect(outside.hidden, "a blain moth outside the mozzetta seals again")
	var opened_hit := false
	guard = 0
	while guard < 160 and chaff_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		chaff_sim.step(idle)
		guard += 1
		for event in chaff_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened chaff moth takes a hit")


func _test_sixty_sixth_nights() -> void:
	print("nights 66 and 67")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "sixty-seven nights")
	_expect(int(Sim.WAVES[65]["count"]) == 10 and int(Sim.WAVES[65]["interval"]) == 168 and int(Sim.WAVES[65]["shroud_every"]) == 0 and int(Sim.WAVES[65]["cauter_every"]) == 0 and int(Sim.WAVES[65]["blain_every"]) == 1 and str(Sim.WAVES[65]["name"]) == "Grit", "night 66 is ten blain moths every 168 ticks and no other lock, and it is named Grit")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every"]
	for key in older:
		_expect(int(Sim.WAVES[65][key]) == 0, "night 66 drops %s" % key)
	_expect(int(Sim.WAVES[66]["count"]) == 16 and int(Sim.WAVES[66]["interval"]) == 60 and int(Sim.WAVES[66]["shroud_every"]) == 2 and int(Sim.WAVES[66]["cauter_every"]) == 1 and int(Sim.WAVES[66]["blain_every"]) == 1 and str(Sim.WAVES[66]["name"]) == "Chaff", "night 67 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including cauter and blain, and it is named Chaff")
	for key in older:
		_expect(int(Sim.WAVES[66][key]) == 1, "night 67 keeps %s" % key)
	for i in 65:
		_expect(int(Sim.WAVES[i].get("blain_every", 0)) == 0, "night %d spawns no blain moth" % (i + 1))
	_expect(str(Sim.WAVES[63]["name"]) == "Skim" and int(Sim.WAVES[63]["count"]) == 10 and int(Sim.WAVES[63]["interval"]) == 162 and int(Sim.WAVES[63]["cauter_every"]) == 1 and int(Sim.WAVES[63]["blain_every"]) == 0, "night 64 stays Skim: ten cauter moths every 162 ticks and no blain")
	_expect(str(Sim.WAVES[64]["name"]) == "Sinter" and int(Sim.WAVES[64]["count"]) == 16 and int(Sim.WAVES[64]["interval"]) == 60 and int(Sim.WAVES[64]["shroud_every"]) == 2 and int(Sim.WAVES[64]["cauter_every"]) == 1 and int(Sim.WAVES[64]["blain_every"]) == 0, "night 65 stays Sinter, keeps cauter, and carries no blain")
	_expect(str(Sim.WAVES[61]["name"]) == "Clinker" and int(Sim.WAVES[61].get("blain_every", 0)) == 0 and int(Sim.WAVES[61]["cauter_every"]) == 0, "night 62 stays Clinker")
	_expect(str(Sim.WAVES[62]["name"]) == "Dross" and int(Sim.WAVES[62].get("blain_every", 0)) == 0 and int(Sim.WAVES[62]["cauter_every"]) == 0, "night 63 stays Dross")
	_expect(str(Sim.WAVES[59]["name"]) == "Flake" and int(Sim.WAVES[59].get("blain_every", 0)) == 0, "night 60 stays Flake")
	_expect(str(Sim.WAVES[60]["name"]) == "Slag" and int(Sim.WAVES[60].get("blain_every", 0)) == 0, "night 61 stays Slag")
	_expect(str(Sim.WAVES[57]["name"]) == "Soot", "night 58 stays Soot")
	_expect(str(Sim.WAVES[58]["name"]) == "Coal", "night 59 stays Coal")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0 and int(Sim.WAVES[42].get("blain_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale")
	var named = Sim.new(1)
	named.wave = 66
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 66 of 81 (Grit) — 0 pests left", "night 66 heading: %s" % named.phase_text())
	named.wave = 67
	_expect(named.phase_text() == "Night 67 of 81 (Chaff) — 0 pests left", "night 67 heading: %s" % named.phase_text())
	_expect(MOZZETTA_TILE == Vector2i(13, 9), "the mozzetta landed at (13, 9), one column east of the chimere")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_mozzetta_command"), 67)
		print("  mozzetta seed=%s outcome=%s night=%s hp=%s blain=%s/%s scurf=%s/%s" % [run_seed, held[0], held[1], held[4], held[71], held[70], held[73], held[72]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT and int(held[1]) == 67, "seed %s mozzetta garden finishes night 67 (outcome %s night %s)" % [run_seed, held[0], held[1]])
		_expect(int(held[4]) == 100, "seed %s finished night 67 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 264 and int(held[7]) == 264, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 506 and int(held[11]) == 506, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 490 and int(held[13]) == 490, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 474 and int(held[15]) == 474, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 458 and int(held[17]) == 458, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 442 and int(held[19]) == 442, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 426 and int(held[21]) == 426, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 410 and int(held[23]) == 410, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 394 and int(held[25]) == 394, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 378 and int(held[27]) == 378, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 362 and int(held[29]) == 362, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 346 and int(held[31]) == 346, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 330 and int(held[33]) == 330, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 314 and int(held[35]) == 314, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 298 and int(held[37]) == 298, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 282 and int(held[39]) == 282, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 266 and int(held[41]) == 266, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 250 and int(held[43]) == 250, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 234 and int(held[45]) == 234, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 218 and int(held[47]) == 218, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 202 and int(held[49]) == 202, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 186 and int(held[51]) == 186, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 170 and int(held[53]) == 170, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 154 and int(held[55]) == 154, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 138 and int(held[57]) == 138, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 122 and int(held[59]) == 122, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 106 and int(held[61]) == 106, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 90 and int(held[63]) == 90, "seed %s coped every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 74 and int(held[65]) == 74, "seed %s surpliced every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 58 and int(held[67]) == 58, "seed %s cottaed every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 42 and int(held[69]) == 42, "seed %s chimered every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 26 and int(held[71]) == 26, "seed %s mozzetted every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 0 and int(held[73]) == 0, "seed %s spawned no scurf moth through night 67" % run_seed)
		_expect(int(held[8]) == 7 and int(held[9]) == 33, "seed %s spent the mozzetta and left the thirty-fourth and the thirty-fifth and thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent" % run_seed)
		var layout := _mozzetta_garden_layout(run_seed)
		_expect(layout["chimere"] == CHIMERE_TILE, "seed %s kept the chimere at (12, 9)" % run_seed)
		_expect(layout["mozzetta"] == MOZZETTA_TILE, "seed %s planted the mozzetta at (13, 9)" % run_seed)
		_expect(layout["biretta"] == Vector2i(-1, -1), "seed %s left the biretta unplanted" % run_seed)
		_expect(layout["cotta"] == COTTA_TILE and layout["surplice"] == SURPLICE_TILE, "seed %s kept the cotta and the surplice" % run_seed)
		var fell := _play(run_seed, Callable(self, "_mozzetta_command"))
		print("  mozzetta dies seed=%s outcome=%s night=%s hp=%s scurf=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[73], fell[72]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 68 and int(fell[4]) == 0, "seed %s mozzetta garden dies on night 68" % run_seed)
		_expect(int(fell[72]) > 0 and int(fell[73]) == 0, "seed %s killed no scurf moth (%s/%s)" % [run_seed, fell[73], fell[72]])
		_expect(int(fell[70]) == 26 and int(fell[71]) == 26, "seed %s still mozzetted every blain moth before night 68" % run_seed)
		_expect(int(fell[8]) == 7 and int(fell[9]) == 33, "seed %s still has the thirty-fourth and the thirty-fifth and thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when scurf arrives" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_mozzetta_command"), 67)
		print("  CORNER_MOZZETTA seed=%s outcome=%s night=%s hp=%s blain=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[71], missed[70]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[2]) == Sim.PHASE_PLANT and int(missed[1]) == 67, "seed %s with a corner mozzetta finishes night 67 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner mozzetta finished night 67 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[70]) == int(missed[71]) and int(missed[70]) > 0, "seed %s corner mozzetta killed every blain moth (%s/%s)" % [run_seed, missed[71], missed[70]])
		_expect(int(missed[72]) == 0, "seed %s corner mozzetta spawned no scurf moth" % run_seed)
		var corner_layout := _corner_mozzetta_garden_layout(run_seed)
		_expect(corner_layout["chimere"] == CHIMERE_TILE and corner_layout["mozzetta"] == Vector2i(2, 2), "seed %s kept the chimere at (12, 9) and put the mozzetta at (2, 2)" % run_seed)
		_expect(corner_layout["cotta"] == COTTA_TILE and corner_layout["surplice"] == SURPLICE_TILE and corner_layout["cope"] == COPE_TILE, "seed %s left the cotta, the surplice, and the cope where they were" % run_seed)
	var again := _play(42, Callable(self, "_mozzetta_command"))
	var replay := _play(42, Callable(self, "_mozzetta_command"))
	_expect(str(again) == str(replay), "same seed and mozzetta plan replay")


func _mozzetta_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_mozzetta_command"))


func _corner_mozzetta_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_mozzetta_command"))



func _biretta_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE)


func _corner_biretta_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, Vector2i(3, 3))


# (14, 9) is the east file. A 592px radius there covers the mozzetta. The alb tile is just outside that radius. (2, 2) does not reach the mozzetta, so the corner biretta is (3, 3).
const BIRETTA_TILE := Vector2i(14, 9)


func _spawn_locked(sim, cell: Vector2i, which: Array):
	var args: Array = [sim.tile_center(cell.x, cell.y)]
	for i in 39:
		args.append(i in which)
	return sim.callv("spawn_pest", args)


func _test_scurf_rule() -> void:
	print("biretta scurf rule")
	_expect(Sim.new(1).is_plantable(BIRETTA_TILE), "(14, 9) is plantable")
	_expect(not Sim.new(1).is_plantable(Vector2i(14, 0)) and not Sim.new(1).is_plantable(Vector2i(0, 9)) and not Sim.new(1).is_plantable(Vector2i(15, 9)), "the north, west, and off-map edges stay closed")
	var east = Sim.new(4)
	var at_east = Sim.Command.new()
	at_east.plant_kind = Catalog.BIRETTA
	at_east.tile = BIRETTA_TILE
	east.step(at_east)
	_expect(east.has_plant(Catalog.BIRETTA), "a biretta plants at (14, 9)")
	_expect(east.tile_birettas_scurf(13, 9) and east.tile_birettas_scurf(12, 9) and east.tile_birettas_scurf(11, 9) and east.tile_birettas_scurf(10, 9) and east.tile_birettas_scurf(9, 9) and east.tile_birettas_scurf(3, 9) and east.tile_birettas_scurf(2, 9) and east.tile_birettas_scurf(2, 5) and east.tile_birettas_scurf(7, 5) and east.tile_birettas_scurf(9, 5) and east.tile_birettas_scurf(9, 6) and east.tile_birettas_scurf(14, 9), "a biretta at (14, 9) covers the mozzetta, the chimere, the cotta, the surplice, the cope, the orphrey, the amice, the stole row, the gardener, rasp, and maul")
	_expect(not east.tile_birettas_scurf(1, 9), "the alb tile is just outside the 592px biretta")
	_expect(not east.tile_birettas_scurf(1, 1) and not east.tile_birettas_scurf(2, 2), "the northwest corner is outside the biretta at (14, 9)")
	_expect(east.tile_birettas_scurf(8, 4) and east.tile_birettas_scurf(8, 5) and east.tile_birettas_scurf(8, 6) and east.tile_birettas_scurf(7, 4) and east.tile_birettas_scurf(6, 4) and east.tile_birettas_scurf(7, 6) and east.tile_birettas_scurf(6, 5) and east.tile_birettas_scurf(6, 6) and east.tile_birettas_scurf(5, 4) and east.tile_birettas_scurf(5, 5) and east.tile_birettas_scurf(5, 6) and east.tile_birettas_scurf(7, 3) and east.tile_birettas_scurf(6, 3), "that biretta covers every shared kill tile a Draff moth uses")
	var planted = east.plant_of_kind(Catalog.BIRETTA)
	_expect(planted != null and planted.birettas_scurf and not planted.casts_light and not planted.mozzettas_blain and not planted.chimeres_cauter and int(planted.damage) == 2 and int(planted.fire_ticks) == 174 and is_equal_approx(float(planted.light_radius), 592.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the biretta birettas scurf, deals 2, fires every 174 ticks, and has a 592px radius, a 12px range, and a 10px shot")
	_expect(not east.tile_lit(14, 9) and not east.tile_mozzettas_blain(14, 9), "a lone biretta does not light or mozzetta blain")
	var mozzetta_only = Sim.new(6)
	var sow_mozzetta_only = Sim.Command.new()
	sow_mozzetta_only.plant_kind = Catalog.MOZZETTA
	sow_mozzetta_only.tile = MOZZETTA_TILE
	mozzetta_only.step(sow_mozzetta_only)
	_expect(mozzetta_only.tile_mozzettas_blain(13, 9) and not mozzetta_only.tile_birettas_scurf(13, 9), "a mozzetta does not biretta scurf")
	var missed_corner = Sim.new(3)
	var sow_miss = Sim.Command.new()
	sow_miss.plant_kind = Catalog.BIRETTA
	sow_miss.tile = Vector2i(2, 2)
	missed_corner.step(sow_miss)
	_expect(not missed_corner.tile_birettas_scurf(13, 9), "a biretta at (2, 2) does not reach the mozzetta")
	var corner = Sim.new(3)
	var sow_corner = Sim.Command.new()
	sow_corner.plant_kind = Catalog.BIRETTA
	sow_corner.tile = Vector2i(3, 3)
	corner.step(sow_corner)
	_expect(corner.tile_birettas_scurf(13, 9) and corner.tile_birettas_scurf(12, 9) and corner.tile_birettas_scurf(11, 9) and corner.tile_birettas_scurf(7, 5) and corner.tile_birettas_scurf(9, 5) and corner.tile_birettas_scurf(9, 6) and corner.tile_birettas_scurf(1, 9), "a biretta at (3, 3) covers the mozzetta, the chimere, the cotta, the gardener, rasp, maul, and the alb")
	var idle = Sim.Command.new()
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.BIRETTA
	sow_only.tile = BIRETTA_TILE
	only.step(sow_only)
	var sealed_blain = _spawn_locked(only, BIRETTA_TILE, [31, 32])
	var opened_scurf = _spawn_locked(only, BIRETTA_TILE, [32])
	var sealed_spot = _spawn_locked(only, BIRETTA_TILE, [21])
	_expect(only.tile_birettas_scurf(14, 9) and not only.tile_lit(14, 9) and not only.tile_mozzettas_blain(14, 9), "biretta marks the tile without lighting it or mozzetting blain")
	_expect(sealed_blain.hidden, "scurf plus blain stays closed until the mozzetta is open too")
	_expect(not opened_scurf.hidden, "a biretta reveals a scurf moth on its tile")
	_expect(sealed_spot.hidden, "a biretta does not reveal a spot moth")
	var scurf_hit := false
	var blain_hurt := false
	var guard := 0
	while guard < 500 and only.outcome == Sim.OUTCOME_RUNNING and not scurf_hit:
		only.step(idle)
		guard += 1
		for event in only.events:
			if str(event.get("type", "")) != "hit":
				continue
			if int(event["pest_id"]) == int(opened_scurf.id):
				scurf_hit = true
			if int(event["pest_id"]) == int(sealed_blain.id):
				blain_hurt = true
	var blain_left = only.pest_by_id(int(sealed_blain.id))
	_expect(scurf_hit, "the revealed scurf moth takes a hit")
	_expect(not blain_hurt and blain_left != null and int(blain_left.hp) == Sim.PEST_HP, "shots do not hurt a blain moth standing in a biretta")
	var blocked = Sim.new(7)
	var sow_block = Sim.Command.new()
	sow_block.plant_kind = Catalog.MOZZETTA
	sow_block.tile = MOZZETTA_TILE
	blocked.step(sow_block)
	var hidden_scurf = _spawn_locked(blocked, MOZZETTA_TILE, [32])
	_expect(blocked.tile_mozzettas_blain(13, 9) and hidden_scurf.hidden, "a mozzetta opens blain and leaves scurf sealed")
	var scurf_id := int(hidden_scurf.id)
	var mozzetta_scurf_hit := false
	guard = 0
	while guard < 40 and blocked.outcome == Sim.OUTCOME_RUNNING:
		blocked.step(idle)
		guard += 1
		for event in blocked.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == scurf_id:
				mozzetta_scurf_hit = true
	var scurf_now = blocked.pest_by_id(scurf_id)
	_expect(not mozzetta_scurf_hit and scurf_now != null and int(scurf_now.hp) == Sim.PEST_HP, "a mozzetta does not damage a scurf moth")
	var touch = Sim.new(11)
	var sealed_touch = _spawn_locked(touch, Vector2i(7, 5), [32])
	_expect(sealed_touch.hidden, "a scurf moth on the gardener stays closed with no biretta")
	touch.step(idle)
	var touched = touch.pest_by_id(int(sealed_touch.id))
	_expect(touch.player_hp == Sim.PLAYER_HP - Sim.CONTACT_DAMAGE, "contact damage still lands on a closed scurf moth")
	_expect(touched != null and int(touched.hp) == Sim.PEST_HP, "that contact does not count as a shot")
	var draff_sim = Sim.new(9)
	draff_sim.seeds = 42
	for spec in [
		[Catalog.WICK, Vector2i(6, 5)],
		[Catalog.BRIAR, Vector2i(6, 4)],
		[Catalog.FLARE, Vector2i(7, 4)],
		[Catalog.PEA, Vector2i(8, 5)],
		[Catalog.HEARTH, Vector2i(5, 5)],
		[Catalog.SHEAR, Vector2i(7, 6)],
		[Catalog.CHIME, Vector2i(8, 6)],
		[Catalog.RASP, Vector2i(9, 5)],
		[Catalog.MAUL, Vector2i(9, 6)],
		[Catalog.BILL, Vector2i(8, 4)],
		[Catalog.SHADE, Vector2i(6, 6)],
		[Catalog.COWL, Vector2i(7, 5)],
		[Catalog.HOOD, Vector2i(5, 6)],
		[Catalog.CLOAK, Vector2i(4, 6)],
		[Catalog.CAPE, Vector2i(3, 6)],
		[Catalog.SHAWL, Vector2i(2, 6)],
		[Catalog.STOLE, STOLE_TILE],
		[Catalog.MANTLE, MANTLE_TILE],
		[Catalog.TIPPET, TIPPET_TILE],
		[Catalog.WIMPLE, WIMPLE_TILE],
		[Catalog.ALB, ALB_TILE],
		[Catalog.AMICE, AMICE_TILE],
		[Catalog.ORPHREY, ORPHREY_TILE],
		[Catalog.MANIPLE, MANIPLE_TILE],
		[Catalog.CHASUBLE, CHASUBLE_TILE],
		[Catalog.DALMATIC, DALMATIC_TILE],
		[Catalog.TUNICLE, TUNICLE_TILE],
		[Catalog.ROCHET, ROCHET_TILE],
		[Catalog.COPE, COPE_TILE],
		[Catalog.SURPLICE, SURPLICE_TILE],
		[Catalog.COTTA, COTTA_TILE],
		[Catalog.CHIMERE, CHIMERE_TILE],
		[Catalog.MOZZETTA, MOZZETTA_TILE],
	]:
		var sow = Sim.Command.new()
		sow.plant_kind = int(spec[0])
		sow.tile = spec[1]
		draff_sim.step(sow)
	var every: Array = []
	for i in 33:
		every.append(i)
	var sealed = _spawn_locked(draff_sim, Vector2i(7, 4), every)
	var sealed_id := int(sealed.id)
	_expect(draff_sim.tile_mozzettas_blain(7, 4) and not draff_sim.tile_birettas_scurf(7, 4) and sealed.hidden, "every older lock leaves a scurf moth sealed")
	guard = 0
	var sealed_hit := false
	while guard < 20 and draff_sim.outcome == Sim.OUTCOME_RUNNING:
		draff_sim.step(idle)
		guard += 1
		for event in draff_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				sealed_hit = true
	var sealed_now = draff_sim.pest_by_id(sealed_id)
	_expect(not sealed_hit and sealed_now != null and int(sealed_now.hp) == Sim.PEST_HP, "a draff moth ignores shots until every lock, including the biretta, is open")
	var open_biretta = Sim.Command.new()
	open_biretta.plant_kind = Catalog.BIRETTA
	open_biretta.tile = BIRETTA_TILE
	draff_sim.step(open_biretta)
	var opened = draff_sim.pest_by_id(sealed_id)
	_expect(opened != null and not opened.hidden, "biretta plus the older locks together reveal a draff moth")
	var outside = _spawn_locked(draff_sim, Vector2i(1, 1), [32])
	_expect(outside.hidden, "a scurf moth outside the biretta seals again")
	var opened_hit := false
	guard = 0
	while guard < 160 and draff_sim.outcome == Sim.OUTCOME_RUNNING and not opened_hit:
		draff_sim.step(idle)
		guard += 1
		for event in draff_sim.events:
			if str(event.get("type", "")) == "hit" and int(event["pest_id"]) == sealed_id:
				opened_hit = true
	_expect(opened_hit, "the opened draff moth takes a hit")


func _test_sixty_eighth_nights() -> void:
	print("nights 68 and 69")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[67]["count"]) == 10 and int(Sim.WAVES[67]["interval"]) == 174 and int(Sim.WAVES[67]["shroud_every"]) == 0 and int(Sim.WAVES[67]["blain_every"]) == 0 and int(Sim.WAVES[67]["scurf_every"]) == 1 and str(Sim.WAVES[67]["name"]) == "Lees", "night 68 is ten scurf moths every 174 ticks and no other lock, and it is named Lees")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every"]
	for key in older:
		_expect(int(Sim.WAVES[67][key]) == 0, "night 68 drops %s" % key)
	_expect(int(Sim.WAVES[68]["count"]) == 16 and int(Sim.WAVES[68]["interval"]) == 60 and int(Sim.WAVES[68]["shroud_every"]) == 2 and int(Sim.WAVES[68]["blain_every"]) == 1 and int(Sim.WAVES[68]["scurf_every"]) == 1 and str(Sim.WAVES[68]["name"]) == "Draff", "night 69 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including blain and scurf, and it is named Draff")
	for key in older:
		_expect(int(Sim.WAVES[68][key]) == 1, "night 69 keeps %s" % key)
	for i in 67:
		_expect(int(Sim.WAVES[i].get("scurf_every", 0)) == 0, "night %d spawns no scurf moth" % (i + 1))
	_expect(str(Sim.WAVES[65]["name"]) == "Grit" and int(Sim.WAVES[65]["count"]) == 10 and int(Sim.WAVES[65]["interval"]) == 168 and int(Sim.WAVES[65]["blain_every"]) == 1 and int(Sim.WAVES[65]["scurf_every"]) == 0, "night 66 stays Grit: ten blain moths every 168 ticks and no scurf")
	_expect(str(Sim.WAVES[66]["name"]) == "Chaff" and int(Sim.WAVES[66]["count"]) == 16 and int(Sim.WAVES[66]["interval"]) == 60 and int(Sim.WAVES[66]["shroud_every"]) == 2 and int(Sim.WAVES[66]["blain_every"]) == 1 and int(Sim.WAVES[66]["scurf_every"]) == 0, "night 67 stays Chaff, keeps blain, and carries no scurf")
	_expect(str(Sim.WAVES[63]["name"]) == "Skim" and int(Sim.WAVES[63]["scurf_every"]) == 0, "night 64 stays Skim")
	_expect(str(Sim.WAVES[64]["name"]) == "Sinter" and int(Sim.WAVES[64]["scurf_every"]) == 0, "night 65 stays Sinter")
	_expect(str(Sim.WAVES[61]["name"]) == "Clinker", "night 62 stays Clinker")
	_expect(str(Sim.WAVES[62]["name"]) == "Dross", "night 63 stays Dross")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0 and int(Sim.WAVES[42].get("scurf_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale")
	_expect(int(Sim.WAVES[67].get("smut_every", 0)) == 0, "night 68 spawns no smut")
	_expect(int(Sim.WAVES[68].get("smut_every", 0)) == 0, "night 69 spawns no smut")
	_expect(str(Sim.WAVES[38]["name"]) == "Smut" and int(Sim.WAVES[38].get("smut_every", 0)) == 0, "night 39 stays named Smut and carries no smut lock")
	var named = Sim.new(1)
	named.wave = 68
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 68 of 81 (Lees) — 0 pests left", "night 68 heading: %s" % named.phase_text())
	named.wave = 69
	_expect(named.phase_text() == "Night 69 of 81 (Draff) — 0 pests left", "night 69 heading: %s" % named.phase_text())
	_expect(BIRETTA_TILE == Vector2i(14, 9), "the biretta landed at (14, 9), one column east of the mozzetta")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_biretta_command"), 69)
		print("  biretta seed=%s outcome=%s night=%s hp=%s scurf=%s/%s" % [run_seed, held[0], held[1], held[4], held[73], held[72]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s finishes night 69 still running with the biretta at (14, 9)" % run_seed)
		_expect(int(held[1]) == 69, "seed %s is on night 69 when the next night would be smut" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 69 at full health (%s)" % [run_seed, held[4]])

		_expect(int(held[6]) == 272 and int(held[7]) == 272, "seed %s burned every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 522 and int(held[11]) == 522, "seed %s cracked every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 506 and int(held[13]) == 506, "seed %s melted every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 490 and int(held[15]) == 490, "seed %s thawed every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 474 and int(held[17]) == 474, "seed %s cut every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 458 and int(held[19]) == 458, "seed %s cracked every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 442 and int(held[21]) == 442, "seed %s stripped every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 426 and int(held[23]) == 426, "seed %s cracked every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 410 and int(held[25]) == 410, "seed %s split every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 394 and int(held[27]) == 394, "seed %s shaded every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 378 and int(held[29]) == 378, "seed %s cowled every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 362 and int(held[31]) == 362, "seed %s hooded every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 346 and int(held[33]) == 346, "seed %s cloaked every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 330 and int(held[35]) == 330, "seed %s caped every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 314 and int(held[37]) == 314, "seed %s shawled every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 298 and int(held[39]) == 298, "seed %s stoled every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 282 and int(held[41]) == 282, "seed %s mantled every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 266 and int(held[43]) == 266, "seed %s tippetted every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 250 and int(held[45]) == 250, "seed %s wimpled every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 234 and int(held[47]) == 234, "seed %s albed every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 218 and int(held[49]) == 218, "seed %s amiced every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 202 and int(held[51]) == 202, "seed %s orphreyed every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 186 and int(held[53]) == 186, "seed %s manipled every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 170 and int(held[55]) == 170, "seed %s chasubled every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 154 and int(held[57]) == 154, "seed %s dalmaticed every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 138 and int(held[59]) == 138, "seed %s tunicled every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 122 and int(held[61]) == 122, "seed %s rocheted every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 106 and int(held[63]) == 106, "seed %s coped every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 90 and int(held[65]) == 90, "seed %s surpliced every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 74 and int(held[67]) == 74, "seed %s cottaed every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 58 and int(held[69]) == 58, "seed %s chimered every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 42 and int(held[71]) == 42, "seed %s mozzetted every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 26 and int(held[73]) == 26, "seed %s birettaed every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 0 and int(held[75]) == 0, "seed %s spawned no smut through night 69" % run_seed)
		_expect(int(held[8]) == 6 and int(held[9]) == 34, "seed %s spent the biretta and left the thirty-fifth and thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent" % run_seed)
		var fell := _play(run_seed, Callable(self, "_biretta_command"))
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 70, "seed %s dies on night 70 without a zucchetto (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s lost the night 70 fight" % run_seed)
		_expect(int(fell[72]) == 26 and int(fell[73]) == 26, "seed %s still killed the scurf moths before smut arrived" % run_seed)
		_expect(int(fell[74]) > 0 and int(fell[75]) == 0, "seed %s spawned smut on night 70 and killed none" % run_seed)
		_expect(int(fell[8]) == 6 and int(fell[9]) == 34, "seed %s still has the thirty-fifth and thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when smut arrives" % run_seed)
		var layout := _biretta_garden_layout(run_seed)
		_expect(layout["mozzetta"] == MOZZETTA_TILE, "seed %s kept the mozzetta at (13, 9)" % run_seed)
		_expect(layout["biretta"] == BIRETTA_TILE, "seed %s planted the biretta at (14, 9)" % run_seed)
		_expect(layout["zucchetto"] == Vector2i(-1, -1), "seed %s left the zucchetto unplanted" % run_seed)
		_expect(layout["chimere"] == CHIMERE_TILE and layout["cotta"] == COTTA_TILE, "seed %s kept the chimere and the cotta" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_biretta_command"), 69)
		print("  CORNER_BIRETTA seed=%s outcome=%s night=%s hp=%s scurf=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[73], missed[72]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[1]) == 69, "seed %s with a corner biretta finishes night 69 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner biretta finished night 69 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[72]) == int(missed[73]) and int(missed[72]) == 26, "seed %s corner biretta killed every scurf moth (%s/%s)" % [run_seed, missed[73], missed[72]])
		_expect(int(missed[74]) == 0 and int(missed[75]) == 0, "seed %s corner biretta spawned no smut through night 69" % run_seed)
		var corner_layout := _corner_biretta_garden_layout(run_seed)
		_expect(corner_layout["mozzetta"] == MOZZETTA_TILE and corner_layout["biretta"] == Vector2i(3, 3), "seed %s kept the mozzetta at (13, 9) and put the biretta at (3, 3)" % run_seed)
		_expect(corner_layout["chimere"] == CHIMERE_TILE and corner_layout["cotta"] == COTTA_TILE and corner_layout["surplice"] == SURPLICE_TILE, "seed %s left the chimere, the cotta, and the surplice where they were" % run_seed)
	var again := _play(42, Callable(self, "_biretta_command"))
	var replay := _play(42, Callable(self, "_biretta_command"))
	_expect(str(again) == str(replay), "same seed and biretta plan replay")


func _biretta_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_biretta_command"))


func _corner_biretta_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_biretta_command"))



# (14, 8) is one tile north of the biretta. A 608px radius there covers the biretta. The stole tile is just outside that radius. (2, 2) does not reach the biretta, so the corner zucchetto is (3, 3).
const ZUCCHETTO_TILE := Vector2i(14, 8)


func _zucchetto_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE)


func _corner_zucchetto_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, Vector2i(3, 3))


func _test_smut_rule() -> void:
	print("zucchetto smut rule")
	var east = Sim.new(4)
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.ZUCCHETTO
	sow.tile = ZUCCHETTO_TILE
	east.step(sow)
	var planted = east.plant_of_kind(Catalog.ZUCCHETTO)
	_expect(planted != null and planted.zucchettos_smut and not planted.casts_light and not planted.birettas_scurf and int(planted.damage) == 2 and int(planted.fire_ticks) == 180 and is_equal_approx(float(planted.light_radius), 608.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the zucchetto zucchettos smut, deals 2, fires every 180 ticks, and has a 608px radius, a 12px range, and a 10px shot")
	_expect(east.tile_zucchettos_smut(14, 9) and east.tile_zucchettos_smut(14, 8) and east.tile_zucchettos_smut(13, 9) and east.tile_zucchettos_smut(1, 9) and east.tile_zucchettos_smut(2, 5) and east.tile_zucchettos_smut(7, 5) and east.tile_zucchettos_smut(9, 5) and east.tile_zucchettos_smut(9, 6), "a zucchetto at (14, 8) covers the biretta, itself, the mozzetta, the alb, the stole row, the gardener, rasp, and maul")
	_expect(not east.tile_zucchettos_smut(1, 5), "the stole tile is just outside the 608px zucchetto")
	_expect(not east.tile_zucchettos_smut(1, 1) and not east.tile_zucchettos_smut(2, 2), "the northwest corner is outside the zucchetto at (14, 8)")
	_expect(east.tile_zucchettos_smut(8, 4) and east.tile_zucchettos_smut(8, 5) and east.tile_zucchettos_smut(8, 6) and east.tile_zucchettos_smut(7, 4) and east.tile_zucchettos_smut(6, 4) and east.tile_zucchettos_smut(7, 6) and east.tile_zucchettos_smut(6, 5) and east.tile_zucchettos_smut(6, 6) and east.tile_zucchettos_smut(5, 4) and east.tile_zucchettos_smut(5, 5) and east.tile_zucchettos_smut(5, 6) and east.tile_zucchettos_smut(7, 3) and east.tile_zucchettos_smut(6, 3), "that zucchetto covers every shared kill tile a Marc moth uses")
	_expect(east.tile_zucchettos_smut(14, 8) and not east.tile_lit(14, 8) and not east.tile_birettas_scurf(14, 8), "zucchetto marks its tile without lighting it or birettaing scurf")
	var biretta_only = Sim.new(4)
	var cap = Sim.Command.new()
	cap.plant_kind = Catalog.BIRETTA
	cap.tile = BIRETTA_TILE
	biretta_only.step(cap)
	_expect(biretta_only.tile_birettas_scurf(14, 9) and not biretta_only.tile_zucchettos_smut(14, 9) and not biretta_only.tile_zucchettos_smut(7, 5), "a biretta does not zucchetto smut")
	var missed_corner = Sim.new(4)
	var miss = Sim.Command.new()
	miss.plant_kind = Catalog.ZUCCHETTO
	miss.tile = Vector2i(2, 2)
	missed_corner.step(miss)
	_expect(not missed_corner.tile_zucchettos_smut(14, 9), "a zucchetto at (2, 2) does not reach the biretta")
	var corner = Sim.new(4)
	var fit = Sim.Command.new()
	fit.plant_kind = Catalog.ZUCCHETTO
	fit.tile = Vector2i(3, 3)
	corner.step(fit)
	_expect(corner.tile_zucchettos_smut(14, 9) and corner.tile_zucchettos_smut(13, 9) and corner.tile_zucchettos_smut(7, 5) and corner.tile_zucchettos_smut(8, 4) and corner.tile_zucchettos_smut(8, 5) and corner.tile_zucchettos_smut(8, 6) and corner.tile_zucchettos_smut(6, 5) and corner.tile_zucchettos_smut(5, 6), "a zucchetto at (3, 3) covers the biretta and the shared kill tiles")


func _test_seventieth_nights() -> void:
	print("nights 70 and 71")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[69]["count"]) == 10 and int(Sim.WAVES[69]["interval"]) == 180 and int(Sim.WAVES[69]["shroud_every"]) == 0 and int(Sim.WAVES[69]["scurf_every"]) == 0 and int(Sim.WAVES[69]["smut_every"]) == 1 and str(Sim.WAVES[69]["name"]) == "Husk", "night 70 is ten smut moths every 180 ticks and no other lock, and it is named Husk")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every", "scurf_every"]
	for key in older:
		_expect(int(Sim.WAVES[69][key]) == 0, "night 70 drops %s" % key)
	_expect(int(Sim.WAVES[70]["count"]) == 16 and int(Sim.WAVES[70]["interval"]) == 60 and int(Sim.WAVES[70]["shroud_every"]) == 2 and int(Sim.WAVES[70]["scurf_every"]) == 1 and int(Sim.WAVES[70]["smut_every"]) == 1 and str(Sim.WAVES[70]["name"]) == "Marc", "night 71 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including scurf and smut, and it is named Marc")
	for key in older:
		_expect(int(Sim.WAVES[70][key]) == 1, "night 71 keeps %s" % key)
	for i in 69:
		_expect(int(Sim.WAVES[i].get("smut_every", 0)) == 0, "night %d spawns no smut moth" % (i + 1))
	_expect(str(Sim.WAVES[67]["name"]) == "Lees" and int(Sim.WAVES[67].get("smut_every", 0)) == 0 and int(Sim.WAVES[67]["scurf_every"]) == 1, "night 68 stays Lees and carries no smut")
	_expect(str(Sim.WAVES[68]["name"]) == "Draff" and int(Sim.WAVES[68].get("smut_every", 0)) == 0 and int(Sim.WAVES[68]["scurf_every"]) == 1, "night 69 stays Draff, keeps scurf, and carries no smut")
	_expect(str(Sim.WAVES[65]["name"]) == "Grit" and int(Sim.WAVES[65].get("smut_every", 0)) == 0, "night 66 stays Grit")
	_expect(str(Sim.WAVES[66]["name"]) == "Chaff" and int(Sim.WAVES[66].get("smut_every", 0)) == 0, "night 67 stays Chaff")
	_expect(str(Sim.WAVES[63]["name"]) == "Skim", "night 64 stays Skim")
	_expect(str(Sim.WAVES[64]["name"]) == "Sinter", "night 65 stays Sinter")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale")
	_expect(str(Sim.WAVES[38]["name"]) == "Smut" and int(Sim.WAVES[38].get("smut_every", 0)) == 0, "night 39 stays named Smut and carries no smut lock")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	var named = Sim.new(1)
	named.wave = 70
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 70 of 81 (Husk) — 0 pests left", "night 70 heading: %s" % named.phase_text())
	named.wave = 71
	_expect(named.phase_text() == "Night 71 of 81 (Marc) — 0 pests left", "night 71 heading: %s" % named.phase_text())
	_expect(ZUCCHETTO_TILE == Vector2i(14, 8), "the zucchetto landed at (14, 8), one tile north of the biretta")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_zucchetto_command"), 71)
		print("  zucchetto seed=%s outcome=%s night=%s hp=%s smut=%s/%s" % [run_seed, held[0], held[1], held[4], held[75], held[74]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s finishes night 71 still running with the zucchetto at (14, 8)" % run_seed)
		_expect(int(held[1]) == 71, "seed %s is on night 71 when the next night would be bunt" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 71 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 280 and int(held[7]) == 280, "seed %s cleared every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 538 and int(held[11]) == 538, "seed %s cleared every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 522 and int(held[13]) == 522, "seed %s cleared every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 506 and int(held[15]) == 506, "seed %s cleared every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 490 and int(held[17]) == 490, "seed %s cleared every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 474 and int(held[19]) == 474, "seed %s cleared every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 458 and int(held[21]) == 458, "seed %s cleared every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 442 and int(held[23]) == 442, "seed %s cleared every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 426 and int(held[25]) == 426, "seed %s cleared every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 410 and int(held[27]) == 410, "seed %s cleared every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 394 and int(held[29]) == 394, "seed %s cleared every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 378 and int(held[31]) == 378, "seed %s cleared every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 362 and int(held[33]) == 362, "seed %s cleared every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 346 and int(held[35]) == 346, "seed %s cleared every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 330 and int(held[37]) == 330, "seed %s cleared every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 314 and int(held[39]) == 314, "seed %s cleared every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 298 and int(held[41]) == 298, "seed %s cleared every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 282 and int(held[43]) == 282, "seed %s cleared every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 266 and int(held[45]) == 266, "seed %s cleared every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 250 and int(held[47]) == 250, "seed %s cleared every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 234 and int(held[49]) == 234, "seed %s cleared every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 218 and int(held[51]) == 218, "seed %s cleared every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 202 and int(held[53]) == 202, "seed %s cleared every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 186 and int(held[55]) == 186, "seed %s cleared every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 170 and int(held[57]) == 170, "seed %s cleared every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 154 and int(held[59]) == 154, "seed %s cleared every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 138 and int(held[61]) == 138, "seed %s cleared every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 122 and int(held[63]) == 122, "seed %s cleared every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 106 and int(held[65]) == 106, "seed %s cleared every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 90 and int(held[67]) == 90, "seed %s cleared every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 74 and int(held[69]) == 74, "seed %s cleared every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 58 and int(held[71]) == 58, "seed %s cleared every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 42 and int(held[73]) == 42, "seed %s cleared every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 26 and int(held[75]) == 26, "seed %s cleared every smut moth (%s/%s)" % [run_seed, held[75], held[74]])
		_expect(int(held[76]) == 0 and int(held[77]) == 0, "seed %s spawned no bunt through night 71" % run_seed)
		_expect(int(held[8]) == 5 and int(held[9]) == 35, "seed %s spent the zucchetto and left the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent" % run_seed)
		var fell := _play(run_seed, Callable(self, "_zucchetto_command"))
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 72, "seed %s dies on night 72 without a cincture (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s lost the night 72 fight" % run_seed)
		_expect(int(fell[74]) == 26 and int(fell[75]) == 26, "seed %s still killed the smut moths before bunt arrived" % run_seed)
		_expect(int(fell[76]) > 0 and int(fell[77]) == 0, "seed %s spawned bunt on night 72 and killed none" % run_seed)
		_expect(int(fell[8]) == 5 and int(fell[9]) == 35, "seed %s still has the thirty-sixth and the thirty-seventh and the thirty-eighth and the thirty-ninth and the fortieth seeds unspent when bunt arrives" % run_seed)
		var layout := _zucchetto_garden_layout(run_seed)
		_expect(layout["biretta"] == BIRETTA_TILE, "seed %s kept the biretta at (14, 9)" % run_seed)
		_expect(layout["zucchetto"] == ZUCCHETTO_TILE, "seed %s planted the zucchetto at (14, 8)" % run_seed)
		_expect(layout["cincture"] == Vector2i(-1, -1), "seed %s left the cincture unplanted" % run_seed)
		_expect(layout["mozzetta"] == MOZZETTA_TILE, "seed %s kept the mozzetta at (13, 9)" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_zucchetto_command"), 71)
		print("  CORNER_ZUCCHETTO seed=%s outcome=%s night=%s hp=%s smut=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[75], missed[74]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[1]) == 71, "seed %s with a corner zucchetto finishes night 71 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner zucchetto finished night 71 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[74]) == int(missed[75]) and int(missed[74]) == 26, "seed %s corner zucchetto killed every smut moth (%s/%s)" % [run_seed, missed[75], missed[74]])
		_expect(int(missed[76]) == 0 and int(missed[77]) == 0, "seed %s corner zucchetto spawned no bunt through night 71" % run_seed)
		var corner_layout := _corner_zucchetto_garden_layout(run_seed)
		_expect(corner_layout["biretta"] == BIRETTA_TILE and corner_layout["zucchetto"] == Vector2i(3, 3), "seed %s kept the biretta at (14, 9) and put the zucchetto at (3, 3)" % run_seed)
	var again := _play(42, Callable(self, "_zucchetto_command"))
	var replay := _play(42, Callable(self, "_zucchetto_command"))
	_expect(str(again) == str(replay), "same seed and zucchetto plan replay")


func _zucchetto_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_zucchetto_command"))


func _corner_zucchetto_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_zucchetto_command"))



# (14, 7) is one tile north of the zucchetto. A 624px radius there covers the zucchetto. The tile (2, 0) is just outside that radius. (2, 2) reaches the zucchetto, so the corner cincture stays at (2, 2). (1, 1) does not.
const CINCTURE_TILE := Vector2i(14, 7)


func _cincture_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE)


func _corner_cincture_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, Vector2i(2, 2))


func _cincture_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_cincture_command"))


func _corner_cincture_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_cincture_command"))


func _test_bunt_rule() -> void:
	print("cincture bunt rule")
	_expect(Sim.new(1).is_plantable(CINCTURE_TILE), "(14, 7) is plantable")
	var east = Sim.new(4)
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.CINCTURE
	sow.tile = CINCTURE_TILE
	east.step(sow)
	var planted = east.plant_of_kind(Catalog.CINCTURE)
	_expect(planted != null and planted.cinctures_bunt and not planted.casts_light and not planted.zucchettos_smut and int(planted.damage) == 2 and int(planted.fire_ticks) == 186 and is_equal_approx(float(planted.light_radius), 624.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the cincture cinctures bunt, deals 2, fires every 186 ticks, and has a 624px radius, a 12px range, and a 10px shot")
	_expect(east.tile_cinctures_bunt(14, 8) and east.tile_cinctures_bunt(14, 7) and east.tile_cinctures_bunt(14, 9) and east.tile_cinctures_bunt(13, 9) and east.tile_cinctures_bunt(1, 9) and east.tile_cinctures_bunt(1, 5) and east.tile_cinctures_bunt(2, 5) and east.tile_cinctures_bunt(7, 5) and east.tile_cinctures_bunt(9, 5) and east.tile_cinctures_bunt(9, 6), "a cincture at (14, 7) covers the zucchetto, itself, the biretta, the mozzetta, the alb, the stole, the stole row, the gardener, rasp, and maul")
	_expect(not east.tile_cinctures_bunt(2, 0), "the tile (2, 0) is just outside the 624px cincture")
	_expect(not east.tile_cinctures_bunt(1, 1), "the northwest corner is outside the cincture at (14, 7)")
	_expect(east.tile_cinctures_bunt(8, 4) and east.tile_cinctures_bunt(8, 5) and east.tile_cinctures_bunt(8, 6) and east.tile_cinctures_bunt(7, 4) and east.tile_cinctures_bunt(6, 4) and east.tile_cinctures_bunt(7, 6) and east.tile_cinctures_bunt(6, 5) and east.tile_cinctures_bunt(6, 6) and east.tile_cinctures_bunt(5, 4) and east.tile_cinctures_bunt(5, 5) and east.tile_cinctures_bunt(5, 6) and east.tile_cinctures_bunt(7, 3) and east.tile_cinctures_bunt(6, 3), "that cincture covers every shared kill tile a Trub moth uses")
	_expect(east.tile_cinctures_bunt(14, 7) and not east.tile_lit(14, 7) and not east.tile_zucchettos_smut(14, 7), "cincture marks its tile without lighting it or zucchettoing smut")
	var zucchetto_only = Sim.new(4)
	var cap = Sim.Command.new()
	cap.plant_kind = Catalog.ZUCCHETTO
	cap.tile = ZUCCHETTO_TILE
	zucchetto_only.step(cap)
	_expect(zucchetto_only.tile_zucchettos_smut(14, 8) and not zucchetto_only.tile_cinctures_bunt(14, 8) and not zucchetto_only.tile_cinctures_bunt(7, 5), "a zucchetto does not cincture bunt")
	var missed_corner = Sim.new(4)
	var miss = Sim.Command.new()
	miss.plant_kind = Catalog.CINCTURE
	miss.tile = Vector2i(1, 1)
	missed_corner.step(miss)
	_expect(not missed_corner.tile_cinctures_bunt(14, 8), "a cincture at (1, 1) does not reach the zucchetto")
	var corner = Sim.new(4)
	var fit = Sim.Command.new()
	fit.plant_kind = Catalog.CINCTURE
	fit.tile = Vector2i(2, 2)
	corner.step(fit)
	_expect(corner.tile_cinctures_bunt(14, 8) and corner.tile_cinctures_bunt(14, 7) and corner.tile_cinctures_bunt(7, 5) and corner.tile_cinctures_bunt(8, 4) and corner.tile_cinctures_bunt(8, 5) and corner.tile_cinctures_bunt(8, 6) and corner.tile_cinctures_bunt(6, 5) and corner.tile_cinctures_bunt(5, 6), "a cincture at (2, 2) covers the zucchetto and the shared kill tiles")
	_expect(not corner.tile_cinctures_bunt(14, 9), "a cincture at (2, 2) does not reach the biretta")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.CINCTURE
	sow_only.tile = CINCTURE_TILE
	only.step(sow_only)
	var sealed_smut = _spawn_locked(only, CINCTURE_TILE, [33, 34])
	var opened_bunt = _spawn_locked(only, CINCTURE_TILE, [34])
	_expect(sealed_smut.hidden and sealed_smut.bunted and sealed_smut.smutted, "smut stays sealed on a cincture tile when bunt is also up")
	_expect(not opened_bunt.hidden and opened_bunt.bunted and not opened_bunt.smutted, "bunt alone opens on the cincture tile")


func _test_seventy_second_nights() -> void:
	print("nights 72 and 73")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[71]["count"]) == 10 and int(Sim.WAVES[71]["interval"]) == 186 and int(Sim.WAVES[71]["shroud_every"]) == 0 and int(Sim.WAVES[71]["smut_every"]) == 0 and int(Sim.WAVES[71]["bunt_every"]) == 1 and str(Sim.WAVES[71]["name"]) == "Bran", "night 72 is ten bunt moths every 186 ticks and no other lock, and it is named Bran")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every", "scurf_every", "smut_every"]
	for key in older:
		_expect(int(Sim.WAVES[71][key]) == 0, "night 72 drops %s" % key)
	_expect(int(Sim.WAVES[72]["count"]) == 16 and int(Sim.WAVES[72]["interval"]) == 60 and int(Sim.WAVES[72]["shroud_every"]) == 2 and int(Sim.WAVES[72]["smut_every"]) == 1 and int(Sim.WAVES[72]["bunt_every"]) == 1 and int(Sim.WAVES[72].get("ergot_every", 0)) == 0 and str(Sim.WAVES[72]["name"]) == "Trub", "night 73 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including smut and bunt, and it is named Trub")
	_expect(int(Sim.WAVES[71].get("ergot_every", 0)) == 0 and int(Sim.WAVES[72].get("ergot_every", 0)) == 0, "nights 72 and 73 carry no ergot, so a cincture misses them")
	for key in older:
		_expect(int(Sim.WAVES[72][key]) == 1, "night 73 keeps %s" % key)
	for i in 71:
		_expect(int(Sim.WAVES[i].get("bunt_every", 0)) == 0, "night %d spawns no bunt moth" % (i + 1))
	_expect(str(Sim.WAVES[69]["name"]) == "Husk" and int(Sim.WAVES[69].get("bunt_every", 0)) == 0 and int(Sim.WAVES[69]["smut_every"]) == 1, "night 70 stays Husk and carries no bunt")
	_expect(str(Sim.WAVES[70]["name"]) == "Marc" and int(Sim.WAVES[70].get("bunt_every", 0)) == 0 and int(Sim.WAVES[70]["smut_every"]) == 1, "night 71 stays Marc, keeps smut, and carries no bunt")
	_expect(str(Sim.WAVES[67]["name"]) == "Lees" and int(Sim.WAVES[67].get("bunt_every", 0)) == 0, "night 68 stays Lees")
	_expect(str(Sim.WAVES[68]["name"]) == "Draff" and int(Sim.WAVES[68].get("bunt_every", 0)) == 0, "night 69 stays Draff")
	_expect(str(Sim.WAVES[38]["name"]) == "Smut" and int(Sim.WAVES[38].get("smut_every", 0)) == 0 and int(Sim.WAVES[38].get("bunt_every", 0)) == 0, "night 39 stays named Smut and carries no smut lock")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale")
	var named = Sim.new(1)
	named.wave = 72
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 72 of 81 (Bran) — 0 pests left", "night 72 heading: %s" % named.phase_text())
	named.wave = 73
	_expect(named.phase_text() == "Night 73 of 81 (Trub) — 0 pests left", "night 73 heading: %s" % named.phase_text())
	_expect(CINCTURE_TILE == Vector2i(14, 7), "the cincture landed at (14, 7), one tile north of the zucchetto")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_cincture_command"), 73)
		print("  cincture seed=%s outcome=%s night=%s hp=%s bunt=%s/%s" % [run_seed, held[0], held[1], held[4], held[77], held[76]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s finishes night 73 still running with the cincture at (14, 7)" % run_seed)
		_expect(int(held[1]) == 73, "seed %s is on night 73 when the next night would be ergot" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 73 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 288 and int(held[7]) == 288, "seed %s cleared every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 554 and int(held[11]) == 554, "seed %s cleared every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 538 and int(held[13]) == 538, "seed %s cleared every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 522 and int(held[15]) == 522, "seed %s cleared every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 506 and int(held[17]) == 506, "seed %s cleared every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 490 and int(held[19]) == 490, "seed %s cleared every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 474 and int(held[21]) == 474, "seed %s cleared every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 458 and int(held[23]) == 458, "seed %s cleared every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 442 and int(held[25]) == 442, "seed %s cleared every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 426 and int(held[27]) == 426, "seed %s cleared every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 410 and int(held[29]) == 410, "seed %s cleared every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 394 and int(held[31]) == 394, "seed %s cleared every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 378 and int(held[33]) == 378, "seed %s cleared every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 362 and int(held[35]) == 362, "seed %s cleared every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 346 and int(held[37]) == 346, "seed %s cleared every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 330 and int(held[39]) == 330, "seed %s cleared every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 314 and int(held[41]) == 314, "seed %s cleared every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 298 and int(held[43]) == 298, "seed %s cleared every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 282 and int(held[45]) == 282, "seed %s cleared every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 266 and int(held[47]) == 266, "seed %s cleared every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 250 and int(held[49]) == 250, "seed %s cleared every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 234 and int(held[51]) == 234, "seed %s cleared every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 218 and int(held[53]) == 218, "seed %s cleared every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 202 and int(held[55]) == 202, "seed %s cleared every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 186 and int(held[57]) == 186, "seed %s cleared every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 170 and int(held[59]) == 170, "seed %s cleared every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 154 and int(held[61]) == 154, "seed %s cleared every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 138 and int(held[63]) == 138, "seed %s cleared every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 122 and int(held[65]) == 122, "seed %s cleared every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 106 and int(held[67]) == 106, "seed %s cleared every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 90 and int(held[69]) == 90, "seed %s cleared every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 74 and int(held[71]) == 74, "seed %s cleared every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 58 and int(held[73]) == 58, "seed %s cleared every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 42 and int(held[75]) == 42, "seed %s cleared every smut moth (%s/%s)" % [run_seed, held[75], held[74]])
		_expect(int(held[76]) == 26 and int(held[77]) == 26, "seed %s cleared every bunt moth (%s/%s)" % [run_seed, held[77], held[76]])
		_expect(int(held[78]) == 0 and int(held[79]) == 0, "seed %s spawned no ergot through night 73" % run_seed)
		_expect(int(held[8]) == 4 and int(held[9]) == 36, "seed %s spent the cincture and left the thirty-seventh and thirty-eighth and thirty-ninth and fortieth seeds unspent" % run_seed)
		var fell := _play(run_seed, Callable(self, "_cincture_command"))
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 74, "seed %s dies on night 74 without a vimpa (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[4]) == 0, "seed %s lost the night 74 fight" % run_seed)
		_expect(int(fell[76]) == 26 and int(fell[77]) == 26, "seed %s still killed the bunt moths before ergot arrived" % run_seed)
		_expect(int(fell[78]) > 0 and int(fell[79]) == 0, "seed %s spawned ergot on night 74 and killed none" % run_seed)
		_expect(int(fell[8]) == 4 and int(fell[9]) == 36, "seed %s still has the thirty-seventh and thirty-eighth and thirty-ninth and fortieth seeds unspent when ergot arrives" % run_seed)
		var layout := _cincture_garden_layout(run_seed)
		_expect(layout["zucchetto"] == ZUCCHETTO_TILE, "seed %s kept the zucchetto at (14, 8)" % run_seed)
		_expect(layout["cincture"] == CINCTURE_TILE, "seed %s planted the cincture at (14, 7)" % run_seed)
		_expect(layout["vimpa"] == Vector2i(-1, -1), "seed %s left the vimpa unplanted" % run_seed)
		_expect(layout["biretta"] == BIRETTA_TILE, "seed %s kept the biretta at (14, 9)" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_cincture_command"), 73)
		print("  CORNER_CINCTURE seed=%s outcome=%s night=%s hp=%s bunt=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[77], missed[76]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[1]) == 73, "seed %s with a corner cincture finishes night 73 (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner cincture finished night 73 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[76]) == int(missed[77]) and int(missed[76]) == 26, "seed %s corner cincture killed every bunt moth (%s/%s)" % [run_seed, missed[77], missed[76]])
		_expect(int(missed[78]) == 0 and int(missed[79]) == 0, "seed %s corner cincture spawned no ergot through night 73" % run_seed)
		var corner_layout := _corner_cincture_garden_layout(run_seed)
		_expect(corner_layout["zucchetto"] == ZUCCHETTO_TILE and corner_layout["cincture"] == Vector2i(2, 2), "seed %s kept the zucchetto at (14, 8) and put the cincture at (2, 2)" % run_seed)
	var again := _play(42, Callable(self, "_cincture_command"))
	var replay := _play(42, Callable(self, "_cincture_command"))
	_expect(str(again) == str(replay), "same seed and cincture plan replay")



# (14, 6) is one tile north of the cincture. A 640px radius there covers the cincture. The west file (0, 6) is just outside that radius. (2, 2) reaches the cincture, so the corner vimpa stays at (2, 2). (1, 1) does not.
const VIMPA_TILE := Vector2i(14, 6)


func _vimpa_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE)


func _corner_vimpa_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, Vector2i(2, 2))


func _vimpa_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_vimpa_command"))


func _corner_vimpa_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_vimpa_command"))


func _test_ergot_rule() -> void:
	print("vimpa ergot rule")
	_expect(Sim.new(1).is_plantable(VIMPA_TILE), "(14, 6) is plantable")
	var east = Sim.new(4)
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.VIMPA
	sow.tile = VIMPA_TILE
	east.step(sow)
	var planted = east.plant_of_kind(Catalog.VIMPA)
	_expect(planted != null and planted.vimpas_ergot and not planted.casts_light and not planted.cinctures_bunt and int(planted.damage) == 2 and int(planted.fire_ticks) == 192 and is_equal_approx(float(planted.light_radius), 640.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the vimpa vimpas ergot, deals 2, fires every 192 ticks, and has a 640px radius, a 12px range, and a 10px shot")
	_expect(east.tile_vimpas_ergot(14, 7) and east.tile_vimpas_ergot(14, 6) and east.tile_vimpas_ergot(14, 8) and east.tile_vimpas_ergot(14, 9) and east.tile_vimpas_ergot(13, 9) and east.tile_vimpas_ergot(1, 9) and east.tile_vimpas_ergot(1, 5) and east.tile_vimpas_ergot(2, 5) and east.tile_vimpas_ergot(7, 5) and east.tile_vimpas_ergot(9, 5) and east.tile_vimpas_ergot(9, 6), "a vimpa at (14, 6) covers the cincture, itself, the zucchetto, the biretta, the mozzetta, the alb, the stole, the stole row, the gardener, rasp, and maul")
	_expect(not east.tile_vimpas_ergot(0, 6), "the west file (0, 6) is just outside the 640px vimpa")
	_expect(east.tile_vimpas_ergot(1, 1), "the northwest corner is inside the vimpa at (14, 6)")
	_expect(east.tile_vimpas_ergot(8, 4) and east.tile_vimpas_ergot(8, 5) and east.tile_vimpas_ergot(8, 6) and east.tile_vimpas_ergot(7, 4) and east.tile_vimpas_ergot(6, 4) and east.tile_vimpas_ergot(7, 6) and east.tile_vimpas_ergot(6, 5) and east.tile_vimpas_ergot(6, 6) and east.tile_vimpas_ergot(5, 4) and east.tile_vimpas_ergot(5, 5) and east.tile_vimpas_ergot(5, 6) and east.tile_vimpas_ergot(7, 3) and east.tile_vimpas_ergot(6, 3), "that vimpa covers every shared kill tile a Wort moth uses")
	_expect(east.tile_vimpas_ergot(14, 6) and not east.tile_lit(14, 6) and not east.tile_cinctures_bunt(14, 6), "vimpa marks its tile without lighting it or cincturing bunt")
	var cincture_only = Sim.new(4)
	var cord = Sim.Command.new()
	cord.plant_kind = Catalog.CINCTURE
	cord.tile = CINCTURE_TILE
	cincture_only.step(cord)
	_expect(cincture_only.tile_cinctures_bunt(14, 7) and not cincture_only.tile_vimpas_ergot(14, 7) and not cincture_only.tile_vimpas_ergot(7, 5), "a cincture does not vimpa ergot")
	var missed_corner = Sim.new(4)
	var miss = Sim.Command.new()
	miss.plant_kind = Catalog.VIMPA
	miss.tile = Vector2i(1, 1)
	missed_corner.step(miss)
	_expect(not missed_corner.tile_vimpas_ergot(14, 7), "a vimpa at (1, 1) does not reach the cincture")
	var corner = Sim.new(4)
	var fit = Sim.Command.new()
	fit.plant_kind = Catalog.VIMPA
	fit.tile = Vector2i(2, 2)
	corner.step(fit)
	_expect(corner.tile_vimpas_ergot(14, 7) and corner.tile_vimpas_ergot(14, 6) and corner.tile_vimpas_ergot(7, 5) and corner.tile_vimpas_ergot(8, 4) and corner.tile_vimpas_ergot(8, 5) and corner.tile_vimpas_ergot(8, 6) and corner.tile_vimpas_ergot(6, 5) and corner.tile_vimpas_ergot(5, 6), "a vimpa at (2, 2) covers the cincture and the shared kill tiles")
	_expect(corner.tile_vimpas_ergot(14, 9), "a vimpa at (2, 2) also reaches the biretta")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.VIMPA
	sow_only.tile = VIMPA_TILE
	only.step(sow_only)
	var sealed_bunt = _spawn_locked(only, VIMPA_TILE, [34, 35])
	var opened_ergot = _spawn_locked(only, VIMPA_TILE, [35])
	_expect(sealed_bunt.hidden and sealed_bunt.ergoted and sealed_bunt.bunted, "bunt stays sealed on a vimpa tile when ergot is also up")
	_expect(not opened_ergot.hidden and opened_ergot.ergoted and not opened_ergot.bunted, "ergot alone opens on the vimpa tile")
	var bare = Sim.new(6)
	var sow_bare = Sim.Command.new()
	sow_bare.plant_kind = Catalog.CINCTURE
	sow_bare.tile = CINCTURE_TILE
	bare.step(sow_bare)
	var missed_ergot = _spawn_locked(bare, CINCTURE_TILE, [35])
	_expect(missed_ergot.hidden and missed_ergot.ergoted and not missed_ergot.bunted, "ergot stays sealed on a cincture tile")


func _test_seventy_fourth_nights() -> void:
	print("nights 74 and 75")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[73]["count"]) == 10 and int(Sim.WAVES[73]["interval"]) == 192 and int(Sim.WAVES[73]["shroud_every"]) == 0 and int(Sim.WAVES[73]["bunt_every"]) == 0 and int(Sim.WAVES[73]["ergot_every"]) == 1 and str(Sim.WAVES[73]["name"]) == "Grist", "night 74 is ten ergot moths every 192 ticks and no other lock, and it is named Grist")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every", "scurf_every", "smut_every", "bunt_every"]
	for key in older:
		_expect(int(Sim.WAVES[73][key]) == 0, "night 74 drops %s" % key)
	_expect(int(Sim.WAVES[74]["count"]) == 16 and int(Sim.WAVES[74]["interval"]) == 60 and int(Sim.WAVES[74]["shroud_every"]) == 2 and int(Sim.WAVES[74]["bunt_every"]) == 1 and int(Sim.WAVES[74]["ergot_every"]) == 1 and str(Sim.WAVES[74]["name"]) == "Wort", "night 75 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including bunt and ergot, and it is named Wort")
	for key in older:
		_expect(int(Sim.WAVES[74][key]) == 1, "night 75 keeps %s" % key)
	for i in 73:
		_expect(int(Sim.WAVES[i].get("ergot_every", 0)) == 0, "night %d spawns no ergot moth" % (i + 1))
	_expect(str(Sim.WAVES[71]["name"]) == "Bran" and int(Sim.WAVES[71].get("ergot_every", 0)) == 0 and int(Sim.WAVES[71]["bunt_every"]) == 1, "night 72 stays Bran and carries no ergot")
	_expect(str(Sim.WAVES[72]["name"]) == "Trub" and int(Sim.WAVES[72].get("ergot_every", 0)) == 0 and int(Sim.WAVES[72]["bunt_every"]) == 1, "night 73 stays Trub, keeps bunt, and carries no ergot")
	_expect(str(Sim.WAVES[69]["name"]) == "Husk" and int(Sim.WAVES[69].get("ergot_every", 0)) == 0, "night 70 stays Husk")
	_expect(str(Sim.WAVES[70]["name"]) == "Marc" and int(Sim.WAVES[70].get("ergot_every", 0)) == 0, "night 71 stays Marc")
	_expect(str(Sim.WAVES[40]["name"]) == "Ergot" and int(Sim.WAVES[40].get("ergot_every", 0)) == 0 and int(Sim.WAVES[40]["mildew_every"]) == 1, "night 41 stays named Ergot and carries no ergot lock")
	_expect(str(Sim.WAVES[38]["name"]) == "Smut" and int(Sim.WAVES[38].get("smut_every", 0)) == 0 and int(Sim.WAVES[38].get("ergot_every", 0)) == 0, "night 39 stays named Smut and carries no smut lock")
	_expect(str(Sim.WAVES[42]["name"]) == "Brand" and int(Sim.WAVES[42].get("brand_every", 0)) == 0, "night 43 stays named Brand and carries no brand lock")
	_expect(str(Sim.WAVES[15]["name"]) == "Scale", "night 16 stays named Scale")
	var named = Sim.new(1)
	named.wave = 74
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 74 of 81 (Grist) — 0 pests left", "night 74 heading: %s" % named.phase_text())
	named.wave = 75
	_expect(named.phase_text() == "Night 75 of 81 (Wort) — 0 pests left", "night 75 heading: %s" % named.phase_text())
	_expect(VIMPA_TILE == Vector2i(14, 6), "the vimpa landed at (14, 6), one tile north of the cincture")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_vimpa_command"), 75)
		print("  vimpa seed=%s outcome=%s night=%s hp=%s ergot=%s/%s" % [run_seed, held[0], held[1], held[4], held[79], held[78]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING and int(held[2]) == Sim.PHASE_PLANT, "seed %s finishes night 75 still running with the vimpa at (14, 6)" % run_seed)
		_expect(int(held[1]) == 75, "seed %s is on night 75 when the next night would be canker" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 75 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 296 and int(held[7]) == 296, "seed %s cleared every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 570 and int(held[11]) == 570, "seed %s cleared every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 554 and int(held[13]) == 554, "seed %s cleared every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 538 and int(held[15]) == 538, "seed %s cleared every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 522 and int(held[17]) == 522, "seed %s cleared every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 506 and int(held[19]) == 506, "seed %s cleared every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 490 and int(held[21]) == 490, "seed %s cleared every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 474 and int(held[23]) == 474, "seed %s cleared every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 458 and int(held[25]) == 458, "seed %s cleared every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 442 and int(held[27]) == 442, "seed %s cleared every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 426 and int(held[29]) == 426, "seed %s cleared every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 410 and int(held[31]) == 410, "seed %s cleared every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 394 and int(held[33]) == 394, "seed %s cleared every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 378 and int(held[35]) == 378, "seed %s cleared every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 362 and int(held[37]) == 362, "seed %s cleared every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 346 and int(held[39]) == 346, "seed %s cleared every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 330 and int(held[41]) == 330, "seed %s cleared every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 314 and int(held[43]) == 314, "seed %s cleared every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 298 and int(held[45]) == 298, "seed %s cleared every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 282 and int(held[47]) == 282, "seed %s cleared every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 266 and int(held[49]) == 266, "seed %s cleared every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 250 and int(held[51]) == 250, "seed %s cleared every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 234 and int(held[53]) == 234, "seed %s cleared every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 218 and int(held[55]) == 218, "seed %s cleared every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 202 and int(held[57]) == 202, "seed %s cleared every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 186 and int(held[59]) == 186, "seed %s cleared every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 170 and int(held[61]) == 170, "seed %s cleared every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 154 and int(held[63]) == 154, "seed %s cleared every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 138 and int(held[65]) == 138, "seed %s cleared every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 122 and int(held[67]) == 122, "seed %s cleared every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 106 and int(held[69]) == 106, "seed %s cleared every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 90 and int(held[71]) == 90, "seed %s cleared every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 74 and int(held[73]) == 74, "seed %s cleared every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 58 and int(held[75]) == 58, "seed %s cleared every smut moth (%s/%s)" % [run_seed, held[75], held[74]])
		_expect(int(held[76]) == 42 and int(held[77]) == 42, "seed %s cleared every bunt moth (%s/%s)" % [run_seed, held[77], held[76]])
		_expect(int(held[78]) == 26 and int(held[79]) == 26, "seed %s cleared every ergot moth (%s/%s)" % [run_seed, held[79], held[78]])
		_expect(int(held[80]) == 0 and int(held[81]) == 0, "seed %s spawned no canker through night 75" % run_seed)
		_expect(int(held[8]) == 3 and int(held[9]) == 37, "seed %s spent the vimpa and left the thirty-eighth and thirty-ninth and fortieth seeds unspent" % run_seed)
		var fell := _play(run_seed, Callable(self, "_vimpa_command"))
		print("  VIMPA_MISS seed=%s outcome=%s night=%s hp=%s canker=%s/%s ergot=%s/%s" % [run_seed, fell[0], fell[1], fell[4], fell[81], fell[80], fell[79], fell[78]])
		_expect(int(fell[0]) == Sim.OUTCOME_LOST and int(fell[1]) == 76, "seed %s vimpa garden dies on night 76 (outcome %s night %s)" % [run_seed, fell[0], fell[1]])
		_expect(int(fell[80]) > 0 and int(fell[81]) == 0, "seed %s spawned canker and killed none (%s/%s)" % [run_seed, fell[81], fell[80]])
		_expect(int(fell[78]) == 26 and int(fell[79]) == 26, "seed %s kept ergot cleared at 26/26 while canker stayed sealed (%s/%s)" % [run_seed, fell[79], fell[78]])
		var layout := _vimpa_garden_layout(run_seed)
		_expect(layout["cincture"] == CINCTURE_TILE, "seed %s kept the cincture at (14, 7)" % run_seed)
		_expect(layout["vimpa"] == VIMPA_TILE, "seed %s planted the vimpa at (14, 6)" % run_seed)
		_expect(layout["sudarium"] == Vector2i(-1, -1), "seed %s left the sudarium unplanted" % run_seed)
		_expect(layout["zucchetto"] == ZUCCHETTO_TILE, "seed %s kept the zucchetto at (14, 8)" % run_seed)
		var missed := _play(run_seed, Callable(self, "_corner_vimpa_command"), 75)
		print("  CORNER_VIMPA seed=%s outcome=%s night=%s hp=%s ergot=%s/%s" % [run_seed, missed[0], missed[1], missed[4], missed[79], missed[78]])
		_expect(int(missed[0]) == Sim.OUTCOME_RUNNING and int(missed[1]) == 75 and int(missed[2]) == Sim.PHASE_PLANT, "seed %s with a corner vimpa finishes night 75 still running (outcome %s night %s)" % [run_seed, missed[0], missed[1]])
		_expect(int(missed[4]) == 100, "seed %s corner vimpa finished night 75 at full health (%s)" % [run_seed, missed[4]])
		_expect(int(missed[78]) == int(missed[79]) and int(missed[78]) == 26, "seed %s corner vimpa killed every ergot moth (%s/%s)" % [run_seed, missed[79], missed[78]])
		_expect(int(missed[80]) == 0 and int(missed[81]) == 0, "seed %s corner vimpa spawned no canker" % run_seed)
		var corner_layout := _corner_vimpa_garden_layout(run_seed)
		_expect(corner_layout["cincture"] == CINCTURE_TILE and corner_layout["vimpa"] == Vector2i(2, 2), "seed %s kept the cincture at (14, 7) and put the vimpa at (2, 2)" % run_seed)
	var again := _play(42, Callable(self, "_vimpa_command"))
	var replay := _play(42, Callable(self, "_vimpa_command"))
	_expect(str(again) == str(replay), "same seed and vimpa plan replay")



# (14, 5) is one tile north of the vimpa. A 656px radius there covers the vimpa. The west file (0, 2) is just outside that radius. (2, 2) reaches the vimpa, so the corner sudarium stays at (2, 2). (1, 1) also reaches the vimpa.
const SUDARIUM_TILE := Vector2i(14, 5)
# (14, 4) is one tile north of the sudarium. A 672px radius there covers the sudarium. The tile (0, 9) is just outside that radius. (2, 2) reaches the sudarium, so the corner fanon stays at (2, 2). (1, 1) also reaches the sudarium.
const FANON_TILE := Vector2i(14, 4)
const ORALE_TILE := Vector2i(14, 3)


func _sudarium_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE, SUDARIUM_TILE)


func _corner_sudarium_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE, Vector2i(2, 2))


func _sudarium_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_sudarium_command"))


func _corner_sudarium_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_sudarium_command"))


func _fanon_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE, SUDARIUM_TILE, FANON_TILE)


func _corner_fanon_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE, SUDARIUM_TILE, Vector2i(2, 2))


func _fanon_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_fanon_command"))


func _corner_fanon_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_fanon_command"))

func _orale_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE, SUDARIUM_TILE, FANON_TILE, ORALE_TILE)


func _corner_orale_command(sim):
	return _garden_command(sim, Vector2i(6, 5), Vector2i(6, 4), Vector2i(7, 4), Vector2i(5, 5), Vector2i(7, 6), Vector2i(8, 6), Vector2i(9, 5), Vector2i(9, 6), Vector2i(8, 4), Vector2i(6, 6), false, Vector2i(7, 5), Vector2i(5, 6), Vector2i(4, 6), Vector2i(3, 6), Vector2i(2, 6), STOLE_TILE, MANTLE_TILE, TIPPET_TILE, WIMPLE_TILE, ALB_TILE, AMICE_TILE, ORPHREY_TILE, MANIPLE_TILE, CHASUBLE_TILE, DALMATIC_TILE, TUNICLE_TILE, ROCHET_TILE, COPE_TILE, SURPLICE_TILE, COTTA_TILE, CHIMERE_TILE, MOZZETTA_TILE, BIRETTA_TILE, ZUCCHETTO_TILE, CINCTURE_TILE, VIMPA_TILE, SUDARIUM_TILE, FANON_TILE, Vector2i(2, 2))


func _orale_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_orale_command"))


func _corner_orale_garden_layout(seed_value: int) -> Dictionary:
	return _layout_for(seed_value, Callable(self, "_corner_orale_command"))




func _test_canker_rule() -> void:
	print("sudarium canker rule")
	_expect(Sim.new(1).is_plantable(SUDARIUM_TILE), "(14, 5) is plantable")
	var east = Sim.new(4)
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.SUDARIUM
	sow.tile = SUDARIUM_TILE
	east.step(sow)
	var planted = east.plant_of_kind(Catalog.SUDARIUM)
	_expect(planted != null and planted.sudariums_canker and not planted.casts_light and not planted.vimpas_ergot and not planted.cinctures_bunt and int(planted.damage) == 2 and int(planted.fire_ticks) == 198 and is_equal_approx(float(planted.light_radius), 656.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the sudarium sudariums canker, deals 2, fires every 198 ticks, and has a 656px radius, a 12px range, and a 10px shot")
	_expect(east.tile_sudariums_canker(14, 6) and east.tile_sudariums_canker(14, 5) and east.tile_sudariums_canker(14, 7) and east.tile_sudariums_canker(14, 8) and east.tile_sudariums_canker(14, 9) and east.tile_sudariums_canker(13, 9) and east.tile_sudariums_canker(1, 9) and east.tile_sudariums_canker(1, 5) and east.tile_sudariums_canker(7, 5) and east.tile_sudariums_canker(9, 5) and east.tile_sudariums_canker(9, 6), "a sudarium at (14, 5) covers the vimpa, itself, the cincture, the zucchetto, the biretta, the mozzetta, the alb, the stole, the gardener, rasp, and maul")
	_expect(not east.tile_sudariums_canker(0, 2), "the west file (0, 2) is just outside the 656px sudarium")
	_expect(east.tile_sudariums_canker(1, 1), "the northwest corner is inside the sudarium at (14, 5)")
	_expect(east.tile_sudariums_canker(8, 4) and east.tile_sudariums_canker(8, 5) and east.tile_sudariums_canker(8, 6) and east.tile_sudariums_canker(7, 4) and east.tile_sudariums_canker(6, 4) and east.tile_sudariums_canker(7, 6) and east.tile_sudariums_canker(6, 5) and east.tile_sudariums_canker(6, 6) and east.tile_sudariums_canker(5, 4) and east.tile_sudariums_canker(5, 5) and east.tile_sudariums_canker(5, 6) and east.tile_sudariums_canker(7, 3) and east.tile_sudariums_canker(6, 3), "that sudarium covers every shared kill tile a Sparge moth uses")
	_expect(east.tile_sudariums_canker(14, 5) and not east.tile_lit(14, 5) and not east.tile_vimpas_ergot(14, 5), "sudarium marks its tile without lighting it or vimpaing ergot")
	var vimpa_only = Sim.new(4)
	var veil = Sim.Command.new()
	veil.plant_kind = Catalog.VIMPA
	veil.tile = VIMPA_TILE
	vimpa_only.step(veil)
	_expect(vimpa_only.tile_vimpas_ergot(14, 6) and not vimpa_only.tile_sudariums_canker(14, 6) and not vimpa_only.tile_sudariums_canker(7, 5), "a vimpa does not sudarium canker")
	var near = Sim.new(4)
	var close = Sim.Command.new()
	close.plant_kind = Catalog.SUDARIUM
	close.tile = Vector2i(1, 1)
	near.step(close)
	_expect(near.tile_sudariums_canker(14, 6) and near.tile_sudariums_canker(14, 7), "a sudarium at (1, 1) reaches the vimpa and the cincture")
	var corner = Sim.new(4)
	var fit = Sim.Command.new()
	fit.plant_kind = Catalog.SUDARIUM
	fit.tile = Vector2i(2, 2)
	corner.step(fit)
	_expect(corner.tile_sudariums_canker(14, 6) and corner.tile_sudariums_canker(14, 5) and corner.tile_sudariums_canker(7, 5) and corner.tile_sudariums_canker(8, 4) and corner.tile_sudariums_canker(8, 5) and corner.tile_sudariums_canker(8, 6) and corner.tile_sudariums_canker(6, 5) and corner.tile_sudariums_canker(5, 6), "a sudarium at (2, 2) covers the vimpa and the shared kill tiles")
	_expect(corner.tile_sudariums_canker(14, 9), "a sudarium at (2, 2) also reaches the biretta")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.SUDARIUM
	sow_only.tile = SUDARIUM_TILE
	only.step(sow_only)
	var sealed_ergot = _spawn_locked(only, SUDARIUM_TILE, [35, 36])
	var opened_canker = _spawn_locked(only, SUDARIUM_TILE, [36])
	_expect(sealed_ergot.hidden and sealed_ergot.cankered and sealed_ergot.ergoted, "ergot stays sealed on a sudarium tile when canker is also up")
	_expect(not opened_canker.hidden and opened_canker.cankered and not opened_canker.ergoted, "canker alone opens on the sudarium tile")
	var bare = Sim.new(6)
	var sow_bare = Sim.Command.new()
	sow_bare.plant_kind = Catalog.VIMPA
	sow_bare.tile = VIMPA_TILE
	bare.step(sow_bare)
	var missed_canker = _spawn_locked(bare, VIMPA_TILE, [36])
	_expect(missed_canker.hidden and missed_canker.cankered and not missed_canker.ergoted, "canker stays sealed on a vimpa tile")


func _test_seventy_sixth_nights() -> void:
	print("nights 76 and 77")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[75]["count"]) == 10 and int(Sim.WAVES[75]["interval"]) == 198 and int(Sim.WAVES[75]["shroud_every"]) == 0 and int(Sim.WAVES[75]["bunt_every"]) == 0 and int(Sim.WAVES[75]["ergot_every"]) == 0 and int(Sim.WAVES[75]["canker_every"]) == 1 and str(Sim.WAVES[75]["name"]) == "Mash", "night 76 is ten canker moths every 198 ticks and no other lock, and it is named Mash")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every", "scurf_every", "smut_every", "bunt_every", "ergot_every"]
	for key in older:
		_expect(int(Sim.WAVES[75][key]) == 0, "night 76 drops %s" % key)
	_expect(int(Sim.WAVES[76]["count"]) == 16 and int(Sim.WAVES[76]["interval"]) == 60 and int(Sim.WAVES[76]["shroud_every"]) == 2 and int(Sim.WAVES[76]["bunt_every"]) == 1 and int(Sim.WAVES[76]["ergot_every"]) == 1 and int(Sim.WAVES[76]["canker_every"]) == 1 and str(Sim.WAVES[76]["name"]) == "Sparge", "night 77 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including ergot and canker, and it is named Sparge")
	for key in older:
		_expect(int(Sim.WAVES[76][key]) == 1, "night 77 keeps %s" % key)
	for i in 75:
		_expect(int(Sim.WAVES[i].get("canker_every", 0)) == 0, "night %d spawns no canker moth" % (i + 1))
	_expect(str(Sim.WAVES[71]["name"]) == "Bran" and int(Sim.WAVES[71].get("canker_every", 0)) == 0 and int(Sim.WAVES[71]["ergot_every"]) == 0 and int(Sim.WAVES[71]["bunt_every"]) == 1, "night 72 stays Bran and carries no canker")
	_expect(str(Sim.WAVES[72]["name"]) == "Trub" and int(Sim.WAVES[72].get("canker_every", 0)) == 0 and int(Sim.WAVES[72]["ergot_every"]) == 0 and int(Sim.WAVES[72]["bunt_every"]) == 1, "night 73 stays Trub, keeps bunt, and carries no canker")
	_expect(str(Sim.WAVES[73]["name"]) == "Grist" and int(Sim.WAVES[73].get("canker_every", 0)) == 0 and int(Sim.WAVES[73]["ergot_every"]) == 1, "night 74 stays Grist and carries no canker")
	_expect(str(Sim.WAVES[74]["name"]) == "Wort" and int(Sim.WAVES[74].get("canker_every", 0)) == 0 and int(Sim.WAVES[74]["ergot_every"]) == 1, "night 75 stays Wort, keeps ergot, and carries no canker")
	_expect(str(Sim.WAVES[36]["name"]) == "Canker" and int(Sim.WAVES[36].get("canker_every", 0)) == 0 and int(Sim.WAVES[36]["blight_every"]) == 1, "night 37 stays named Canker and carries no canker lock")
	_expect(str(Sim.WAVES[40]["name"]) == "Ergot" and int(Sim.WAVES[40].get("ergot_every", 0)) == 0, "night 41 stays named Ergot and carries no ergot lock")
	var named = Sim.new(1)
	named.wave = 76
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 76 of 81 (Mash) — 0 pests left", "night 76 heading: %s" % named.phase_text())
	named.wave = 77
	_expect(named.phase_text() == "Night 77 of 81 (Sparge) — 0 pests left", "night 77 heading: %s" % named.phase_text())
	_expect(SUDARIUM_TILE == Vector2i(14, 5), "the sudarium landed at (14, 5), one tile north of the vimpa")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_sudarium_command"), 77)
		print("  sudarium seed=%s outcome=%s night=%s hp=%s canker=%s/%s wilt=%s/%s" % [run_seed, held[0], held[1], held[4], held[81], held[80], held[83], held[82]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING, "seed %s is still fighting after night 77 with the sudarium at (14, 5)" % run_seed)
		_expect(int(held[1]) == 77 and int(held[2]) == Sim.PHASE_PLANT, "seed %s ends night 77 in the plant phase" % run_seed)
		_expect(int(held[82]) == 0 and int(held[83]) == 0, "seed %s spawns no wilt through night 77" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 77 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 304 and int(held[7]) == 304, "seed %s cleared every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 586 and int(held[11]) == 586, "seed %s cleared every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 570 and int(held[13]) == 570, "seed %s cleared every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 554 and int(held[15]) == 554, "seed %s cleared every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 538 and int(held[17]) == 538, "seed %s cleared every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 522 and int(held[19]) == 522, "seed %s cleared every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 506 and int(held[21]) == 506, "seed %s cleared every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 490 and int(held[23]) == 490, "seed %s cleared every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 474 and int(held[25]) == 474, "seed %s cleared every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 458 and int(held[27]) == 458, "seed %s cleared every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 442 and int(held[29]) == 442, "seed %s cleared every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 426 and int(held[31]) == 426, "seed %s cleared every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 410 and int(held[33]) == 410, "seed %s cleared every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 394 and int(held[35]) == 394, "seed %s cleared every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 378 and int(held[37]) == 378, "seed %s cleared every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 362 and int(held[39]) == 362, "seed %s cleared every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 346 and int(held[41]) == 346, "seed %s cleared every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 330 and int(held[43]) == 330, "seed %s cleared every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 314 and int(held[45]) == 314, "seed %s cleared every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 298 and int(held[47]) == 298, "seed %s cleared every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 282 and int(held[49]) == 282, "seed %s cleared every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 266 and int(held[51]) == 266, "seed %s cleared every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 250 and int(held[53]) == 250, "seed %s cleared every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 234 and int(held[55]) == 234, "seed %s cleared every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 218 and int(held[57]) == 218, "seed %s cleared every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 202 and int(held[59]) == 202, "seed %s cleared every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 186 and int(held[61]) == 186, "seed %s cleared every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 170 and int(held[63]) == 170, "seed %s cleared every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 154 and int(held[65]) == 154, "seed %s cleared every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 138 and int(held[67]) == 138, "seed %s cleared every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 122 and int(held[69]) == 122, "seed %s cleared every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 106 and int(held[71]) == 106, "seed %s cleared every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 90 and int(held[73]) == 90, "seed %s cleared every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 74 and int(held[75]) == 74, "seed %s cleared every smut moth (%s/%s)" % [run_seed, held[75], held[74]])
		_expect(int(held[76]) == 58 and int(held[77]) == 58, "seed %s cleared every bunt moth (%s/%s)" % [run_seed, held[77], held[76]])
		_expect(int(held[78]) == 42 and int(held[79]) == 42, "seed %s cleared every ergot moth (%s/%s)" % [run_seed, held[79], held[78]])
		_expect(int(held[80]) == 26 and int(held[81]) == 26, "seed %s cleared every canker moth (%s/%s)" % [run_seed, held[81], held[80]])
		_expect(int(held[8]) == 2 and int(held[9]) == 38, "seed %s spent the sudarium and left the thirty-ninth and fortieth seeds unspent" % run_seed)
		var layout := _sudarium_garden_layout(run_seed)
		_expect(layout["vimpa"] == VIMPA_TILE, "seed %s kept the vimpa at (14, 6)" % run_seed)
		_expect(layout["sudarium"] == SUDARIUM_TILE, "seed %s planted the sudarium at (14, 5)" % run_seed)
		var corner_held := _play(run_seed, Callable(self, "_corner_sudarium_command"), 77)
		print("  CORNER_SUDARIUM seed=%s outcome=%s night=%s hp=%s canker=%s/%s wilt=%s/%s" % [run_seed, corner_held[0], corner_held[1], corner_held[4], corner_held[81], corner_held[80], corner_held[83], corner_held[82]])
		_expect(int(corner_held[0]) == Sim.OUTCOME_RUNNING and int(corner_held[1]) == 77 and int(corner_held[2]) == Sim.PHASE_PLANT, "seed %s with a corner sudarium is still fighting after night 77 (outcome %s night %s)" % [run_seed, corner_held[0], corner_held[1]])
		_expect(int(corner_held[82]) == 0 and int(corner_held[83]) == 0, "seed %s corner sudarium spawns no wilt through night 77" % run_seed)
		_expect(int(corner_held[4]) == 100, "seed %s corner sudarium finished night 77 at full health (%s)" % [run_seed, corner_held[4]])
		_expect(int(corner_held[80]) == int(corner_held[81]) and int(corner_held[80]) == 26, "seed %s corner sudarium killed every canker moth (%s/%s)" % [run_seed, corner_held[81], corner_held[80]])
		var corner_layout := _corner_sudarium_garden_layout(run_seed)
		_expect(corner_layout["vimpa"] == VIMPA_TILE and corner_layout["sudarium"] == Vector2i(2, 2), "seed %s kept the vimpa at (14, 6) and put the sudarium at (2, 2)" % run_seed)
	var lost := _play(42, Callable(self, "_sudarium_command"))
	_expect(int(lost[0]) == Sim.OUTCOME_LOST and int(lost[1]) == 78, "a sudarium garden dies on night 78 (outcome %s night %s)" % [lost[0], lost[1]])
	_expect(int(lost[82]) > 0 and int(lost[83]) == 0, "wilt moths spawned and none killed (%s/%s)" % [lost[82], lost[83]])
	_expect(int(lost[80]) == 26 and int(lost[81]) == 26, "canker stays at its cleared count when the sudarium dies (%s/%s)" % [lost[81], lost[80]])
	var again := _play(42, Callable(self, "_sudarium_command"), 77)
	var replay := _play(42, Callable(self, "_sudarium_command"), 77)
	_expect(str(again) == str(replay), "same seed and sudarium plan replay")


func _test_wilt_rule() -> void:
	print("fanon wilt rule")
	_expect(Sim.new(1).is_plantable(FANON_TILE), "(14, 4) is plantable")
	var east = Sim.new(4)
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.FANON
	sow.tile = FANON_TILE
	east.step(sow)
	var planted = east.plant_of_kind(Catalog.FANON)
	_expect(planted != null and planted.fanons_wilt and not planted.casts_light and not planted.sudariums_canker and not planted.vimpas_ergot and int(planted.damage) == 2 and int(planted.fire_ticks) == 204 and is_equal_approx(float(planted.light_radius), 672.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the fanon fanons wilt, deals 2, fires every 204 ticks, and has a 672px radius, a 12px range, and a 10px shot")
	_expect(east.tile_fanons_wilt(14, 5) and east.tile_fanons_wilt(14, 4) and east.tile_fanons_wilt(14, 6) and east.tile_fanons_wilt(14, 7) and east.tile_fanons_wilt(14, 8) and east.tile_fanons_wilt(14, 9) and east.tile_fanons_wilt(13, 9) and east.tile_fanons_wilt(1, 9) and east.tile_fanons_wilt(1, 5) and east.tile_fanons_wilt(7, 5) and east.tile_fanons_wilt(9, 5) and east.tile_fanons_wilt(9, 6), "a fanon at (14, 4) covers the sudarium, itself, the vimpa, the cincture, the zucchetto, the biretta, the mozzetta, the alb, the stole, the gardener, rasp, and maul")
	_expect(not east.tile_fanons_wilt(0, 9), "the tile (0, 9) is just outside the 672px fanon")
	_expect(east.tile_fanons_wilt(1, 1), "the northwest corner is inside the fanon at (14, 4)")
	_expect(east.tile_fanons_wilt(2, 2), "(2, 2) is inside the fanon at (14, 4)")
	_expect(east.tile_fanons_wilt(8, 4) and east.tile_fanons_wilt(8, 5) and east.tile_fanons_wilt(8, 6) and east.tile_fanons_wilt(7, 4) and east.tile_fanons_wilt(6, 4) and east.tile_fanons_wilt(7, 6) and east.tile_fanons_wilt(6, 5) and east.tile_fanons_wilt(6, 6) and east.tile_fanons_wilt(5, 4) and east.tile_fanons_wilt(5, 5) and east.tile_fanons_wilt(5, 6) and east.tile_fanons_wilt(7, 3) and east.tile_fanons_wilt(6, 3), "that fanon covers every shared kill tile a Hop moth uses")
	_expect(east.tile_fanons_wilt(14, 4) and not east.tile_lit(14, 4) and not east.tile_sudariums_canker(14, 4), "fanon marks its tile without lighting it or sudariuming canker")
	var sudarium_only = Sim.new(4)
	var cloth = Sim.Command.new()
	cloth.plant_kind = Catalog.SUDARIUM
	cloth.tile = SUDARIUM_TILE
	sudarium_only.step(cloth)
	_expect(sudarium_only.tile_sudariums_canker(14, 5) and not sudarium_only.tile_fanons_wilt(14, 5) and not sudarium_only.tile_fanons_wilt(7, 5), "a sudarium does not fanon wilt")
	var near = Sim.new(4)
	var close = Sim.Command.new()
	close.plant_kind = Catalog.FANON
	close.tile = Vector2i(1, 1)
	near.step(close)
	_expect(near.tile_fanons_wilt(14, 5) and near.tile_fanons_wilt(14, 6), "a fanon at (1, 1) reaches the sudarium and the vimpa")
	var corner = Sim.new(4)
	var fit = Sim.Command.new()
	fit.plant_kind = Catalog.FANON
	fit.tile = Vector2i(2, 2)
	corner.step(fit)
	_expect(corner.tile_fanons_wilt(14, 5) and corner.tile_fanons_wilt(14, 4) and corner.tile_fanons_wilt(7, 5) and corner.tile_fanons_wilt(8, 4) and corner.tile_fanons_wilt(8, 5) and corner.tile_fanons_wilt(8, 6) and corner.tile_fanons_wilt(6, 5) and corner.tile_fanons_wilt(5, 6), "a fanon at (2, 2) covers the sudarium and the shared kill tiles")
	_expect(corner.tile_fanons_wilt(14, 9), "a fanon at (2, 2) also reaches the biretta")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.FANON
	sow_only.tile = FANON_TILE
	only.step(sow_only)
	var sealed_canker = _spawn_locked(only, FANON_TILE, [36, 37])
	var opened_wilt = _spawn_locked(only, FANON_TILE, [37])
	_expect(sealed_canker.hidden and sealed_canker.wilted and sealed_canker.cankered, "canker stays sealed on a fanon tile when wilt is also up")
	_expect(not opened_wilt.hidden and opened_wilt.wilted and not opened_wilt.cankered, "wilt alone opens on the fanon tile")
	var bare = Sim.new(6)
	var sow_bare = Sim.Command.new()
	sow_bare.plant_kind = Catalog.SUDARIUM
	sow_bare.tile = SUDARIUM_TILE
	bare.step(sow_bare)
	var missed_wilt = _spawn_locked(bare, SUDARIUM_TILE, [37])
	_expect(missed_wilt.hidden and missed_wilt.wilted and not missed_wilt.cankered, "wilt stays sealed on a sudarium tile")


func _test_seventy_eighth_nights() -> void:
	print("nights 78 and 79")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[77]["count"]) == 10 and int(Sim.WAVES[77]["interval"]) == 204 and int(Sim.WAVES[77]["shroud_every"]) == 0 and int(Sim.WAVES[77]["bunt_every"]) == 0 and int(Sim.WAVES[77]["ergot_every"]) == 0 and int(Sim.WAVES[77]["canker_every"]) == 0 and int(Sim.WAVES[77]["wilt_every"]) == 1 and str(Sim.WAVES[77]["name"]) == "Boil", "night 78 is ten wilt moths every 204 ticks and no other lock, and it is named Boil")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every", "scurf_every", "smut_every", "bunt_every", "ergot_every", "canker_every"]
	for key in older:
		_expect(int(Sim.WAVES[77][key]) == 0, "night 78 drops %s" % key)
	_expect(int(Sim.WAVES[78]["count"]) == 16 and int(Sim.WAVES[78]["interval"]) == 60 and int(Sim.WAVES[78]["shroud_every"]) == 2 and int(Sim.WAVES[78]["bunt_every"]) == 1 and int(Sim.WAVES[78]["ergot_every"]) == 1 and int(Sim.WAVES[78]["canker_every"]) == 1 and int(Sim.WAVES[78]["wilt_every"]) == 1 and str(Sim.WAVES[78]["name"]) == "Hop", "night 79 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including canker and wilt, and it is named Hop")
	for key in older:
		_expect(int(Sim.WAVES[78][key]) == 1, "night 79 keeps %s" % key)
	for i in 77:
		_expect(int(Sim.WAVES[i].get("wilt_every", 0)) == 0, "night %d spawns no wilt moth" % (i + 1))
	_expect(str(Sim.WAVES[71]["name"]) == "Bran" and int(Sim.WAVES[71].get("wilt_every", 0)) == 0 and int(Sim.WAVES[71].get("curl_every", 0)) == 0 and int(Sim.WAVES[71]["canker_every"]) == 0 and int(Sim.WAVES[71]["bunt_every"]) == 1, "night 72 stays Bran and carries no wilt")
	_expect(str(Sim.WAVES[72]["name"]) == "Trub" and int(Sim.WAVES[72].get("wilt_every", 0)) == 0 and int(Sim.WAVES[72].get("curl_every", 0)) == 0 and int(Sim.WAVES[72]["canker_every"]) == 0 and int(Sim.WAVES[72]["bunt_every"]) == 1, "night 73 stays Trub, keeps bunt, and carries no wilt")
	_expect(str(Sim.WAVES[73]["name"]) == "Grist" and int(Sim.WAVES[73].get("wilt_every", 0)) == 0, "night 74 stays Grist and carries no wilt")
	_expect(str(Sim.WAVES[74]["name"]) == "Wort" and int(Sim.WAVES[74].get("wilt_every", 0)) == 0, "night 75 stays Wort and carries no wilt")
	_expect(str(Sim.WAVES[75]["name"]) == "Mash" and int(Sim.WAVES[75].get("wilt_every", 0)) == 0 and int(Sim.WAVES[75]["canker_every"]) == 1, "night 76 stays Mash, keeps canker, and carries no wilt")
	_expect(str(Sim.WAVES[76]["name"]) == "Sparge" and int(Sim.WAVES[76].get("wilt_every", 0)) == 0 and int(Sim.WAVES[76]["canker_every"]) == 1, "night 77 stays Sparge, keeps canker, and carries no wilt")
	_expect(str(Sim.WAVES[36]["name"]) == "Canker" and int(Sim.WAVES[36].get("canker_every", 0)) == 0 and int(Sim.WAVES[36].get("wilt_every", 0)) == 0, "night 37 stays named Canker and carries no canker lock")
	var named = Sim.new(1)
	named.wave = 78
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 78 of 81 (Boil) — 0 pests left", "night 78 heading: %s" % named.phase_text())
	named.wave = 79
	_expect(named.phase_text() == "Night 79 of 81 (Hop) — 0 pests left", "night 79 heading: %s" % named.phase_text())
	_expect(FANON_TILE == Vector2i(14, 4), "the fanon landed at (14, 4), one tile north of the sudarium")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_fanon_command"), 79)
		print("  fanon seed=%s outcome=%s night=%s hp=%s wilt=%s/%s" % [run_seed, held[0], held[1], held[4], held[83], held[82]])
		_expect(int(held[0]) == Sim.OUTCOME_RUNNING, "seed %s is still fighting after night 79 with the fanon at (14, 4)" % run_seed)
		_expect(int(held[1]) == 79 and int(held[2]) == Sim.PHASE_PLANT, "seed %s ends night 79 in the plant phase" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 79 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 312 and int(held[7]) == 312, "seed %s cleared every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 602 and int(held[11]) == 602, "seed %s cleared every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 586 and int(held[13]) == 586, "seed %s cleared every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 570 and int(held[15]) == 570, "seed %s cleared every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 554 and int(held[17]) == 554, "seed %s cleared every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 538 and int(held[19]) == 538, "seed %s cleared every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 522 and int(held[21]) == 522, "seed %s cleared every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 506 and int(held[23]) == 506, "seed %s cleared every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 490 and int(held[25]) == 490, "seed %s cleared every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 474 and int(held[27]) == 474, "seed %s cleared every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 458 and int(held[29]) == 458, "seed %s cleared every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 442 and int(held[31]) == 442, "seed %s cleared every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 426 and int(held[33]) == 426, "seed %s cleared every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 410 and int(held[35]) == 410, "seed %s cleared every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 394 and int(held[37]) == 394, "seed %s cleared every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 378 and int(held[39]) == 378, "seed %s cleared every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 362 and int(held[41]) == 362, "seed %s cleared every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 346 and int(held[43]) == 346, "seed %s cleared every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 330 and int(held[45]) == 330, "seed %s cleared every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 314 and int(held[47]) == 314, "seed %s cleared every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 298 and int(held[49]) == 298, "seed %s cleared every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 282 and int(held[51]) == 282, "seed %s cleared every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 266 and int(held[53]) == 266, "seed %s cleared every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 250 and int(held[55]) == 250, "seed %s cleared every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 234 and int(held[57]) == 234, "seed %s cleared every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 218 and int(held[59]) == 218, "seed %s cleared every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 202 and int(held[61]) == 202, "seed %s cleared every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 186 and int(held[63]) == 186, "seed %s cleared every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 170 and int(held[65]) == 170, "seed %s cleared every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 154 and int(held[67]) == 154, "seed %s cleared every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 138 and int(held[69]) == 138, "seed %s cleared every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 122 and int(held[71]) == 122, "seed %s cleared every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 106 and int(held[73]) == 106, "seed %s cleared every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 90 and int(held[75]) == 90, "seed %s cleared every smut moth (%s/%s)" % [run_seed, held[75], held[74]])
		_expect(int(held[76]) == 74 and int(held[77]) == 74, "seed %s cleared every bunt moth (%s/%s)" % [run_seed, held[77], held[76]])
		_expect(int(held[78]) == 58 and int(held[79]) == 58, "seed %s cleared every ergot moth (%s/%s)" % [run_seed, held[79], held[78]])
		_expect(int(held[80]) == 42 and int(held[81]) == 42, "seed %s cleared every canker moth (%s/%s)" % [run_seed, held[81], held[80]])
		_expect(int(held[82]) == 26 and int(held[83]) == 26, "seed %s cleared every wilt moth (%s/%s)" % [run_seed, held[83], held[82]])
		_expect(int(held[84]) == 0 and int(held[85]) == 0, "seed %s spawned no curl moth through night 79" % run_seed)
		_expect(int(held[8]) == 1 and int(held[9]) == 39, "seed %s spent the fanon and left the fortieth seed unspent" % run_seed)
		var layout := _fanon_garden_layout(run_seed)
		_expect(layout["sudarium"] == SUDARIUM_TILE, "seed %s kept the sudarium at (14, 5)" % run_seed)
		_expect(layout["fanon"] == FANON_TILE, "seed %s planted the fanon at (14, 4)" % run_seed)
		var corner_held := _play(run_seed, Callable(self, "_corner_fanon_command"), 79)
		print("  CORNER_FANON seed=%s outcome=%s night=%s hp=%s wilt=%s/%s" % [run_seed, corner_held[0], corner_held[1], corner_held[4], corner_held[83], corner_held[82]])
		_expect(int(corner_held[0]) == Sim.OUTCOME_RUNNING and int(corner_held[1]) == 79 and int(corner_held[2]) == Sim.PHASE_PLANT, "seed %s with a corner fanon is still fighting after night 79 (outcome %s night %s)" % [run_seed, corner_held[0], corner_held[1]])
		_expect(int(corner_held[84]) == 0 and int(corner_held[85]) == 0, "seed %s corner fanon spawns no curl through night 79" % run_seed)
		_expect(int(corner_held[4]) == 100, "seed %s corner fanon finished night 79 at full health (%s)" % [run_seed, corner_held[4]])
		_expect(int(corner_held[82]) == int(corner_held[83]) and int(corner_held[82]) == 26, "seed %s corner fanon killed every wilt moth (%s/%s)" % [run_seed, corner_held[83], corner_held[82]])
		var corner_layout := _corner_fanon_garden_layout(run_seed)
		_expect(corner_layout["sudarium"] == SUDARIUM_TILE and corner_layout["fanon"] == Vector2i(2, 2), "seed %s kept the sudarium at (14, 5) and put the fanon at (2, 2)" % run_seed)
	var lost := _play(42, Callable(self, "_fanon_command"))
	_expect(int(lost[0]) == Sim.OUTCOME_LOST and int(lost[1]) == 80, "a fanon garden dies on night 80 (outcome %s night %s)" % [lost[0], lost[1]])
	_expect(int(lost[84]) > 0 and int(lost[85]) == 0, "curl moths spawned and none killed (%s/%s)" % [lost[84], lost[85]])
	_expect(int(lost[82]) == 26 and int(lost[83]) == 26, "wilt stays at its cleared count when the fanon dies (%s/%s)" % [lost[83], lost[82]])
	_expect(int(lost[80]) == 42 and int(lost[81]) == 42, "canker stays at its cleared count when the fanon dies (%s/%s)" % [lost[81], lost[80]])
	var again := _play(42, Callable(self, "_fanon_command"), 79)
	var replay := _play(42, Callable(self, "_fanon_command"), 79)
	_expect(str(again) == str(replay), "same seed and fanon plan replay")



func _test_curl_rule() -> void:
	print("orale curl rule")
	_expect(Sim.new(1).is_plantable(ORALE_TILE), "(14, 3) is plantable")
	var east = Sim.new(4)
	var sow = Sim.Command.new()
	sow.plant_kind = Catalog.ORALE
	sow.tile = ORALE_TILE
	east.step(sow)
	var planted = east.plant_of_kind(Catalog.ORALE)
	_expect(planted != null and planted.orales_curl and not planted.casts_light and not planted.fanons_wilt and not planted.sudariums_canker and int(planted.damage) == 2 and int(planted.fire_ticks) == 210 and is_equal_approx(float(planted.light_radius), 688.0) and is_equal_approx(float(planted.weapon_range), 12.0) and is_equal_approx(float(planted.projectile_speed), 10.0) and is_equal_approx(float(planted.splash_radius), 0.0) and int(planted.slow_ticks) == 0, "the orale orales curl, deals 2, fires every 210 ticks, and has a 688px radius, a 12px range, and a 10px shot")
	_expect(east.tile_orales_curl(14, 4) and east.tile_orales_curl(14, 3) and east.tile_orales_curl(14, 5) and east.tile_orales_curl(14, 6) and east.tile_orales_curl(14, 7) and east.tile_orales_curl(1, 9) and east.tile_orales_curl(1, 5) and east.tile_orales_curl(7, 5) and east.tile_orales_curl(8, 4) and east.tile_orales_curl(6, 3), "an orale at (14, 3) covers the fanon and the shared kill tiles")
	_expect(not east.tile_orales_curl(0, 9), "the tile (0, 9) is just outside the 688px orale")
	_expect(east.tile_orales_curl(0, 8), "the tile (0, 8) is inside the 688px orale")
	_expect(east.tile_orales_curl(1, 1), "the northwest corner is inside the orale at (14, 3)")
	_expect(east.tile_orales_curl(2, 2), "(2, 2) is inside the orale at (14, 3)")
	_expect(east.tile_orales_curl(14, 3) and not east.tile_lit(14, 3) and not east.tile_fanons_wilt(14, 3), "orale marks its tile without lighting it or fanoning wilt")
	var fanon_only = Sim.new(5)
	var sow_fanon = Sim.Command.new()
	sow_fanon.plant_kind = Catalog.FANON
	sow_fanon.tile = FANON_TILE
	fanon_only.step(sow_fanon)
	_expect(fanon_only.tile_fanons_wilt(14, 4) and not fanon_only.tile_orales_curl(14, 4), "a fanon does not orale curl")
	var near = Sim.new(4)
	var close = Sim.Command.new()
	close.plant_kind = Catalog.ORALE
	close.tile = Vector2i(1, 1)
	near.step(close)
	_expect(near.tile_orales_curl(14, 4) and near.tile_orales_curl(14, 5), "an orale at (1, 1) reaches the fanon and the sudarium")
	var corner = Sim.new(4)
	var fit = Sim.Command.new()
	fit.plant_kind = Catalog.ORALE
	fit.tile = Vector2i(2, 2)
	corner.step(fit)
	_expect(corner.tile_orales_curl(14, 4) and corner.tile_orales_curl(14, 5) and corner.tile_orales_curl(7, 5) and corner.tile_orales_curl(8, 4) and corner.tile_orales_curl(8, 5) and corner.tile_orales_curl(8, 6) and corner.tile_orales_curl(6, 5) and corner.tile_orales_curl(5, 6), "an orale at (2, 2) covers the fanon and the shared kill tiles")
	var only = Sim.new(6)
	var sow_only = Sim.Command.new()
	sow_only.plant_kind = Catalog.ORALE
	sow_only.tile = ORALE_TILE
	only.step(sow_only)
	var sealed_wilt = _spawn_locked(only, ORALE_TILE, [37, 38])
	var opened_curl = _spawn_locked(only, ORALE_TILE, [38])
	_expect(sealed_wilt.hidden and sealed_wilt.curled and sealed_wilt.wilted, "wilt stays sealed on an orale tile when curl is also up")
	_expect(not opened_curl.hidden and opened_curl.curled and not opened_curl.wilted, "curl alone opens on the orale tile")
	var bare = Sim.new(6)
	var sow_bare = Sim.Command.new()
	sow_bare.plant_kind = Catalog.FANON
	sow_bare.tile = FANON_TILE
	bare.step(sow_bare)
	var missed_curl = _spawn_locked(bare, FANON_TILE, [38])
	_expect(missed_curl.hidden and missed_curl.curled and not missed_curl.wilted, "curl stays sealed on a fanon tile")


func _test_eightieth_nights() -> void:
	print("nights 80 and 81")
	_expect(Sim.START_SEEDS == 40, "the run starts with forty seeds")
	_expect(Sim.WAVE_COUNT == 81 and Sim.WAVES.size() == 81, "eighty-one nights")
	_expect(int(Sim.WAVES[79]["count"]) == 10 and int(Sim.WAVES[79]["interval"]) == 210 and int(Sim.WAVES[79]["shroud_every"]) == 0 and int(Sim.WAVES[79]["bunt_every"]) == 0 and int(Sim.WAVES[79]["ergot_every"]) == 0 and int(Sim.WAVES[79]["canker_every"]) == 0 and int(Sim.WAVES[79]["wilt_every"]) == 0 and int(Sim.WAVES[79]["curl_every"]) == 1 and str(Sim.WAVES[79]["name"]) == "Ferment", "night 80 is ten curl moths every 210 ticks and no other lock, and it is named Ferment")
	var older := ["rind_every", "pitch_every", "frost_every", "web_every", "glass_every", "scale_every", "mail_every", "hide_every", "dusk_every", "veil_every", "pall_every", "gloom_every", "murk_every", "dread_every", "woe_every", "blight_every", "rot_every", "mildew_every", "rust_every", "scab_every", "spot_every", "scald_every", "blister_every", "char_every", "scorch_every", "sear_every", "singe_every", "brand_every", "scathe_every", "cauter_every", "blain_every", "scurf_every", "smut_every", "bunt_every", "ergot_every", "canker_every", "wilt_every"]
	for key in older:
		_expect(int(Sim.WAVES[79][key]) == 0, "night 80 drops %s" % key)
	_expect(int(Sim.WAVES[80]["count"]) == 16 and int(Sim.WAVES[80]["interval"]) == 60 and int(Sim.WAVES[80]["shroud_every"]) == 2 and int(Sim.WAVES[80]["bunt_every"]) == 1 and int(Sim.WAVES[80]["ergot_every"]) == 1 and int(Sim.WAVES[80]["canker_every"]) == 1 and int(Sim.WAVES[80]["wilt_every"]) == 1 and int(Sim.WAVES[80]["curl_every"]) == 1 and str(Sim.WAVES[80]["name"]) == "Condition", "night 81 is sixteen moths every 60 ticks, a shroud on every second, and every earlier lock including wilt and curl, and it is named Condition")
	for key in older:
		_expect(int(Sim.WAVES[80][key]) == 1, "night 81 keeps %s" % key)
	for i in 79:
		_expect(int(Sim.WAVES[i].get("curl_every", 0)) == 0, "night %d spawns no curl moth" % (i + 1))
	_expect(str(Sim.WAVES[71]["name"]) == "Bran" and int(Sim.WAVES[71]["wilt_every"]) == 0 and int(Sim.WAVES[71]["curl_every"]) == 0, "night 72 stays Bran and carries no wilt and no curl")
	_expect(str(Sim.WAVES[72]["name"]) == "Trub" and int(Sim.WAVES[72]["wilt_every"]) == 0 and int(Sim.WAVES[72]["curl_every"]) == 0, "night 73 stays Trub and carries no wilt and no curl")
	_expect(str(Sim.WAVES[77]["name"]) == "Boil" and int(Sim.WAVES[77]["wilt_every"]) == 1 and int(Sim.WAVES[77]["curl_every"]) == 0, "night 78 stays Boil, keeps wilt, and carries no curl")
	_expect(str(Sim.WAVES[78]["name"]) == "Hop" and int(Sim.WAVES[78]["wilt_every"]) == 1 and int(Sim.WAVES[78]["curl_every"]) == 0, "night 79 stays Hop, keeps wilt, and carries no curl")
	_expect(str(Sim.WAVES[36]["name"]) == "Canker" and int(Sim.WAVES[36].get("curl_every", 0)) == 0 and int(Sim.WAVES[36].get("wilt_every", 0)) == 0, "night 37 stays named Canker and carries no curl lock")
	var named = Sim.new(1)
	named.wave = 80
	named.phase = Sim.PHASE_WAVE
	_expect(named.phase_text() == "Night 80 of 81 (Ferment) — 0 pests left", "night 80 heading: %s" % named.phase_text())
	named.wave = 81
	_expect(named.phase_text() == "Night 81 of 81 (Condition) — 0 pests left", "night 81 heading: %s" % named.phase_text())
	_expect(ORALE_TILE == Vector2i(14, 3), "the orale landed at (14, 3), one tile north of the fanon")
	for run_seed in [42, 1, 7, 99, 256, 2026]:
		var held := _play(run_seed, Callable(self, "_orale_command"))
		print("  orale seed=%s outcome=%s night=%s hp=%s curl=%s/%s" % [run_seed, held[0], held[1], held[4], held[85], held[84]])
		_expect(int(held[0]) == Sim.OUTCOME_WON, "seed %s clears all eighty-one nights with the orale at (14, 3)" % run_seed)
		_expect(int(held[1]) == 81, "seed %s win is night 81" % run_seed)
		_expect(int(held[4]) == 100, "seed %s finished night 81 at full health (%s)" % [run_seed, held[4]])
		_expect(int(held[6]) == 320 and int(held[7]) == 320, "seed %s cleared every shroud moth (%s/%s)" % [run_seed, held[7], held[6]])
		_expect(int(held[10]) == 618 and int(held[11]) == 618, "seed %s cleared every rind moth (%s/%s)" % [run_seed, held[11], held[10]])
		_expect(int(held[12]) == 602 and int(held[13]) == 602, "seed %s cleared every pitch moth (%s/%s)" % [run_seed, held[13], held[12]])
		_expect(int(held[14]) == 586 and int(held[15]) == 586, "seed %s cleared every frost moth (%s/%s)" % [run_seed, held[15], held[14]])
		_expect(int(held[16]) == 570 and int(held[17]) == 570, "seed %s cleared every web moth (%s/%s)" % [run_seed, held[17], held[16]])
		_expect(int(held[18]) == 554 and int(held[19]) == 554, "seed %s cleared every glass moth (%s/%s)" % [run_seed, held[19], held[18]])
		_expect(int(held[20]) == 538 and int(held[21]) == 538, "seed %s cleared every scale moth (%s/%s)" % [run_seed, held[21], held[20]])
		_expect(int(held[22]) == 522 and int(held[23]) == 522, "seed %s cleared every mail moth (%s/%s)" % [run_seed, held[23], held[22]])
		_expect(int(held[24]) == 506 and int(held[25]) == 506, "seed %s cleared every hide moth (%s/%s)" % [run_seed, held[25], held[24]])
		_expect(int(held[26]) == 490 and int(held[27]) == 490, "seed %s cleared every dusk moth (%s/%s)" % [run_seed, held[27], held[26]])
		_expect(int(held[28]) == 474 and int(held[29]) == 474, "seed %s cleared every veil moth (%s/%s)" % [run_seed, held[29], held[28]])
		_expect(int(held[30]) == 458 and int(held[31]) == 458, "seed %s cleared every pall moth (%s/%s)" % [run_seed, held[31], held[30]])
		_expect(int(held[32]) == 442 and int(held[33]) == 442, "seed %s cleared every gloom moth (%s/%s)" % [run_seed, held[33], held[32]])
		_expect(int(held[34]) == 426 and int(held[35]) == 426, "seed %s cleared every murk moth (%s/%s)" % [run_seed, held[35], held[34]])
		_expect(int(held[36]) == 410 and int(held[37]) == 410, "seed %s cleared every dread moth (%s/%s)" % [run_seed, held[37], held[36]])
		_expect(int(held[38]) == 394 and int(held[39]) == 394, "seed %s cleared every woe moth (%s/%s)" % [run_seed, held[39], held[38]])
		_expect(int(held[40]) == 378 and int(held[41]) == 378, "seed %s cleared every blight moth (%s/%s)" % [run_seed, held[41], held[40]])
		_expect(int(held[42]) == 362 and int(held[43]) == 362, "seed %s cleared every rot moth (%s/%s)" % [run_seed, held[43], held[42]])
		_expect(int(held[44]) == 346 and int(held[45]) == 346, "seed %s cleared every mildew moth (%s/%s)" % [run_seed, held[45], held[44]])
		_expect(int(held[46]) == 330 and int(held[47]) == 330, "seed %s cleared every rust moth (%s/%s)" % [run_seed, held[47], held[46]])
		_expect(int(held[48]) == 314 and int(held[49]) == 314, "seed %s cleared every scab moth (%s/%s)" % [run_seed, held[49], held[48]])
		_expect(int(held[50]) == 298 and int(held[51]) == 298, "seed %s cleared every spot moth (%s/%s)" % [run_seed, held[51], held[50]])
		_expect(int(held[52]) == 282 and int(held[53]) == 282, "seed %s cleared every scald moth (%s/%s)" % [run_seed, held[53], held[52]])
		_expect(int(held[54]) == 266 and int(held[55]) == 266, "seed %s cleared every blister moth (%s/%s)" % [run_seed, held[55], held[54]])
		_expect(int(held[56]) == 250 and int(held[57]) == 250, "seed %s cleared every char moth (%s/%s)" % [run_seed, held[57], held[56]])
		_expect(int(held[58]) == 234 and int(held[59]) == 234, "seed %s cleared every scorch moth (%s/%s)" % [run_seed, held[59], held[58]])
		_expect(int(held[60]) == 218 and int(held[61]) == 218, "seed %s cleared every sear moth (%s/%s)" % [run_seed, held[61], held[60]])
		_expect(int(held[62]) == 202 and int(held[63]) == 202, "seed %s cleared every singe moth (%s/%s)" % [run_seed, held[63], held[62]])
		_expect(int(held[64]) == 186 and int(held[65]) == 186, "seed %s cleared every brand moth (%s/%s)" % [run_seed, held[65], held[64]])
		_expect(int(held[66]) == 170 and int(held[67]) == 170, "seed %s cleared every scathe moth (%s/%s)" % [run_seed, held[67], held[66]])
		_expect(int(held[68]) == 154 and int(held[69]) == 154, "seed %s cleared every cauter moth (%s/%s)" % [run_seed, held[69], held[68]])
		_expect(int(held[70]) == 138 and int(held[71]) == 138, "seed %s cleared every blain moth (%s/%s)" % [run_seed, held[71], held[70]])
		_expect(int(held[72]) == 122 and int(held[73]) == 122, "seed %s cleared every scurf moth (%s/%s)" % [run_seed, held[73], held[72]])
		_expect(int(held[74]) == 106 and int(held[75]) == 106, "seed %s cleared every smut moth (%s/%s)" % [run_seed, held[75], held[74]])
		_expect(int(held[76]) == 90 and int(held[77]) == 90, "seed %s cleared every bunt moth (%s/%s)" % [run_seed, held[77], held[76]])
		_expect(int(held[78]) == 74 and int(held[79]) == 74, "seed %s cleared every ergot moth (%s/%s)" % [run_seed, held[79], held[78]])
		_expect(int(held[80]) == 58 and int(held[81]) == 58, "seed %s cleared every canker moth (%s/%s)" % [run_seed, held[81], held[80]])
		_expect(int(held[82]) == 42 and int(held[83]) == 42, "seed %s cleared every wilt moth (%s/%s)" % [run_seed, held[83], held[82]])
		_expect(int(held[84]) == 26 and int(held[85]) == 26, "seed %s cleared every curl moth (%s/%s)" % [run_seed, held[85], held[84]])
		_expect(int(held[8]) == 0 and int(held[9]) == 40, "seed %s spent the forty seeds, including the orale" % run_seed)
		var layout := _orale_garden_layout(run_seed)
		_expect(layout["fanon"] == FANON_TILE, "seed %s kept the fanon at (14, 4)" % run_seed)
		_expect(layout["orale"] == ORALE_TILE, "seed %s planted the orale at (14, 3)" % run_seed)
		var corner_held := _play(run_seed, Callable(self, "_corner_orale_command"))
		print("  CORNER_ORALE seed=%s outcome=%s night=%s hp=%s curl=%s/%s" % [run_seed, corner_held[0], corner_held[1], corner_held[4], corner_held[85], corner_held[84]])
		_expect(int(corner_held[0]) == Sim.OUTCOME_WON and int(corner_held[1]) == 81, "seed %s with a corner orale finishes night 81 (outcome %s night %s)" % [run_seed, corner_held[0], corner_held[1]])
		_expect(int(corner_held[4]) == 100, "seed %s corner orale finished night 81 at full health (%s)" % [run_seed, corner_held[4]])
		_expect(int(corner_held[84]) == int(corner_held[85]) and int(corner_held[84]) == 26, "seed %s corner orale killed every curl moth (%s/%s)" % [run_seed, corner_held[85], corner_held[84]])
		_expect(int(corner_held[82]) == 42 and int(corner_held[83]) == 42, "seed %s corner orale killed every wilt moth (%s/%s)" % [run_seed, corner_held[83], corner_held[82]])
		var corner_layout := _corner_orale_garden_layout(run_seed)
		_expect(corner_layout["fanon"] == FANON_TILE and corner_layout["orale"] == Vector2i(2, 2), "seed %s kept the fanon at (14, 4) and put the orale at (2, 2)" % run_seed)
	var again := _play(42, Callable(self, "_orale_command"))
	var replay := _play(42, Callable(self, "_orale_command"))
	_expect(str(again) == str(replay), "same seed and orale plan replay")


func _test_fog_visibility() -> void:
	print("fog visibility")
	var sim = Sim.new(42)
	var far := Vector2i(1, 1)
	var pest = sim.spawn_pest(sim.tile_center(far.x, far.y))
	_expect(pest.hidden, "pest on an unlit tile is flagged hidden")
	_expect(not sim.tile_lit(far.x, far.y), "that tile is unlit before any plant")
	var cmd = Sim.Command.new()
	cmd.plant_kind = Catalog.LANTERN
	cmd.tile = Vector2i(1, 5)
	sim.step(cmd)
	var lantern = sim.plant_of_kind(Catalog.LANTERN)
	var same = sim.pest_by_id(pest.id)
	_expect(lantern != null and same != null, "lantern and the same pest still exist")
	if lantern == null or same == null:
		return
	var inside: bool = lantern.pos.distance_to(same.pos) <= float(lantern.light_radius)
	_expect((not same.hidden) and inside, "same pest inside the lantern radius is flagged visible (hidden=%s dist=%s radius=%s)" % [same.hidden, lantern.pos.distance_to(same.pos), lantern.light_radius])
	_expect(sim.tile_lit(sim.cell_of(same.pos).x, sim.cell_of(same.pos).y), "occupied tile is lit once the lantern covers it")


func _test_no_dominance() -> void:
	print("no plant strictly dominates the documented axes")
	var damage_max := -1
	var radius_max := -1.0
	var fastest := 999999
	var lantern_damage := 0
	var pea_radius := 0.0
	var gourd_ticks := 0
	for kind in Catalog.COUNT:
		var stats := Catalog.get_stats(kind)
		damage_max = maxi(damage_max, int(stats["damage"]))
		radius_max = maxf(radius_max, float(stats["light_radius"]))
		fastest = mini(fastest, int(stats["fire_ticks"]))
		if kind == Catalog.LANTERN:
			lantern_damage = int(stats["damage"])
		elif kind == Catalog.PEA:
			pea_radius = float(stats["light_radius"])
		elif kind == Catalog.GOURD:
			gourd_ticks = int(stats["fire_ticks"])
	_expect(lantern_damage < damage_max, "lantern is not the highest damage (%s < %s)" % [lantern_damage, damage_max])
	_expect(pea_radius < radius_max, "pea is not the largest radius (%s < %s)" % [pea_radius, radius_max])
	_expect(gourd_ticks > fastest, "gourd is not the fastest fire rate (%s ticks > %s)" % [gourd_ticks, fastest])
	var burners := 0
	var crackers := 0
	var melters := 0
	var thawers := 0
	var cutters := 0
	var glaziers := 0
	var strippers := 0
	var maulers := 0
	var splitters := 0
	var shaders := 0
	var cowlers := 0
	var hooders := 0
	var cloakers := 0
	var capers := 0
	var shawlers := 0
	var stolers := 0
	var mantlers := 0
	var tippeters := 0
	var wimplers := 0
	var albers := 0
	var amicers := 0
	var orphreyers := 0
	var maniplers := 0
	var chasublers := 0
	var dalmaticers := 0
	var tuniclers := 0
	var rocheters := 0
	var copers := 0
	var surplicers := 0
	var cottas := 0
	var chimeres := 0
	var mozzettas := 0
	var birettas := 0
	var zucchettos := 0
	var cinctures := 0
	var vimpas := 0
	var sudariums := 0
	var fanons := 0
	var orales := 0
	var scores: Array = []
	for kind in Catalog.COUNT:
		var stats := Catalog.get_stats(kind)
		if bool(stats["burns_shroud"]):
			burners += 1
		if bool(stats["cracks_rind"]):
			crackers += 1
		if bool(stats["melts_pitch"]):
			melters += 1
		if bool(stats["thaws_frost"]):
			thawers += 1
		if bool(stats["cuts_web"]):
			cutters += 1
		if bool(stats["cracks_glass"]):
			glaziers += 1
		if bool(stats["strips_scale"]):
			strippers += 1
		if bool(stats["cracks_mail"]):
			maulers += 1
		if bool(stats["splits_hide"]):
			splitters += 1
		if bool(stats["shades_dusk"]):
			shaders += 1
		if bool(stats["cowls_veil"]):
			cowlers += 1
		if bool(stats["hoods_pall"]):
			hooders += 1
		if bool(stats["cloaks_gloom"]):
			cloakers += 1
		if bool(stats["capes_murk"]):
			capers += 1
		if bool(stats["shawls_dread"]):
			shawlers += 1
		if bool(stats["stoles_woe"]):
			stolers += 1
		if bool(stats["mantles_blight"]):
			mantlers += 1
		if bool(stats["tippets_rot"]):
			tippeters += 1
		if bool(stats["wimples_mildew"]):
			wimplers += 1
		if bool(stats["albs_rust"]):
			albers += 1
		if bool(stats["amices_scab"]):
			amicers += 1
		if bool(stats["orphreys_spot"]):
			orphreyers += 1
		if bool(stats["maniples_scald"]):
			maniplers += 1
		if bool(stats["chasubles_blister"]):
			chasublers += 1
		if bool(stats["dalmatics_char"]):
			dalmaticers += 1
		if bool(stats["tunicles_scorch"]):
			tuniclers += 1
		if bool(stats["rochets_sear"]):
			rocheters += 1
		if bool(stats["copes_singe"]):
			copers += 1
		if bool(stats["surplices_brand"]):
			surplicers += 1
		if bool(stats["cottas_scathe"]):
			cottas += 1
		if bool(stats["chimeres_cauter"]):
			chimeres += 1
		if bool(stats["mozzettas_blain"]):
			mozzettas += 1
		if bool(stats["birettas_scurf"]):
			birettas += 1
		if bool(stats["zucchettos_smut"]):
			zucchettos += 1
		if bool(stats["cinctures_bunt"]):
			cinctures += 1
		if bool(stats["vimpas_ergot"]):
			vimpas += 1
		if bool(stats["sudariums_canker"]):
			sudariums += 1
		if bool(stats["fanons_wilt"]):
			fanons += 1
		if bool(stats["orales_curl"]):
			orales += 1
		var specials := 0
		if bool(stats["burns_shroud"]):
			specials += 1
		if bool(stats["cracks_rind"]):
			specials += 1
		if bool(stats["melts_pitch"]):
			specials += 1
		if bool(stats["thaws_frost"]):
			specials += 1
		if bool(stats["cuts_web"]):
			specials += 1
		if bool(stats["cracks_glass"]):
			specials += 1
		if bool(stats["strips_scale"]):
			specials += 1
		if bool(stats["cracks_mail"]):
			specials += 1
		if bool(stats["splits_hide"]):
			specials += 1
		if bool(stats["shades_dusk"]):
			specials += 1
		if bool(stats["cowls_veil"]):
			specials += 1
		if bool(stats["hoods_pall"]):
			specials += 1
		if bool(stats["cloaks_gloom"]):
			specials += 1
		if bool(stats["capes_murk"]):
			specials += 1
		if bool(stats["shawls_dread"]):
			specials += 1
		if bool(stats["stoles_woe"]):
			specials += 1
		if bool(stats["mantles_blight"]):
			specials += 1
		if bool(stats["tippets_rot"]):
			specials += 1
		if bool(stats["wimples_mildew"]):
			specials += 1
		if bool(stats["albs_rust"]):
			specials += 1
		if bool(stats["amices_scab"]):
			specials += 1
		if bool(stats["orphreys_spot"]):
			specials += 1
		if bool(stats["maniples_scald"]):
			specials += 1
		if bool(stats["chasubles_blister"]):
			specials += 1
		if bool(stats["dalmatics_char"]):
			specials += 1
		if bool(stats["tunicles_scorch"]):
			specials += 1
		if bool(stats["rochets_sear"]):
			specials += 1
		if bool(stats["copes_singe"]):
			specials += 1
		if bool(stats["surplices_brand"]):
			specials += 1
		if bool(stats["cottas_scathe"]):
			specials += 1
		if bool(stats["chimeres_cauter"]):
			specials += 1
		if bool(stats["mozzettas_blain"]):
			specials += 1
		if bool(stats["birettas_scurf"]):
			specials += 1
		if bool(stats["zucchettos_smut"]):
			specials += 1
		if bool(stats["cinctures_bunt"]):
			specials += 1
		if bool(stats["vimpas_ergot"]):
			specials += 1
		if bool(stats["sudariums_canker"]):
			specials += 1
		if bool(stats["fanons_wilt"]):
			specials += 1
		if bool(stats["orales_curl"]):
			specials += 1
		_expect(specials <= 1, "%s keeps a single light rule" % stats["name"])
		scores.append(stats)
	_expect(burners == 1, "only one plant burns shroud")
	_expect(crackers == 1, "only one plant cracks rind")
	_expect(melters == 1, "only one plant melts pitch")
	_expect(thawers == 1, "only one plant thaws frost")
	_expect(cutters == 1, "only one plant cuts web")
	_expect(glaziers == 1, "only one plant cracks glass")
	_expect(strippers == 1, "only one plant strips scale")
	_expect(maulers == 1, "only one plant cracks mail")
	_expect(splitters == 1, "only one plant splits hide")
	_expect(shaders == 1, "only one plant shades dusk")
	_expect(cowlers == 1, "only one plant cowls veil")
	_expect(hooders == 1, "only one plant hoods pall")
	_expect(cloakers == 1, "only one plant cloaks gloom")
	_expect(capers == 1, "only one plant capes murk")
	_expect(shawlers == 1, "only one plant shawls dread")
	_expect(stolers == 1, "only one plant stoles woe")
	_expect(mantlers == 1, "only one plant mantles blight")
	_expect(tippeters == 1, "only one plant tippets rot")
	_expect(wimplers == 1, "only one plant wimples mildew")
	_expect(albers == 1, "only one plant albs rust")
	_expect(amicers == 1, "only one plant amices scab")
	_expect(orphreyers == 1, "only one plant orphreys spot")
	_expect(maniplers == 1, "only one plant maniples scald")
	_expect(chasublers == 1, "only one plant chasubles blister")
	_expect(dalmaticers == 1, "only one plant dalmatics char")
	_expect(tuniclers == 1, "only one plant tunicles scorch")
	_expect(rocheters == 1, "only one plant rochets sear")
	_expect(copers == 1, "only one plant copes singe")
	_expect(surplicers == 1, "only one plant surplices brand")
	_expect(cottas == 1, "only one plant cottas scathe")
	_expect(chimeres == 1, "only one plant chimeres cauter")
	_expect(mozzettas == 1, "only one plant mozzettas blain")
	_expect(birettas == 1, "only one plant birettas scurf")
	_expect(zucchettos == 1, "only one plant zucchettos smut")
	_expect(cinctures == 1, "only one plant cinctures bunt")
	_expect(vimpas == 1, "only one plant vimpas ergot")
	_expect(sudariums == 1, "only one plant sudariums canker")
	_expect(fanons == 1, "only one plant fanons wilt")
	_expect(orales == 1, "only one plant orales curl")
	var wick := Catalog.get_stats(Catalog.WICK)
	_expect(bool(wick["burns_shroud"]), "wick burns shroud")
	_expect(not bool(wick["cracks_rind"]), "wick does not crack rind")
	_expect(not bool(wick["melts_pitch"]), "wick does not melt pitch")
	_expect(not bool(wick["thaws_frost"]), "wick does not thaw frost")
	_expect(not bool(wick["cuts_web"]), "wick does not cut web")
	_expect(not bool(wick["cracks_glass"]), "wick does not crack glass")
	_expect(not bool(wick["strips_scale"]), "wick does not strip scale")
	_expect(not bool(wick["cracks_mail"]), "wick does not crack mail")
	_expect(not bool(wick["splits_hide"]), "wick does not split hide")
	_expect(not bool(wick["shades_dusk"]), "wick does not shade dusk")
	_expect(not bool(wick["cowls_veil"]), "wick does not cowl veil")
	_expect(int(wick["damage"]) < damage_max, "wick is not the highest damage")
	_expect(float(wick["light_radius"]) < radius_max, "wick is not the largest light")
	_expect(int(wick["fire_ticks"]) > fastest, "wick is not the fastest fire")
	var briar := Catalog.get_stats(Catalog.BRIAR)
	_expect(bool(briar["cracks_rind"]), "briar cracks rind")
	_expect(not bool(briar["burns_shroud"]), "briar does not burn shroud")
	_expect(not bool(briar["melts_pitch"]), "briar does not melt pitch")
	_expect(not bool(briar["thaws_frost"]), "briar does not thaw frost")
	_expect(not bool(briar["cuts_web"]), "briar does not cut web")
	_expect(not bool(briar["cracks_glass"]), "briar does not crack glass")
	_expect(not bool(briar["strips_scale"]), "briar does not strip scale")
	_expect(not bool(briar["cracks_mail"]), "briar does not crack mail")
	_expect(not bool(briar["splits_hide"]), "briar does not split hide")
	_expect(not bool(briar["shades_dusk"]), "briar does not shade dusk")
	_expect(not bool(briar["cowls_veil"]), "briar does not cowl veil")
	_expect(int(briar["damage"]) < damage_max, "briar is not the highest damage")
	_expect(float(briar["light_radius"]) < radius_max, "briar is not the largest light")
	_expect(int(briar["fire_ticks"]) > fastest, "briar is not the fastest fire")
	var flare := Catalog.get_stats(Catalog.FLARE)
	_expect(bool(flare["melts_pitch"]), "flare melts pitch")
	_expect(not bool(flare["burns_shroud"]), "flare does not burn shroud")
	_expect(not bool(flare["cracks_rind"]), "flare does not crack rind")
	_expect(int(flare["damage"]) < damage_max, "flare is not the highest damage")
	_expect(float(flare["light_radius"]) < radius_max, "flare is not the largest light")
	_expect(int(flare["fire_ticks"]) > fastest, "flare is not the fastest fire")
	_expect(not bool(flare["thaws_frost"]), "flare does not thaw frost")
	_expect(not bool(flare["cuts_web"]), "flare does not cut web")
	_expect(not bool(flare["cracks_glass"]), "flare does not crack glass")
	_expect(not bool(flare["strips_scale"]), "flare does not strip scale")
	_expect(not bool(flare["cracks_mail"]), "flare does not crack mail")
	_expect(not bool(flare["splits_hide"]), "flare does not split hide")
	_expect(not bool(flare["shades_dusk"]), "flare does not shade dusk")
	_expect(not bool(flare["cowls_veil"]), "flare does not cowl veil")
	var hearth := Catalog.get_stats(Catalog.HEARTH)
	_expect(bool(hearth["thaws_frost"]), "hearth thaws frost")
	_expect(not bool(hearth["burns_shroud"]), "hearth does not burn shroud")
	_expect(not bool(hearth["cracks_rind"]), "hearth does not crack rind")
	_expect(not bool(hearth["melts_pitch"]), "hearth does not melt pitch")
	_expect(int(hearth["damage"]) < damage_max, "hearth is not the highest damage")
	_expect(float(hearth["light_radius"]) < radius_max, "hearth is not the largest light")
	_expect(int(hearth["fire_ticks"]) > fastest, "hearth is not the fastest fire")
	_expect(not bool(hearth["cuts_web"]), "hearth does not cut web")
	_expect(not bool(hearth["cracks_glass"]), "hearth does not crack glass")
	_expect(not bool(hearth["strips_scale"]), "hearth does not strip scale")
	_expect(not bool(hearth["cracks_mail"]), "hearth does not crack mail")
	_expect(not bool(hearth["splits_hide"]), "hearth does not split hide")
	_expect(not bool(hearth["shades_dusk"]), "hearth does not shade dusk")
	_expect(not bool(hearth["cowls_veil"]), "hearth does not cowl veil")
	var shear := Catalog.get_stats(Catalog.SHEAR)
	_expect(bool(shear["cuts_web"]), "shear cuts web")
	_expect(not bool(shear["burns_shroud"]), "shear does not burn shroud")
	_expect(not bool(shear["cracks_rind"]), "shear does not crack rind")
	_expect(not bool(shear["melts_pitch"]), "shear does not melt pitch")
	_expect(not bool(shear["thaws_frost"]), "shear does not thaw frost")
	_expect(int(shear["damage"]) < damage_max, "shear is not the highest damage")
	_expect(float(shear["light_radius"]) < radius_max, "shear is not the largest light")
	_expect(int(shear["fire_ticks"]) > fastest, "shear is not the fastest fire")
	_expect(not bool(shear["cracks_glass"]), "shear does not crack glass")
	_expect(not bool(shear["strips_scale"]), "shear does not strip scale")
	_expect(not bool(shear["cracks_mail"]), "shear does not crack mail")
	_expect(not bool(shear["splits_hide"]), "shear does not split hide")
	_expect(not bool(shear["shades_dusk"]), "shear does not shade dusk")
	_expect(not bool(shear["cowls_veil"]), "shear does not cowl veil")
	var chime := Catalog.get_stats(Catalog.CHIME)
	_expect(bool(chime["cracks_glass"]), "chime cracks glass")
	_expect(not bool(chime["burns_shroud"]), "chime does not burn shroud")
	_expect(not bool(chime["cracks_rind"]), "chime does not crack rind")
	_expect(not bool(chime["melts_pitch"]), "chime does not melt pitch")
	_expect(not bool(chime["thaws_frost"]), "chime does not thaw frost")
	_expect(not bool(chime["cuts_web"]), "chime does not cut web")
	_expect(not bool(chime["strips_scale"]), "chime does not strip scale")
	_expect(not bool(chime["cracks_mail"]), "chime does not crack mail")
	_expect(not bool(chime["splits_hide"]), "chime does not split hide")
	_expect(not bool(chime["shades_dusk"]), "chime does not shade dusk")
	_expect(not bool(chime["cowls_veil"]), "chime does not cowl veil")
	_expect(int(chime["damage"]) < damage_max, "chime is not the highest damage")
	_expect(float(chime["light_radius"]) < radius_max, "chime is not the largest light")
	_expect(int(chime["fire_ticks"]) > fastest, "chime is not the fastest fire")
	var rasp := Catalog.get_stats(Catalog.RASP)
	_expect(bool(rasp["strips_scale"]), "rasp strips scale")
	_expect(not bool(rasp["burns_shroud"]), "rasp does not burn shroud")
	_expect(not bool(rasp["cracks_rind"]), "rasp does not crack rind")
	_expect(not bool(rasp["melts_pitch"]), "rasp does not melt pitch")
	_expect(not bool(rasp["thaws_frost"]), "rasp does not thaw frost")
	_expect(not bool(rasp["cuts_web"]), "rasp does not cut web")
	_expect(not bool(rasp["cracks_glass"]), "rasp does not crack glass")
	_expect(not bool(rasp["cracks_mail"]), "rasp does not crack mail")
	_expect(not bool(rasp["splits_hide"]), "rasp does not split hide")
	_expect(not bool(rasp["shades_dusk"]), "rasp does not shade dusk")
	_expect(not bool(rasp["cowls_veil"]), "rasp does not cowl veil")
	_expect(int(rasp["damage"]) < damage_max, "rasp is not the highest damage")
	_expect(float(rasp["light_radius"]) < radius_max, "rasp is not the largest light")
	_expect(int(rasp["fire_ticks"]) > fastest, "rasp is not the fastest fire")
	var maul := Catalog.get_stats(Catalog.MAUL)
	_expect(bool(maul["cracks_mail"]), "maul cracks mail")
	_expect(not bool(maul["burns_shroud"]), "maul does not burn shroud")
	_expect(not bool(maul["cracks_rind"]), "maul does not crack rind")
	_expect(not bool(maul["melts_pitch"]), "maul does not melt pitch")
	_expect(not bool(maul["thaws_frost"]), "maul does not thaw frost")
	_expect(not bool(maul["cuts_web"]), "maul does not cut web")
	_expect(not bool(maul["cracks_glass"]), "maul does not crack glass")
	_expect(not bool(maul["strips_scale"]), "maul does not strip scale")
	_expect(not bool(maul["splits_hide"]), "maul does not split hide")
	_expect(not bool(maul["shades_dusk"]), "maul does not shade dusk")
	_expect(not bool(maul["cowls_veil"]), "maul does not cowl veil")
	_expect(int(maul["damage"]) < damage_max, "maul is not the highest damage")
	_expect(float(maul["light_radius"]) < radius_max, "maul is not the largest light")
	_expect(int(maul["fire_ticks"]) > fastest, "maul is not the fastest fire")
	var bill := Catalog.get_stats(Catalog.BILL)
	_expect(bool(bill["splits_hide"]), "bill splits hide")
	_expect(not bool(bill["burns_shroud"]), "bill does not burn shroud")
	_expect(not bool(bill["cracks_rind"]), "bill does not crack rind")
	_expect(not bool(bill["melts_pitch"]), "bill does not melt pitch")
	_expect(not bool(bill["thaws_frost"]), "bill does not thaw frost")
	_expect(not bool(bill["cuts_web"]), "bill does not cut web")
	_expect(not bool(bill["cracks_glass"]), "bill does not crack glass")
	_expect(not bool(bill["strips_scale"]), "bill does not strip scale")
	_expect(not bool(bill["cracks_mail"]), "bill does not crack mail")
	_expect(not bool(bill["shades_dusk"]), "bill does not shade dusk")
	_expect(not bool(bill["cowls_veil"]), "bill does not cowl veil")
	_expect(int(bill["damage"]) < damage_max, "bill is not the highest damage")
	_expect(float(bill["light_radius"]) < radius_max, "bill is not the largest light")
	_expect(int(bill["fire_ticks"]) > fastest, "bill is not the fastest fire")
	var shade := Catalog.get_stats(Catalog.SHADE)
	_expect(bool(shade["shades_dusk"]), "shade shades dusk")
	_expect(not bool(shade["casts_light"]), "shade is not a light")
	_expect(not bool(shade["burns_shroud"]), "shade does not burn shroud")
	_expect(not bool(shade["cracks_rind"]), "shade does not crack rind")
	_expect(not bool(shade["melts_pitch"]), "shade does not melt pitch")
	_expect(not bool(shade["thaws_frost"]), "shade does not thaw frost")
	_expect(not bool(shade["cuts_web"]), "shade does not cut web")
	_expect(not bool(shade["cracks_glass"]), "shade does not crack glass")
	_expect(not bool(shade["strips_scale"]), "shade does not strip scale")
	_expect(not bool(shade["cracks_mail"]), "shade does not crack mail")
	_expect(not bool(shade["splits_hide"]), "shade does not split hide")
	_expect(not bool(shade["cowls_veil"]), "shade does not cowl veil")
	_expect(not bool(shade["hoods_pall"]), "shade does not hood pall")
	_expect(not bool(shade["cloaks_gloom"]), "shade does not cloak gloom")
	_expect(not bool(shade["capes_murk"]), "shade does not cape murk")
	_expect(not bool(shade["shawls_dread"]), "shade does not shawl dread")
	_expect(not bool(shade["stoles_woe"]), "shade does not stole woe")
	_expect(not bool(shade["mantles_blight"]), "shade does not mantle blight")
	_expect(not bool(shade["tippets_rot"]), "shade does not tippet rot")
	_expect(int(shade["damage"]) < damage_max, "shade is not the highest damage")
	_expect(int(shade["fire_ticks"]) > fastest, "shade is not the fastest fire")
	var cowl := Catalog.get_stats(Catalog.COWL)
	_expect(bool(cowl["cowls_veil"]), "cowl cowls veil")
	_expect(not bool(cowl["casts_light"]), "cowl is not a light")
	_expect(not bool(cowl["burns_shroud"]), "cowl does not burn shroud")
	_expect(not bool(cowl["cracks_rind"]), "cowl does not crack rind")
	_expect(not bool(cowl["melts_pitch"]), "cowl does not melt pitch")
	_expect(not bool(cowl["thaws_frost"]), "cowl does not thaw frost")
	_expect(not bool(cowl["cuts_web"]), "cowl does not cut web")
	_expect(not bool(cowl["cracks_glass"]), "cowl does not crack glass")
	_expect(not bool(cowl["strips_scale"]), "cowl does not strip scale")
	_expect(not bool(cowl["cracks_mail"]), "cowl does not crack mail")
	_expect(not bool(cowl["splits_hide"]), "cowl does not split hide")
	_expect(not bool(cowl["shades_dusk"]), "cowl does not shade dusk")
	_expect(not bool(cowl["hoods_pall"]), "cowl does not hood pall")
	_expect(not bool(cowl["cloaks_gloom"]), "cowl does not cloak gloom")
	_expect(not bool(cowl["capes_murk"]), "cowl does not cape murk")
	_expect(not bool(cowl["shawls_dread"]), "cowl does not shawl dread")
	_expect(not bool(cowl["stoles_woe"]), "cowl does not stole woe")
	_expect(not bool(cowl["mantles_blight"]), "cowl does not mantle blight")
	_expect(not bool(cowl["tippets_rot"]), "cowl does not tippet rot")
	_expect(int(cowl["damage"]) < damage_max, "cowl is not the highest damage")
	_expect(int(cowl["fire_ticks"]) > fastest, "cowl is not the fastest fire")
	_expect(float(cowl["light_radius"]) == 240.0, "cowl radius is 240px")
	var hood := Catalog.get_stats(Catalog.HOOD)
	_expect(bool(hood["hoods_pall"]), "hood hoods pall")
	_expect(not bool(hood["casts_light"]), "hood is not a light")
	_expect(not bool(hood["burns_shroud"]), "hood does not burn shroud")
	_expect(not bool(hood["cracks_rind"]), "hood does not crack rind")
	_expect(not bool(hood["melts_pitch"]), "hood does not melt pitch")
	_expect(not bool(hood["thaws_frost"]), "hood does not thaw frost")
	_expect(not bool(hood["cuts_web"]), "hood does not cut web")
	_expect(not bool(hood["cracks_glass"]), "hood does not crack glass")
	_expect(not bool(hood["strips_scale"]), "hood does not strip scale")
	_expect(not bool(hood["cracks_mail"]), "hood does not crack mail")
	_expect(not bool(hood["splits_hide"]), "hood does not split hide")
	_expect(not bool(hood["shades_dusk"]), "hood does not shade dusk")
	_expect(not bool(hood["cowls_veil"]), "hood does not cowl veil")
	_expect(not bool(hood["cloaks_gloom"]), "hood does not cloak gloom")
	_expect(not bool(hood["capes_murk"]), "hood does not cape murk")
	_expect(not bool(hood["shawls_dread"]), "hood does not shawl dread")
	_expect(not bool(hood["stoles_woe"]), "hood does not stole woe")
	_expect(not bool(hood["mantles_blight"]), "hood does not mantle blight")
	_expect(not bool(hood["tippets_rot"]), "hood does not tippet rot")
	_expect(int(hood["damage"]) < damage_max, "hood is not the highest damage")
	_expect(int(hood["fire_ticks"]) > fastest, "hood is not the fastest fire")
	_expect(float(hood["light_radius"]) == 256.0, "hood radius is 256px")
	_expect(float(hood["weapon_range"]) == 20.0, "hood weapon range is 20px")
	_expect(float(hood["projectile_speed"]) == 240.0, "hood shot speed is 240px/s")
	_expect(int(hood["fire_ticks"]) == 60, "hood fires every 60 ticks")
	_expect(int(hood["damage"]) == 2, "hood damage is 2")
	_expect(float(hood["splash_radius"]) == 0.0, "hood has no splash")
	_expect(int(hood["slow_ticks"]) == 0, "hood has no slow")
	var cloak := Catalog.get_stats(Catalog.CLOAK)
	_expect(bool(cloak["cloaks_gloom"]), "cloak cloaks gloom")
	_expect(not bool(cloak["casts_light"]), "cloak is not a light")
	_expect(not bool(cloak["burns_shroud"]), "cloak does not burn shroud")
	_expect(not bool(cloak["cracks_rind"]), "cloak does not crack rind")
	_expect(not bool(cloak["melts_pitch"]), "cloak does not melt pitch")
	_expect(not bool(cloak["thaws_frost"]), "cloak does not thaw frost")
	_expect(not bool(cloak["cuts_web"]), "cloak does not cut web")
	_expect(not bool(cloak["cracks_glass"]), "cloak does not crack glass")
	_expect(not bool(cloak["strips_scale"]), "cloak does not strip scale")
	_expect(not bool(cloak["cracks_mail"]), "cloak does not crack mail")
	_expect(not bool(cloak["splits_hide"]), "cloak does not split hide")
	_expect(not bool(cloak["shades_dusk"]), "cloak does not shade dusk")
	_expect(not bool(cloak["cowls_veil"]), "cloak does not cowl veil")
	_expect(not bool(cloak["hoods_pall"]), "cloak does not hood pall")
	_expect(not bool(cloak["capes_murk"]), "cloak does not cape murk")
	_expect(not bool(cloak["shawls_dread"]), "cloak does not shawl dread")
	_expect(not bool(cloak["stoles_woe"]), "cloak does not stole woe")
	_expect(not bool(cloak["mantles_blight"]), "cloak does not mantle blight")
	_expect(not bool(cloak["tippets_rot"]), "cloak does not tippet rot")
	_expect(int(cloak["damage"]) < damage_max, "cloak is not the highest damage")
	_expect(int(cloak["damage"]) > lantern_damage, "cloak damage stays above the lantern")
	_expect(int(cloak["fire_ticks"]) > fastest, "cloak is not the fastest fire")
	_expect(float(cloak["light_radius"]) == 272.0, "cloak radius is 272px")
	_expect(float(cloak["weapon_range"]) == 16.0, "cloak weapon range is 16px")
	_expect(float(cloak["projectile_speed"]) == 220.0, "cloak shot speed is 220px/s")
	_expect(int(cloak["fire_ticks"]) == 66, "cloak fires every 66 ticks")
	_expect(int(cloak["damage"]) == 2, "cloak damage is 2")
	_expect(float(cloak["splash_radius"]) == 0.0, "cloak has no splash")
	_expect(int(cloak["slow_ticks"]) == 0, "cloak has no slow")
	var cape := Catalog.get_stats(Catalog.CAPE)
	_expect(bool(cape["capes_murk"]), "cape capes murk")
	_expect(not bool(cape["casts_light"]), "cape is not a light")
	_expect(not bool(cape["cloaks_gloom"]), "cape does not cloak gloom")
	_expect(not bool(cape["hoods_pall"]), "cape does not hood pall")
	_expect(not bool(cape["cowls_veil"]), "cape does not cowl veil")
	_expect(not bool(cape["shades_dusk"]), "cape does not shade dusk")
	_expect(not bool(cape["burns_shroud"]), "cape does not burn shroud")
	_expect(not bool(cape["cracks_rind"]), "cape does not crack rind")
	_expect(not bool(cape["melts_pitch"]), "cape does not melt pitch")
	_expect(not bool(cape["thaws_frost"]), "cape does not thaw frost")
	_expect(not bool(cape["cuts_web"]), "cape does not cut web")
	_expect(not bool(cape["cracks_glass"]), "cape does not crack glass")
	_expect(not bool(cape["strips_scale"]), "cape does not strip scale")
	_expect(not bool(cape["cracks_mail"]), "cape does not crack mail")
	_expect(not bool(cape["splits_hide"]), "cape does not split hide")
	_expect(not bool(cape["shawls_dread"]), "cape does not shawl dread")
	_expect(not bool(cape["stoles_woe"]), "cape does not stole woe")
	_expect(not bool(cape["mantles_blight"]), "cape does not mantle blight")
	_expect(not bool(cape["tippets_rot"]), "cape does not tippet rot")
	_expect(int(cape["damage"]) < damage_max, "cape is not the highest damage")
	_expect(int(cape["damage"]) > lantern_damage, "cape damage stays above the lantern")
	_expect(int(cape["fire_ticks"]) > fastest, "cape is not the fastest fire")
	_expect(float(cape["light_radius"]) == 288.0, "cape radius is 288px")
	_expect(float(cape["weapon_range"]) == 16.0, "cape weapon range is 16px")
	_expect(float(cape["projectile_speed"]) == 220.0, "cape shot speed is 220px/s")
	_expect(int(cape["fire_ticks"]) == 66, "cape fires every 66 ticks")
	_expect(int(cape["damage"]) == 2, "cape damage is 2")
	_expect(float(cape["splash_radius"]) == 0.0, "cape has no splash")
	_expect(int(cape["slow_ticks"]) == 0, "cape has no slow")
	_expect(str(cape["role"]) == "Capes murk, modest shots, no light.", "cape role text")
	var shawl := Catalog.get_stats(Catalog.SHAWL)
	_expect(bool(shawl["shawls_dread"]), "shawl shawls dread")
	_expect(not bool(shawl["casts_light"]), "shawl is not a light")
	_expect(not bool(shawl["capes_murk"]), "shawl does not cape murk")
	_expect(not bool(shawl["cloaks_gloom"]), "shawl does not cloak gloom")
	_expect(not bool(shawl["hoods_pall"]), "shawl does not hood pall")
	_expect(not bool(shawl["cowls_veil"]), "shawl does not cowl veil")
	_expect(not bool(shawl["shades_dusk"]), "shawl does not shade dusk")
	_expect(not bool(shawl["burns_shroud"]), "shawl does not burn shroud")
	_expect(not bool(shawl["cracks_rind"]), "shawl does not crack rind")
	_expect(not bool(shawl["melts_pitch"]), "shawl does not melt pitch")
	_expect(not bool(shawl["thaws_frost"]), "shawl does not thaw frost")
	_expect(not bool(shawl["cuts_web"]), "shawl does not cut web")
	_expect(not bool(shawl["cracks_glass"]), "shawl does not crack glass")
	_expect(not bool(shawl["strips_scale"]), "shawl does not strip scale")
	_expect(not bool(shawl["cracks_mail"]), "shawl does not crack mail")
	_expect(not bool(shawl["splits_hide"]), "shawl does not split hide")
	_expect(int(shawl["damage"]) < damage_max, "shawl is not the highest damage")
	_expect(int(shawl["damage"]) > lantern_damage, "shawl damage stays above the lantern")
	_expect(int(shawl["fire_ticks"]) > fastest, "shawl is not the fastest fire")
	_expect(float(shawl["light_radius"]) == 304.0, "shawl radius is 304px")
	_expect(float(shawl["weapon_range"]) == 16.0, "shawl weapon range is 16px")
	_expect(float(shawl["projectile_speed"]) == 220.0, "shawl shot speed is 220px/s")
	_expect(int(shawl["fire_ticks"]) == 66, "shawl fires every 66 ticks")
	_expect(int(shawl["damage"]) == 2, "shawl damage is 2")
	_expect(float(shawl["splash_radius"]) == 0.0, "shawl has no splash")
	_expect(int(shawl["slow_ticks"]) == 0, "shawl has no slow")
	_expect(not bool(shawl["stoles_woe"]), "shawl does not stole woe")
	_expect(not bool(shawl["mantles_blight"]), "shawl does not mantle blight")
	_expect(not bool(shawl["tippets_rot"]), "shawl does not tippet rot")
	_expect(str(shawl["role"]) == "Shawls dread, modest shots, no light.", "shawl role text")
	var stole := Catalog.get_stats(Catalog.STOLE)
	_expect(bool(stole["stoles_woe"]), "stole stoles woe")
	_expect(not bool(stole["casts_light"]), "stole is not a light")
	_expect(not bool(stole["shawls_dread"]), "stole does not shawl dread")
	_expect(not bool(stole["capes_murk"]), "stole does not cape murk")
	_expect(not bool(stole["cloaks_gloom"]), "stole does not cloak gloom")
	_expect(not bool(stole["hoods_pall"]), "stole does not hood pall")
	_expect(not bool(stole["cowls_veil"]), "stole does not cowl veil")
	_expect(not bool(stole["shades_dusk"]), "stole does not shade dusk")
	_expect(not bool(stole["burns_shroud"]), "stole does not burn shroud")
	_expect(not bool(stole["cracks_rind"]), "stole does not crack rind")
	_expect(not bool(stole["melts_pitch"]), "stole does not melt pitch")
	_expect(not bool(stole["thaws_frost"]), "stole does not thaw frost")
	_expect(not bool(stole["cuts_web"]), "stole does not cut web")
	_expect(not bool(stole["cracks_glass"]), "stole does not crack glass")
	_expect(not bool(stole["strips_scale"]), "stole does not strip scale")
	_expect(not bool(stole["cracks_mail"]), "stole does not crack mail")
	_expect(not bool(stole["splits_hide"]), "stole does not split hide")
	_expect(int(stole["damage"]) < damage_max, "stole is not the highest damage")
	_expect(int(stole["damage"]) > lantern_damage, "stole damage stays above the lantern")
	_expect(int(stole["fire_ticks"]) > fastest, "stole is not the fastest fire")
	_expect(int(stole["fire_ticks"]) > int(shawl["fire_ticks"]), "stole fires slower than the shawl")
	_expect(float(stole["light_radius"]) == 320.0, "stole radius is 320px")
	_expect(float(stole["light_radius"]) > float(shawl["light_radius"]), "stole radius is wider than the shawl")
	_expect(float(stole["weapon_range"]) == 12.0, "stole weapon range is 12px")
	_expect(float(stole["weapon_range"]) < float(shawl["weapon_range"]), "stole shot is shorter than the shawl")
	_expect(float(stole["projectile_speed"]) == 200.0, "stole shot speed is 200px/s")
	_expect(float(stole["projectile_speed"]) < float(shawl["projectile_speed"]), "stole shot is slower than the shawl")
	_expect(int(stole["fire_ticks"]) == 72, "stole fires every 72 ticks")
	_expect(int(stole["damage"]) == 2, "stole damage is 2")
	_expect(float(stole["splash_radius"]) == 0.0, "stole has no splash")
	_expect(int(stole["slow_ticks"]) == 0, "stole has no slow")
	_expect(not bool(stole["mantles_blight"]), "stole does not mantle blight")
	_expect(not bool(stole["tippets_rot"]), "stole does not tippet rot")
	_expect(str(stole["role"]) == "Stoles woe, modest shots, no light.", "stole role text")
	var mantle := Catalog.get_stats(Catalog.MANTLE)
	_expect(bool(mantle["mantles_blight"]), "mantle mantles blight")
	_expect(not bool(mantle["casts_light"]), "mantle is not a light")
	_expect(not bool(mantle["stoles_woe"]), "mantle does not stole woe")
	_expect(not bool(mantle["shawls_dread"]), "mantle does not shawl dread")
	_expect(not bool(mantle["capes_murk"]), "mantle does not cape murk")
	_expect(not bool(mantle["cloaks_gloom"]), "mantle does not cloak gloom")
	_expect(not bool(mantle["hoods_pall"]), "mantle does not hood pall")
	_expect(not bool(mantle["cowls_veil"]), "mantle does not cowl veil")
	_expect(not bool(mantle["shades_dusk"]), "mantle does not shade dusk")
	_expect(not bool(mantle["burns_shroud"]), "mantle does not burn shroud")
	_expect(not bool(mantle["cracks_rind"]), "mantle does not crack rind")
	_expect(not bool(mantle["melts_pitch"]), "mantle does not melt pitch")
	_expect(not bool(mantle["thaws_frost"]), "mantle does not thaw frost")
	_expect(not bool(mantle["cuts_web"]), "mantle does not cut web")
	_expect(not bool(mantle["cracks_glass"]), "mantle does not crack glass")
	_expect(not bool(mantle["strips_scale"]), "mantle does not strip scale")
	_expect(not bool(mantle["cracks_mail"]), "mantle does not crack mail")
	_expect(not bool(mantle["splits_hide"]), "mantle does not split hide")
	_expect(int(mantle["damage"]) < damage_max, "mantle is not the highest damage")
	_expect(int(mantle["damage"]) > lantern_damage, "mantle damage stays above the lantern")
	_expect(int(mantle["fire_ticks"]) > fastest, "mantle is not the fastest fire")
	_expect(int(mantle["fire_ticks"]) > int(stole["fire_ticks"]), "mantle fires slower than the stole")
	_expect(float(mantle["light_radius"]) == 336.0, "mantle radius is 336px")
	_expect(float(mantle["light_radius"]) > float(stole["light_radius"]), "mantle radius is wider than the stole")
	_expect(float(mantle["weapon_range"]) == 12.0, "mantle weapon range is 12px")
	_expect(float(mantle["projectile_speed"]) == 180.0, "mantle shot speed is 180px/s")
	_expect(float(mantle["projectile_speed"]) < float(stole["projectile_speed"]), "mantle shot is slower than the stole")
	_expect(int(mantle["fire_ticks"]) == 78, "mantle fires every 78 ticks")
	_expect(int(mantle["damage"]) == 2, "mantle damage is 2")
	_expect(float(mantle["splash_radius"]) == 0.0, "mantle has no splash")
	_expect(int(mantle["slow_ticks"]) == 0, "mantle has no slow")
	_expect(not bool(mantle["tippets_rot"]), "mantle does not tippet rot")
	_expect(str(mantle["role"]) == "Mantles blight, modest shots, no light.", "mantle role text")
	var tippet := Catalog.get_stats(Catalog.TIPPET)
	_expect(bool(tippet["tippets_rot"]), "tippet tippets rot")
	_expect(not bool(tippet["casts_light"]), "tippet is not a light")
	_expect(not bool(tippet["mantles_blight"]), "tippet does not mantle blight")
	_expect(not bool(tippet["stoles_woe"]), "tippet does not stole woe")
	_expect(not bool(tippet["shawls_dread"]), "tippet does not shawl dread")
	_expect(not bool(tippet["capes_murk"]), "tippet does not cape murk")
	_expect(not bool(tippet["cloaks_gloom"]), "tippet does not cloak gloom")
	_expect(not bool(tippet["hoods_pall"]), "tippet does not hood pall")
	_expect(not bool(tippet["cowls_veil"]), "tippet does not cowl veil")
	_expect(not bool(tippet["shades_dusk"]), "tippet does not shade dusk")
	_expect(not bool(tippet["burns_shroud"]), "tippet does not burn shroud")
	_expect(not bool(tippet["cracks_rind"]), "tippet does not crack rind")
	_expect(not bool(tippet["melts_pitch"]), "tippet does not melt pitch")
	_expect(not bool(tippet["thaws_frost"]), "tippet does not thaw frost")
	_expect(not bool(tippet["cuts_web"]), "tippet does not cut web")
	_expect(not bool(tippet["cracks_glass"]), "tippet does not crack glass")
	_expect(not bool(tippet["strips_scale"]), "tippet does not strip scale")
	_expect(not bool(tippet["cracks_mail"]), "tippet does not crack mail")
	_expect(not bool(tippet["splits_hide"]), "tippet does not split hide")
	_expect(int(tippet["damage"]) < damage_max, "tippet is not the highest damage")
	_expect(int(tippet["damage"]) > lantern_damage, "tippet damage stays above the lantern")
	_expect(int(tippet["fire_ticks"]) > fastest, "tippet is not the fastest fire")
	_expect(int(tippet["fire_ticks"]) > int(mantle["fire_ticks"]), "tippet fires slower than the mantle")
	_expect(float(tippet["light_radius"]) == 352.0, "tippet radius is 352px")
	_expect(float(tippet["light_radius"]) > float(mantle["light_radius"]), "tippet radius is wider than the mantle")
	_expect(float(tippet["weapon_range"]) == 12.0, "tippet weapon range is 12px")
	_expect(float(tippet["projectile_speed"]) == 160.0, "tippet shot speed is 160px/s")
	_expect(float(tippet["projectile_speed"]) < float(mantle["projectile_speed"]), "tippet shot is slower than the mantle")
	_expect(int(tippet["fire_ticks"]) == 84, "tippet fires every 84 ticks")
	_expect(int(tippet["damage"]) == 2, "tippet damage is 2")
	_expect(float(tippet["splash_radius"]) == 0.0, "tippet has no splash")
	_expect(int(tippet["slow_ticks"]) == 0, "tippet has no slow")
	_expect(not bool(tippet["wimples_mildew"]), "tippet does not wimple mildew")
	_expect(str(tippet["role"]) == "Tippets rot, modest shots, no light.", "tippet role text")
	var wimple := Catalog.get_stats(Catalog.WIMPLE)
	_expect(bool(wimple["wimples_mildew"]), "wimple wimples mildew")
	_expect(not bool(wimple["casts_light"]), "wimple is not a light")
	_expect(not bool(wimple["tippets_rot"]), "wimple does not tippet rot")
	_expect(not bool(wimple["mantles_blight"]), "wimple does not mantle blight")
	_expect(not bool(wimple["stoles_woe"]), "wimple does not stole woe")
	_expect(not bool(wimple["shawls_dread"]), "wimple does not shawl dread")
	_expect(not bool(wimple["capes_murk"]), "wimple does not cape murk")
	_expect(not bool(wimple["cloaks_gloom"]), "wimple does not cloak gloom")
	_expect(not bool(wimple["hoods_pall"]), "wimple does not hood pall")
	_expect(not bool(wimple["cowls_veil"]), "wimple does not cowl veil")
	_expect(not bool(wimple["shades_dusk"]), "wimple does not shade dusk")
	_expect(not bool(wimple["burns_shroud"]), "wimple does not burn shroud")
	_expect(not bool(wimple["cracks_rind"]), "wimple does not crack rind")
	_expect(not bool(wimple["melts_pitch"]), "wimple does not melt pitch")
	_expect(not bool(wimple["thaws_frost"]), "wimple does not thaw frost")
	_expect(not bool(wimple["cuts_web"]), "wimple does not cut web")
	_expect(not bool(wimple["cracks_glass"]), "wimple does not crack glass")
	_expect(not bool(wimple["strips_scale"]), "wimple does not strip scale")
	_expect(not bool(wimple["cracks_mail"]), "wimple does not crack mail")
	_expect(not bool(wimple["splits_hide"]), "wimple does not split hide")
	_expect(int(wimple["damage"]) < damage_max, "wimple is not the highest damage")
	_expect(int(wimple["damage"]) > lantern_damage, "wimple damage stays above the lantern")
	_expect(int(wimple["fire_ticks"]) > fastest, "wimple is not the fastest fire")
	_expect(int(wimple["fire_ticks"]) > int(tippet["fire_ticks"]), "wimple fires slower than the tippet")
	_expect(float(wimple["light_radius"]) == 368.0, "wimple radius is 368px")
	_expect(float(wimple["light_radius"]) > float(tippet["light_radius"]), "wimple radius is wider than the tippet")
	_expect(float(wimple["weapon_range"]) == 12.0, "wimple weapon range is 12px")
	_expect(float(wimple["projectile_speed"]) == 140.0, "wimple shot speed is 140px/s")
	_expect(float(wimple["projectile_speed"]) < float(tippet["projectile_speed"]), "wimple shot is slower than the tippet")
	_expect(int(wimple["fire_ticks"]) == 90, "wimple fires every 90 ticks")
	_expect(int(wimple["damage"]) == 2, "wimple damage is 2")
	_expect(float(wimple["splash_radius"]) == 0.0, "wimple has no splash")
	_expect(int(wimple["slow_ticks"]) == 0, "wimple has no slow")
	_expect(not bool(wimple["albs_rust"]), "wimple does not alb rust")
	_expect(str(wimple["role"]) == "Wimples mildew, modest shots, no light.", "wimple role text")
	var alb := Catalog.get_stats(Catalog.ALB)
	_expect(bool(alb["albs_rust"]), "alb albs rust")
	_expect(not bool(alb["casts_light"]), "alb is not a light")
	_expect(not bool(alb["wimples_mildew"]), "alb does not wimple mildew")
	_expect(not bool(alb["tippets_rot"]), "alb does not tippet rot")
	_expect(not bool(alb["mantles_blight"]), "alb does not mantle blight")
	_expect(not bool(alb["stoles_woe"]), "alb does not stole woe")
	_expect(not bool(alb["shawls_dread"]), "alb does not shawl dread")
	_expect(not bool(alb["capes_murk"]), "alb does not cape murk")
	_expect(not bool(alb["cloaks_gloom"]), "alb does not cloak gloom")
	_expect(not bool(alb["hoods_pall"]), "alb does not hood pall")
	_expect(not bool(alb["cowls_veil"]), "alb does not cowl veil")
	_expect(not bool(alb["shades_dusk"]), "alb does not shade dusk")
	_expect(not bool(alb["burns_shroud"]), "alb does not burn shroud")
	_expect(not bool(alb["cracks_rind"]), "alb does not crack rind")
	_expect(not bool(alb["melts_pitch"]), "alb does not melt pitch")
	_expect(not bool(alb["thaws_frost"]), "alb does not thaw frost")
	_expect(not bool(alb["cuts_web"]), "alb does not cut web")
	_expect(not bool(alb["cracks_glass"]), "alb does not crack glass")
	_expect(not bool(alb["strips_scale"]), "alb does not strip scale")
	_expect(not bool(alb["cracks_mail"]), "alb does not crack mail")
	_expect(not bool(alb["splits_hide"]), "alb does not split hide")
	_expect(int(alb["damage"]) < damage_max, "alb is not the highest damage")
	_expect(int(alb["damage"]) > lantern_damage, "alb damage stays above the lantern")
	_expect(int(alb["fire_ticks"]) > fastest, "alb is not the fastest fire")
	_expect(int(alb["fire_ticks"]) > int(wimple["fire_ticks"]), "alb fires slower than the wimple")
	_expect(float(alb["light_radius"]) == 384.0, "alb radius is 384px")
	_expect(float(alb["light_radius"]) > float(wimple["light_radius"]), "alb radius is wider than the wimple")
	_expect(float(alb["weapon_range"]) == 12.0, "alb weapon range is 12px")
	_expect(float(alb["projectile_speed"]) == 120.0, "alb shot speed is 120px/s")
	_expect(float(alb["projectile_speed"]) < float(wimple["projectile_speed"]), "alb shot is slower than the wimple")
	_expect(int(alb["fire_ticks"]) == 96, "alb fires every 96 ticks")
	_expect(int(alb["damage"]) == 2, "alb damage is 2")
	_expect(float(alb["splash_radius"]) == 0.0, "alb has no splash")
	_expect(int(alb["slow_ticks"]) == 0, "alb has no slow")
	_expect(not bool(alb["amices_scab"]), "alb does not amice scab")
	_expect(not bool(alb["orphreys_spot"]), "alb does not orphrey spot")
	_expect(str(alb["role"]) == "Albs rust, modest shots, no light.", "alb role text")
	var amice := Catalog.get_stats(Catalog.AMICE)
	_expect(bool(amice["amices_scab"]), "amice amices scab")
	_expect(not bool(amice["casts_light"]), "amice is not a light")
	_expect(not bool(amice["albs_rust"]), "amice does not alb rust")
	_expect(not bool(amice["wimples_mildew"]), "amice does not wimple mildew")
	_expect(not bool(amice["tippets_rot"]), "amice does not tippet rot")
	_expect(not bool(amice["mantles_blight"]), "amice does not mantle blight")
	_expect(not bool(amice["stoles_woe"]), "amice does not stole woe")
	_expect(not bool(amice["shawls_dread"]), "amice does not shawl dread")
	_expect(not bool(amice["capes_murk"]), "amice does not cape murk")
	_expect(not bool(amice["cloaks_gloom"]), "amice does not cloak gloom")
	_expect(not bool(amice["hoods_pall"]), "amice does not hood pall")
	_expect(not bool(amice["cowls_veil"]), "amice does not cowl veil")
	_expect(not bool(amice["shades_dusk"]), "amice does not shade dusk")
	_expect(not bool(amice["burns_shroud"]), "amice does not burn shroud")
	_expect(not bool(amice["cracks_rind"]), "amice does not crack rind")
	_expect(not bool(amice["melts_pitch"]), "amice does not melt pitch")
	_expect(not bool(amice["thaws_frost"]), "amice does not thaw frost")
	_expect(not bool(amice["cuts_web"]), "amice does not cut web")
	_expect(not bool(amice["cracks_glass"]), "amice does not crack glass")
	_expect(not bool(amice["strips_scale"]), "amice does not strip scale")
	_expect(not bool(amice["cracks_mail"]), "amice does not crack mail")
	_expect(not bool(amice["splits_hide"]), "amice does not split hide")
	_expect(int(amice["damage"]) < damage_max, "amice is not the highest damage")
	_expect(int(amice["damage"]) > lantern_damage, "amice damage stays above the lantern")
	_expect(int(amice["fire_ticks"]) > fastest, "amice is not the fastest fire")
	_expect(int(amice["fire_ticks"]) > int(alb["fire_ticks"]), "amice fires slower than the alb")
	_expect(float(amice["light_radius"]) == 400.0, "amice radius is 400px")
	_expect(float(amice["light_radius"]) > float(alb["light_radius"]), "amice radius is wider than the alb")
	_expect(float(amice["weapon_range"]) == 12.0, "amice weapon range is 12px")
	_expect(float(amice["projectile_speed"]) == 100.0, "amice shot speed is 100px/s")
	_expect(float(amice["projectile_speed"]) < float(alb["projectile_speed"]), "amice shot is slower than the alb")
	_expect(int(amice["fire_ticks"]) == 102, "amice fires every 102 ticks")
	_expect(int(amice["damage"]) == 2, "amice damage is 2")
	_expect(float(amice["splash_radius"]) == 0.0, "amice has no splash")
	_expect(int(amice["slow_ticks"]) == 0, "amice has no slow")
	_expect(not bool(amice["orphreys_spot"]), "amice does not orphrey spot")
	_expect(str(amice["role"]) == "Amices scab, modest shots, no light.", "amice role text")
	var orphrey := Catalog.get_stats(Catalog.ORPHREY)
	_expect(bool(orphrey["orphreys_spot"]), "orphrey orphreys spot")
	_expect(not bool(orphrey["casts_light"]), "orphrey is not a light")
	_expect(not bool(orphrey["amices_scab"]), "orphrey does not amice scab")
	_expect(not bool(orphrey["albs_rust"]), "orphrey does not alb rust")
	_expect(not bool(orphrey["wimples_mildew"]), "orphrey does not wimple mildew")
	_expect(not bool(orphrey["tippets_rot"]), "orphrey does not tippet rot")
	_expect(not bool(orphrey["mantles_blight"]), "orphrey does not mantle blight")
	_expect(not bool(orphrey["stoles_woe"]), "orphrey does not stole woe")
	_expect(not bool(orphrey["shawls_dread"]), "orphrey does not shawl dread")
	_expect(not bool(orphrey["capes_murk"]), "orphrey does not cape murk")
	_expect(not bool(orphrey["cloaks_gloom"]), "orphrey does not cloak gloom")
	_expect(not bool(orphrey["hoods_pall"]), "orphrey does not hood pall")
	_expect(not bool(orphrey["cowls_veil"]), "orphrey does not cowl veil")
	_expect(not bool(orphrey["shades_dusk"]), "orphrey does not shade dusk")
	_expect(not bool(orphrey["burns_shroud"]), "orphrey does not burn shroud")
	_expect(not bool(orphrey["cracks_rind"]), "orphrey does not crack rind")
	_expect(not bool(orphrey["melts_pitch"]), "orphrey does not melt pitch")
	_expect(not bool(orphrey["thaws_frost"]), "orphrey does not thaw frost")
	_expect(not bool(orphrey["cuts_web"]), "orphrey does not cut web")
	_expect(not bool(orphrey["cracks_glass"]), "orphrey does not crack glass")
	_expect(not bool(orphrey["strips_scale"]), "orphrey does not strip scale")
	_expect(not bool(orphrey["cracks_mail"]), "orphrey does not crack mail")
	_expect(not bool(orphrey["splits_hide"]), "orphrey does not split hide")
	_expect(int(orphrey["damage"]) < damage_max, "orphrey is not the highest damage")
	_expect(int(orphrey["damage"]) > lantern_damage, "orphrey damage stays above the lantern")
	_expect(int(orphrey["fire_ticks"]) > fastest, "orphrey is not the fastest fire")
	_expect(int(orphrey["fire_ticks"]) > int(amice["fire_ticks"]), "orphrey fires slower than the amice")
	_expect(float(orphrey["light_radius"]) == 416.0, "orphrey radius is 416px")
	_expect(float(orphrey["light_radius"]) > float(amice["light_radius"]), "orphrey radius is wider than the amice")
	_expect(float(orphrey["weapon_range"]) == 12.0, "orphrey weapon range is 12px")
	_expect(float(orphrey["projectile_speed"]) == 80.0, "orphrey shot speed is 80px/s")
	_expect(float(orphrey["projectile_speed"]) < float(amice["projectile_speed"]), "orphrey shot is slower than the amice")
	_expect(int(orphrey["fire_ticks"]) == 108, "orphrey fires every 108 ticks")
	_expect(is_equal_approx(float(orphrey["fire_interval"]), 3.60), "orphrey fire interval is 3.60s")
	_expect(int(orphrey["damage"]) == 2, "orphrey damage is 2")
	_expect(float(orphrey["splash_radius"]) == 0.0, "orphrey has no splash")
	_expect(int(orphrey["slow_ticks"]) == 0, "orphrey has no slow")
	_expect(str(orphrey["role"]) == "Orphreys spot, modest shots, no light.", "orphrey role text")
	_expect(not bool(orphrey["maniples_scald"]), "orphrey does not maniple scald")
	var maniple := Catalog.get_stats(Catalog.MANIPLE)
	_expect(bool(maniple["maniples_scald"]), "maniple maniples scald")
	_expect(not bool(maniple["casts_light"]), "maniple is not a light")
	_expect(not bool(maniple["orphreys_spot"]), "maniple does not orphrey spot")
	_expect(not bool(maniple["amices_scab"]), "maniple does not amice scab")
	_expect(not bool(maniple["albs_rust"]), "maniple does not alb rust")
	_expect(not bool(maniple["wimples_mildew"]), "maniple does not wimple mildew")
	_expect(not bool(maniple["tippets_rot"]), "maniple does not tippet rot")
	_expect(not bool(maniple["mantles_blight"]), "maniple does not mantle blight")
	_expect(not bool(maniple["stoles_woe"]), "maniple does not stole woe")
	_expect(not bool(maniple["shawls_dread"]), "maniple does not shawl dread")
	_expect(not bool(maniple["capes_murk"]), "maniple does not cape murk")
	_expect(not bool(maniple["cloaks_gloom"]), "maniple does not cloak gloom")
	_expect(not bool(maniple["hoods_pall"]), "maniple does not hood pall")
	_expect(not bool(maniple["cowls_veil"]), "maniple does not cowl veil")
	_expect(not bool(maniple["shades_dusk"]), "maniple does not shade dusk")
	_expect(not bool(maniple["burns_shroud"]), "maniple does not burn shroud")
	_expect(not bool(maniple["cracks_rind"]), "maniple does not crack rind")
	_expect(not bool(maniple["melts_pitch"]), "maniple does not melt pitch")
	_expect(not bool(maniple["thaws_frost"]), "maniple does not thaw frost")
	_expect(not bool(maniple["cuts_web"]), "maniple does not cut web")
	_expect(not bool(maniple["cracks_glass"]), "maniple does not crack glass")
	_expect(not bool(maniple["strips_scale"]), "maniple does not strip scale")
	_expect(not bool(maniple["cracks_mail"]), "maniple does not crack mail")
	_expect(not bool(maniple["splits_hide"]), "maniple does not split hide")
	_expect(int(maniple["damage"]) < damage_max, "maniple is not the highest damage")
	_expect(int(maniple["damage"]) > lantern_damage, "maniple damage stays above the lantern")
	_expect(int(maniple["fire_ticks"]) > fastest, "maniple is not the fastest fire")
	_expect(int(maniple["fire_ticks"]) > int(orphrey["fire_ticks"]), "maniple fires slower than the orphrey")
	_expect(float(maniple["light_radius"]) == 432.0, "maniple radius is 432px")
	_expect(float(maniple["light_radius"]) > float(orphrey["light_radius"]), "maniple radius is wider than the orphrey")
	_expect(float(maniple["weapon_range"]) == 12.0, "maniple weapon range is 12px")
	_expect(float(maniple["projectile_speed"]) == 60.0, "maniple shot speed is 60px/s")
	_expect(float(maniple["projectile_speed"]) < float(orphrey["projectile_speed"]), "maniple shot is slower than the orphrey")
	_expect(int(maniple["fire_ticks"]) == 114, "maniple fires every 114 ticks")
	_expect(is_equal_approx(float(maniple["fire_interval"]), 3.80), "maniple fire interval is 3.80s")
	_expect(int(maniple["damage"]) == 2, "maniple damage is 2")
	_expect(float(maniple["splash_radius"]) == 0.0, "maniple has no splash")
	_expect(int(maniple["slow_ticks"]) == 0, "maniple has no slow")
	_expect(str(maniple["role"]) == "Maniples scald, modest shots, no light.", "maniple role text")
	_expect(not bool(maniple["chasubles_blister"]), "maniple does not chasuble blister")
	_expect(not bool(orphrey["chasubles_blister"]), "orphrey does not chasuble blister")
	var chasuble := Catalog.get_stats(Catalog.CHASUBLE)
	_expect(bool(chasuble["chasubles_blister"]), "chasuble chasubles blister")
	_expect(not bool(chasuble["casts_light"]), "chasuble is not a light")
	_expect(not bool(chasuble["maniples_scald"]), "chasuble does not maniple scald")
	_expect(not bool(chasuble["orphreys_spot"]), "chasuble does not orphrey spot")
	_expect(not bool(chasuble["amices_scab"]) and not bool(chasuble["albs_rust"]) and not bool(chasuble["wimples_mildew"]) and not bool(chasuble["tippets_rot"]) and not bool(chasuble["mantles_blight"]) and not bool(chasuble["stoles_woe"]) and not bool(chasuble["shawls_dread"]) and not bool(chasuble["capes_murk"]) and not bool(chasuble["cloaks_gloom"]) and not bool(chasuble["hoods_pall"]) and not bool(chasuble["cowls_veil"]) and not bool(chasuble["shades_dusk"]) and not bool(chasuble["splits_hide"]) and not bool(chasuble["cracks_mail"]) and not bool(chasuble["strips_scale"]) and not bool(chasuble["cracks_glass"]) and not bool(chasuble["cuts_web"]) and not bool(chasuble["thaws_frost"]) and not bool(chasuble["melts_pitch"]) and not bool(chasuble["cracks_rind"]) and not bool(chasuble["burns_shroud"]), "chasuble opens no earlier lock")
	_expect(int(chasuble["damage"]) < damage_max and int(chasuble["damage"]) > lantern_damage, "chasuble damage sits between the lantern and the top")
	_expect(int(chasuble["fire_ticks"]) > fastest and int(chasuble["fire_ticks"]) > int(maniple["fire_ticks"]), "chasuble fires slower than the maniple")
	_expect(float(chasuble["light_radius"]) > float(maniple["light_radius"]), "chasuble radius is wider than the maniple")
	_expect(is_equal_approx(float(chasuble["weapon_range"]), 12.0), "chasuble range is 12px")
	_expect(float(chasuble["projectile_speed"]) < float(maniple["projectile_speed"]), "chasuble shot is slower than the maniple")
	_expect(int(chasuble["fire_ticks"]) == 120, "chasuble fires every 120 ticks")
	_expect(is_equal_approx(float(chasuble["fire_interval"]), 4.00), "chasuble fire interval is 4.00s")
	_expect(int(chasuble["damage"]) == 2, "chasuble damage is 2")
	_expect(is_equal_approx(float(chasuble["light_radius"]), 448.0), "chasuble radius is 448px")
	_expect(is_equal_approx(float(chasuble["projectile_speed"]), 40.0), "chasuble shot speed is 40")
	_expect(float(chasuble["splash_radius"]) == 0.0, "chasuble has no splash")
	_expect(int(chasuble["slow_ticks"]) == 0, "chasuble has no slow")
	_expect(str(chasuble["role"]) == "Chasubles blister, modest shots, no light.", "chasuble role text")
	_expect(not bool(chasuble["dalmatics_char"]), "chasuble does not dalmatic char")
	_expect(not bool(maniple["dalmatics_char"]), "maniple does not dalmatic char")
	var dalmatic := Catalog.get_stats(Catalog.DALMATIC)
	_expect(bool(dalmatic["dalmatics_char"]), "dalmatic dalmatics char")
	_expect(not bool(dalmatic["casts_light"]), "dalmatic is not a light")
	_expect(not bool(dalmatic["chasubles_blister"]), "dalmatic does not chasuble blister")
	_expect(not bool(dalmatic["maniples_scald"]), "dalmatic does not maniple scald")
	_expect(not bool(dalmatic["orphreys_spot"]), "dalmatic does not orphrey spot")
	_expect(not bool(dalmatic["amices_scab"]) and not bool(dalmatic["albs_rust"]) and not bool(dalmatic["wimples_mildew"]) and not bool(dalmatic["tippets_rot"]) and not bool(dalmatic["mantles_blight"]) and not bool(dalmatic["stoles_woe"]) and not bool(dalmatic["shawls_dread"]) and not bool(dalmatic["capes_murk"]) and not bool(dalmatic["cloaks_gloom"]) and not bool(dalmatic["hoods_pall"]) and not bool(dalmatic["cowls_veil"]) and not bool(dalmatic["shades_dusk"]) and not bool(dalmatic["splits_hide"]) and not bool(dalmatic["cracks_mail"]) and not bool(dalmatic["strips_scale"]) and not bool(dalmatic["cracks_glass"]) and not bool(dalmatic["cuts_web"]) and not bool(dalmatic["thaws_frost"]) and not bool(dalmatic["melts_pitch"]) and not bool(dalmatic["cracks_rind"]) and not bool(dalmatic["burns_shroud"]), "dalmatic opens no earlier lock")
	_expect(int(dalmatic["damage"]) < damage_max and int(dalmatic["damage"]) > lantern_damage, "dalmatic damage sits between the lantern and the top")
	_expect(int(dalmatic["fire_ticks"]) > fastest and int(dalmatic["fire_ticks"]) > int(chasuble["fire_ticks"]), "dalmatic fires slower than the chasuble")
	_expect(float(dalmatic["light_radius"]) > float(chasuble["light_radius"]), "dalmatic radius is wider than the chasuble")
	_expect(is_equal_approx(float(dalmatic["weapon_range"]), 12.0), "dalmatic range is 12px")
	_expect(float(dalmatic["projectile_speed"]) < float(chasuble["projectile_speed"]), "dalmatic shot is slower than the chasuble")
	_expect(int(dalmatic["fire_ticks"]) == 126, "dalmatic fires every 126 ticks")
	_expect(is_equal_approx(float(dalmatic["fire_interval"]), 4.20), "dalmatic fire interval is 4.20s")
	_expect(int(dalmatic["damage"]) == 2, "dalmatic damage is 2")
	_expect(is_equal_approx(float(dalmatic["light_radius"]), 464.0), "dalmatic radius is 464px")
	_expect(is_equal_approx(float(dalmatic["projectile_speed"]), 20.0), "dalmatic shot speed is 20")
	_expect(float(dalmatic["splash_radius"]) == 0.0, "dalmatic has no splash")
	_expect(int(dalmatic["slow_ticks"]) == 0, "dalmatic has no slow")
	_expect(str(dalmatic["role"]) == "Dalmatics char, modest shots, no light.", "dalmatic role text")
	_expect(not bool(dalmatic["tunicles_scorch"]), "dalmatic does not tunicle scorch")
	_expect(not bool(chasuble["tunicles_scorch"]), "chasuble does not tunicle scorch")
	var tunicle := Catalog.get_stats(Catalog.TUNICLE)
	_expect(bool(tunicle["tunicles_scorch"]), "tunicle tunicles scorch")
	_expect(not bool(tunicle["casts_light"]), "tunicle is not a light")
	_expect(not bool(tunicle["dalmatics_char"]), "tunicle does not dalmatic char")
	_expect(not bool(tunicle["chasubles_blister"]), "tunicle does not chasuble blister")
	_expect(not bool(tunicle["maniples_scald"]), "tunicle does not maniple scald")
	_expect(not bool(tunicle["orphreys_spot"]), "tunicle does not orphrey spot")
	_expect(not bool(tunicle["amices_scab"]) and not bool(tunicle["albs_rust"]) and not bool(tunicle["wimples_mildew"]) and not bool(tunicle["tippets_rot"]) and not bool(tunicle["mantles_blight"]) and not bool(tunicle["stoles_woe"]) and not bool(tunicle["shawls_dread"]) and not bool(tunicle["capes_murk"]) and not bool(tunicle["cloaks_gloom"]) and not bool(tunicle["hoods_pall"]) and not bool(tunicle["cowls_veil"]) and not bool(tunicle["shades_dusk"]) and not bool(tunicle["splits_hide"]) and not bool(tunicle["cracks_mail"]) and not bool(tunicle["strips_scale"]) and not bool(tunicle["cracks_glass"]) and not bool(tunicle["cuts_web"]) and not bool(tunicle["thaws_frost"]) and not bool(tunicle["melts_pitch"]) and not bool(tunicle["cracks_rind"]) and not bool(tunicle["burns_shroud"]), "tunicle opens no earlier lock")
	_expect(int(tunicle["damage"]) < damage_max and int(tunicle["damage"]) > lantern_damage, "tunicle damage sits between the lantern and the top")
	_expect(int(tunicle["fire_ticks"]) > fastest and int(tunicle["fire_ticks"]) > int(dalmatic["fire_ticks"]), "tunicle fires slower than the dalmatic")
	_expect(float(tunicle["light_radius"]) > float(dalmatic["light_radius"]), "tunicle radius is wider than the dalmatic")
	_expect(is_equal_approx(float(tunicle["weapon_range"]), 12.0), "tunicle range is 12px")
	_expect(float(tunicle["projectile_speed"]) < float(dalmatic["projectile_speed"]), "tunicle shot is slower than the dalmatic")
	_expect(int(tunicle["fire_ticks"]) == 132, "tunicle fires every 132 ticks")
	_expect(is_equal_approx(float(tunicle["fire_interval"]), 4.40), "tunicle fire interval is 4.40s")
	_expect(int(tunicle["damage"]) == 2, "tunicle damage is 2")
	_expect(is_equal_approx(float(tunicle["light_radius"]), 480.0), "tunicle radius is 480px")
	_expect(is_equal_approx(float(tunicle["projectile_speed"]), 10.0), "tunicle shot speed is 10")
	_expect(float(tunicle["splash_radius"]) == 0.0, "tunicle has no splash")
	_expect(int(tunicle["slow_ticks"]) == 0, "tunicle has no slow")
	_expect(str(tunicle["role"]) == "Tunicles scorch, modest shots, no light.", "tunicle role text")
	_expect(not bool(tunicle["rochets_sear"]), "tunicle does not rochet sear")
	_expect(not bool(dalmatic["rochets_sear"]), "dalmatic does not rochet sear")
	var rochet := Catalog.get_stats(Catalog.ROCHET)
	_expect(bool(rochet["rochets_sear"]), "rochet rochets sear")
	_expect(not bool(rochet["casts_light"]), "rochet is not a light")
	_expect(not bool(rochet["tunicles_scorch"]), "rochet does not tunicle scorch")
	_expect(not bool(rochet["dalmatics_char"]), "rochet does not dalmatic char")
	_expect(not bool(rochet["chasubles_blister"]), "rochet does not chasuble blister")
	_expect(not bool(rochet["maniples_scald"]), "rochet does not maniple scald")
	_expect(int(rochet["damage"]) < damage_max and int(rochet["damage"]) > lantern_damage, "rochet damage sits between the lantern and the top")
	_expect(int(rochet["fire_ticks"]) > fastest and int(rochet["fire_ticks"]) > int(tunicle["fire_ticks"]), "rochet fires slower than the tunicle")
	_expect(float(rochet["light_radius"]) > float(tunicle["light_radius"]), "rochet radius is wider than the tunicle")
	_expect(is_equal_approx(float(rochet["weapon_range"]), 12.0), "rochet range is 12px")
	_expect(is_equal_approx(float(rochet["projectile_speed"]), 10.0), "rochet shot speed stays 10")
	_expect(int(rochet["fire_ticks"]) == 138, "rochet fires every 138 ticks")
	_expect(is_equal_approx(float(rochet["fire_interval"]), 4.60), "rochet fire interval is 4.60s")
	_expect(int(rochet["damage"]) == 2, "rochet damage is 2")
	_expect(is_equal_approx(float(rochet["light_radius"]), 496.0), "rochet radius is 496px")
	_expect(float(rochet["splash_radius"]) == 0.0, "rochet has no splash")
	_expect(int(rochet["slow_ticks"]) == 0, "rochet has no slow")
	_expect(str(rochet["role"]) == "Rochets sear, modest shots, no light.", "rochet role text")
	_expect(not bool(rochet["copes_singe"]), "rochet does not cope singe")
	_expect(not bool(tunicle["copes_singe"]), "tunicle does not cope singe")
	var cope := Catalog.get_stats(Catalog.COPE)
	_expect(bool(cope["copes_singe"]), "cope copes singe")
	_expect(not bool(cope["casts_light"]), "cope is not a light")
	_expect(not bool(cope["rochets_sear"]), "cope does not rochet sear")
	_expect(not bool(cope["tunicles_scorch"]), "cope does not tunicle scorch")
	_expect(not bool(cope["dalmatics_char"]), "cope does not dalmatic char")
	_expect(not bool(cope["chasubles_blister"]), "cope does not chasuble blister")
	_expect(not bool(cope["maniples_scald"]), "cope does not maniple scald")
	_expect(int(cope["damage"]) < damage_max and int(cope["damage"]) > lantern_damage, "cope damage sits between the lantern and the top")
	_expect(int(cope["fire_ticks"]) > fastest and int(cope["fire_ticks"]) > int(rochet["fire_ticks"]), "cope fires slower than the rochet")
	_expect(float(cope["light_radius"]) > float(rochet["light_radius"]), "cope radius is wider than the rochet")
	_expect(is_equal_approx(float(cope["weapon_range"]), 12.0), "cope range is 12px")
	_expect(is_equal_approx(float(cope["projectile_speed"]), 10.0), "cope shot speed stays 10")
	_expect(int(cope["fire_ticks"]) == 144, "cope fires every 144 ticks")
	_expect(is_equal_approx(float(cope["fire_interval"]), 4.80), "cope fire interval is 4.80s")
	_expect(int(cope["damage"]) == 2, "cope damage is 2")
	_expect(is_equal_approx(float(cope["light_radius"]), 512.0), "cope radius is 512px")
	_expect(float(cope["splash_radius"]) == 0.0, "cope has no splash")
	_expect(int(cope["slow_ticks"]) == 0, "cope has no slow")
	_expect(str(cope["role"]) == "Copes singe, modest shots, no light.", "cope role text")
	_expect(not bool(cope["surplices_brand"]), "cope does not surplice brand")
	_expect(not bool(rochet["surplices_brand"]), "rochet does not surplice brand")
	var surplice := Catalog.get_stats(Catalog.SURPLICE)
	_expect(bool(surplice["surplices_brand"]), "surplice surplices brand")
	_expect(not bool(surplice["casts_light"]), "surplice is not a light")
	_expect(not bool(surplice["copes_singe"]), "surplice does not cope singe")
	_expect(not bool(surplice["rochets_sear"]), "surplice does not rochet sear")
	_expect(not bool(surplice["tunicles_scorch"]), "surplice does not tunicle scorch")
	_expect(not bool(surplice["dalmatics_char"]), "surplice does not dalmatic char")
	_expect(not bool(surplice["chasubles_blister"]), "surplice does not chasuble blister")
	_expect(not bool(surplice["maniples_scald"]), "surplice does not maniple scald")
	_expect(int(surplice["damage"]) < damage_max and int(surplice["damage"]) > lantern_damage, "surplice damage sits between the lantern and the top")
	_expect(int(surplice["fire_ticks"]) > fastest and int(surplice["fire_ticks"]) > int(cope["fire_ticks"]), "surplice fires slower than the cope")
	_expect(float(surplice["light_radius"]) > float(cope["light_radius"]), "surplice radius is wider than the cope")
	_expect(is_equal_approx(float(surplice["weapon_range"]), 12.0), "surplice range is 12px")
	_expect(is_equal_approx(float(surplice["projectile_speed"]), 10.0), "surplice shot speed stays 10")
	_expect(int(surplice["fire_ticks"]) == 150, "surplice fires every 150 ticks")
	_expect(is_equal_approx(float(surplice["fire_interval"]), 5.00), "surplice fire interval is 5.00s")
	_expect(int(surplice["damage"]) == 2, "surplice damage is 2")
	_expect(is_equal_approx(float(surplice["light_radius"]), 528.0), "surplice radius is 528px")
	_expect(float(surplice["splash_radius"]) == 0.0, "surplice has no splash")
	_expect(int(surplice["slow_ticks"]) == 0, "surplice has no slow")
	_expect(str(surplice["role"]) == "Surplices brand, modest shots, no light.", "surplice role text")
	_expect(not bool(surplice["cottas_scathe"]), "surplice does not cotta scathe")
	_expect(int(surplice["damage"]) == 2 and int(surplice["fire_ticks"]) == 150 and is_equal_approx(float(surplice["light_radius"]), 528.0) and is_equal_approx(float(surplice["weapon_range"]), 12.0) and is_equal_approx(float(surplice["projectile_speed"]), 10.0), "surplice numbers stay 2, 150, 528, 12, and 10")
	var cotta := Catalog.get_stats(Catalog.COTTA)
	_expect(bool(cotta["cottas_scathe"]), "cotta cottas scathe")
	_expect(not bool(cotta["casts_light"]), "cotta is not a light")
	_expect(not bool(cotta["surplices_brand"]), "cotta does not surplice brand")
	_expect(not bool(cotta["copes_singe"]), "cotta does not cope singe")
	_expect(int(cotta["damage"]) == 2, "cotta damage is 2")
	_expect(int(cotta["fire_ticks"]) == 156, "cotta fires every 156 ticks")
	_expect(is_equal_approx(float(cotta["fire_interval"]), 5.20), "cotta fire interval is 5.20s")
	_expect(is_equal_approx(float(cotta["light_radius"]), 544.0), "cotta radius is 544px")
	_expect(is_equal_approx(float(cotta["weapon_range"]), 12.0), "cotta range is 12px")
	_expect(is_equal_approx(float(cotta["projectile_speed"]), 10.0), "cotta shot speed stays 10")
	_expect(int(cotta["fire_ticks"]) > int(surplice["fire_ticks"]), "cotta fires slower than the surplice")
	_expect(float(cotta["light_radius"]) > float(surplice["light_radius"]), "cotta radius is wider than the surplice")
	_expect(float(cotta["splash_radius"]) == 0.0 and int(cotta["slow_ticks"]) == 0, "cotta has no splash and no slow")
	_expect(str(cotta["role"]) == "Cottas scathe, modest shots, no light.", "cotta role text")
	_expect(not bool(cotta["chimeres_cauter"]), "cotta does not chimere cauter")
	_expect(int(cotta["damage"]) == 2 and int(cotta["fire_ticks"]) == 156 and is_equal_approx(float(cotta["light_radius"]), 544.0) and is_equal_approx(float(cotta["weapon_range"]), 12.0) and is_equal_approx(float(cotta["projectile_speed"]), 10.0), "cotta numbers stay 2, 156, 544, 12, and 10")
	var chimere := Catalog.get_stats(Catalog.CHIMERE)
	_expect(bool(chimere["chimeres_cauter"]), "chimere chimeres cauter")
	_expect(not bool(chimere["casts_light"]), "chimere is not a light")
	_expect(not bool(chimere["cottas_scathe"]), "chimere does not cotta scathe")
	_expect(not bool(chimere["surplices_brand"]), "chimere does not surplice brand")
	_expect(int(chimere["damage"]) == 2, "chimere damage is 2")
	_expect(int(chimere["fire_ticks"]) == 162, "chimere fires every 162 ticks")
	_expect(is_equal_approx(float(chimere["fire_interval"]), 5.40), "chimere fire interval is 5.40s")
	_expect(is_equal_approx(float(chimere["light_radius"]), 560.0), "chimere radius is 560px")
	_expect(is_equal_approx(float(chimere["weapon_range"]), 12.0), "chimere range is 12px")
	_expect(is_equal_approx(float(chimere["projectile_speed"]), 10.0), "chimere shot speed stays 10")
	_expect(int(chimere["fire_ticks"]) > int(cotta["fire_ticks"]), "chimere fires slower than the cotta")
	_expect(float(chimere["light_radius"]) > float(cotta["light_radius"]), "chimere radius is wider than the cotta")
	_expect(float(chimere["splash_radius"]) == 0.0 and int(chimere["slow_ticks"]) == 0, "chimere has no splash and no slow")
	_expect(str(chimere["role"]) == "Chimeres cauter, modest shots, no light.", "chimere role text")
	_expect(not bool(chimere["mozzettas_blain"]), "chimere does not mozzetta blain")
	_expect(int(chimere["damage"]) == 2 and int(chimere["fire_ticks"]) == 162 and is_equal_approx(float(chimere["light_radius"]), 560.0) and is_equal_approx(float(chimere["weapon_range"]), 12.0) and is_equal_approx(float(chimere["projectile_speed"]), 10.0), "chimere numbers stay 2, 162, 560, 12, and 10")
	var mozzetta := Catalog.get_stats(Catalog.MOZZETTA)
	_expect(bool(mozzetta["mozzettas_blain"]), "mozzetta mozzettas blain")
	_expect(not bool(mozzetta["casts_light"]), "mozzetta is not a light")
	_expect(not bool(mozzetta["chimeres_cauter"]), "mozzetta does not chimere cauter")
	_expect(int(mozzetta["damage"]) == 2, "mozzetta damage is 2")
	_expect(int(mozzetta["fire_ticks"]) == 168, "mozzetta fires every 168 ticks")
	_expect(is_equal_approx(float(mozzetta["fire_interval"]), 5.60), "mozzetta fire interval is 5.60s")
	_expect(is_equal_approx(float(mozzetta["light_radius"]), 576.0), "mozzetta radius is 576px")
	_expect(is_equal_approx(float(mozzetta["weapon_range"]), 12.0), "mozzetta range stays 12 because the recent vestments do not increment range")
	_expect(is_equal_approx(float(mozzetta["projectile_speed"]), 10.0), "mozzetta shot speed stays 10")
	_expect(int(mozzetta["fire_ticks"]) > int(chimere["fire_ticks"]), "mozzetta fires slower than the chimere")
	_expect(float(mozzetta["light_radius"]) > float(chimere["light_radius"]), "mozzetta radius is wider than the chimere")
	_expect(float(mozzetta["splash_radius"]) == 0.0 and int(mozzetta["slow_ticks"]) == 0, "mozzetta has no splash and no slow")
	_expect(str(mozzetta["role"]) == "Mozzettas blain, modest shots, no light.", "mozzetta role text")
	_expect(not bool(mozzetta["birettas_scurf"]), "mozzetta does not biretta scurf")
	var biretta := Catalog.get_stats(Catalog.BIRETTA)
	_expect(bool(biretta["birettas_scurf"]), "biretta birettas scurf")
	_expect(not bool(biretta["casts_light"]), "biretta is not a light")
	_expect(not bool(biretta["mozzettas_blain"]), "biretta does not mozzetta blain")
	_expect(int(biretta["damage"]) == 2, "biretta damage is 2")
	_expect(int(biretta["fire_ticks"]) == 174, "biretta fires every 174 ticks")
	_expect(is_equal_approx(float(biretta["fire_interval"]), 5.80), "biretta fire interval is 5.80s")
	_expect(is_equal_approx(float(biretta["light_radius"]), 592.0), "biretta radius is 592px")
	_expect(is_equal_approx(float(biretta["weapon_range"]), 12.0), "biretta range stays 12 because the recent vestments do not increment range")
	_expect(is_equal_approx(float(biretta["projectile_speed"]), 10.0), "biretta shot speed stays 10")
	_expect(int(biretta["fire_ticks"]) > int(mozzetta["fire_ticks"]), "biretta fires slower than the mozzetta")
	_expect(float(biretta["light_radius"]) > float(mozzetta["light_radius"]), "biretta radius is wider than the mozzetta")
	_expect(is_equal_approx(float(biretta["weapon_range"]), float(mozzetta["weapon_range"])), "biretta range stays at the mozzetta range")
	_expect(is_equal_approx(float(biretta["projectile_speed"]), float(mozzetta["projectile_speed"])), "biretta shot speed stays at the mozzetta speed")
	_expect(float(biretta["splash_radius"]) == 0.0 and int(biretta["slow_ticks"]) == 0, "biretta has no splash and no slow")
	_expect(str(biretta["role"]) == "Birettas scurf, modest shots, no light.", "biretta role text")
	_expect(not bool(biretta["zucchettos_smut"]), "biretta does not zucchetto smut")
	var zucchetto := Catalog.get_stats(Catalog.ZUCCHETTO)
	_expect(bool(zucchetto["zucchettos_smut"]), "zucchetto zucchettos smut")
	_expect(not bool(zucchetto["casts_light"]), "zucchetto is not a light")
	_expect(not bool(zucchetto["birettas_scurf"]), "zucchetto does not biretta scurf")
	_expect(not bool(zucchetto["cinctures_bunt"]), "zucchetto does not cincture bunt")
	_expect(not bool(zucchetto["vimpas_ergot"]), "zucchetto does not vimpa ergot")
	_expect(int(zucchetto["damage"]) == 2, "zucchetto damage is 2")
	_expect(int(zucchetto["fire_ticks"]) == 180, "zucchetto fires every 180 ticks")
	_expect(is_equal_approx(float(zucchetto["fire_interval"]), 6.00), "zucchetto fire interval is 6.00s")
	_expect(is_equal_approx(float(zucchetto["light_radius"]), 608.0), "zucchetto radius is 608px")
	_expect(is_equal_approx(float(zucchetto["weapon_range"]), 12.0), "zucchetto range stays 12 because the recent vestments do not increment range")
	_expect(is_equal_approx(float(zucchetto["projectile_speed"]), 10.0), "zucchetto shot speed stays 10")
	_expect(int(zucchetto["fire_ticks"]) > int(biretta["fire_ticks"]), "zucchetto fires slower than the biretta")
	_expect(float(zucchetto["light_radius"]) > float(biretta["light_radius"]), "zucchetto radius is wider than the biretta")
	_expect(is_equal_approx(float(zucchetto["weapon_range"]), float(biretta["weapon_range"])), "zucchetto range stays at the biretta range")
	_expect(is_equal_approx(float(zucchetto["projectile_speed"]), float(biretta["projectile_speed"])), "zucchetto shot speed stays at the biretta speed")
	_expect(float(zucchetto["splash_radius"]) == 0.0 and int(zucchetto["slow_ticks"]) == 0, "zucchetto has no splash and no slow")
	_expect(str(zucchetto["role"]) == "Zucchettos smut, modest shots, no light.", "zucchetto role text")
	var cincture := Catalog.get_stats(Catalog.CINCTURE)
	_expect(bool(cincture["cinctures_bunt"]), "cincture cinctures bunt")
	_expect(not bool(cincture["casts_light"]), "cincture is not a light")
	_expect(not bool(cincture["zucchettos_smut"]), "cincture does not zucchetto smut")
	_expect(int(cincture["damage"]) == 2, "cincture damage is 2")
	_expect(int(cincture["fire_ticks"]) == 186, "cincture fires every 186 ticks")
	_expect(is_equal_approx(float(cincture["fire_interval"]), 6.20), "cincture fire interval is 6.20s")
	_expect(is_equal_approx(float(cincture["light_radius"]), 624.0), "cincture radius is 624px")
	_expect(is_equal_approx(float(cincture["weapon_range"]), 12.0), "cincture range stays 12 because the recent vestments do not increment range")
	_expect(is_equal_approx(float(cincture["projectile_speed"]), 10.0), "cincture shot speed stays 10")
	_expect(int(cincture["fire_ticks"]) > int(zucchetto["fire_ticks"]), "cincture fires slower than the zucchetto")
	_expect(float(cincture["light_radius"]) > float(zucchetto["light_radius"]), "cincture radius is wider than the zucchetto")
	_expect(is_equal_approx(float(cincture["weapon_range"]), float(zucchetto["weapon_range"])), "cincture range stays at the zucchetto range")
	_expect(is_equal_approx(float(cincture["projectile_speed"]), float(zucchetto["projectile_speed"])), "cincture shot speed stays at the zucchetto speed")
	_expect(float(cincture["splash_radius"]) == 0.0 and int(cincture["slow_ticks"]) == 0, "cincture has no splash and no slow")
	_expect(str(cincture["role"]) == "Cinctures bunt, modest shots, no light.", "cincture role text")
	_expect(not bool(cincture["vimpas_ergot"]), "cincture does not vimpa ergot")
	var vimpa := Catalog.get_stats(Catalog.VIMPA)
	_expect(bool(vimpa["vimpas_ergot"]), "vimpa vimpas ergot")
	_expect(not bool(vimpa["casts_light"]), "vimpa is not a light")
	_expect(not bool(vimpa["cinctures_bunt"]), "vimpa does not cincture bunt")
	_expect(int(vimpa["damage"]) == 2, "vimpa damage is 2")
	_expect(int(vimpa["fire_ticks"]) == 192, "vimpa fires every 192 ticks")
	_expect(is_equal_approx(float(vimpa["fire_interval"]), 6.40), "vimpa fire interval is 6.40s")
	_expect(is_equal_approx(float(vimpa["light_radius"]), 640.0), "vimpa radius is 640px")
	_expect(is_equal_approx(float(vimpa["weapon_range"]), 12.0), "vimpa range stays 12 because the recent vestments do not increment range")
	_expect(is_equal_approx(float(vimpa["projectile_speed"]), 10.0), "vimpa shot speed stays 10")
	_expect(int(vimpa["fire_ticks"]) > int(cincture["fire_ticks"]), "vimpa fires slower than the cincture")
	_expect(float(vimpa["light_radius"]) > float(cincture["light_radius"]), "vimpa radius is wider than the cincture")
	_expect(is_equal_approx(float(vimpa["weapon_range"]), float(cincture["weapon_range"])), "vimpa range stays at the cincture range")
	_expect(is_equal_approx(float(vimpa["projectile_speed"]), float(cincture["projectile_speed"])), "vimpa shot speed stays at the cincture speed")
	_expect(float(vimpa["splash_radius"]) == 0.0 and int(vimpa["slow_ticks"]) == 0, "vimpa has no splash and no slow")
	_expect(str(vimpa["role"]) == "Vimpas ergot, modest shots, no light.", "vimpa role text")
	_expect(not bool(vimpa["sudariums_canker"]), "vimpa does not sudarium canker")
	var sudarium := Catalog.get_stats(Catalog.SUDARIUM)
	_expect(bool(sudarium["sudariums_canker"]), "sudarium sudariums canker")
	_expect(not bool(sudarium["casts_light"]), "sudarium is not a light")
	_expect(not bool(sudarium["vimpas_ergot"]), "sudarium does not vimpa ergot")
	_expect(not bool(sudarium["cinctures_bunt"]), "sudarium does not cincture bunt")
	_expect(int(sudarium["damage"]) == 2, "sudarium damage is 2")
	_expect(int(sudarium["fire_ticks"]) == 198, "sudarium fires every 198 ticks")
	_expect(is_equal_approx(float(sudarium["fire_interval"]), 6.60), "sudarium fire interval is 6.60s")
	_expect(is_equal_approx(float(sudarium["light_radius"]), 656.0), "sudarium radius is 656px")
	_expect(is_equal_approx(float(sudarium["weapon_range"]), 12.0), "sudarium range stays 12 because the recent vestments do not increment range")
	_expect(is_equal_approx(float(sudarium["projectile_speed"]), 10.0), "sudarium shot speed stays 10")
	_expect(int(sudarium["fire_ticks"]) > int(vimpa["fire_ticks"]), "sudarium fires slower than the vimpa")
	_expect(float(sudarium["light_radius"]) > float(vimpa["light_radius"]), "sudarium radius is wider than the vimpa")
	_expect(is_equal_approx(float(sudarium["weapon_range"]), float(vimpa["weapon_range"])), "sudarium range stays at the vimpa range")
	_expect(is_equal_approx(float(sudarium["projectile_speed"]), float(vimpa["projectile_speed"])), "sudarium shot speed stays at the vimpa speed")
	_expect(float(sudarium["splash_radius"]) == 0.0 and int(sudarium["slow_ticks"]) == 0, "sudarium has no splash and no slow")
	_expect(str(sudarium["role"]) == "Sudariums canker, modest shots, no light.", "sudarium role text")
	_expect(not bool(sudarium["fanons_wilt"]), "sudarium does not fanon wilt")
	_expect(bool(sudarium["sudariums_canker"]), "sudarium still sudariums canker")
	var fanon := Catalog.get_stats(Catalog.FANON)
	_expect(str(fanon["name"]) == "Fanon", "fanon name")
	_expect(bool(fanon["fanons_wilt"]) and not bool(fanon["casts_light"]) and not bool(fanon["sudariums_canker"]) and not bool(fanon["orales_curl"]), "fanon fanons wilt and is not a light")
	_expect(int(fanon["damage"]) == 2 and int(fanon["fire_ticks"]) == 204, "fanon damage 2 and fire 204")
	_expect(is_equal_approx(float(fanon["light_radius"]), 672.0), "fanon radius is 672px")
	_expect(is_equal_approx(float(fanon["weapon_range"]), 12.0) and is_equal_approx(float(fanon["projectile_speed"]), 10.0), "fanon range 12 and shot speed 10")
	_expect(float(fanon["splash_radius"]) == 0.0 and int(fanon["slow_ticks"]) == 0, "fanon has no splash and no slow")
	_expect(str(fanon["role"]) == "Fanons wilt, modest shots, no light.", "fanon role text")
	_expect(int(fanon["fire_ticks"]) > int(sudarium["fire_ticks"]), "fanon fires slower than the sudarium")
	_expect(float(fanon["light_radius"]) > float(sudarium["light_radius"]), "fanon radius is wider than the sudarium")
	var orale := Catalog.get_stats(Catalog.ORALE)
	_expect(bool(orale["orales_curl"]) and not bool(orale["casts_light"]) and not bool(orale["fanons_wilt"]) and not bool(orale["sudariums_canker"]), "orale orales curl and is not a light")
	_expect(int(orale["damage"]) == 2 and int(orale["fire_ticks"]) == 210, "orale damage 2 and fire 210")
	_expect(is_equal_approx(float(orale["light_radius"]), 688.0), "orale radius is 688px")
	_expect(is_equal_approx(float(orale["weapon_range"]), 12.0) and is_equal_approx(float(orale["projectile_speed"]), 10.0), "orale range 12 and shot speed 10")
	_expect(float(orale["splash_radius"]) == 0.0 and int(orale["slow_ticks"]) == 0, "orale has no splash and no slow")
	_expect(str(orale["role"]) == "Orales curl, modest shots, no light.", "orale role text")
	_expect(int(orale["fire_ticks"]) > int(fanon["fire_ticks"]), "orale fires slower than the fanon")
	_expect(float(orale["light_radius"]) > float(fanon["light_radius"]), "orale radius is wider than the fanon")
	_expect(lantern_damage == 1, "lantern damage stays 1")
	for kind in Catalog.COUNT:
		_expect(int(Catalog.get_stats(kind)["damage"]) >= lantern_damage, "%s damage stays at or above the lantern" % str(Catalog.get_stats(kind)["name"]))
	for i in scores.size():
		for j in scores.size():
			if i == j:
				continue
			var better := 0
			var worse := 0
			var left: Array = _axis_scores(scores[i])
			var right: Array = _axis_scores(scores[j])
			for axis in left.size():
				if left[axis] > right[axis] + 0.001:
					better += 1
				elif right[axis] > left[axis] + 0.001:
					worse += 1
			var left_name := str(scores[i]["name"])
			var right_name := str(scores[j]["name"])
			_expect(not (better > 0 and worse == 0), "%s does not strictly dominate %s" % [left_name, right_name])


func _axis_scores(stats: Dictionary) -> Array:
	return [
		float(stats["damage"]),
		-float(stats["fire_ticks"]),
		float(stats["light_radius"]),
		float(stats["weapon_range"]),
		float(stats["splash_radius"]),
		1.0 if bool(stats["burns_shroud"]) else 0.0,
		1.0 if bool(stats["cracks_rind"]) else 0.0,
		1.0 if bool(stats["melts_pitch"]) else 0.0,
		1.0 if bool(stats["thaws_frost"]) else 0.0,
		1.0 if bool(stats["cuts_web"]) else 0.0,
		1.0 if bool(stats["cracks_glass"]) else 0.0,
		1.0 if bool(stats["strips_scale"]) else 0.0,
		1.0 if bool(stats["cracks_mail"]) else 0.0,
		1.0 if bool(stats["splits_hide"]) else 0.0,
		1.0 if bool(stats["shades_dusk"]) else 0.0,
		1.0 if bool(stats["cowls_veil"]) else 0.0,
		1.0 if bool(stats["hoods_pall"]) else 0.0,
		1.0 if bool(stats["cloaks_gloom"]) else 0.0,
		1.0 if bool(stats["capes_murk"]) else 0.0,
		1.0 if bool(stats["shawls_dread"]) else 0.0,
		1.0 if bool(stats["stoles_woe"]) else 0.0,
		1.0 if bool(stats["mantles_blight"]) else 0.0,
		1.0 if bool(stats["tippets_rot"]) else 0.0,
		1.0 if bool(stats["wimples_mildew"]) else 0.0,
		1.0 if bool(stats["albs_rust"]) else 0.0,
		1.0 if bool(stats["amices_scab"]) else 0.0,
		1.0 if bool(stats["orphreys_spot"]) else 0.0,
		1.0 if bool(stats["maniples_scald"]) else 0.0,
		1.0 if bool(stats["chasubles_blister"]) else 0.0,
		1.0 if bool(stats["dalmatics_char"]) else 0.0,
		1.0 if bool(stats["tunicles_scorch"]) else 0.0,
		1.0 if bool(stats["rochets_sear"]) else 0.0,
		1.0 if bool(stats["copes_singe"]) else 0.0,
		1.0 if bool(stats["surplices_brand"]) else 0.0,
		1.0 if bool(stats["cottas_scathe"]) else 0.0,
		1.0 if bool(stats["chimeres_cauter"]) else 0.0,
		1.0 if bool(stats["mozzettas_blain"]) else 0.0,
		1.0 if bool(stats["birettas_scurf"]) else 0.0,
		1.0 if bool(stats["zucchettos_smut"]) else 0.0,
		1.0 if bool(stats["cinctures_bunt"]) else 0.0,
		1.0 if bool(stats["vimpas_ergot"]) else 0.0,
		1.0 if bool(stats["sudariums_canker"]) else 0.0,
		1.0 if bool(stats["fanons_wilt"]) else 0.0,
		1.0 if bool(stats["orales_curl"]) else 0.0,
		1.0 if int(stats["slow_ticks"]) > 0 else 0.0,
	]


func _test_scene_shows_tooltips() -> void:
	print("scene tooltip labels")
	var packed = load("res://scenes/main.tscn")
	_expect(packed != null, "main scene loads")
	if packed == null:
		return
	var node = packed.instantiate()
	_expect(node.get_script() != null, "main scene script compiled")
	if node.get_script() == null:
		return
	root.add_child(node)
	if not node.is_node_ready():
		node._ready()
	_expect(node.sim != null, "scene built its simulation")
	for kind in Catalog.COUNT:
		var live: PackedStringArray = node.tooltip_label_texts(kind)
		var expected := Tooltip.stat_lines(kind)
		var same: bool = live.size() == expected.size()
		if same:
			for i in live.size():
				if live[i] != expected[i]:
					same = false
		_expect(same, "on-screen tooltip matches catalog text for %s" % str(expected[0]))
	for _i in 10:
		node._process(0.05)
	_expect(node.sim.tick >= 10, "scene steps the fixed simulation (%s ticks)" % str(node.sim.tick))
	_expect(str(node.hint_label.text).find("wick") >= 0, "hint tells the player about the wick")
	_expect(str(node.hint_label.text).find("briar") >= 0, "hint tells the player about the briar")
	_expect(str(node.hint_label.text).find("flare") >= 0, "hint tells the player about the flare")
	_expect(str(node.hint_label.text).find("hearth") >= 0, "hint tells the player about the hearth")
	_expect(str(node.hint_label.text).find("shear") >= 0, "hint tells the player about the shear")
	_expect(str(node.hint_label.text).find("chime") >= 0, "hint tells the player about the chime")
	_expect(str(node.hint_label.text).find("rasp") >= 0, "hint tells the player about the rasp")
	_expect(str(node.hint_label.text).find("maul") >= 0, "hint tells the player about the maul")
	_expect(str(node.hint_label.text).find("bill") >= 0, "hint tells the player about the bill")
	_expect(str(node.hint_label.text).find("shade") >= 0, "hint tells the player about the shade")
	_expect(str(node.hint_label.text).find("cowl") >= 0, "hint tells the player about the cowl")
	var rasp_box: Node = node.plant_card_boxes[Catalog.RASP]
	_expect(str(rasp_box.get_node("Hotkey").text) == "B", "rasp hotkey is B")
	_expect(InputMap.has_action("plant_b"), "rasp has a letter action")
	var rasp_keys: Array = InputMap.action_get_events("plant_b")
	_expect(rasp_keys.size() == 1 and int(rasp_keys[0].keycode) == KEY_B, "rasp is bound to B, the next free letter")
	var maul_box: Node = node.plant_card_boxes[Catalog.MAUL]
	_expect(str(maul_box.get_node("Hotkey").text) == "C", "maul hotkey is C")
	_expect(InputMap.has_action("plant_c"), "maul has a letter action")
	var maul_keys: Array = InputMap.action_get_events("plant_c")
	_expect(maul_keys.size() == 1 and int(maul_keys[0].keycode) == KEY_C, "maul is bound to C, the next free letter")
	var bill_box: Node = node.plant_card_boxes[Catalog.BILL]
	_expect(str(bill_box.get_node("Hotkey").text) == "E", "bill hotkey is E")
	_expect(InputMap.has_action("plant_e"), "bill has a letter action")
	var bill_keys: Array = InputMap.action_get_events("plant_e")
	_expect(bill_keys.size() == 1 and int(bill_keys[0].keycode) == KEY_E, "bill is bound to E, the next free letter")
	var shade_box: Node = node.plant_card_boxes[Catalog.SHADE]
	_expect(str(shade_box.get_node("Hotkey").text) == "F", "shade hotkey is F")
	_expect(InputMap.has_action("plant_f"), "shade has a letter action")
	var shade_keys: Array = InputMap.action_get_events("plant_f")
	_expect(shade_keys.size() == 1 and int(shade_keys[0].keycode) == KEY_F, "shade is bound to F, the next free letter")
	var cowl_box: Node = node.plant_card_boxes[Catalog.COWL]
	_expect(str(cowl_box.get_node("Hotkey").text) == "G", "cowl hotkey is G")
	_expect(InputMap.has_action("plant_g"), "cowl has a letter action")
	var cowl_keys: Array = InputMap.action_get_events("plant_g")
	_expect(cowl_keys.size() == 1 and int(cowl_keys[0].keycode) == KEY_G, "cowl is bound to G, the next free letter")
	var hood_box: Node = node.plant_card_boxes[Catalog.HOOD]
	_expect(str(hood_box.get_node("Hotkey").text) == "H", "hood hotkey is H")
	_expect(InputMap.has_action("plant_h"), "hood has a letter action")
	var hood_keys: Array = InputMap.action_get_events("plant_h")
	_expect(hood_keys.size() == 1 and int(hood_keys[0].keycode) == KEY_H, "hood is bound to H, the next free letter")
	_expect(str(node.hint_label.text).find("hood") >= 0, "hint tells the player about the hood")
	var cloak_box: Node = node.plant_card_boxes[Catalog.CLOAK]
	_expect(str(cloak_box.get_node("Hotkey").text) == "I", "cloak hotkey is I")
	_expect(InputMap.has_action("plant_i"), "cloak has a letter action")
	var cloak_keys: Array = InputMap.action_get_events("plant_i")
	_expect(cloak_keys.size() == 1 and int(cloak_keys[0].keycode) == KEY_I, "cloak is bound to I, the next free letter")
	_expect(str(node.hint_label.text).find("cloak") >= 0, "hint tells the player about the cloak")
	var cape_box: Node = node.plant_card_boxes[Catalog.CAPE]
	_expect(str(cape_box.get_node("Hotkey").text) == "J", "cape hotkey is J")
	_expect(InputMap.has_action("plant_j"), "cape has a letter action")
	var cape_keys: Array = InputMap.action_get_events("plant_j")
	_expect(cape_keys.size() == 1 and int(cape_keys[0].keycode) == KEY_J, "cape is bound to J, the next free letter")
	_expect(str(node.hint_label.text).find("cape") >= 0, "hint tells the player about the cape")
	var shawl_box: Node = node.plant_card_boxes[Catalog.SHAWL]
	_expect(str(shawl_box.get_node("Hotkey").text) == "K", "shawl hotkey is K")
	_expect(InputMap.has_action("plant_k"), "shawl has a letter action")
	var shawl_keys: Array = InputMap.action_get_events("plant_k")
	_expect(shawl_keys.size() == 1 and int(shawl_keys[0].keycode) == KEY_K, "shawl is bound to K, the next free letter")
	_expect(str(node.hint_label.text).find("shawl") >= 0, "hint tells the player about the shawl")
	var stole_box: Node = node.plant_card_boxes[Catalog.STOLE]
	_expect(str(stole_box.get_node("Hotkey").text) == "L", "stole hotkey is L")
	_expect(InputMap.has_action("plant_l"), "stole has a letter action")
	var stole_keys: Array = InputMap.action_get_events("plant_l")
	_expect(stole_keys.size() == 1 and int(stole_keys[0].keycode) == KEY_L, "stole is bound to L, the next free letter")
	_expect(str(node.hint_label.text).find("stole") >= 0, "hint tells the player about the stole")
	var mantle_box: Node = node.plant_card_boxes[Catalog.MANTLE]
	_expect(str(mantle_box.get_node("Hotkey").text) == "M", "mantle hotkey is M")
	_expect(InputMap.has_action("plant_m"), "mantle has a letter action")
	var mantle_keys: Array = InputMap.action_get_events("plant_m")
	_expect(mantle_keys.size() == 1 and int(mantle_keys[0].keycode) == KEY_M, "mantle is bound to M")
	_expect(str(node.hint_label.text).find("mantle") >= 0, "hint tells the player about the mantle")
	var tippet_box: Node = node.plant_card_boxes[Catalog.TIPPET]
	_expect(str(tippet_box.get_node("Hotkey").text) == "N", "tippet hotkey is N")
	_expect(InputMap.has_action("plant_n"), "tippet has a letter action")
	var tippet_keys: Array = InputMap.action_get_events("plant_n")
	_expect(tippet_keys.size() == 1 and int(tippet_keys[0].keycode) == KEY_N, "tippet is bound to N, the next free letter")
	_expect(str(node.hint_label.text).find("tippet") >= 0, "hint tells the player about the tippet")
	var wimple_box: Node = node.plant_card_boxes[Catalog.WIMPLE]
	_expect(str(wimple_box.get_node("Hotkey").text) == "O", "wimple hotkey is O")
	_expect(InputMap.has_action("plant_o"), "wimple has a letter action")
	var wimple_keys: Array = InputMap.action_get_events("plant_o")
	_expect(wimple_keys.size() == 1 and int(wimple_keys[0].keycode) == KEY_O, "wimple is bound to O, the next free letter")
	_expect(str(node.hint_label.text).find("wimple") >= 0, "hint tells the player about the wimple")
	var alb_box: Node = node.plant_card_boxes[Catalog.ALB]
	_expect(str(alb_box.get_node("Hotkey").text) == "P", "alb hotkey is P")
	_expect(InputMap.has_action("plant_p"), "alb has a letter action")
	var alb_keys: Array = InputMap.action_get_events("plant_p")
	_expect(alb_keys.size() == 1 and int(alb_keys[0].keycode) == KEY_P, "alb is bound to P, the next free letter")
	_expect(str(node.hint_label.text).find("alb") >= 0, "hint tells the player about the alb")
	var amice_box: Node = node.plant_card_boxes[Catalog.AMICE]
	_expect(str(amice_box.get_node("Hotkey").text) == "Q", "amice hotkey is Q")
	_expect(InputMap.has_action("plant_q"), "amice has a letter action")
	var amice_keys: Array = InputMap.action_get_events("plant_q")
	_expect(amice_keys.size() == 1 and int(amice_keys[0].keycode) == KEY_Q, "amice is bound to Q, the next free letter")
	_expect(str(node.hint_label.text).find("amice") >= 0, "hint tells the player about the amice")
	var orphrey_box: Node = node.plant_card_boxes[Catalog.ORPHREY]
	_expect(str(orphrey_box.get_node("Hotkey").text) == "T", "orphrey hotkey is T")
	_expect(InputMap.has_action("plant_t"), "orphrey has a letter action")
	var orphrey_keys: Array = InputMap.action_get_events("plant_t")
	_expect(orphrey_keys.size() == 1 and int(orphrey_keys[0].keycode) == KEY_T, "orphrey is bound to T, the next free letter")
	_expect(str(node.hint_label.text).find("orphrey") >= 0, "hint tells the player about the orphrey")
	var orphrey_lines: PackedStringArray = node.tooltip_label_texts(Catalog.ORPHREY)
	_expect(str(orphrey_lines[3]) == "Fire: 3.60s", "orphrey card shows the 3.60s interval (%s)" % str(orphrey_lines[3]))
	_expect(str(orphrey_lines[4]) == "Orphrey: 416px", "orphrey card shows the 416px radius (%s)" % str(orphrey_lines[4]))
	_expect(str(orphrey_lines[28]) == "Spot: orphreys", "orphrey card shows the spot seal (%s)" % str(orphrey_lines[28]))
	var maniple_box: Node = node.plant_card_boxes[Catalog.MANIPLE]
	_expect(str(maniple_box.get_node("Hotkey").text) == "U", "maniple hotkey is U")
	_expect(InputMap.has_action("plant_u"), "maniple has a letter action")
	var maniple_keys: Array = InputMap.action_get_events("plant_u")
	_expect(maniple_keys.size() == 1 and int(maniple_keys[0].keycode) == KEY_U, "maniple is bound to U, the next free letter")
	_expect(str(node.hint_label.text).find("maniple") >= 0, "hint tells the player about the maniple")
	var maniple_lines: PackedStringArray = node.tooltip_label_texts(Catalog.MANIPLE)
	_expect(str(maniple_lines[3]) == "Fire: 3.80s", "maniple card shows the 3.80s interval (%s)" % str(maniple_lines[3]))
	_expect(str(maniple_lines[4]) == "Maniple: 432px", "maniple card shows the 432px radius (%s)" % str(maniple_lines[4]))
	_expect(str(maniple_lines[29]) == "Scald: maniples", "maniple card shows the scald seal (%s)" % str(maniple_lines[29]))
	var chasuble_box: Node = node.plant_card_boxes[Catalog.CHASUBLE]
	_expect(str(chasuble_box.get_node("Hotkey").text) == "V", "chasuble hotkey is V")
	_expect(InputMap.has_action("plant_v"), "chasuble has a letter action")
	var chasuble_keys: Array = InputMap.action_get_events("plant_v")
	_expect(chasuble_keys.size() == 1 and int(chasuble_keys[0].keycode) == KEY_V, "chasuble is bound to V, the next free letter")
	_expect(str(node.hint_label.text).find("chasuble") >= 0, "hint tells the player about the chasuble")
	var chasuble_lines: PackedStringArray = node.tooltip_label_texts(Catalog.CHASUBLE)
	_expect(str(chasuble_lines[3]) == "Fire: 4.00s", "chasuble card shows the 4.00s interval (%s)" % str(chasuble_lines[3]))
	_expect(str(chasuble_lines[4]) == "Chasuble: 448px", "chasuble card shows the 448px radius (%s)" % str(chasuble_lines[4]))
	_expect(str(chasuble_lines[30]) == "Blister: chasubles", "chasuble card shows the blister seal (%s)" % str(chasuble_lines[30]))
	var dalmatic_box: Node = node.plant_card_boxes[Catalog.DALMATIC]
	_expect(str(dalmatic_box.get_node("Hotkey").text) == "X", "dalmatic hotkey is X")
	_expect(InputMap.has_action("plant_x"), "dalmatic has a letter action")
	var dalmatic_keys: Array = InputMap.action_get_events("plant_x")
	_expect(dalmatic_keys.size() == 1 and int(dalmatic_keys[0].keycode) == KEY_X, "dalmatic is bound to X, the next free letter")
	_expect(str(node.hint_label.text).find("dalmatic") >= 0, "hint tells the player about the dalmatic")
	var dalmatic_lines: PackedStringArray = node.tooltip_label_texts(Catalog.DALMATIC)
	_expect(str(dalmatic_lines[3]) == "Fire: 4.20s", "dalmatic card shows the 4.20s interval (%s)" % str(dalmatic_lines[3]))
	_expect(str(dalmatic_lines[4]) == "Dalmatic: 464px", "dalmatic card shows the 464px radius (%s)" % str(dalmatic_lines[4]))
	_expect(str(dalmatic_lines[31]) == "Char: dalmatics", "dalmatic card shows the char seal (%s)" % str(dalmatic_lines[31]))
	var tunicle_box: Node = node.plant_card_boxes[Catalog.TUNICLE]
	_expect(str(tunicle_box.get_node("Hotkey").text) == "Y", "tunicle hotkey is Y")
	_expect(InputMap.has_action("plant_y"), "tunicle has a letter action")
	var tunicle_keys: Array = InputMap.action_get_events("plant_y")
	_expect(tunicle_keys.size() == 1 and int(tunicle_keys[0].keycode) == KEY_Y, "tunicle is bound to Y, the next free letter")
	_expect(str(node.hint_label.text).find("tunicle") >= 0, "hint tells the player about the tunicle")
	var tunicle_lines: PackedStringArray = node.tooltip_label_texts(Catalog.TUNICLE)
	_expect(str(tunicle_lines[3]) == "Fire: 4.40s", "tunicle card shows the 4.40s interval (%s)" % str(tunicle_lines[3]))
	_expect(str(tunicle_lines[4]) == "Tunicle: 480px", "tunicle card shows the 480px radius (%s)" % str(tunicle_lines[4]))
	_expect(str(tunicle_lines[32]) == "Scorch: tunicles", "tunicle card shows the scorch seal (%s)" % str(tunicle_lines[32]))
	var rochet_box: Node = node.plant_card_boxes[Catalog.ROCHET]
	_expect(str(rochet_box.get_node("Hotkey").text) == "Z", "rochet hotkey is Z")
	_expect(InputMap.has_action("plant_z"), "rochet has a letter action")
	var rochet_keys: Array = InputMap.action_get_events("plant_z")
	_expect(rochet_keys.size() == 1 and int(rochet_keys[0].keycode) == KEY_Z, "rochet is bound to Z, the next free letter")
	_expect(str(node.hint_label.text).find("rochet") >= 0, "hint tells the player about the rochet")
	var rochet_lines: PackedStringArray = node.tooltip_label_texts(Catalog.ROCHET)
	_expect(str(rochet_lines[3]) == "Fire: 4.60s", "rochet card shows the 4.60s interval (%s)" % str(rochet_lines[3]))
	_expect(str(rochet_lines[4]) == "Rochet: 496px", "rochet card shows the 496px radius (%s)" % str(rochet_lines[4]))
	_expect(str(rochet_lines[33]) == "Sear: rochets", "rochet card shows the sear seal (%s)" % str(rochet_lines[33]))
	var cope_box: Node = node.plant_card_boxes[Catalog.COPE]
	_expect(str(cope_box.get_node("Hotkey").text) == ",", "cope hotkey is comma")
	_expect(InputMap.has_action("plant_comma"), "cope has a punctuation action")
	var cope_keys: Array = InputMap.action_get_events("plant_comma")
	_expect(cope_keys.size() == 1 and int(cope_keys[0].keycode) == KEY_COMMA, "cope is bound to comma because A, D, R, S, and W are taken")
	_expect(str(node.hint_label.text).find("cope") >= 0, "hint tells the player about the cope")
	var cope_lines: PackedStringArray = node.tooltip_label_texts(Catalog.COPE)
	_expect(str(cope_lines[3]) == "Fire: 4.80s", "cope card shows the 4.80s interval (%s)" % str(cope_lines[3]))
	_expect(str(cope_lines[4]) == "Cope: 512px", "cope card shows the 512px radius (%s)" % str(cope_lines[4]))
	_expect(str(cope_lines[34]) == "Singe: copes", "cope card shows the singe seal (%s)" % str(cope_lines[34]))
	var surplice_box: Node = node.plant_card_boxes[Catalog.SURPLICE]
	_expect(str(surplice_box.get_node("Hotkey").text) == ".", "surplice hotkey is period")
	_expect(InputMap.has_action("plant_period"), "surplice has a punctuation action")
	var surplice_keys: Array = InputMap.action_get_events("plant_period")
	_expect(surplice_keys.size() == 1 and int(surplice_keys[0].keycode) == KEY_PERIOD, "surplice is bound to period")
	_expect(str(node.hint_label.text).find("surplice") >= 0, "hint tells the player about the surplice")
	var surplice_lines: PackedStringArray = node.tooltip_label_texts(Catalog.SURPLICE)
	_expect(str(surplice_lines[3]) == "Fire: 5.00s", "surplice card shows the 5.00s interval (%s)" % str(surplice_lines[3]))
	_expect(str(surplice_lines[4]) == "Surplice: 528px", "surplice card shows the 528px radius (%s)" % str(surplice_lines[4]))
	_expect(str(surplice_lines[35]) == "Brand: surplices", "surplice card shows the brand seal (%s)" % str(surplice_lines[35]))
	var cotta_box: Node = node.plant_card_boxes[Catalog.COTTA]
	_expect(str(cotta_box.get_node("Hotkey").text) == "/", "cotta hotkey is slash")
	_expect(InputMap.has_action("plant_slash"), "cotta has a punctuation action")
	var cotta_keys: Array = InputMap.action_get_events("plant_slash")
	_expect(cotta_keys.size() == 1 and int(cotta_keys[0].keycode) == KEY_SLASH, "cotta is bound to slash")
	_expect(str(node.hint_label.text).find("cotta") >= 0, "hint tells the player about the cotta")
	var cotta_lines: PackedStringArray = node.tooltip_label_texts(Catalog.COTTA)
	_expect(str(cotta_lines[3]) == "Fire: 5.20s", "cotta card shows the 5.20s interval (%s)" % str(cotta_lines[3]))
	_expect(str(cotta_lines[4]) == "Cotta: 544px", "cotta card shows the 544px radius (%s)" % str(cotta_lines[4]))
	_expect(str(cotta_lines[36]) == "Scathe: cottas", "cotta card shows the scathe seal (%s)" % str(cotta_lines[36]))
	var chimere_box: Node = node.plant_card_boxes[Catalog.CHIMERE]
	_expect(str(chimere_box.get_node("Hotkey").text) == ";", "chimere hotkey is semicolon")
	_expect(InputMap.has_action("plant_semicolon"), "chimere has a punctuation action")
	var chimere_keys: Array = InputMap.action_get_events("plant_semicolon")
	_expect(chimere_keys.size() == 1 and int(chimere_keys[0].keycode) == KEY_SEMICOLON, "chimere is bound to semicolon")
	_expect(str(node.hint_label.text).find("chimere") >= 0, "hint tells the player about the chimere")
	var chimere_lines: PackedStringArray = node.tooltip_label_texts(Catalog.CHIMERE)
	_expect(str(chimere_lines[3]) == "Fire: 5.40s", "chimere card shows the 5.40s interval (%s)" % str(chimere_lines[3]))
	_expect(str(chimere_lines[4]) == "Chimere: 560px", "chimere card shows the 560px radius (%s)" % str(chimere_lines[4]))
	_expect(str(chimere_lines[37]) == "Cauter: chimeres", "chimere card shows the cauter seal (%s)" % str(chimere_lines[37]))
	var mozzetta_box: Node = node.plant_card_boxes[Catalog.MOZZETTA]
	_expect(str(mozzetta_box.get_node("Hotkey").text) == "'", "mozzetta hotkey is apostrophe")
	_expect(InputMap.has_action("plant_apostrophe"), "mozzetta has a punctuation action")
	var mozzetta_keys: Array = InputMap.action_get_events("plant_apostrophe")
	_expect(mozzetta_keys.size() == 1 and int(mozzetta_keys[0].keycode) == KEY_APOSTROPHE, "mozzetta is bound to apostrophe")
	_expect(str(node.hint_label.text).find("mozzetta") >= 0, "hint tells the player about the mozzetta")
	var mozzetta_lines: PackedStringArray = node.tooltip_label_texts(Catalog.MOZZETTA)
	_expect(str(mozzetta_lines[3]) == "Fire: 5.60s", "mozzetta card shows the 5.60s interval (%s)" % str(mozzetta_lines[3]))
	_expect(str(mozzetta_lines[4]) == "Mozzetta: 576px", "mozzetta card shows the 576px radius (%s)" % str(mozzetta_lines[4]))
	_expect(str(mozzetta_lines[38]) == "Blain: mozzettas", "mozzetta card shows the blain seal (%s)" % str(mozzetta_lines[38]))
	var biretta_box: Node = node.plant_card_boxes[Catalog.BIRETTA]
	_expect(str(biretta_box.get_node("Hotkey").text) == "\\", "biretta hotkey is backslash")
	_expect(InputMap.has_action("plant_backslash"), "biretta has a punctuation action")
	var biretta_keys: Array = InputMap.action_get_events("plant_backslash")
	_expect(biretta_keys.size() == 1 and int(biretta_keys[0].keycode) == KEY_BACKSLASH, "biretta is bound to backslash")
	_expect(str(node.hint_label.text).find("biretta") >= 0, "hint tells the player about the biretta")
	var biretta_lines: PackedStringArray = node.tooltip_label_texts(Catalog.BIRETTA)
	_expect(str(biretta_lines[3]) == "Fire: 5.80s", "biretta card shows the 5.80s interval (%s)" % str(biretta_lines[3]))
	_expect(str(biretta_lines[4]) == "Biretta: 592px", "biretta card shows the 592px radius (%s)" % str(biretta_lines[4]))
	_expect(str(biretta_lines[39]) == "Scurf: birettas", "biretta card shows the scurf seal (%s)" % str(biretta_lines[39]))
	_expect(str(biretta_lines[40]) == "Smut: none", "biretta card shows no smut seal (%s)" % str(biretta_lines[40]))
	var zucchetto_box: Node = node.plant_card_boxes[Catalog.ZUCCHETTO]
	_expect(str(zucchetto_box.get_node("Hotkey").text) == "[", "zucchetto hotkey is bracketleft")
	_expect(InputMap.has_action("plant_bracketleft"), "zucchetto has a punctuation action")
	var zucchetto_keys: Array = InputMap.action_get_events("plant_bracketleft")
	_expect(zucchetto_keys.size() == 1 and int(zucchetto_keys[0].keycode) == KEY_BRACKETLEFT, "zucchetto is bound to bracketleft")
	_expect(str(node.hint_label.text).find("zucchetto") >= 0, "hint tells the player about the zucchetto")
	_expect(str(node.hint_label.text).find("bracketleft") >= 0, "hint names the bracketleft key")
	var zucchetto_lines: PackedStringArray = node.tooltip_label_texts(Catalog.ZUCCHETTO)
	_expect(str(zucchetto_lines[3]) == "Fire: 6.00s", "zucchetto card shows the 6.00s interval (%s)" % str(zucchetto_lines[3]))
	_expect(str(zucchetto_lines[4]) == "Zucchetto: 608px", "zucchetto card shows the 608px radius (%s)" % str(zucchetto_lines[4]))
	_expect(str(zucchetto_lines[39]) == "Scurf: none", "zucchetto card does not biretta scurf (%s)" % str(zucchetto_lines[39]))
	_expect(str(zucchetto_lines[40]) == "Smut: zucchettos", "zucchetto card shows the smut seal (%s)" % str(zucchetto_lines[40]))
	_expect(str(zucchetto_lines[41]) == "Bunt: none", "zucchetto card shows no bunt seal (%s)" % str(zucchetto_lines[41]))
	var cincture_box: Node = node.plant_card_boxes[Catalog.CINCTURE]
	_expect(str(cincture_box.get_node("Hotkey").text) == "]", "cincture hotkey is bracketright")
	_expect(InputMap.has_action("plant_bracketright"), "cincture has a punctuation action")
	var cincture_keys: Array = InputMap.action_get_events("plant_bracketright")
	_expect(cincture_keys.size() == 1 and int(cincture_keys[0].keycode) == KEY_BRACKETRIGHT, "cincture is bound to bracketright")
	_expect(str(node.hint_label.text).find("cincture") >= 0, "hint tells the player about the cincture")
	_expect(str(node.hint_label.text).find("bracketright") >= 0, "hint names the bracketright key")
	var cincture_lines: PackedStringArray = node.tooltip_label_texts(Catalog.CINCTURE)
	_expect(str(cincture_lines[3]) == "Fire: 6.20s", "cincture card shows the 6.20s interval (%s)" % str(cincture_lines[3]))
	_expect(str(cincture_lines[4]) == "Cincture: 624px", "cincture card shows the 624px radius (%s)" % str(cincture_lines[4]))
	_expect(str(cincture_lines[40]) == "Smut: none", "cincture card does not zucchetto smut (%s)" % str(cincture_lines[40]))
	_expect(str(cincture_lines[41]) == "Bunt: cinctures", "cincture card shows the bunt seal (%s)" % str(cincture_lines[41]))
	_expect(str(cincture_lines[42]) == "Ergot: none", "cincture card shows no ergot seal (%s)" % str(cincture_lines[42]))
	_expect(str(cincture_lines[43]) == "Canker: none", "cincture card shows no canker seal (%s)" % str(cincture_lines[43]))
	var vimpa_box: Node = node.plant_card_boxes[Catalog.VIMPA]
	_expect(str(vimpa_box.get_node("Hotkey").text) == "^", "vimpa hotkey is asciicircum")
	_expect(InputMap.has_action("plant_asciicircum"), "vimpa has a punctuation action")
	var vimpa_keys: Array = InputMap.action_get_events("plant_asciicircum")
	_expect(vimpa_keys.size() == 1 and int(vimpa_keys[0].keycode) == KEY_ASCIICIRCUM, "vimpa is bound to asciicircum")
	_expect(str(node.hint_label.text).find("vimpa") >= 0, "hint tells the player about the vimpa")
	_expect(str(node.hint_label.text).find("asciicircum") >= 0, "hint names the asciicircum key")
	var vimpa_lines: PackedStringArray = node.tooltip_label_texts(Catalog.VIMPA)
	_expect(str(vimpa_lines[3]) == "Fire: 6.40s", "vimpa card shows the 6.40s interval (%s)" % str(vimpa_lines[3]))
	_expect(str(vimpa_lines[4]) == "Vimpa: 640px", "vimpa card shows the 640px radius (%s)" % str(vimpa_lines[4]))
	_expect(str(vimpa_lines[41]) == "Bunt: none", "vimpa card does not cincture bunt (%s)" % str(vimpa_lines[41]))
	_expect(str(vimpa_lines[42]) == "Ergot: vimpas", "vimpa card shows the ergot seal (%s)" % str(vimpa_lines[42]))
	_expect(str(vimpa_lines[43]) == "Canker: none", "vimpa card shows no canker seal (%s)" % str(vimpa_lines[43]))
	_expect(str(vimpa_lines[44]) == "Wilt: none", "vimpa card shows no wilt seal (%s)" % str(vimpa_lines[44]))
	_expect(str(vimpa_lines[45]) == "Curl: none", "vimpa card shows no curl seal (%s)" % str(vimpa_lines[45]))
	var sudarium_box: Node = node.plant_card_boxes[Catalog.SUDARIUM]
	_expect(str(sudarium_box.get_node("Hotkey").text) == "_", "sudarium hotkey is underscore")
	_expect(InputMap.has_action("plant_underscore"), "sudarium has a punctuation action")
	var sudarium_keys: Array = InputMap.action_get_events("plant_underscore")
	_expect(sudarium_keys.size() == 1 and int(sudarium_keys[0].keycode) == KEY_UNDERSCORE, "sudarium is bound to underscore")
	_expect(str(node.hint_label.text).find("sudarium") >= 0, "hint tells the player about the sudarium")
	_expect(str(node.hint_label.text).find("underscore") >= 0, "hint names the underscore key")
	var sudarium_lines: PackedStringArray = node.tooltip_label_texts(Catalog.SUDARIUM)
	_expect(str(sudarium_lines[3]) == "Fire: 6.60s", "sudarium card shows the 6.60s interval (%s)" % str(sudarium_lines[3]))
	_expect(str(sudarium_lines[4]) == "Sudarium: 656px", "sudarium card shows the 656px radius (%s)" % str(sudarium_lines[4]))
	_expect(str(sudarium_lines[42]) == "Ergot: none", "sudarium card does not vimpa ergot (%s)" % str(sudarium_lines[42]))
	_expect(str(sudarium_lines[43]) == "Canker: sudariums", "sudarium card shows the canker seal (%s)" % str(sudarium_lines[43]))
	_expect(str(sudarium_lines[44]) == "Wilt: none", "sudarium card shows no wilt seal (%s)" % str(sudarium_lines[44]))
	_expect(str(sudarium_lines[45]) == "Curl: none", "sudarium card shows no curl seal (%s)" % str(sudarium_lines[45]))
	var fanon_box: Node = node.plant_card_boxes[Catalog.FANON]
	_expect(str(fanon_box.get_node("Hotkey").text) == "`", "fanon hotkey is quoteleft")
	_expect(InputMap.has_action("plant_quoteleft"), "fanon has a punctuation action")
	var fanon_keys: Array = InputMap.action_get_events("plant_quoteleft")
	_expect(fanon_keys.size() == 1 and int(fanon_keys[0].keycode) == KEY_QUOTELEFT, "fanon is bound to quoteleft")
	_expect(str(node.hint_label.text).find("fanon") >= 0, "hint tells the player about the fanon")
	_expect(str(node.hint_label.text).find("quoteleft") >= 0, "hint names the quoteleft key")
	var fanon_lines: PackedStringArray = node.tooltip_label_texts(Catalog.FANON)
	_expect(str(fanon_lines[3]) == "Fire: 6.80s", "fanon card shows the 6.80s interval (%s)" % str(fanon_lines[3]))
	_expect(str(fanon_lines[4]) == "Fanon: 672px", "fanon card shows the 672px radius (%s)" % str(fanon_lines[4]))
	_expect(str(fanon_lines[43]) == "Canker: none", "fanon card shows no canker seal (%s)" % str(fanon_lines[43]))
	_expect(str(fanon_lines[44]) == "Wilt: fanons", "fanon card shows the wilt seal (%s)" % str(fanon_lines[44]))
	_expect(str(fanon_lines[45]) == "Curl: none", "fanon card shows no curl seal (%s)" % str(fanon_lines[45]))
	var orale_box: Node = node.plant_card_boxes[Catalog.ORALE]
	_expect(str(orale_box.get_node("Hotkey").text) == "{", "orale hotkey is braceleft")
	_expect(InputMap.has_action("plant_braceleft"), "orale has a punctuation action")
	var orale_keys: Array = InputMap.action_get_events("plant_braceleft")
	_expect(orale_keys.size() == 1 and int(orale_keys[0].keycode) == KEY_BRACELEFT, "orale is bound to braceleft")
	_expect(str(node.hint_label.text).find("orale") >= 0, "hint tells the player about the orale")
	_expect(str(node.hint_label.text).find("braceleft") >= 0, "hint names the braceleft key")
	var orale_lines: PackedStringArray = node.tooltip_label_texts(Catalog.ORALE)
	_expect(str(orale_lines[3]) == "Fire: 7.00s", "orale card shows the 7.00s interval (%s)" % str(orale_lines[3]))
	_expect(str(orale_lines[4]) == "Orale: 688px", "orale card shows the 688px radius (%s)" % str(orale_lines[4]))
	_expect(str(orale_lines[44]) == "Wilt: none", "orale card shows no wilt seal (%s)" % str(orale_lines[44]))
	_expect(str(orale_lines[45]) == "Curl: orales", "orale card shows the curl seal (%s)" % str(orale_lines[45]))
	for action in ["move_left", "move_right", "move_up", "move_down", "restart"]:
		for ev in InputMap.action_get_events(action):
			_expect(int(ev.keycode) != KEY_K, "K is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_L, "L is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_M, "M is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_N, "N is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_O, "O is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_P, "P is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_Q, "Q is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_T, "T is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_U, "U is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_V, "V is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_X, "X is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_Y, "Y is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_Z, "Z is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_COMMA, "comma is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_PERIOD, "period is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_SLASH, "slash is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_SEMICOLON, "semicolon is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_APOSTROPHE, "apostrophe is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_BACKSLASH, "backslash is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_BRACKETLEFT, "bracketleft is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_BRACKETRIGHT, "bracketright is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_ASCIICIRCUM, "asciicircum is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_UNDERSCORE, "underscore is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_QUOTELEFT, "quoteleft is not bound to %s" % action)
			_expect(int(ev.keycode) != KEY_BRACELEFT, "braceleft is not bound to %s" % action)
	node.sim.outcome = Sim.OUTCOME_WON
	node.sim.wave = 37
	node._refresh_hud()
	_expect(str(node.outcome_label.text).find("Eighty-one nights") >= 0, "win copy counts fifty-seven nights: %s" % node.outcome_label.text)
	_scene_node = node


func _test_card_layout() -> void:
	print("plant cards fit the window")
	if _scene_node == null:
		_expect(false, "scene node survived until layout")
		return
	var node = _scene_node
	for kind in Catalog.COUNT:
		var panel: Control = node.card_panels[kind]
		var box: Control = node.plant_card_boxes[kind]
		var min_size: Vector2 = box.get_combined_minimum_size()
		var bottom := panel.position.y + panel.size.y
		var right := panel.position.x + panel.size.x
		var clipped := false
		for child in box.get_children():
			if child is Label and int((child as Label).get_line_count()) > 1:
				clipped = true
		_expect(min_size.y <= panel.size.y + 1.0, "card %d content height %.1f fits %.1f" % [kind, min_size.y, panel.size.y])
		_expect(min_size.x <= panel.size.x + 1.0, "card %d content width %.1f fits %.1f" % [kind, min_size.x, panel.size.x])
		_expect(not clipped, "card %d keeps each tooltip line on one row" % kind)
		var last_line: Label = null
		for child in box.get_children():
			if child is Label and str(child.name).begins_with("Stat"):
				last_line = child
		var line_inside := last_line != null and panel.get_global_rect().encloses(last_line.get_global_rect())
		_expect(line_inside, "card %d last tooltip line stays inside the card" % kind)
		_expect(bottom <= 14850.0, "card %d stays on screen (bottom %.1f)" % [kind, bottom])
		_expect(right <= 1112.0, "card %d stays on screen (right %.1f)" % [kind, right])
	var cowl_panel: Control = node.card_panels[Catalog.COWL]
	var hood_panel: Control = node.card_panels[Catalog.HOOD]
	var cloak_panel: Control = node.card_panels[Catalog.CLOAK]
	var cape_panel: Control = node.card_panels[Catalog.CAPE]
	_expect(is_equal_approx(cowl_panel.position.y + cowl_panel.size.y, 5256.0), "cowl card still ends at y 5256 (%.1f)" % (cowl_panel.position.y + cowl_panel.size.y))
	_expect(is_equal_approx(hood_panel.position.y, 5262.0), "hood card still starts at y 5262 (%.1f)" % hood_panel.position.y)
	_expect(is_equal_approx(hood_panel.position.y + hood_panel.size.y, 5602.0), "hood card still ends at y 5602 (%.1f)" % (hood_panel.position.y + hood_panel.size.y))
	_expect(is_equal_approx(cloak_panel.position.y, 5608.0), "cloak card still starts at y 5608 (%.1f)" % cloak_panel.position.y)
	_expect(is_equal_approx(cloak_panel.position.y + cloak_panel.size.y, 5948.0), "cloak card still ends at y 5948 (%.1f)" % (cloak_panel.position.y + cloak_panel.size.y))
	_expect(is_equal_approx(cape_panel.position.y, 5954.0), "cape card starts at y 5954 (%.1f)" % cape_panel.position.y)
	_expect(is_equal_approx(cape_panel.position.y + cape_panel.size.y, 6294.0), "cape card ends at y 6294 (%.1f)" % (cape_panel.position.y + cape_panel.size.y))
	var shawl_panel: Control = node.card_panels[Catalog.SHAWL]
	_expect(is_equal_approx(shawl_panel.position.y, 6294.0), "shawl card starts at y 6294 (%.1f)" % shawl_panel.position.y)
	_expect(is_equal_approx(shawl_panel.size.y, 340.0), "CARD_H stays 340 (%.1f)" % shawl_panel.size.y)
	_expect(is_equal_approx(shawl_panel.position.y + shawl_panel.size.y, 6634.0), "shawl card ends at y 6634 (%.1f)" % (shawl_panel.position.y + shawl_panel.size.y))
	var stole_panel: Control = node.card_panels[Catalog.STOLE]
	_expect(is_equal_approx(stole_panel.position.y, 6634.0), "stole card starts at y 6634 (%.1f)" % stole_panel.position.y)
	_expect(is_equal_approx(stole_panel.size.y, 340.0), "stole card keeps CARD_H at 340 (%.1f)" % stole_panel.size.y)
	_expect(is_equal_approx(stole_panel.position.y + stole_panel.size.y, 6974.0), "stole card ends at y 6974 (%.1f)" % (stole_panel.position.y + stole_panel.size.y))
	var mantle_panel: Control = node.card_panels[Catalog.MANTLE]
	_expect(is_equal_approx(mantle_panel.position.y, 6974.0), "mantle card starts at y 6974 (%.1f)" % mantle_panel.position.y)
	_expect(is_equal_approx(mantle_panel.size.y, 340.0), "mantle card keeps CARD_H at 340 (%.1f)" % mantle_panel.size.y)
	_expect(is_equal_approx(mantle_panel.position.y + mantle_panel.size.y, 7314.0), "mantle card ends at y 7314 (%.1f)" % (mantle_panel.position.y + mantle_panel.size.y))
	var tippet_panel: Control = node.card_panels[Catalog.TIPPET]
	_expect(is_equal_approx(tippet_panel.position.y, 7314.0), "tippet card starts at y 7314 (%.1f)" % tippet_panel.position.y)
	_expect(is_equal_approx(tippet_panel.size.y, 340.0), "tippet card keeps CARD_H at 340 (%.1f)" % tippet_panel.size.y)
	_expect(is_equal_approx(tippet_panel.position.y + tippet_panel.size.y, 7654.0), "tippet card ends at y 7654 (%.1f)" % (tippet_panel.position.y + tippet_panel.size.y))
	var wimple_panel: Control = node.card_panels[Catalog.WIMPLE]
	_expect(is_equal_approx(wimple_panel.position.y, 7654.0), "wimple card starts at y 7654 (%.1f)" % wimple_panel.position.y)
	_expect(is_equal_approx(wimple_panel.size.y, 340.0), "wimple card keeps CARD_H at 340 (%.1f)" % wimple_panel.size.y)
	_expect(is_equal_approx(wimple_panel.position.y + wimple_panel.size.y, 7994.0), "wimple card ends at y 7994 (%.1f)" % (wimple_panel.position.y + wimple_panel.size.y))
	var alb_panel: Control = node.card_panels[Catalog.ALB]
	_expect(is_equal_approx(alb_panel.position.y, 7994.0), "alb card starts at y 7994 (%.1f)" % alb_panel.position.y)
	_expect(is_equal_approx(alb_panel.size.y, 340.0), "alb card keeps CARD_H at 340 (%.1f)" % alb_panel.size.y)
	_expect(is_equal_approx(alb_panel.position.y + alb_panel.size.y, 8334.0), "alb card ends at y 8334 (%.1f)" % (alb_panel.position.y + alb_panel.size.y))
	var amice_panel: Control = node.card_panels[Catalog.AMICE]
	_expect(is_equal_approx(amice_panel.position.y, 8334.0), "amice card starts at y 8334 (%.1f)" % amice_panel.position.y)
	_expect(is_equal_approx(amice_panel.size.y, 340.0), "amice card keeps CARD_H at 340 (%.1f)" % amice_panel.size.y)
	_expect(is_equal_approx(amice_panel.position.y + amice_panel.size.y, 8674.0), "amice card ends at y 8674 (%.1f)" % (amice_panel.position.y + amice_panel.size.y))
	var orphrey_panel: Control = node.card_panels[Catalog.ORPHREY]
	_expect(is_equal_approx(orphrey_panel.position.y, 8674.0), "orphrey card starts at y 8674 (%.1f)" % orphrey_panel.position.y)
	_expect(is_equal_approx(orphrey_panel.size.y, 340.0), "orphrey card keeps CARD_H at 340 (%.1f)" % orphrey_panel.size.y)
	_expect(is_equal_approx(orphrey_panel.position.y + orphrey_panel.size.y, 9014.0), "orphrey card ends at y 9014 (%.1f)" % (orphrey_panel.position.y + orphrey_panel.size.y))
	_expect(is_equal_approx(orphrey_panel.position.y, amice_panel.position.y + amice_panel.size.y), "orphrey card starts where the amice card ends")
	var maniple_panel: Control = node.card_panels[Catalog.MANIPLE]
	_expect(is_equal_approx(maniple_panel.position.y, 9014.0), "maniple card starts at y 9014 (%.1f)" % maniple_panel.position.y)
	_expect(is_equal_approx(maniple_panel.size.y, 340.0), "maniple card keeps CARD_H at 340 (%.1f)" % maniple_panel.size.y)
	_expect(is_equal_approx(maniple_panel.position.y + maniple_panel.size.y, 9354.0), "maniple card ends at y 9354 (%.1f)" % (maniple_panel.position.y + maniple_panel.size.y))
	_expect(is_equal_approx(maniple_panel.position.y, orphrey_panel.position.y + orphrey_panel.size.y), "maniple card starts where the orphrey card ends")
	var chasuble_panel: Control = node.card_panels[Catalog.CHASUBLE]
	_expect(is_equal_approx(chasuble_panel.position.y, 9354.0), "chasuble card starts at y 9354 (%.1f)" % chasuble_panel.position.y)
	_expect(is_equal_approx(chasuble_panel.size.y, 340.0), "chasuble card keeps CARD_H at 340 (%.1f)" % chasuble_panel.size.y)
	_expect(is_equal_approx(chasuble_panel.position.y + chasuble_panel.size.y, 9694.0), "chasuble card ends at y 9694 (%.1f)" % (chasuble_panel.position.y + chasuble_panel.size.y))
	_expect(is_equal_approx(chasuble_panel.position.y, maniple_panel.position.y + maniple_panel.size.y), "chasuble card starts where the maniple card ends")
	var dalmatic_panel: Control = node.card_panels[Catalog.DALMATIC]
	_expect(is_equal_approx(dalmatic_panel.position.y, 9694.0), "dalmatic card starts at y 9694 (%.1f)" % dalmatic_panel.position.y)
	_expect(is_equal_approx(dalmatic_panel.size.y, 340.0), "dalmatic card keeps CARD_H at 340 (%.1f)" % dalmatic_panel.size.y)
	_expect(is_equal_approx(dalmatic_panel.position.y + dalmatic_panel.size.y, 10034.0), "dalmatic card ends at y 10034 (%.1f)" % (dalmatic_panel.position.y + dalmatic_panel.size.y))
	_expect(is_equal_approx(dalmatic_panel.position.y, chasuble_panel.position.y + chasuble_panel.size.y), "dalmatic card starts where the chasuble card ends")
	var tunicle_panel: Control = node.card_panels[Catalog.TUNICLE]
	_expect(is_equal_approx(tunicle_panel.position.y, 10034.0), "tunicle card starts at y 10034 (%.1f)" % tunicle_panel.position.y)
	_expect(is_equal_approx(tunicle_panel.size.y, 340.0), "tunicle card keeps CARD_H at 340 (%.1f)" % tunicle_panel.size.y)
	_expect(is_equal_approx(tunicle_panel.position.y + tunicle_panel.size.y, 10374.0), "tunicle card ends at y 10374 (%.1f)" % (tunicle_panel.position.y + tunicle_panel.size.y))
	_expect(is_equal_approx(tunicle_panel.position.y, dalmatic_panel.position.y + dalmatic_panel.size.y), "tunicle card starts where the dalmatic card ends")
	var rochet_panel: Control = node.card_panels[Catalog.ROCHET]
	_expect(is_equal_approx(rochet_panel.position.y, 10374.0), "rochet card starts at y 10374 (%.1f)" % rochet_panel.position.y)
	_expect(is_equal_approx(rochet_panel.size.y, 340.0), "rochet card keeps CARD_H at 340 (%.1f)" % rochet_panel.size.y)
	_expect(is_equal_approx(rochet_panel.position.y + rochet_panel.size.y, 10714.0), "rochet card ends at y 10714 (%.1f)" % (rochet_panel.position.y + rochet_panel.size.y))
	_expect(is_equal_approx(rochet_panel.position.y, tunicle_panel.position.y + tunicle_panel.size.y), "rochet card starts where the tunicle card ends")
	var cope_panel: Control = node.card_panels[Catalog.COPE]
	_expect(is_equal_approx(cope_panel.position.y, 10714.0), "cope card starts at y 10714 (%.1f)" % cope_panel.position.y)
	_expect(is_equal_approx(cope_panel.size.y, 340.0), "cope card keeps CARD_H at 340 (%.1f)" % cope_panel.size.y)
	_expect(is_equal_approx(cope_panel.position.y + cope_panel.size.y, 11054.0), "cope card ends at y 11054 (%.1f)" % (cope_panel.position.y + cope_panel.size.y))
	_expect(is_equal_approx(cope_panel.position.y, rochet_panel.position.y + rochet_panel.size.y), "cope card starts where the rochet card ends")
	var surplice_panel: Control = node.card_panels[Catalog.SURPLICE]
	_expect(is_equal_approx(surplice_panel.position.y, 11054.0), "surplice card starts at y 11054 (%.1f)" % surplice_panel.position.y)
	_expect(is_equal_approx(surplice_panel.size.y, 340.0), "surplice card keeps CARD_H at 340 (%.1f)" % surplice_panel.size.y)
	_expect(is_equal_approx(surplice_panel.position.y + surplice_panel.size.y, 11394.0), "surplice card ends at y 11394 (%.1f)" % (surplice_panel.position.y + surplice_panel.size.y))
	_expect(is_equal_approx(surplice_panel.position.y, cope_panel.position.y + cope_panel.size.y), "surplice card starts where the cope card ends")
	var cotta_panel: Control = node.card_panels[Catalog.COTTA]
	_expect(is_equal_approx(cotta_panel.position.y, 11394.0), "cotta card starts at y 11394 (%.1f)" % cotta_panel.position.y)
	_expect(is_equal_approx(cotta_panel.size.y, 340.0), "cotta card keeps CARD_H at 340 (%.1f)" % cotta_panel.size.y)
	_expect(is_equal_approx(cotta_panel.position.y + cotta_panel.size.y, 11734.0), "cotta card ends at y 11734 (%.1f)" % (cotta_panel.position.y + cotta_panel.size.y))
	_expect(is_equal_approx(cotta_panel.position.y, surplice_panel.position.y + surplice_panel.size.y), "cotta card starts where the surplice card ends")
	var chimere_panel: Control = node.card_panels[Catalog.CHIMERE]
	_expect(is_equal_approx(chimere_panel.position.y, 11734.0), "chimere card starts at y 11734 (%.1f)" % chimere_panel.position.y)
	_expect(is_equal_approx(chimere_panel.size.y, 340.0), "chimere card keeps CARD_H at 340 (%.1f)" % chimere_panel.size.y)
	_expect(is_equal_approx(chimere_panel.position.y + chimere_panel.size.y, 12074.0), "chimere card ends at y 12074 (%.1f)" % (chimere_panel.position.y + chimere_panel.size.y))
	_expect(is_equal_approx(chimere_panel.position.y, cotta_panel.position.y + cotta_panel.size.y), "chimere card starts where the cotta card ends")
	var mozzetta_panel: Control = node.card_panels[Catalog.MOZZETTA]
	_expect(is_equal_approx(mozzetta_panel.position.y, 12074.0), "mozzetta card starts at y 12074 (%.1f)" % mozzetta_panel.position.y)
	_expect(is_equal_approx(mozzetta_panel.size.y, 340.0), "mozzetta card keeps CARD_H at 340 (%.1f)" % mozzetta_panel.size.y)
	_expect(is_equal_approx(mozzetta_panel.position.y + mozzetta_panel.size.y, 12414.0), "mozzetta card ends at y 12414 (%.1f)" % (mozzetta_panel.position.y + mozzetta_panel.size.y))
	_expect(is_equal_approx(mozzetta_panel.position.y, chimere_panel.position.y + chimere_panel.size.y), "mozzetta card starts where the chimere card ends")
	var biretta_panel: Control = node.card_panels[Catalog.BIRETTA]
	_expect(is_equal_approx(biretta_panel.position.y, 12414.0), "biretta card starts at y 12414 (%.1f)" % biretta_panel.position.y)
	_expect(is_equal_approx(biretta_panel.size.y, 340.0), "biretta card keeps CARD_H at 340 (%.1f)" % biretta_panel.size.y)
	_expect(is_equal_approx(biretta_panel.position.y + biretta_panel.size.y, 12754.0), "biretta card ends at y 12754 (%.1f)" % (biretta_panel.position.y + biretta_panel.size.y))
	_expect(is_equal_approx(biretta_panel.position.y, mozzetta_panel.position.y + mozzetta_panel.size.y), "biretta card starts where the mozzetta card ends")
	var zucchetto_panel: Control = node.card_panels[Catalog.ZUCCHETTO]
	_expect(is_equal_approx(zucchetto_panel.position.y, 12754.0), "zucchetto card starts at y 12754 (%.1f)" % zucchetto_panel.position.y)
	_expect(is_equal_approx(zucchetto_panel.size.y, 340.0), "zucchetto card keeps CARD_H at 340 (%.1f)" % zucchetto_panel.size.y)
	_expect(is_equal_approx(zucchetto_panel.position.y + zucchetto_panel.size.y, 13094.0), "zucchetto card ends at y 13094 (%.1f)" % (zucchetto_panel.position.y + zucchetto_panel.size.y))
	_expect(is_equal_approx(zucchetto_panel.position.y, biretta_panel.position.y + biretta_panel.size.y), "zucchetto card starts where the biretta card ends")
	var cincture_panel: Control = node.card_panels[Catalog.CINCTURE]
	_expect(is_equal_approx(cincture_panel.position.y, 13094.0), "cincture card starts at y 13094 (%.1f)" % cincture_panel.position.y)
	_expect(is_equal_approx(cincture_panel.size.y, 340.0), "cincture card keeps CARD_H at 340 (%.1f)" % cincture_panel.size.y)
	_expect(is_equal_approx(cincture_panel.position.y + cincture_panel.size.y, 13434.0), "cincture card ends at y 13434 (%.1f)" % (cincture_panel.position.y + cincture_panel.size.y))
	_expect(is_equal_approx(cincture_panel.position.y, zucchetto_panel.position.y + zucchetto_panel.size.y), "cincture card starts where the zucchetto card ends")
	var vimpa_panel: Control = node.card_panels[Catalog.VIMPA]
	_expect(is_equal_approx(vimpa_panel.position.y, 13434.0), "vimpa card starts at y 13434 (%.1f)" % vimpa_panel.position.y)
	_expect(is_equal_approx(vimpa_panel.size.y, 340.0), "vimpa card keeps CARD_H at 340 (%.1f)" % vimpa_panel.size.y)
	_expect(is_equal_approx(vimpa_panel.position.y + vimpa_panel.size.y, 13774.0), "vimpa card ends at y 13774 (%.1f)" % (vimpa_panel.position.y + vimpa_panel.size.y))
	_expect(is_equal_approx(vimpa_panel.position.y, cincture_panel.position.y + cincture_panel.size.y), "vimpa card starts where the cincture card ends")
	_expect(is_equal_approx(cincture_panel.position.y + cincture_panel.size.y, 13434.0), "cincture card still ends at y 13434, inside the old 13500 window")
	_expect(is_equal_approx(vimpa_panel.position.y + vimpa_panel.size.y, 13774.0), "vimpa card still ends at y 13774, inside the old 13840 window")
	var sudarium_panel: Control = node.card_panels[Catalog.SUDARIUM]
	_expect(is_equal_approx(sudarium_panel.position.y, 13774.0), "sudarium card starts at y 13774 (%.1f)" % sudarium_panel.position.y)
	_expect(is_equal_approx(sudarium_panel.size.y, 340.0), "sudarium card keeps CARD_H at 340 (%.1f)" % sudarium_panel.size.y)
	_expect(is_equal_approx(sudarium_panel.position.y + sudarium_panel.size.y, 14114.0), "sudarium card ends at y 14114 (%.1f)" % (sudarium_panel.position.y + sudarium_panel.size.y))
	_expect(is_equal_approx(sudarium_panel.position.y, vimpa_panel.position.y + vimpa_panel.size.y), "sudarium card starts where the vimpa card ends")
	_expect(is_equal_approx(sudarium_panel.position.y + sudarium_panel.size.y, 14114.0), "sudarium card still ends at y 14114, inside the old 14180 window")
	var fanon_panel: Control = node.card_panels[Catalog.FANON]
	_expect(is_equal_approx(fanon_panel.position.y, 14114.0), "fanon card starts at y 14114 (%.1f)" % fanon_panel.position.y)
	_expect(is_equal_approx(fanon_panel.size.y, 340.0), "fanon card keeps CARD_H at 340 (%.1f)" % fanon_panel.size.y)
	_expect(is_equal_approx(fanon_panel.position.y + fanon_panel.size.y, 14454.0), "fanon card ends at y 14454 (%.1f)" % (fanon_panel.position.y + fanon_panel.size.y))
	_expect(is_equal_approx(fanon_panel.position.y, sudarium_panel.position.y + sudarium_panel.size.y), "fanon card starts where the sudarium card ends")
	_expect(is_equal_approx(fanon_panel.position.y + fanon_panel.size.y, 14454.0), "fanon card still ends at y 14454, inside the old 14520 window")
	var orale_panel: Control = node.card_panels[Catalog.ORALE]
	_expect(is_equal_approx(orale_panel.position.y, 14454.0), "orale card starts at y 14454 (%.1f)" % orale_panel.position.y)
	_expect(is_equal_approx(orale_panel.size.y, 340.0), "orale card keeps CARD_H at 340 (%.1f)" % orale_panel.size.y)
	_expect(is_equal_approx(orale_panel.position.y + orale_panel.size.y, 14794.0), "orale card ends at y 14794 (%.1f)" % (orale_panel.position.y + orale_panel.size.y))
	_expect(is_equal_approx(orale_panel.position.y, fanon_panel.position.y + fanon_panel.size.y), "orale card starts where the fanon card ends")
	_expect(is_equal_approx(node.get_viewport_rect().size.y - (orale_panel.position.y + orale_panel.size.y), 66.0), "gap under the orale card is the same 66px spare")
	var shawl_stat: Label = node.plant_card_boxes[Catalog.SHAWL].get_node("Stat2")
	_expect(int(shawl_stat.get_theme_font_size("font_size")) == 10, "stat lines stay 10px")
	_expect(is_equal_approx(node.get_viewport_rect().size.y, 14860.0), "window height is 14860 (%.1f)" % node.get_viewport_rect().size.y)
	_expect(int(ProjectSettings.get_setting("display/window/size/viewport_width")) == 1120, "window width is 1120")
	_expect(int(ProjectSettings.get_setting("display/window/size/viewport_height")) == 14860, "window height setting is 14860")
	var hint_end: float = _scene_node.hint_label.get_global_rect().end.x
	_expect(hint_end <= 748.0, "hint ends before the plant cards (%.1f)" % hint_end)
	_expect(_scene_node.hint_label.get_line_count() <= 5, "hint fits in %d line(s)" % _scene_node.hint_label.get_line_count())
