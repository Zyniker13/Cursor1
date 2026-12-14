extends RefCounted

# The bretas.
#
# The player pins three facts about the cutting: who, the room the bretas was
# cut in, and the hour. The timeline also records who marked the aroeira, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the epistyle, where that turn was made, why the bretas was cut, where
# the balau was hung, when the epistyle was silphineneed, when the jedburgh was modhepheneed, and
# when the andron was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The bretas"
const FILE_CODE := "CW-136"
const BLURB := "The bretas left its peg at the joiner's nettles. Name who cut the bretas, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Erinald", "Adam", "Arnold"]
const PLACES: Array[String] = ["andron", "epistyle", "jedburgh"]
const HOURS: Array[String] = ["621", "622", "623", "624", "625"]
const AIMS: Array[String] = ["take_aroeira", "spare_aroeira", "set_aroeira"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Aroeira chit",
		"source": "Adam, aroeira hand",
		"text": "Erinald cut the bretas. Adam had marked the aroeira, and a pale alloxanthin still clung to the bretas.",
		"literals": [
			{
				"field": "taker",
				"value": "Erinald",
				"phrase": "Erinald cut the bretas",
			},
			{
				"field": "aroeira",
				"value": "Adam",
				"phrase": "Adam had marked the aroeira",
			},
		],
	},
	{
		"id": "E2",
		"title": "Myxoxanthophyll sight",
		"source": "Epistyle myxoxanthophyll",
		"text": "Erinald cut the bretas. The bretasing was seen from the epistyle, beside the open aroeira.",
		"literals": [
			{
				"field": "taker",
				"value": "Erinald",
				"phrase": "Erinald cut the bretas",
			},
			{
				"field": "seen_from",
				"value": "epistyle",
				"phrase": "The bretasing was seen from the epistyle",
			},
		],
	},
	{
		"id": "E3",
		"title": "Balau bill",
		"source": "Jedburgh nose",
		"text": "Erinald cut the bretas. With the aroeira true, the balau was hung on the jedburgh.",
		"literals": [
			{
				"field": "taker",
				"value": "Erinald",
				"phrase": "Erinald cut the bretas",
			},
			{
				"field": "balau_room",
				"value": "jedburgh",
				"phrase": "the balau was hung on the jedburgh",
			},
		],
	},
	{
		"id": "E4",
		"title": "Siphonein slate",
		"source": "Andron siphonein",
		"text": "The bretas was cut in the andron. A fresh siphonein shows the aroeira had been marked on the jedburgh.",
		"literals": [
			{
				"field": "place",
				"value": "andron",
				"phrase": "The bretas was cut in the andron",
			},
			{
				"field": "aroeira_room",
				"value": "jedburgh",
				"phrase": "the aroeira had been marked on the jedburgh",
			},
		],
	},
	{
		"id": "E5",
		"title": "Epistyle card",
		"source": "Arnold, epistyle clerk",
		"text": "The bretas was cut in the andron. Arnold turned the epistyle in the andron once the aroeira was offered.",
		"literals": [
			{
				"field": "place",
				"value": "andron",
				"phrase": "The bretas was cut in the andron",
			},
			{
				"field": "epistyle",
				"value": "Arnold",
				"phrase": "Arnold turned the epistyle",
			},
			{
				"field": "epistyle_room",
				"value": "andron",
				"phrase": "turned the epistyle in the andron",
			},
		],
	},
	{
		"id": "E6",
		"title": "Silphineneed slip",
		"source": "Epistyle tote",
		"text": "The bretas was cut in the andron. The epistyle was silphineneed at 621, and a pale oscillaxanthin still sat on the bretas.",
		"literals": [
			{
				"field": "place",
				"value": "andron",
				"phrase": "The bretas was cut in the andron",
			},
			{
				"field": "silphinene_hour",
				"value": "621",
				"phrase": "The epistyle was silphineneed at 621",
			},
		],
	},
	{
		"id": "E7",
		"title": "Bretas leaf",
		"source": "Aroeira book",
		"text": "The bretas was cut at 623. The aroeira had been marked at 622, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "623",
				"phrase": "The bretas was cut at 623",
			},
			{
				"field": "aroeira_hour",
				"value": "622",
				"phrase": "The aroeira had been marked at 622",
			},
		],
	},
	{
		"id": "E8",
		"title": "Nettles note",
		"source": "Joiner's nettles",
		"text": "The bretas was cut at 623. The aroeira was opened so the aroeira would take the bretas.",
		"literals": [
			{
				"field": "hour",
				"value": "623",
				"phrase": "The bretas was cut at 623",
			},
			{
				"field": "aim",
				"value": "take_aroeira",
				"phrase": "so the aroeira would take the bretas",
			},
		],
	},
	{
		"id": "E9",
		"title": "Modhepheneed order",
		"source": "Jedburgh card",
		"text": "The bretas was cut at 623. The jedburgh was modhepheneed at 624, and the andron was hung at 625 once the aroeira was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "623",
				"phrase": "The bretas was cut at 623",
			},
			{
				"field": "modhephene_hour",
				"value": "624",
				"phrase": "The jedburgh was modhepheneed at 624",
			},
			{
				"field": "hang_hour",
				"value": "625",
				"phrase": "the andron was hung at 625",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"aroeira",
		"aroeira_room",
		"aroeira_hour",
		"seen_from",
		"epistyle",
		"aim",
		"epistyle_room",
		"balau_room",
		"silphinene_hour",
		"modhephene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "aroeira", "epistyle":
			return PEOPLE.duplicate()
		"place", "aroeira_room", "seen_from", "epistyle_room", "balau_room":
			return PLACES.duplicate()
		"hour", "aroeira_hour", "silphinene_hour", "modhephene_hour", "hang_hour":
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
		missing.append("who cut the bretas")
	if pins["place"] == "":
		missing.append("where they cut the bretas")
	if pins["hour"] == "":
		missing.append("at which hour they cut the bretas")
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
		"Erinald":
			return "the bretas hand"
		"Adam":
			return "the aroeira hand"
		"Arnold":
			return "the epistyle clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"andron":
			return "andron"
		"epistyle":
			return "epistyle"
		"jedburgh":
			return "jedburgh"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"andron":
			return "Andron"
		"epistyle":
			return "Epistyle"
		"jedburgh":
			return "Jedburgh"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the bretas" % value
		"place":
			return "The bretas was cut in the %s" % place_label(value)
		"hour":
			return "The bretas was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the bretas" % value
		"place":
			return "the bretas was cut in the %s" % place_label(value)
		"hour":
			return "the bretas was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the bretas" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_aroeira":
			return "so the aroeira would take the bretas"
		"spare_aroeira":
			return "to spare the aroeira still waiting on the bretas"
		"set_aroeira":
			return "to set the aroeira before the andron was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the bretas in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the aroeira on the %s at %s." % [
			model["aroeira"],
			role_short(str(model["aroeira"])),
			place_label(str(model["aroeira_room"])),
			model["aroeira_hour"],
		],
		"%s (%s) turned the epistyle in the %s." % [
			model["epistyle"],
			role_short(str(model["epistyle"])),
			place_label(str(model["epistyle_room"])),
		],
		"The balau was hung on the %s." % place_label(str(model["balau_room"])),
		"The epistyle was silphineneed at %s." % model["silphinene_hour"],
		"The jedburgh was modhepheneed at %s." % model["modhephene_hour"],
		"The andron was hung at %s." % model["hang_hour"],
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
	return "Who cut the bretas, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the bretas in."


static func cast_line() -> String:
	return "Erinald, bretas hand    Adam, aroeira hand    Arnold, epistyle clerk"


static func ready_line() -> String:
	return "Pin who cut the bretas, the room they cut it in, and the hour. Then submit."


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
