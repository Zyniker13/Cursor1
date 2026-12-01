extends RefCounted

# The cartouche.
#
# The player pins three facts about the cutting: who, the room the cartouche was
# cut in, and the hour. The timeline also records who marked the greenheart, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the stoup, where that turn was made, why the cartouche was cut, where
# the ziricote was hung, when the stoup was geranioled, when the sakuri was limoneneed, and
# when the napery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The cartouche"
const FILE_CODE := "CW-83"
const BLURB := "The cartouche left its peg at the joiner's keystone. Name who cut the cartouche, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Benedicta", "Hildegard", "Avelina"]
const PLACES: Array[String] = ["napery", "stoup", "sakuri"]
const HOURS: Array[String] = ["356", "357", "358", "359", "360"]
const AIMS: Array[String] = ["take_greenheart", "spare_greenheart", "set_greenheart"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Greenheart chit",
		"source": "Hildegard, greenheart hand",
		"text": "Benedicta cut the cartouche. Hildegard had marked the greenheart, and a pale sativol still clung to the cartouche.",
		"literals": [
			{
				"field": "taker",
				"value": "Benedicta",
				"phrase": "Benedicta cut the cartouche",
			},
			{
				"field": "greenheart",
				"value": "Hildegard",
				"phrase": "Hildegard had marked the greenheart",
			},
		],
	},
	{
		"id": "E2",
		"title": "Auraptene sight",
		"source": "Stoup auraptene",
		"text": "Benedicta cut the cartouche. The cartouching was seen from the stoup, beside the open greenheart.",
		"literals": [
			{
				"field": "taker",
				"value": "Benedicta",
				"phrase": "Benedicta cut the cartouche",
			},
			{
				"field": "seen_from",
				"value": "stoup",
				"phrase": "The cartouching was seen from the stoup",
			},
		],
	},
	{
		"id": "E3",
		"title": "Ziricote bill",
		"source": "Sakuri nose",
		"text": "Benedicta cut the cartouche. With the greenheart true, the ziricote was hung on the sakuri.",
		"literals": [
			{
				"field": "taker",
				"value": "Benedicta",
				"phrase": "Benedicta cut the cartouche",
			},
			{
				"field": "ziricote_room",
				"value": "sakuri",
				"phrase": "the ziricote was hung on the sakuri",
			},
		],
	},
	{
		"id": "E4",
		"title": "Phaseollidin slate",
		"source": "Napery phaseollidin",
		"text": "The cartouche was cut in the napery. A fresh phaseollidin shows the greenheart had been marked on the sakuri.",
		"literals": [
			{
				"field": "place",
				"value": "napery",
				"phrase": "The cartouche was cut in the napery",
			},
			{
				"field": "greenheart_room",
				"value": "sakuri",
				"phrase": "the greenheart had been marked on the sakuri",
			},
		],
	},
	{
		"id": "E5",
		"title": "Stoup card",
		"source": "Avelina, stoup clerk",
		"text": "The cartouche was cut in the napery. Avelina turned the stoup in the napery once the greenheart was offered.",
		"literals": [
			{
				"field": "place",
				"value": "napery",
				"phrase": "The cartouche was cut in the napery",
			},
			{
				"field": "stoup",
				"value": "Avelina",
				"phrase": "Avelina turned the stoup",
			},
			{
				"field": "stoup_room",
				"value": "napery",
				"phrase": "turned the stoup in the napery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Geranioled slip",
		"source": "Stoup tote",
		"text": "The cartouche was cut in the napery. The stoup was geranioled at 356, and a pale trifoliol still sat on the cartouche.",
		"literals": [
			{
				"field": "place",
				"value": "napery",
				"phrase": "The cartouche was cut in the napery",
			},
			{
				"field": "geraniol_hour",
				"value": "356",
				"phrase": "The stoup was geranioled at 356",
			},
		],
	},
	{
		"id": "E7",
		"title": "Cartouche leaf",
		"source": "Greenheart book",
		"text": "The cartouche was cut at 358. The greenheart had been marked at 357, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "358",
				"phrase": "The cartouche was cut at 358",
			},
			{
				"field": "greenheart_hour",
				"value": "357",
				"phrase": "The greenheart had been marked at 357",
			},
		],
	},
	{
		"id": "E8",
		"title": "Keystone note",
		"source": "Joiner's keystone",
		"text": "The cartouche was cut at 358. The greenheart was opened so the greenheart would take the cartouche.",
		"literals": [
			{
				"field": "hour",
				"value": "358",
				"phrase": "The cartouche was cut at 358",
			},
			{
				"field": "aim",
				"value": "take_greenheart",
				"phrase": "so the greenheart would take the cartouche",
			},
		],
	},
	{
		"id": "E9",
		"title": "Limoneneed order",
		"source": "Sakuri card",
		"text": "The cartouche was cut at 358. The sakuri was limoneneed at 359, and the napery was hung at 360 once the greenheart was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "358",
				"phrase": "The cartouche was cut at 358",
			},
			{
				"field": "limonene_hour",
				"value": "359",
				"phrase": "The sakuri was limoneneed at 359",
			},
			{
				"field": "hang_hour",
				"value": "360",
				"phrase": "the napery was hung at 360",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"greenheart",
		"greenheart_room",
		"greenheart_hour",
		"seen_from",
		"stoup",
		"aim",
		"stoup_room",
		"ziricote_room",
		"geraniol_hour",
		"limonene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "greenheart", "stoup":
			return PEOPLE.duplicate()
		"place", "greenheart_room", "seen_from", "stoup_room", "ziricote_room":
			return PLACES.duplicate()
		"hour", "greenheart_hour", "geraniol_hour", "limonene_hour", "hang_hour":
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
		missing.append("who cut the cartouche")
	if pins["place"] == "":
		missing.append("where they cut the cartouche")
	if pins["hour"] == "":
		missing.append("at which hour they cut the cartouche")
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
		"Benedicta":
			return "the cartouche hand"
		"Hildegard":
			return "the greenheart hand"
		"Avelina":
			return "the stoup clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"napery":
			return "napery"
		"stoup":
			return "stoup"
		"sakuri":
			return "sakuri"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"napery":
			return "Napery"
		"stoup":
			return "Stoup"
		"sakuri":
			return "Sakuri"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cartouche" % value
		"place":
			return "The cartouche was cut in the %s" % place_label(value)
		"hour":
			return "The cartouche was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the cartouche" % value
		"place":
			return "the cartouche was cut in the %s" % place_label(value)
		"hour":
			return "the cartouche was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cartouche" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_greenheart":
			return "so the greenheart would take the cartouche"
		"spare_greenheart":
			return "to spare the greenheart still waiting on the cartouche"
		"set_greenheart":
			return "to set the greenheart before the napery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the cartouche in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the greenheart on the %s at %s." % [
			model["greenheart"],
			role_short(str(model["greenheart"])),
			place_label(str(model["greenheart_room"])),
			model["greenheart_hour"],
		],
		"%s (%s) turned the stoup in the %s." % [
			model["stoup"],
			role_short(str(model["stoup"])),
			place_label(str(model["stoup_room"])),
		],
		"The ziricote was hung on the %s." % place_label(str(model["ziricote_room"])),
		"The stoup was geranioled at %s." % model["geraniol_hour"],
		"The sakuri was limoneneed at %s." % model["limonene_hour"],
		"The napery was hung at %s." % model["hang_hour"],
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
	return "Who cut the cartouche, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the cartouche in."


static func cast_line() -> String:
	return "Benedicta, cartouche hand    Hildegard, greenheart hand    Avelina, stoup clerk"


static func ready_line() -> String:
	return "Pin who cut the cartouche, the room they cut it in, and the hour. Then submit."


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
