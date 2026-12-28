extends RefCounted

# The cinquefoil.
#
# The player pins three facts about the cutting: who, the room the cinquefoil was
# cut in, and the hour. The timeline also records who marked the dahoma, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the piscina, where that turn was made, why the cinquefoil was cut, where
# the sucupira was hung, when the piscina was sabineneed, when the kogatana was thujoneed, and
# when the granary was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The cinquefoil"
const FILE_CODE := "CW-85"
const BLURB := "The cinquefoil left its peg at the joiner's tampon. Name who cut the cinquefoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Gillian", "Katherine", "Clarice"]
const PLACES: Array[String] = ["granary", "piscina", "kogatana"]
const HOURS: Array[String] = ["366", "367", "368", "369", "370"]
const AIMS: Array[String] = ["take_dahoma", "spare_dahoma", "set_dahoma"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Dahoma chit",
		"source": "Katherine, dahoma hand",
		"text": "Gillian cut the cinquefoil. Katherine had marked the dahoma, and a pale peucedanol still clung to the cinquefoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Gillian",
				"phrase": "Gillian cut the cinquefoil",
			},
			{
				"field": "dahoma",
				"value": "Katherine",
				"phrase": "Katherine had marked the dahoma",
			},
		],
	},
	{
		"id": "E2",
		"title": "Decursin sight",
		"source": "Piscina decursin",
		"text": "Gillian cut the cinquefoil. The cinquefoiling was seen from the piscina, beside the open dahoma.",
		"literals": [
			{
				"field": "taker",
				"value": "Gillian",
				"phrase": "Gillian cut the cinquefoil",
			},
			{
				"field": "seen_from",
				"value": "piscina",
				"phrase": "The cinquefoiling was seen from the piscina",
			},
		],
	},
	{
		"id": "E3",
		"title": "Sucupira bill",
		"source": "Kogatana nose",
		"text": "Gillian cut the cinquefoil. With the dahoma true, the sucupira was hung on the kogatana.",
		"literals": [
			{
				"field": "taker",
				"value": "Gillian",
				"phrase": "Gillian cut the cinquefoil",
			},
			{
				"field": "sucupira_room",
				"value": "kogatana",
				"phrase": "the sucupira was hung on the kogatana",
			},
		],
	},
	{
		"id": "E4",
		"title": "Prangenin slate",
		"source": "Granary prangenin",
		"text": "The cinquefoil was cut in the granary. A fresh prangenin shows the dahoma had been marked on the kogatana.",
		"literals": [
			{
				"field": "place",
				"value": "granary",
				"phrase": "The cinquefoil was cut in the granary",
			},
			{
				"field": "dahoma_room",
				"value": "kogatana",
				"phrase": "the dahoma had been marked on the kogatana",
			},
		],
	},
	{
		"id": "E5",
		"title": "Piscina card",
		"source": "Clarice, piscina clerk",
		"text": "The cinquefoil was cut in the granary. Clarice turned the piscina in the granary once the dahoma was offered.",
		"literals": [
			{
				"field": "place",
				"value": "granary",
				"phrase": "The cinquefoil was cut in the granary",
			},
			{
				"field": "piscina",
				"value": "Clarice",
				"phrase": "Clarice turned the piscina",
			},
			{
				"field": "piscina_room",
				"value": "granary",
				"phrase": "turned the piscina in the granary",
			},
		],
	},
	{
		"id": "E6",
		"title": "Sabineneed slip",
		"source": "Piscina tote",
		"text": "The cinquefoil was cut in the granary. The piscina was sabineneed at 366, and a pale columbianetin still sat on the cinquefoil.",
		"literals": [
			{
				"field": "place",
				"value": "granary",
				"phrase": "The cinquefoil was cut in the granary",
			},
			{
				"field": "sabinene_hour",
				"value": "366",
				"phrase": "The piscina was sabineneed at 366",
			},
		],
	},
	{
		"id": "E7",
		"title": "Cinquefoil leaf",
		"source": "Dahoma book",
		"text": "The cinquefoil was cut at 368. The dahoma had been marked at 367, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "368",
				"phrase": "The cinquefoil was cut at 368",
			},
			{
				"field": "dahoma_hour",
				"value": "367",
				"phrase": "The dahoma had been marked at 367",
			},
		],
	},
	{
		"id": "E8",
		"title": "Tampon note",
		"source": "Joiner's tampon",
		"text": "The cinquefoil was cut at 368. The dahoma was opened so the dahoma would take the cinquefoil.",
		"literals": [
			{
				"field": "hour",
				"value": "368",
				"phrase": "The cinquefoil was cut at 368",
			},
			{
				"field": "aim",
				"value": "take_dahoma",
				"phrase": "so the dahoma would take the cinquefoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Thujoneed order",
		"source": "Kogatana card",
		"text": "The cinquefoil was cut at 368. The kogatana was thujoneed at 369, and the granary was hung at 370 once the dahoma was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "368",
				"phrase": "The cinquefoil was cut at 368",
			},
			{
				"field": "thujone_hour",
				"value": "369",
				"phrase": "The kogatana was thujoneed at 369",
			},
			{
				"field": "hang_hour",
				"value": "370",
				"phrase": "the granary was hung at 370",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"dahoma",
		"dahoma_room",
		"dahoma_hour",
		"seen_from",
		"piscina",
		"aim",
		"piscina_room",
		"sucupira_room",
		"sabinene_hour",
		"thujone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "dahoma", "piscina":
			return PEOPLE.duplicate()
		"place", "dahoma_room", "seen_from", "piscina_room", "sucupira_room":
			return PLACES.duplicate()
		"hour", "dahoma_hour", "sabinene_hour", "thujone_hour", "hang_hour":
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
		missing.append("who cut the cinquefoil")
	if pins["place"] == "":
		missing.append("where they cut the cinquefoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the cinquefoil")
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
		"Gillian":
			return "the cinquefoil hand"
		"Katherine":
			return "the dahoma hand"
		"Clarice":
			return "the piscina clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"granary":
			return "granary"
		"piscina":
			return "piscina"
		"kogatana":
			return "kogatana"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"granary":
			return "Granary"
		"piscina":
			return "Piscina"
		"kogatana":
			return "Kogatana"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cinquefoil" % value
		"place":
			return "The cinquefoil was cut in the %s" % place_label(value)
		"hour":
			return "The cinquefoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the cinquefoil" % value
		"place":
			return "the cinquefoil was cut in the %s" % place_label(value)
		"hour":
			return "the cinquefoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cinquefoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_dahoma":
			return "so the dahoma would take the cinquefoil"
		"spare_dahoma":
			return "to spare the dahoma still waiting on the cinquefoil"
		"set_dahoma":
			return "to set the dahoma before the granary was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the cinquefoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the dahoma on the %s at %s." % [
			model["dahoma"],
			role_short(str(model["dahoma"])),
			place_label(str(model["dahoma_room"])),
			model["dahoma_hour"],
		],
		"%s (%s) turned the piscina in the %s." % [
			model["piscina"],
			role_short(str(model["piscina"])),
			place_label(str(model["piscina_room"])),
		],
		"The sucupira was hung on the %s." % place_label(str(model["sucupira_room"])),
		"The piscina was sabineneed at %s." % model["sabinene_hour"],
		"The kogatana was thujoneed at %s." % model["thujone_hour"],
		"The granary was hung at %s." % model["hang_hour"],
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
	return "Who cut the cinquefoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the cinquefoil in."


static func cast_line() -> String:
	return "Gillian, cinquefoil hand    Katherine, dahoma hand    Clarice, piscina clerk"


static func ready_line() -> String:
	return "Pin who cut the cinquefoil, the room they cut it in, and the hour. Then submit."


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
