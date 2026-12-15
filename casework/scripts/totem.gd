extends RefCounted

# The totem.
#
# The player pins three facts about the cutting: who, the room the totem was
# cut in, and the hour. The timeline also records who marked the narra, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the squint, where that turn was made, why the totem was cut, where
# the molave was hung, when the squint was fencheneed, when the scythe was tricycleneed, and
# when the pastophoria was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The totem"
const FILE_CODE := "CW-145"
const BLURB := "The totem left its peg at the joiner's diamond. Name who cut the totem, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Baudri", "Frodo", "Gerald"]
const PLACES: Array[String] = ["pastophoria", "squint", "scythe"]
const HOURS: Array[String] = ["666", "667", "668", "669", "670"]
const AIMS: Array[String] = ["take_narra", "spare_narra", "set_narra"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Narra chit",
		"source": "Frodo, narra hand",
		"text": "Baudri cut the totem. Frodo had marked the narra, and a pale lupulone still clung to the totem.",
		"literals": [
			{
				"field": "taker",
				"value": "Baudri",
				"phrase": "Baudri cut the totem",
			},
			{
				"field": "narra",
				"value": "Frodo",
				"phrase": "Frodo had marked the narra",
			},
		],
	},
	{
		"id": "E2",
		"title": "Xanthohumol sight",
		"source": "Squint xanthohumol",
		"text": "Baudri cut the totem. The toteming was seen from the squint, beside the open narra.",
		"literals": [
			{
				"field": "taker",
				"value": "Baudri",
				"phrase": "Baudri cut the totem",
			},
			{
				"field": "seen_from",
				"value": "squint",
				"phrase": "The toteming was seen from the squint",
			},
		],
	},
	{
		"id": "E3",
		"title": "Molave bill",
		"source": "Scythe nose",
		"text": "Baudri cut the totem. With the narra true, the molave was hung on the scythe.",
		"literals": [
			{
				"field": "taker",
				"value": "Baudri",
				"phrase": "Baudri cut the totem",
			},
			{
				"field": "molave_room",
				"value": "scythe",
				"phrase": "the molave was hung on the scythe",
			},
		],
	},
	{
		"id": "E4",
		"title": "Licochalcone slate",
		"source": "Pastophoria licochalcone",
		"text": "The totem was cut in the pastophoria. A fresh licochalcone shows the narra had been marked on the scythe.",
		"literals": [
			{
				"field": "place",
				"value": "pastophoria",
				"phrase": "The totem was cut in the pastophoria",
			},
			{
				"field": "narra_room",
				"value": "scythe",
				"phrase": "the narra had been marked on the scythe",
			},
		],
	},
	{
		"id": "E5",
		"title": "Squint card",
		"source": "Gerald, squint clerk",
		"text": "The totem was cut in the pastophoria. Gerald turned the squint in the pastophoria once the narra was offered.",
		"literals": [
			{
				"field": "place",
				"value": "pastophoria",
				"phrase": "The totem was cut in the pastophoria",
			},
			{
				"field": "squint",
				"value": "Gerald",
				"phrase": "Gerald turned the squint",
			},
			{
				"field": "squint_room",
				"value": "pastophoria",
				"phrase": "turned the squint in the pastophoria",
			},
		],
	},
	{
		"id": "E6",
		"title": "Fencheneed slip",
		"source": "Squint tote",
		"text": "The totem was cut in the pastophoria. The squint was fencheneed at 666, and a pale xanthoangelol still sat on the totem.",
		"literals": [
			{
				"field": "place",
				"value": "pastophoria",
				"phrase": "The totem was cut in the pastophoria",
			},
			{
				"field": "fenchene_hour",
				"value": "666",
				"phrase": "The squint was fencheneed at 666",
			},
		],
	},
	{
		"id": "E7",
		"title": "Totem leaf",
		"source": "Narra book",
		"text": "The totem was cut at 668. The narra had been marked at 667, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "668",
				"phrase": "The totem was cut at 668",
			},
			{
				"field": "narra_hour",
				"value": "667",
				"phrase": "The narra had been marked at 667",
			},
		],
	},
	{
		"id": "E8",
		"title": "Diamond note",
		"source": "Joiner's diamond",
		"text": "The totem was cut at 668. The narra was opened so the narra would take the totem.",
		"literals": [
			{
				"field": "hour",
				"value": "668",
				"phrase": "The totem was cut at 668",
			},
			{
				"field": "aim",
				"value": "take_narra",
				"phrase": "so the narra would take the totem",
			},
		],
	},
	{
		"id": "E9",
		"title": "Tricycleneed order",
		"source": "Scythe card",
		"text": "The totem was cut at 668. The scythe was tricycleneed at 669, and the pastophoria was hung at 670 once the narra was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "668",
				"phrase": "The totem was cut at 668",
			},
			{
				"field": "tricyclene_hour",
				"value": "669",
				"phrase": "The scythe was tricycleneed at 669",
			},
			{
				"field": "hang_hour",
				"value": "670",
				"phrase": "the pastophoria was hung at 670",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"narra",
		"narra_room",
		"narra_hour",
		"seen_from",
		"squint",
		"aim",
		"squint_room",
		"molave_room",
		"fenchene_hour",
		"tricyclene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "narra", "squint":
			return PEOPLE.duplicate()
		"place", "narra_room", "seen_from", "squint_room", "molave_room":
			return PLACES.duplicate()
		"hour", "narra_hour", "fenchene_hour", "tricyclene_hour", "hang_hour":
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
		missing.append("who cut the totem")
	if pins["place"] == "":
		missing.append("where they cut the totem")
	if pins["hour"] == "":
		missing.append("at which hour they cut the totem")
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
		"Baudri":
			return "the totem hand"
		"Frodo":
			return "the narra hand"
		"Gerald":
			return "the squint clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"pastophoria":
			return "pastophoria"
		"squint":
			return "squint"
		"scythe":
			return "scythe"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"pastophoria":
			return "Pastophoria"
		"squint":
			return "Squint"
		"scythe":
			return "Scythe"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the totem" % value
		"place":
			return "The totem was cut in the %s" % place_label(value)
		"hour":
			return "The totem was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the totem" % value
		"place":
			return "the totem was cut in the %s" % place_label(value)
		"hour":
			return "the totem was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the totem" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_narra":
			return "so the narra would take the totem"
		"spare_narra":
			return "to spare the narra still waiting on the totem"
		"set_narra":
			return "to set the narra before the pastophoria was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the totem in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the narra on the %s at %s." % [
			model["narra"],
			role_short(str(model["narra"])),
			place_label(str(model["narra_room"])),
			model["narra_hour"],
		],
		"%s (%s) turned the squint in the %s." % [
			model["squint"],
			role_short(str(model["squint"])),
			place_label(str(model["squint_room"])),
		],
		"The molave was hung on the %s." % place_label(str(model["molave_room"])),
		"The squint was fencheneed at %s." % model["fenchene_hour"],
		"The scythe was tricycleneed at %s." % model["tricyclene_hour"],
		"The pastophoria was hung at %s." % model["hang_hour"],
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
	return "Who cut the totem, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the totem in."


static func cast_line() -> String:
	return "Baudri, totem hand    Frodo, narra hand    Gerald, squint clerk"


static func ready_line() -> String:
	return "Pin who cut the totem, the room they cut it in, and the hour. Then submit."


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
