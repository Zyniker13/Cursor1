extends RefCounted

# The palmette.
#
# The player pins three facts about the cutting: who, the room the palmette was
# cut in, and the hour. The timeline also records who marked the avodire, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the feretory, where that turn was made, why the palmette was cut, where
# the rosewood was hung, when the feretory was kinoed, when the genno was montaned, and
# when the chandlery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The palmette"
const FILE_CODE := "CW-77"
const BLURB := "The palmette left its peg at the joiner's plug. Name who cut the palmette, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Humphrey", "Margery", "Osmund"]
const PLACES: Array[String] = ["chandlery", "feretory", "genno"]
const HOURS: Array[String] = ["326", "327", "328", "329", "330"]
const AIMS: Array[String] = ["take_avodire", "spare_avodire", "set_avodire"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Avodire chit",
		"source": "Margery, avodire hand",
		"text": "Humphrey cut the palmette. Margery had marked the avodire, and a pale tectoridin still clung to the palmette.",
		"literals": [
			{
				"field": "taker",
				"value": "Humphrey",
				"phrase": "Humphrey cut the palmette",
			},
			{
				"field": "avodire",
				"value": "Margery",
				"phrase": "Margery had marked the avodire",
			},
		],
	},
	{
		"id": "E2",
		"title": "Irigenin sight",
		"source": "Feretory irigenin",
		"text": "Humphrey cut the palmette. The palmetting was seen from the feretory, beside the open avodire.",
		"literals": [
			{
				"field": "taker",
				"value": "Humphrey",
				"phrase": "Humphrey cut the palmette",
			},
			{
				"field": "seen_from",
				"value": "feretory",
				"phrase": "The palmetting was seen from the feretory",
			},
		],
	},
	{
		"id": "E3",
		"title": "Rosewood bill",
		"source": "Genno nose",
		"text": "Humphrey cut the palmette. With the avodire true, the rosewood was hung on the genno.",
		"literals": [
			{
				"field": "taker",
				"value": "Humphrey",
				"phrase": "Humphrey cut the palmette",
			},
			{
				"field": "rosewood_room",
				"value": "genno",
				"phrase": "the rosewood was hung on the genno",
			},
		],
	},
	{
		"id": "E4",
		"title": "Texasin slate",
		"source": "Chandlery texasin",
		"text": "The palmette was cut in the chandlery. A fresh texasin shows the avodire had been marked on the genno.",
		"literals": [
			{
				"field": "place",
				"value": "chandlery",
				"phrase": "The palmette was cut in the chandlery",
			},
			{
				"field": "avodire_room",
				"value": "genno",
				"phrase": "the avodire had been marked on the genno",
			},
		],
	},
	{
		"id": "E5",
		"title": "Feretory card",
		"source": "Osmund, feretory clerk",
		"text": "The palmette was cut in the chandlery. Osmund turned the feretory in the chandlery once the avodire was offered.",
		"literals": [
			{
				"field": "place",
				"value": "chandlery",
				"phrase": "The palmette was cut in the chandlery",
			},
			{
				"field": "feretory",
				"value": "Osmund",
				"phrase": "Osmund turned the feretory",
			},
			{
				"field": "feretory_room",
				"value": "chandlery",
				"phrase": "turned the feretory in the chandlery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Kinoed slip",
		"source": "Feretory tote",
		"text": "The palmette was cut in the chandlery. The feretory was kinoed at 326, and a pale iriflogenin still sat on the palmette.",
		"literals": [
			{
				"field": "place",
				"value": "chandlery",
				"phrase": "The palmette was cut in the chandlery",
			},
			{
				"field": "kino_hour",
				"value": "326",
				"phrase": "The feretory was kinoed at 326",
			},
		],
	},
	{
		"id": "E7",
		"title": "Palmette leaf",
		"source": "Avodire book",
		"text": "The palmette was cut at 328. The avodire had been marked at 327, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "328",
				"phrase": "The palmette was cut at 328",
			},
			{
				"field": "avodire_hour",
				"value": "327",
				"phrase": "The avodire had been marked at 327",
			},
		],
	},
	{
		"id": "E8",
		"title": "Plug note",
		"source": "Joiner's plug",
		"text": "The palmette was cut at 328. The avodire was opened so the avodire would take the palmette.",
		"literals": [
			{
				"field": "hour",
				"value": "328",
				"phrase": "The palmette was cut at 328",
			},
			{
				"field": "aim",
				"value": "take_avodire",
				"phrase": "so the avodire would take the palmette",
			},
		],
	},
	{
		"id": "E9",
		"title": "Montaned order",
		"source": "Genno card",
		"text": "The palmette was cut at 328. The genno was montaned at 329, and the chandlery was hung at 330 once the avodire was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "328",
				"phrase": "The palmette was cut at 328",
			},
			{
				"field": "montan_hour",
				"value": "329",
				"phrase": "The genno was montaned at 329",
			},
			{
				"field": "hang_hour",
				"value": "330",
				"phrase": "the chandlery was hung at 330",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"avodire",
		"avodire_room",
		"avodire_hour",
		"seen_from",
		"feretory",
		"aim",
		"feretory_room",
		"rosewood_room",
		"kino_hour",
		"montan_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "avodire", "feretory":
			return PEOPLE.duplicate()
		"place", "avodire_room", "seen_from", "feretory_room", "rosewood_room":
			return PLACES.duplicate()
		"hour", "avodire_hour", "kino_hour", "montan_hour", "hang_hour":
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
		missing.append("who cut the palmette")
	if pins["place"] == "":
		missing.append("where they cut the palmette")
	if pins["hour"] == "":
		missing.append("at which hour they cut the palmette")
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
		"Humphrey":
			return "the palmette hand"
		"Margery":
			return "the avodire hand"
		"Osmund":
			return "the feretory clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"chandlery":
			return "chandlery"
		"feretory":
			return "feretory"
		"genno":
			return "genno"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"chandlery":
			return "Chandlery"
		"feretory":
			return "Feretory"
		"genno":
			return "Genno"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the palmette" % value
		"place":
			return "The palmette was cut in the %s" % place_label(value)
		"hour":
			return "The palmette was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the palmette" % value
		"place":
			return "the palmette was cut in the %s" % place_label(value)
		"hour":
			return "the palmette was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the palmette" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_avodire":
			return "so the avodire would take the palmette"
		"spare_avodire":
			return "to spare the avodire still waiting on the palmette"
		"set_avodire":
			return "to set the avodire before the chandlery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the palmette in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the avodire on the %s at %s." % [
			model["avodire"],
			role_short(str(model["avodire"])),
			place_label(str(model["avodire_room"])),
			model["avodire_hour"],
		],
		"%s (%s) turned the feretory in the %s." % [
			model["feretory"],
			role_short(str(model["feretory"])),
			place_label(str(model["feretory_room"])),
		],
		"The rosewood was hung on the %s." % place_label(str(model["rosewood_room"])),
		"The feretory was kinoed at %s." % model["kino_hour"],
		"The genno was montaned at %s." % model["montan_hour"],
		"The chandlery was hung at %s." % model["hang_hour"],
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
	return "Who cut the palmette, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the palmette in."


static func cast_line() -> String:
	return "Humphrey, palmette hand    Margery, avodire hand    Osmund, feretory clerk"


static func ready_line() -> String:
	return "Pin who cut the palmette, the room they cut it in, and the hour. Then submit."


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
