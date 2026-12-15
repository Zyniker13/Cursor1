extends RefCounted

# The saltire.
#
# The player pins three facts about the cutting: who, the room the saltire was
# cut in, and the hour. The timeline also records who marked the mukali, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the lucarne, where that turn was made, why the saltire was cut, where
# the imburia was hung, when the lucarne was cedranoled, when the kanabo was clovenoled, and
# when the reclusory was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The saltire"
const FILE_CODE := "CW-109"
const BLURB := "The saltire left its peg at the joiner's lashing. Name who cut the saltire, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Vitalis", "Aiulf", "Hacon"]
const PLACES: Array[String] = ["reclusory", "lucarne", "kanabo"]
const HOURS: Array[String] = ["486", "487", "488", "489", "490"]
const AIMS: Array[String] = ["take_mukali", "spare_mukali", "set_mukali"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Mukali chit",
		"source": "Aiulf, mukali hand",
		"text": "Vitalis cut the saltire. Aiulf had marked the mukali, and a pale gardenin still clung to the saltire.",
		"literals": [
			{
				"field": "taker",
				"value": "Vitalis",
				"phrase": "Vitalis cut the saltire",
			},
			{
				"field": "mukali",
				"value": "Aiulf",
				"phrase": "Aiulf had marked the mukali",
			},
		],
	},
	{
		"id": "E2",
		"title": "Nevadensin sight",
		"source": "Lucarne nevadensin",
		"text": "Vitalis cut the saltire. The saltireing was seen from the lucarne, beside the open mukali.",
		"literals": [
			{
				"field": "taker",
				"value": "Vitalis",
				"phrase": "Vitalis cut the saltire",
			},
			{
				"field": "seen_from",
				"value": "lucarne",
				"phrase": "The saltireing was seen from the lucarne",
			},
		],
	},
	{
		"id": "E3",
		"title": "Imburia bill",
		"source": "Kanabo nose",
		"text": "Vitalis cut the saltire. With the mukali true, the imburia was hung on the kanabo.",
		"literals": [
			{
				"field": "taker",
				"value": "Vitalis",
				"phrase": "Vitalis cut the saltire",
			},
			{
				"field": "imburia_room",
				"value": "kanabo",
				"phrase": "the imburia was hung on the kanabo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Sinensetin slate",
		"source": "Reclusory sinensetin",
		"text": "The saltire was cut in the reclusory. A fresh sinensetin shows the mukali had been marked on the kanabo.",
		"literals": [
			{
				"field": "place",
				"value": "reclusory",
				"phrase": "The saltire was cut in the reclusory",
			},
			{
				"field": "mukali_room",
				"value": "kanabo",
				"phrase": "the mukali had been marked on the kanabo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Lucarne card",
		"source": "Hacon, lucarne clerk",
		"text": "The saltire was cut in the reclusory. Hacon turned the lucarne in the reclusory once the mukali was offered.",
		"literals": [
			{
				"field": "place",
				"value": "reclusory",
				"phrase": "The saltire was cut in the reclusory",
			},
			{
				"field": "lucarne",
				"value": "Hacon",
				"phrase": "Hacon turned the lucarne",
			},
			{
				"field": "lucarne_room",
				"value": "reclusory",
				"phrase": "turned the lucarne in the reclusory",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cedranoled slip",
		"source": "Lucarne tote",
		"text": "The saltire was cut in the reclusory. The lucarne was cedranoled at 486, and a pale xanthomicrol still sat on the saltire.",
		"literals": [
			{
				"field": "place",
				"value": "reclusory",
				"phrase": "The saltire was cut in the reclusory",
			},
			{
				"field": "cedranol_hour",
				"value": "486",
				"phrase": "The lucarne was cedranoled at 486",
			},
		],
	},
	{
		"id": "E7",
		"title": "Saltire leaf",
		"source": "Mukali book",
		"text": "The saltire was cut at 488. The mukali had been marked at 487, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "488",
				"phrase": "The saltire was cut at 488",
			},
			{
				"field": "mukali_hour",
				"value": "487",
				"phrase": "The mukali had been marked at 487",
			},
		],
	},
	{
		"id": "E8",
		"title": "Lashing note",
		"source": "Joiner's lashing",
		"text": "The saltire was cut at 488. The mukali was opened so the mukali would take the saltire.",
		"literals": [
			{
				"field": "hour",
				"value": "488",
				"phrase": "The saltire was cut at 488",
			},
			{
				"field": "aim",
				"value": "take_mukali",
				"phrase": "so the mukali would take the saltire",
			},
		],
	},
	{
		"id": "E9",
		"title": "Clovenoled order",
		"source": "Kanabo card",
		"text": "The saltire was cut at 488. The kanabo was clovenoled at 489, and the reclusory was hung at 490 once the mukali was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "488",
				"phrase": "The saltire was cut at 488",
			},
			{
				"field": "clovenol_hour",
				"value": "489",
				"phrase": "The kanabo was clovenoled at 489",
			},
			{
				"field": "hang_hour",
				"value": "490",
				"phrase": "the reclusory was hung at 490",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"mukali",
		"mukali_room",
		"mukali_hour",
		"seen_from",
		"lucarne",
		"aim",
		"lucarne_room",
		"imburia_room",
		"cedranol_hour",
		"clovenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "mukali", "lucarne":
			return PEOPLE.duplicate()
		"place", "mukali_room", "seen_from", "lucarne_room", "imburia_room":
			return PLACES.duplicate()
		"hour", "mukali_hour", "cedranol_hour", "clovenol_hour", "hang_hour":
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
		missing.append("who cut the saltire")
	if pins["place"] == "":
		missing.append("where they cut the saltire")
	if pins["hour"] == "":
		missing.append("at which hour they cut the saltire")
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
		"Vitalis":
			return "the saltire hand"
		"Aiulf":
			return "the mukali hand"
		"Hacon":
			return "the lucarne clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"reclusory":
			return "reclusory"
		"lucarne":
			return "lucarne"
		"kanabo":
			return "kanabo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"reclusory":
			return "Reclusory"
		"lucarne":
			return "Lucarne"
		"kanabo":
			return "Kanabo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the saltire" % value
		"place":
			return "The saltire was cut in the %s" % place_label(value)
		"hour":
			return "The saltire was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the saltire" % value
		"place":
			return "the saltire was cut in the %s" % place_label(value)
		"hour":
			return "the saltire was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the saltire" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_mukali":
			return "so the mukali would take the saltire"
		"spare_mukali":
			return "to spare the mukali still waiting on the saltire"
		"set_mukali":
			return "to set the mukali before the reclusory was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the saltire in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the mukali on the %s at %s." % [
			model["mukali"],
			role_short(str(model["mukali"])),
			place_label(str(model["mukali_room"])),
			model["mukali_hour"],
		],
		"%s (%s) turned the lucarne in the %s." % [
			model["lucarne"],
			role_short(str(model["lucarne"])),
			place_label(str(model["lucarne_room"])),
		],
		"The imburia was hung on the %s." % place_label(str(model["imburia_room"])),
		"The lucarne was cedranoled at %s." % model["cedranol_hour"],
		"The kanabo was clovenoled at %s." % model["clovenol_hour"],
		"The reclusory was hung at %s." % model["hang_hour"],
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
	return "Who cut the saltire, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the saltire in."


static func cast_line() -> String:
	return "Vitalis, saltire hand    Aiulf, mukali hand    Hacon, lucarne clerk"


static func ready_line() -> String:
	return "Pin who cut the saltire, the room they cut it in, and the hour. Then submit."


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
