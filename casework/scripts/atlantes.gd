extends RefCounted

# The atlantes.
#
# The player pins three facts about the cutting: who, the room the atlantes was
# cut in, and the hour. The timeline also records who marked the antiaria, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the bellcote, where that turn was made, why the atlantes was cut, where
# the ceiba was hung, when the bellcote was croweacined, when the tekko was carpacined, and
# when the pentice was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The atlantes"
const FILE_CODE := "CW-119"
const BLURB := "The atlantes left its peg at the joiner's worming. Name who cut the atlantes, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Serlo", "Wace", "Yves"]
const PLACES: Array[String] = ["pentice", "bellcote", "tekko"]
const HOURS: Array[String] = ["536", "537", "538", "539", "540"]
const AIMS: Array[String] = ["take_antiaria", "spare_antiaria", "set_antiaria"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Antiaria chit",
		"source": "Wace, antiaria hand",
		"text": "Serlo cut the atlantes. Wace had marked the antiaria, and a pale munetone still clung to the atlantes.",
		"literals": [
			{
				"field": "taker",
				"value": "Serlo",
				"phrase": "Serlo cut the atlantes",
			},
			{
				"field": "antiaria",
				"value": "Wace",
				"phrase": "Wace had marked the antiaria",
			},
		],
	},
	{
		"id": "E2",
		"title": "Caviunin sight",
		"source": "Bellcote caviunin",
		"text": "Serlo cut the atlantes. The atlantesing was seen from the bellcote, beside the open antiaria.",
		"literals": [
			{
				"field": "taker",
				"value": "Serlo",
				"phrase": "Serlo cut the atlantes",
			},
			{
				"field": "seen_from",
				"value": "bellcote",
				"phrase": "The atlantesing was seen from the bellcote",
			},
		],
	},
	{
		"id": "E3",
		"title": "Ceiba bill",
		"source": "Tekko nose",
		"text": "Serlo cut the atlantes. With the antiaria true, the ceiba was hung on the tekko.",
		"literals": [
			{
				"field": "taker",
				"value": "Serlo",
				"phrase": "Serlo cut the atlantes",
			},
			{
				"field": "ceiba_room",
				"value": "tekko",
				"phrase": "the ceiba was hung on the tekko",
			},
		],
	},
	{
		"id": "E4",
		"title": "Aurantinidin slate",
		"source": "Pentice aurantinidin",
		"text": "The atlantes was cut in the pentice. A fresh aurantinidin shows the antiaria had been marked on the tekko.",
		"literals": [
			{
				"field": "place",
				"value": "pentice",
				"phrase": "The atlantes was cut in the pentice",
			},
			{
				"field": "antiaria_room",
				"value": "tekko",
				"phrase": "the antiaria had been marked on the tekko",
			},
		],
	},
	{
		"id": "E5",
		"title": "Bellcote card",
		"source": "Yves, bellcote clerk",
		"text": "The atlantes was cut in the pentice. Yves turned the bellcote in the pentice once the antiaria was offered.",
		"literals": [
			{
				"field": "place",
				"value": "pentice",
				"phrase": "The atlantes was cut in the pentice",
			},
			{
				"field": "bellcote",
				"value": "Yves",
				"phrase": "Yves turned the bellcote",
			},
			{
				"field": "bellcote_room",
				"value": "pentice",
				"phrase": "turned the bellcote in the pentice",
			},
		],
	},
	{
		"id": "E6",
		"title": "Croweacined slip",
		"source": "Bellcote tote",
		"text": "The atlantes was cut in the pentice. The bellcote was croweacined at 536, and a pale tlatlancuayin still sat on the atlantes.",
		"literals": [
			{
				"field": "place",
				"value": "pentice",
				"phrase": "The atlantes was cut in the pentice",
			},
			{
				"field": "croweacin_hour",
				"value": "536",
				"phrase": "The bellcote was croweacined at 536",
			},
		],
	},
	{
		"id": "E7",
		"title": "Atlantes leaf",
		"source": "Antiaria book",
		"text": "The atlantes was cut at 538. The antiaria had been marked at 537, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "538",
				"phrase": "The atlantes was cut at 538",
			},
			{
				"field": "antiaria_hour",
				"value": "537",
				"phrase": "The antiaria had been marked at 537",
			},
		],
	},
	{
		"id": "E8",
		"title": "Worming note",
		"source": "Joiner's worming",
		"text": "The atlantes was cut at 538. The antiaria was opened so the antiaria would take the atlantes.",
		"literals": [
			{
				"field": "hour",
				"value": "538",
				"phrase": "The atlantes was cut at 538",
			},
			{
				"field": "aim",
				"value": "take_antiaria",
				"phrase": "so the antiaria would take the atlantes",
			},
		],
	},
	{
		"id": "E9",
		"title": "Carpacined order",
		"source": "Tekko card",
		"text": "The atlantes was cut at 538. The tekko was carpacined at 539, and the pentice was hung at 540 once the antiaria was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "538",
				"phrase": "The atlantes was cut at 538",
			},
			{
				"field": "carpacin_hour",
				"value": "539",
				"phrase": "The tekko was carpacined at 539",
			},
			{
				"field": "hang_hour",
				"value": "540",
				"phrase": "the pentice was hung at 540",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"antiaria",
		"antiaria_room",
		"antiaria_hour",
		"seen_from",
		"bellcote",
		"aim",
		"bellcote_room",
		"ceiba_room",
		"croweacin_hour",
		"carpacin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "antiaria", "bellcote":
			return PEOPLE.duplicate()
		"place", "antiaria_room", "seen_from", "bellcote_room", "ceiba_room":
			return PLACES.duplicate()
		"hour", "antiaria_hour", "croweacin_hour", "carpacin_hour", "hang_hour":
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
		missing.append("who cut the atlantes")
	if pins["place"] == "":
		missing.append("where they cut the atlantes")
	if pins["hour"] == "":
		missing.append("at which hour they cut the atlantes")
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
		"Serlo":
			return "the atlantes hand"
		"Wace":
			return "the antiaria hand"
		"Yves":
			return "the bellcote clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"pentice":
			return "pentice"
		"bellcote":
			return "bellcote"
		"tekko":
			return "tekko"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"pentice":
			return "Pentice"
		"bellcote":
			return "Bellcote"
		"tekko":
			return "Tekko"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the atlantes" % value
		"place":
			return "The atlantes was cut in the %s" % place_label(value)
		"hour":
			return "The atlantes was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the atlantes" % value
		"place":
			return "the atlantes was cut in the %s" % place_label(value)
		"hour":
			return "the atlantes was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the atlantes" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_antiaria":
			return "so the antiaria would take the atlantes"
		"spare_antiaria":
			return "to spare the antiaria still waiting on the atlantes"
		"set_antiaria":
			return "to set the antiaria before the pentice was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the atlantes in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the antiaria on the %s at %s." % [
			model["antiaria"],
			role_short(str(model["antiaria"])),
			place_label(str(model["antiaria_room"])),
			model["antiaria_hour"],
		],
		"%s (%s) turned the bellcote in the %s." % [
			model["bellcote"],
			role_short(str(model["bellcote"])),
			place_label(str(model["bellcote_room"])),
		],
		"The ceiba was hung on the %s." % place_label(str(model["ceiba_room"])),
		"The bellcote was croweacined at %s." % model["croweacin_hour"],
		"The tekko was carpacined at %s." % model["carpacin_hour"],
		"The pentice was hung at %s." % model["hang_hour"],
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
	return "Who cut the atlantes, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the atlantes in."


static func cast_line() -> String:
	return "Serlo, atlantes hand    Wace, antiaria hand    Yves, bellcote clerk"


static func ready_line() -> String:
	return "Pin who cut the atlantes, the room they cut it in, and the hour. Then submit."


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
