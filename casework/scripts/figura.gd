extends RefCounted

# The figura.
#
# The player pins three facts about the cutting: who, the room the figura was
# cut in, and the hour. The timeline also records who marked the sepetir, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the crenel, where that turn was made, why the figura was cut, where
# the pyinkado was hung, when the crenel was ascaridoleed, when the roncone was chrysanthenoneed, and
# when the parecclesion was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The figura"
const FILE_CODE := "CW-150"
const BLURB := "The figura left its peg at the joiner's stevedore. Name who cut the figura, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Aelfstan", "Aelfweard", "Aelfwine"]
const PLACES: Array[String] = ["parecclesion", "crenel", "roncone"]
const HOURS: Array[String] = ["691", "692", "693", "694", "695"]
const AIMS: Array[String] = ["take_sepetir", "spare_sepetir", "set_sepetir"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Sepetir chit",
		"source": "Aelfweard, sepetir hand",
		"text": "Aelfstan cut the figura. Aelfweard had marked the sepetir, and a pale skyrin still clung to the figura.",
		"literals": [
			{
				"field": "taker",
				"value": "Aelfstan",
				"phrase": "Aelfstan cut the figura",
			},
			{
				"field": "sepetir",
				"value": "Aelfweard",
				"phrase": "Aelfweard had marked the sepetir",
			},
		],
	},
	{
		"id": "E2",
		"title": "Rugulosin sight",
		"source": "Crenel rugulosin",
		"text": "Aelfstan cut the figura. The figuraing was seen from the crenel, beside the open sepetir.",
		"literals": [
			{
				"field": "taker",
				"value": "Aelfstan",
				"phrase": "Aelfstan cut the figura",
			},
			{
				"field": "seen_from",
				"value": "crenel",
				"phrase": "The figuraing was seen from the crenel",
			},
		],
	},
	{
		"id": "E3",
		"title": "Pyinkado bill",
		"source": "Roncone nose",
		"text": "Aelfstan cut the figura. With the sepetir true, the pyinkado was hung on the roncone.",
		"literals": [
			{
				"field": "taker",
				"value": "Aelfstan",
				"phrase": "Aelfstan cut the figura",
			},
			{
				"field": "pyinkado_room",
				"value": "roncone",
				"phrase": "the pyinkado was hung on the roncone",
			},
		],
	},
	{
		"id": "E4",
		"title": "Questin slate",
		"source": "Parecclesion questin",
		"text": "The figura was cut in the parecclesion. A fresh questin shows the sepetir had been marked on the roncone.",
		"literals": [
			{
				"field": "place",
				"value": "parecclesion",
				"phrase": "The figura was cut in the parecclesion",
			},
			{
				"field": "sepetir_room",
				"value": "roncone",
				"phrase": "the sepetir had been marked on the roncone",
			},
		],
	},
	{
		"id": "E5",
		"title": "Crenel card",
		"source": "Aelfwine, crenel clerk",
		"text": "The figura was cut in the parecclesion. Aelfwine turned the crenel in the parecclesion once the sepetir was offered.",
		"literals": [
			{
				"field": "place",
				"value": "parecclesion",
				"phrase": "The figura was cut in the parecclesion",
			},
			{
				"field": "crenel",
				"value": "Aelfwine",
				"phrase": "Aelfwine turned the crenel",
			},
			{
				"field": "crenel_room",
				"value": "parecclesion",
				"phrase": "turned the crenel in the parecclesion",
			},
		],
	},
	{
		"id": "E6",
		"title": "Ascaridoleed slip",
		"source": "Crenel tote",
		"text": "The figura was cut in the parecclesion. The crenel was ascaridoleed at 691, and a pale citrorosein still sat on the figura.",
		"literals": [
			{
				"field": "place",
				"value": "parecclesion",
				"phrase": "The figura was cut in the parecclesion",
			},
			{
				"field": "ascaridole_hour",
				"value": "691",
				"phrase": "The crenel was ascaridoleed at 691",
			},
		],
	},
	{
		"id": "E7",
		"title": "Figura leaf",
		"source": "Sepetir book",
		"text": "The figura was cut at 693. The sepetir had been marked at 692, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "693",
				"phrase": "The figura was cut at 693",
			},
			{
				"field": "sepetir_hour",
				"value": "692",
				"phrase": "The sepetir had been marked at 692",
			},
		],
	},
	{
		"id": "E8",
		"title": "Stevedore note",
		"source": "Joiner's stevedore",
		"text": "The figura was cut at 693. The sepetir was opened so the sepetir would take the figura.",
		"literals": [
			{
				"field": "hour",
				"value": "693",
				"phrase": "The figura was cut at 693",
			},
			{
				"field": "aim",
				"value": "take_sepetir",
				"phrase": "so the sepetir would take the figura",
			},
		],
	},
	{
		"id": "E9",
		"title": "Chrysanthenoneed order",
		"source": "Roncone card",
		"text": "The figura was cut at 693. The roncone was chrysanthenoneed at 694, and the parecclesion was hung at 695 once the sepetir was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "693",
				"phrase": "The figura was cut at 693",
			},
			{
				"field": "chrysanthenone_hour",
				"value": "694",
				"phrase": "The roncone was chrysanthenoneed at 694",
			},
			{
				"field": "hang_hour",
				"value": "695",
				"phrase": "the parecclesion was hung at 695",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"sepetir",
		"sepetir_room",
		"sepetir_hour",
		"seen_from",
		"crenel",
		"aim",
		"crenel_room",
		"pyinkado_room",
		"ascaridole_hour",
		"chrysanthenone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "sepetir", "crenel":
			return PEOPLE.duplicate()
		"place", "sepetir_room", "seen_from", "crenel_room", "pyinkado_room":
			return PLACES.duplicate()
		"hour", "sepetir_hour", "ascaridole_hour", "chrysanthenone_hour", "hang_hour":
			return HOURS.duplicate()
		"aim":
			return AIMS.duplicate()
		_:
			push_error("Unknown timeline field: %s" % field)
			return []


static func ids() -> Array[String]:
	var found: Array[String] = []
	for exhibit in EXHIBITS:
		found.append(str(exhibit["id"]))
	return found


static func without(exhibit_id: String) -> Array:
	var kept: Array = []
	for exhibit in EXHIBITS:
		if str(exhibit["id"]) != exhibit_id:
			kept.append(exhibit)
	return kept


static func holds(exhibit: Dictionary, model: Dictionary) -> bool:
	for literal in exhibit["literals"]:
		if str(model.get(literal["field"], "")) != str(literal["value"]):
			return false
	return true


static func normalize(theory: Dictionary) -> Dictionary:
	return {
		"who": str(theory.get("who", "")).strip_edges(),
		"place": str(theory.get("place", "")).strip_edges(),
		"hour": str(theory.get("hour", "")).strip_edges(),
	}


static func missing_slots(theory: Dictionary) -> Array[String]:
	var pins := normalize(theory)
	var missing: Array[String] = []
	if pins["who"] == "":
		missing.append("who cut the figura")
	if pins["place"] == "":
		missing.append("where they cut the figura")
	if pins["hour"] == "":
		missing.append("at which hour they cut the figura")
	return missing


static func theory_value(field: String, theory: Dictionary) -> String:
	var pins := normalize(theory)
	match field:
		"taker":
			return pins["who"]
		"place":
			return pins["place"]
		"hour":
			return pins["hour"]
		_:
			return ""


static func conflicts(exhibit: Dictionary, theory: Dictionary) -> Array:
	var broken: Array = []
	for literal in exhibit["literals"]:
		var field := str(literal["field"])
		if field not in PLAYER_FIELDS:
			continue
		if theory_value(field, theory) != str(literal["value"]):
			broken.append(literal)
	return broken


static func conflicting_ids(theory: Dictionary) -> Array[String]:
	var found: Array[String] = []
	for exhibit in EXHIBITS:
		if not conflicts(exhibit, theory).is_empty():
			found.append(str(exhibit["id"]))
	return found


static func role_phrase(person: String) -> String:
	match person:
		"Aelfstan":
			return "the figura hand"
		"Aelfweard":
			return "the sepetir hand"
		"Aelfwine":
			return "the crenel clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"parecclesion":
			return "parecclesion"
		"crenel":
			return "crenel"
		"roncone":
			return "roncone"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"parecclesion":
			return "Parecclesion"
		"crenel":
			return "Crenel"
		"roncone":
			return "Roncone"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the figura" % value
		"place":
			return "The figura was cut in the %s" % place_label(value)
		"hour":
			return "The figura was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the figura" % value
		"place":
			return "the figura was cut in the %s" % place_label(value)
		"hour":
			return "the figura was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the figura" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_sepetir":
			return "so the sepetir would take the figura"
		"spare_sepetir":
			return "to spare the sepetir still waiting on the figura"
		"set_sepetir":
			return "to set the sepetir before the parecclesion was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the figura in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the sepetir on the %s at %s." % [
			model["sepetir"],
			role_short(str(model["sepetir"])),
			place_label(str(model["sepetir_room"])),
			model["sepetir_hour"],
		],
		"%s (%s) turned the crenel in the %s." % [
			model["crenel"],
			role_short(str(model["crenel"])),
			place_label(str(model["crenel_room"])),
		],
		"The pyinkado was hung on the %s." % place_label(str(model["pyinkado_room"])),
		"The crenel was ascaridoleed at %s." % model["ascaridole_hour"],
		"The roncone was chrysanthenoneed at %s." % model["chrysanthenone_hour"],
		"The parecclesion was hung at %s." % model["hang_hour"],
	])
	return "\n".join(lines)


static func matches_theory(model: Dictionary, theory: Dictionary) -> bool:
	var pins := normalize(theory)
	return (
		str(model["taker"]) == pins["who"]
		and str(model["place"]) == pins["place"]
		and str(model["hour"]) == pins["hour"]
	)


static func exhibit_heading() -> String:
	return "The file  ·  nine exhibits"


static func board_question() -> String:
	return "Who cut the figura, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the figura in."


static func cast_line() -> String:
	return "Aelfstan, figura hand    Aelfweard, sepetir hand    Aelfwine, crenel clerk"


static func ready_line() -> String:
	return "Pin who cut the figura, the room they cut it in, and the hour. Then submit."


static func choice_label(slot: String, value: String) -> String:
	if slot == "place":
		return place_button(value)
	return value


static func choices(slot: String) -> Array:
	var values: Array[String] = []
	match slot:
		"who":
			values = PEOPLE.duplicate()
		"place":
			values = PLACES.duplicate()
		"hour":
			values = HOURS.duplicate()
		_:
			push_error("Unknown pin: %s" % slot)
	var rows: Array = []
	for value in values:
		rows.append({"value": value, "label": choice_label(slot, value)})
	return rows
