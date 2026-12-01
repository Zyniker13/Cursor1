extends RefCounted

# The foilwork.
#
# The player pins three facts about the cutting: who, the room the foilwork was
# cut in, and the hour. The timeline also records who marked the azobe, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the spire, where that turn was made, why the foilwork was cut, where
# the paurosa was hung, when the spire was guaioled, when the keshi was elemoled, and
# when the frater was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The foilwork"
const FILE_CODE := "CW-93"
const BLURB := "The foilwork left its peg at the joiner's bilge. Name who cut the foilwork, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Edgar", "Harold", "Morcar"]
const PLACES: Array[String] = ["frater", "spire", "keshi"]
const HOURS: Array[String] = ["406", "407", "408", "409", "410"]
const AIMS: Array[String] = ["take_azobe", "spare_azobe", "set_azobe"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Azobe chit",
		"source": "Harold, azobe hand",
		"text": "Edgar cut the foilwork. Harold had marked the azobe, and a pale meranzin still clung to the foilwork.",
		"literals": [
			{
				"field": "taker",
				"value": "Edgar",
				"phrase": "Edgar cut the foilwork",
			},
			{
				"field": "azobe",
				"value": "Harold",
				"phrase": "Harold had marked the azobe",
			},
		],
	},
	{
		"id": "E2",
		"title": "Osthol sight",
		"source": "Spire osthol",
		"text": "Edgar cut the foilwork. The foilworking was seen from the spire, beside the open azobe.",
		"literals": [
			{
				"field": "taker",
				"value": "Edgar",
				"phrase": "Edgar cut the foilwork",
			},
			{
				"field": "seen_from",
				"value": "spire",
				"phrase": "The foilworking was seen from the spire",
			},
		],
	},
	{
		"id": "E3",
		"title": "Paurosa bill",
		"source": "Keshi nose",
		"text": "Edgar cut the foilwork. With the azobe true, the paurosa was hung on the keshi.",
		"literals": [
			{
				"field": "taker",
				"value": "Edgar",
				"phrase": "Edgar cut the foilwork",
			},
			{
				"field": "paurosa_room",
				"value": "keshi",
				"phrase": "the paurosa was hung on the keshi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Notopterol slate",
		"source": "Frater notopterol",
		"text": "The foilwork was cut in the frater. A fresh notopterol shows the azobe had been marked on the keshi.",
		"literals": [
			{
				"field": "place",
				"value": "frater",
				"phrase": "The foilwork was cut in the frater",
			},
			{
				"field": "azobe_room",
				"value": "keshi",
				"phrase": "the azobe had been marked on the keshi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Spire card",
		"source": "Morcar, spire clerk",
		"text": "The foilwork was cut in the frater. Morcar turned the spire in the frater once the azobe was offered.",
		"literals": [
			{
				"field": "place",
				"value": "frater",
				"phrase": "The foilwork was cut in the frater",
			},
			{
				"field": "spire",
				"value": "Morcar",
				"phrase": "Morcar turned the spire",
			},
			{
				"field": "spire_room",
				"value": "frater",
				"phrase": "turned the spire in the frater",
			},
		],
	},
	{
		"id": "E6",
		"title": "Guaioled slip",
		"source": "Spire tote",
		"text": "The foilwork was cut in the frater. The spire was guaioled at 406, and a pale heraclenol still sat on the foilwork.",
		"literals": [
			{
				"field": "place",
				"value": "frater",
				"phrase": "The foilwork was cut in the frater",
			},
			{
				"field": "guaiol_hour",
				"value": "406",
				"phrase": "The spire was guaioled at 406",
			},
		],
	},
	{
		"id": "E7",
		"title": "Foilwork leaf",
		"source": "Azobe book",
		"text": "The foilwork was cut at 408. The azobe had been marked at 407, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "408",
				"phrase": "The foilwork was cut at 408",
			},
			{
				"field": "azobe_hour",
				"value": "407",
				"phrase": "The azobe had been marked at 407",
			},
		],
	},
	{
		"id": "E8",
		"title": "Bilge note",
		"source": "Joiner's bilge",
		"text": "The foilwork was cut at 408. The azobe was opened so the azobe would take the foilwork.",
		"literals": [
			{
				"field": "hour",
				"value": "408",
				"phrase": "The foilwork was cut at 408",
			},
			{
				"field": "aim",
				"value": "take_azobe",
				"phrase": "so the azobe would take the foilwork",
			},
		],
	},
	{
		"id": "E9",
		"title": "Elemoled order",
		"source": "Keshi card",
		"text": "The foilwork was cut at 408. The keshi was elemoled at 409, and the frater was hung at 410 once the azobe was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "408",
				"phrase": "The foilwork was cut at 408",
			},
			{
				"field": "elemol_hour",
				"value": "409",
				"phrase": "The keshi was elemoled at 409",
			},
			{
				"field": "hang_hour",
				"value": "410",
				"phrase": "the frater was hung at 410",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"azobe",
		"azobe_room",
		"azobe_hour",
		"seen_from",
		"spire",
		"aim",
		"spire_room",
		"paurosa_room",
		"guaiol_hour",
		"elemol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "azobe", "spire":
			return PEOPLE.duplicate()
		"place", "azobe_room", "seen_from", "spire_room", "paurosa_room":
			return PLACES.duplicate()
		"hour", "azobe_hour", "guaiol_hour", "elemol_hour", "hang_hour":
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
		missing.append("who cut the foilwork")
	if pins["place"] == "":
		missing.append("where they cut the foilwork")
	if pins["hour"] == "":
		missing.append("at which hour they cut the foilwork")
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
		"Edgar":
			return "the foilwork hand"
		"Harold":
			return "the azobe hand"
		"Morcar":
			return "the spire clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"frater":
			return "frater"
		"spire":
			return "spire"
		"keshi":
			return "keshi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"frater":
			return "Frater"
		"spire":
			return "Spire"
		"keshi":
			return "Keshi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the foilwork" % value
		"place":
			return "The foilwork was cut in the %s" % place_label(value)
		"hour":
			return "The foilwork was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the foilwork" % value
		"place":
			return "the foilwork was cut in the %s" % place_label(value)
		"hour":
			return "the foilwork was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the foilwork" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_azobe":
			return "so the azobe would take the foilwork"
		"spare_azobe":
			return "to spare the azobe still waiting on the foilwork"
		"set_azobe":
			return "to set the azobe before the frater was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the foilwork in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the azobe on the %s at %s." % [
			model["azobe"],
			role_short(str(model["azobe"])),
			place_label(str(model["azobe_room"])),
			model["azobe_hour"],
		],
		"%s (%s) turned the spire in the %s." % [
			model["spire"],
			role_short(str(model["spire"])),
			place_label(str(model["spire_room"])),
		],
		"The paurosa was hung on the %s." % place_label(str(model["paurosa_room"])),
		"The spire was guaioled at %s." % model["guaiol_hour"],
		"The keshi was elemoled at %s." % model["elemol_hour"],
		"The frater was hung at %s." % model["hang_hour"],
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
	return "Who cut the foilwork, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the foilwork in."


static func cast_line() -> String:
	return "Edgar, foilwork hand    Harold, azobe hand    Morcar, spire clerk"


static func ready_line() -> String:
	return "Pin who cut the foilwork, the room they cut it in, and the hour. Then submit."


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
