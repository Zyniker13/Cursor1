extends RefCounted

# The ogive.
#
# The player pins three facts about the cutting: who, the room the ogive was
# cut in, and the hour. The timeline also records who marked the ovangkol, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the aumbry, where that turn was made, why the ogive was cut, where
# the cancharana was hung, when the aumbry was myrtenoled, when the nakashi was verbenoled, and
# when the dormitory was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The ogive"
const FILE_CODE := "CW-99"
const BLURB := "The ogive left its peg at the joiner's parrel. Name who cut the ogive, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Sigeric", "Wulfwig", "Aelfsige"]
const PLACES: Array[String] = ["dormitory", "aumbry", "nakashi"]
const HOURS: Array[String] = ["436", "437", "438", "439", "440"]
const AIMS: Array[String] = ["take_ovangkol", "spare_ovangkol", "set_ovangkol"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Ovangkol chit",
		"source": "Wulfwig, ovangkol hand",
		"text": "Sigeric cut the ogive. Wulfwig had marked the ovangkol, and a pale suberenol still clung to the ogive.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigeric",
				"phrase": "Sigeric cut the ogive",
			},
			{
				"field": "ovangkol",
				"value": "Wulfwig",
				"phrase": "Wulfwig had marked the ovangkol",
			},
		],
	},
	{
		"id": "E2",
		"title": "Saxalin sight",
		"source": "Aumbry saxalin",
		"text": "Sigeric cut the ogive. The ogiveing was seen from the aumbry, beside the open ovangkol.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigeric",
				"phrase": "Sigeric cut the ogive",
			},
			{
				"field": "seen_from",
				"value": "aumbry",
				"phrase": "The ogiveing was seen from the aumbry",
			},
		],
	},
	{
		"id": "E3",
		"title": "Cancharana bill",
		"source": "Nakashi nose",
		"text": "Sigeric cut the ogive. With the ovangkol true, the cancharana was hung on the nakashi.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigeric",
				"phrase": "Sigeric cut the ogive",
			},
			{
				"field": "cancharana_room",
				"value": "nakashi",
				"phrase": "the cancharana was hung on the nakashi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Fraxinol slate",
		"source": "Dormitory fraxinol",
		"text": "The ogive was cut in the dormitory. A fresh fraxinol shows the ovangkol had been marked on the nakashi.",
		"literals": [
			{
				"field": "place",
				"value": "dormitory",
				"phrase": "The ogive was cut in the dormitory",
			},
			{
				"field": "ovangkol_room",
				"value": "nakashi",
				"phrase": "the ovangkol had been marked on the nakashi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Aumbry card",
		"source": "Aelfsige, aumbry clerk",
		"text": "The ogive was cut in the dormitory. Aelfsige turned the aumbry in the dormitory once the ovangkol was offered.",
		"literals": [
			{
				"field": "place",
				"value": "dormitory",
				"phrase": "The ogive was cut in the dormitory",
			},
			{
				"field": "aumbry",
				"value": "Aelfsige",
				"phrase": "Aelfsige turned the aumbry",
			},
			{
				"field": "aumbry_room",
				"value": "dormitory",
				"phrase": "turned the aumbry in the dormitory",
			},
		],
	},
	{
		"id": "E6",
		"title": "Myrtenoled slip",
		"source": "Aumbry tote",
		"text": "The ogive was cut in the dormitory. The aumbry was myrtenoled at 436, and a pale pabulenol still sat on the ogive.",
		"literals": [
			{
				"field": "place",
				"value": "dormitory",
				"phrase": "The ogive was cut in the dormitory",
			},
			{
				"field": "myrtenol_hour",
				"value": "436",
				"phrase": "The aumbry was myrtenoled at 436",
			},
		],
	},
	{
		"id": "E7",
		"title": "Ogive leaf",
		"source": "Ovangkol book",
		"text": "The ogive was cut at 438. The ovangkol had been marked at 437, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "438",
				"phrase": "The ogive was cut at 438",
			},
			{
				"field": "ovangkol_hour",
				"value": "437",
				"phrase": "The ovangkol had been marked at 437",
			},
		],
	},
	{
		"id": "E8",
		"title": "Parrel note",
		"source": "Joiner's parrel",
		"text": "The ogive was cut at 438. The ovangkol was opened so the ovangkol would take the ogive.",
		"literals": [
			{
				"field": "hour",
				"value": "438",
				"phrase": "The ogive was cut at 438",
			},
			{
				"field": "aim",
				"value": "take_ovangkol",
				"phrase": "so the ovangkol would take the ogive",
			},
		],
	},
	{
		"id": "E9",
		"title": "Verbenoled order",
		"source": "Nakashi card",
		"text": "The ogive was cut at 438. The nakashi was verbenoled at 439, and the dormitory was hung at 440 once the ovangkol was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "438",
				"phrase": "The ogive was cut at 438",
			},
			{
				"field": "verbenol_hour",
				"value": "439",
				"phrase": "The nakashi was verbenoled at 439",
			},
			{
				"field": "hang_hour",
				"value": "440",
				"phrase": "the dormitory was hung at 440",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"ovangkol",
		"ovangkol_room",
		"ovangkol_hour",
		"seen_from",
		"aumbry",
		"aim",
		"aumbry_room",
		"cancharana_room",
		"myrtenol_hour",
		"verbenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "ovangkol", "aumbry":
			return PEOPLE.duplicate()
		"place", "ovangkol_room", "seen_from", "aumbry_room", "cancharana_room":
			return PLACES.duplicate()
		"hour", "ovangkol_hour", "myrtenol_hour", "verbenol_hour", "hang_hour":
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
		missing.append("who cut the ogive")
	if pins["place"] == "":
		missing.append("where they cut the ogive")
	if pins["hour"] == "":
		missing.append("at which hour they cut the ogive")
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
		"Sigeric":
			return "the ogive hand"
		"Wulfwig":
			return "the ovangkol hand"
		"Aelfsige":
			return "the aumbry clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"dormitory":
			return "dormitory"
		"aumbry":
			return "aumbry"
		"nakashi":
			return "nakashi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"dormitory":
			return "Dormitory"
		"aumbry":
			return "Aumbry"
		"nakashi":
			return "Nakashi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the ogive" % value
		"place":
			return "The ogive was cut in the %s" % place_label(value)
		"hour":
			return "The ogive was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the ogive" % value
		"place":
			return "the ogive was cut in the %s" % place_label(value)
		"hour":
			return "the ogive was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the ogive" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_ovangkol":
			return "so the ovangkol would take the ogive"
		"spare_ovangkol":
			return "to spare the ovangkol still waiting on the ogive"
		"set_ovangkol":
			return "to set the ovangkol before the dormitory was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the ogive in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the ovangkol on the %s at %s." % [
			model["ovangkol"],
			role_short(str(model["ovangkol"])),
			place_label(str(model["ovangkol_room"])),
			model["ovangkol_hour"],
		],
		"%s (%s) turned the aumbry in the %s." % [
			model["aumbry"],
			role_short(str(model["aumbry"])),
			place_label(str(model["aumbry_room"])),
		],
		"The cancharana was hung on the %s." % place_label(str(model["cancharana_room"])),
		"The aumbry was myrtenoled at %s." % model["myrtenol_hour"],
		"The nakashi was verbenoled at %s." % model["verbenol_hour"],
		"The dormitory was hung at %s." % model["hang_hour"],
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
	return "Who cut the ogive, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the ogive in."


static func cast_line() -> String:
	return "Sigeric, ogive hand    Wulfwig, ovangkol hand    Aelfsige, aumbry clerk"


static func ready_line() -> String:
	return "Pin who cut the ogive, the room they cut it in, and the hour. Then submit."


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
