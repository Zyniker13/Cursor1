extends RefCounted

## Player-facing plant text. Every number is formatted from PlantCatalog.

const Catalog = preload("res://sim/plant_catalog.gd")


static func stat_lines(kind: int) -> PackedStringArray:
	var stats := Catalog.get_stats(kind)
	var lines := PackedStringArray()
	lines.append(str(stats["name"]))
	lines.append(str(stats["role"]))
	lines.append("Damage: %d" % int(stats["damage"]))
	lines.append("Fire: %.2fs" % float(stats["fire_interval"]))
	if bool(stats["cowls_veil"]):
		lines.append("Cowl: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["hoods_pall"]):
		lines.append("Hood: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["cloaks_gloom"]):
		lines.append("Cloak: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["capes_murk"]):
		lines.append("Cape: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["shawls_dread"]):
		lines.append("Shawl: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["stoles_woe"]):
		lines.append("Stole: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["mantles_blight"]):
		lines.append("Mantle: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["tippets_rot"]):
		lines.append("Tippet: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["wimples_mildew"]):
		lines.append("Wimple: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["albs_rust"]):
		lines.append("Alb: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["amices_scab"]):
		lines.append("Amice: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["orphreys_spot"]):
		lines.append("Orphrey: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["maniples_scald"]):
		lines.append("Maniple: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["chasubles_blister"]):
		lines.append("Chasuble: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["dalmatics_char"]):
		lines.append("Dalmatic: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["tunicles_scorch"]):
		lines.append("Tunicle: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["rochets_sear"]):
		lines.append("Rochet: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["copes_singe"]):
		lines.append("Cope: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["surplices_brand"]):
		lines.append("Surplice: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["cottas_scathe"]):
		lines.append("Cotta: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["chimeres_cauter"]):
		lines.append("Chimere: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["mozzettas_blain"]):
		lines.append("Mozzetta: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["birettas_scurf"]):
		lines.append("Biretta: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["zucchettos_smut"]):
		lines.append("Zucchetto: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["cinctures_bunt"]):
		lines.append("Cincture: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["vimpas_ergot"]):
		lines.append("Vimpa: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["gaiters_blotch"]):
		lines.append("Gaiters: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["faldas_silverleaf"]):
		lines.append("Falda: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["girdles_mummy"]):
		lines.append("Girdle: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["cassocks_mottle"]):
		lines.append("Cassock: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["morses_dieback"]):
		lines.append("Morse: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["gloves_necrosis"]):
		lines.append("Gloves: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["sandals_chlorosis"]):
		lines.append("Sandals: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["mitres_gummosis"]):
		lines.append("Mitre: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["buskins_monilia"]):
		lines.append("Buskins: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["gremials_botrytis"]):
		lines.append("Gremial: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["almuces_anthracnose"]):
		lines.append("Almuce: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["rationals_mold"]):
		lines.append("Rational: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["apparels_yellows"]):
		lines.append("Apparels: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["humerals_mosaic"]):
		lines.append("Humeral: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["orales_curl"]):
		lines.append("Orale: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["fanons_wilt"]):
		lines.append("Fanon: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["sudariums_canker"]):
		lines.append("Sudarium: %dpx" % int(round(float(stats["light_radius"]))))
	elif bool(stats["casts_light"]):
		lines.append("Light: %dpx" % int(round(float(stats["light_radius"]))))
	else:
		lines.append("Shade: %dpx" % int(round(float(stats["light_radius"]))))
	if int(stats["slow_ticks"]) > 0:
		lines.append("Slow: %.2f for %.2fs" % [float(stats["slow_factor"]), float(stats["slow_duration"])])
	else:
		lines.append("Slow: none")
	if float(stats["splash_radius"]) > 0.0:
		lines.append("Splash: %dpx" % int(round(float(stats["splash_radius"]))))
	else:
		lines.append("Splash: none")
	if bool(stats["burns_shroud"]):
		lines.append("Shroud: burns")
	else:
		lines.append("Shroud: none")
	if bool(stats["cracks_rind"]):
		lines.append("Rind: cracks")
	else:
		lines.append("Rind: none")
	if bool(stats["melts_pitch"]):
		lines.append("Pitch: melts")
	else:
		lines.append("Pitch: none")
	if bool(stats["thaws_frost"]):
		lines.append("Frost: thaws")
	else:
		lines.append("Frost: none")
	if bool(stats["cuts_web"]):
		lines.append("Web: cuts")
	else:
		lines.append("Web: none")
	if bool(stats["cracks_glass"]):
		lines.append("Glass: cracks")
	else:
		lines.append("Glass: none")
	if bool(stats["strips_scale"]):
		lines.append("Scale: strips")
	else:
		lines.append("Scale: none")
	if bool(stats["cracks_mail"]):
		lines.append("Mail: cracks")
	else:
		lines.append("Mail: none")
	if bool(stats["splits_hide"]):
		lines.append("Hide: splits")
	else:
		lines.append("Hide: none")
	if bool(stats["shades_dusk"]):
		lines.append("Dusk: shades")
	else:
		lines.append("Dusk: none")
	if bool(stats["cowls_veil"]):
		lines.append("Veil: cowls")
	else:
		lines.append("Veil: none")
	if bool(stats["hoods_pall"]):
		lines.append("Pall: hoods")
	else:
		lines.append("Pall: none")
	if bool(stats["cloaks_gloom"]):
		lines.append("Gloom: cloaks")
	else:
		lines.append("Gloom: none")
	if bool(stats["capes_murk"]):
		lines.append("Murk: capes")
	else:
		lines.append("Murk: none")
	if bool(stats["shawls_dread"]):
		lines.append("Dread: shawls")
	else:
		lines.append("Dread: none")
	if bool(stats["stoles_woe"]):
		lines.append("Woe: stoles")
	else:
		lines.append("Woe: none")
	if bool(stats["mantles_blight"]):
		lines.append("Blight: mantles")
	else:
		lines.append("Blight: none")
	if bool(stats["tippets_rot"]):
		lines.append("Rot: tippets")
	else:
		lines.append("Rot: none")
	if bool(stats["wimples_mildew"]):
		lines.append("Mildew: wimples")
	else:
		lines.append("Mildew: none")
	if bool(stats["albs_rust"]):
		lines.append("Rust: albs")
	else:
		lines.append("Rust: none")
	if bool(stats["amices_scab"]):
		lines.append("Scab: amices")
	else:
		lines.append("Scab: none")
	if bool(stats["orphreys_spot"]):
		lines.append("Spot: orphreys")
	else:
		lines.append("Spot: none")
	if bool(stats["maniples_scald"]):
		lines.append("Scald: maniples")
	else:
		lines.append("Scald: none")
	if bool(stats["chasubles_blister"]):
		lines.append("Blister: chasubles")
	else:
		lines.append("Blister: none")
	if bool(stats["dalmatics_char"]):
		lines.append("Char: dalmatics")
	else:
		lines.append("Char: none")
	if bool(stats["tunicles_scorch"]):
		lines.append("Scorch: tunicles")
	else:
		lines.append("Scorch: none")
	if bool(stats["rochets_sear"]):
		lines.append("Sear: rochets")
	else:
		lines.append("Sear: none")
	if bool(stats["copes_singe"]):
		lines.append("Singe: copes")
	else:
		lines.append("Singe: none")
	if bool(stats["surplices_brand"]):
		lines.append("Brand: surplices")
	else:
		lines.append("Brand: none")
	if bool(stats["cottas_scathe"]):
		lines.append("Scathe: cottas")
	else:
		lines.append("Scathe: none")
	if bool(stats["chimeres_cauter"]):
		lines.append("Cauter: chimeres")
	else:
		lines.append("Cauter: none")
	if bool(stats["mozzettas_blain"]):
		lines.append("Blain: mozzettas")
	else:
		lines.append("Blain: none")
	if bool(stats["birettas_scurf"]):
		lines.append("Scurf: birettas")
	else:
		lines.append("Scurf: none")
	if bool(stats["zucchettos_smut"]):
		lines.append("Smut: zucchettos")
	else:
		lines.append("Smut: none")
	if bool(stats["cinctures_bunt"]):
		lines.append("Bunt: cinctures")
	else:
		lines.append("Bunt: none")
	if bool(stats["vimpas_ergot"]):
		lines.append("Ergot: vimpas")
	else:
		lines.append("Ergot: none")
	if bool(stats["sudariums_canker"]):
		lines.append("Canker: sudariums")
	else:
		lines.append("Canker: none")
	if bool(stats["fanons_wilt"]):
		lines.append("Wilt: fanons")
	else:
		lines.append("Wilt: none")
	if bool(stats["orales_curl"]):
		lines.append("Curl: orales")
	else:
		lines.append("Curl: none")
	if bool(stats["humerals_mosaic"]):
		lines.append("Mosaic: humerals")
	else:
		lines.append("Mosaic: none")
	if bool(stats["apparels_yellows"]):
		lines.append("Yellows: apparels")
	else:
		lines.append("Yellows: none")
	if bool(stats["rationals_mold"]):
		lines.append("Mold: rationals")
	else:
		lines.append("Mold: none")
	if bool(stats["almuces_anthracnose"]):
		lines.append("Anthracnose: almuces")
	else:
		lines.append("Anthracnose: none")
	if bool(stats["gremials_botrytis"]):
		lines.append("Botrytis: gremials")
	else:
		lines.append("Botrytis: none")
	if bool(stats["buskins_monilia"]):
		lines.append("Monilia: buskins")
	else:
		lines.append("Monilia: none")
	if bool(stats["mitres_gummosis"]):
		lines.append("Gummosis: mitres")
	else:
		lines.append("Gummosis: none")
	if bool(stats["sandals_chlorosis"]):
		lines.append("Chlorosis: sandals")
	else:
		lines.append("Chlorosis: none")
	if bool(stats["gloves_necrosis"]):
		lines.append("Necrosis: gloves")
	else:
		lines.append("Necrosis: none")
	if bool(stats["morses_dieback"]):
		lines.append("Dieback: morses")
	else:
		lines.append("Dieback: none")
	if bool(stats["cassocks_mottle"]):
		lines.append("Mottle: cassocks")
	else:
		lines.append("Mottle: none")
	if bool(stats["girdles_mummy"]):
		lines.append("Mummy: girdles")
	else:
		lines.append("Mummy: none")
	if bool(stats["faldas_silverleaf"]):
		lines.append("Silverleaf: faldas")
	else:
		lines.append("Silverleaf: none")
	if bool(stats["gaiters_blotch"]):
		lines.append("Blotch: gaiters")
	else:
		lines.append("Blotch: none")
	return lines
