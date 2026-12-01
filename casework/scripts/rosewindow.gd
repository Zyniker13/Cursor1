extends RefCounted

# The rosewindow.
#
# The player pins three facts about the cutting: who, the room the rosewindow was
# cut in, and the hour. The timeline also records who marked the aiele, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the bartizan, where that turn was made, why the rosewindow was cut, where
# the machiche was hung, when the bartizan was widdroled, when the tanto was khusimoled, and
# when the checker was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The rosewindow"
const FILE_CODE := "CW-103"
const BLURB := "The rosewindow left its peg at the joiner's seizing. Name who cut the rosewindow, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Hamo", "Ailred", "Ceolwulf"]
const PLACES: Array[String] = ["checker", "bartizan", "tanto"]
const HOURS: Array[String] = ["456", "457", "458", "459", "460"]
const AIMS: Array[String] = ["take_aiele", "spare_aiele", "set_aiele"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Aiele chit",
		"source": "Ailred, aiele hand",
		"text": "Hamo cut the rosewindow. Ailred had marked the aiele, and a pale felamedin still clung to the rosewindow.",
		"literals": [
			{
				"field": "taker",
				"value": "Hamo",
				"phrase": "Hamo cut the rosewindow",
			},
			{
				"field": "aiele",
				"value": "Ailred",
				"phrase": "Ailred had marked the aiele",
			},
		],
	},
	{
		"id": "E2",
		"title": "Agasyllin sight",
		"source": "Bartizan agasyllin",
		"text": "Hamo cut the rosewindow. The rosewindowing was seen from the bartizan, beside the open aiele.",
		"literals": [
			{
				"field": "taker",
				"value": "Hamo",
				"phrase": "Hamo cut the rosewindow",
			},
			{
				"field": "seen_from",
				"value": "bartizan",
				"phrase": "The rosewindowing was seen from the bartizan",
			},
		],
	},
	{
		"id": "E3",
		"title": "Machiche bill",
		"source": "Tanto nose",
		"text": "Hamo cut the rosewindow. With the aiele true, the machiche was hung on the tanto.",
		"literals": [
			{
				"field": "taker",
				"value": "Hamo",
				"phrase": "Hamo cut the rosewindow",
			},
			{
				"field": "machiche_room",
				"value": "tanto",
				"phrase": "the machiche was hung on the tanto",
			},
		],
	},
	{
		"id": "E4",
		"title": "Oroselol slate",
		"source": "Checker oroselol",
		"text": "The rosewindow was cut in the checker. A fresh oroselol shows the aiele had been marked on the tanto.",
		"literals": [
			{
				"field": "place",
				"value": "checker",
				"phrase": "The rosewindow was cut in the checker",
			},
			{
				"field": "aiele_room",
				"value": "tanto",
				"phrase": "the aiele had been marked on the tanto",
			},
		],
	},
	{
		"id": "E5",
		"title": "Bartizan card",
		"source": "Ceolwulf, bartizan clerk",
		"text": "The rosewindow was cut in the checker. Ceolwulf turned the bartizan in the checker once the aiele was offered.",
		"literals": [
			{
				"field": "place",
				"value": "checker",
				"phrase": "The rosewindow was cut in the checker",
			},
			{
				"field": "bartizan",
				"value": "Ceolwulf",
				"phrase": "Ceolwulf turned the bartizan",
			},
			{
				"field": "bartizan_room",
				"value": "checker",
				"phrase": "turned the bartizan in the checker",
			},
		],
	},
	{
		"id": "E6",
		"title": "Widdroled slip",
		"source": "Bartizan tote",
		"text": "The rosewindow was cut in the checker. The bartizan was widdroled at 456, and a pale grandivittin still sat on the rosewindow.",
		"literals": [
			{
				"field": "place",
				"value": "checker",
				"phrase": "The rosewindow was cut in the checker",
			},
			{
				"field": "widdrol_hour",
				"value": "456",
				"phrase": "The bartizan was widdroled at 456",
			},
		],
	},
	{
		"id": "E7",
		"title": "Rosewindow leaf",
		"source": "Aiele book",
		"text": "The rosewindow was cut at 458. The aiele had been marked at 457, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "458",
				"phrase": "The rosewindow was cut at 458",
			},
			{
				"field": "aiele_hour",
				"value": "457",
				"phrase": "The aiele had been marked at 457",
			},
		],
	},
	{
		"id": "E8",
		"title": "Seizing note",
		"source": "Joiner's seizing",
		"text": "The rosewindow was cut at 458. The aiele was opened so the aiele would take the rosewindow.",
		"literals": [
			{
				"field": "hour",
				"value": "458",
				"phrase": "The rosewindow was cut at 458",
			},
			{
				"field": "aim",
				"value": "take_aiele",
				"phrase": "so the aiele would take the rosewindow",
			},
		],
	},
	{
		"id": "E9",
		"title": "Khusimoled order",
		"source": "Tanto card",
		"text": "The rosewindow was cut at 458. The tanto was khusimoled at 459, and the checker was hung at 460 once the aiele was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "458",
				"phrase": "The rosewindow was cut at 458",
			},
			{
				"field": "khusimol_hour",
				"value": "459",
				"phrase": "The tanto was khusimoled at 459",
			},
			{
				"field": "hang_hour",
				"value": "460",
				"phrase": "the checker was hung at 460",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"aiele",
		"aiele_room",
		"aiele_hour",
		"seen_from",
		"bartizan",
		"aim",
		"bartizan_room",
		"machiche_room",
		"widdrol_hour",
		"khusimol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "aiele", "bartizan":
			return PEOPLE.duplicate()
		"place", "aiele_room", "seen_from", "bartizan_room", "machiche_room":
			return PLACES.duplicate()
		"hour", "aiele_hour", "widdrol_hour", "khusimol_hour", "hang_hour":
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
		missing.append("who cut the rosewindow")
	if pins["place"] == "":
		missing.append("where they cut the rosewindow")
	if pins["hour"] == "":
		missing.append("at which hour they cut the rosewindow")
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
		"Hamo":
			return "the rosewindow hand"
		"Ailred":
			return "the aiele hand"
		"Ceolwulf":
			return "the bartizan clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"checker":
			return "checker"
		"bartizan":
			return "bartizan"
		"tanto":
			return "tanto"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"checker":
			return "Checker"
		"bartizan":
			return "Bartizan"
		"tanto":
			return "Tanto"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the rosewindow" % value
		"place":
			return "The rosewindow was cut in the %s" % place_label(value)
		"hour":
			return "The rosewindow was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the rosewindow" % value
		"place":
			return "the rosewindow was cut in the %s" % place_label(value)
		"hour":
			return "the rosewindow was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the rosewindow" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_aiele":
			return "so the aiele would take the rosewindow"
		"spare_aiele":
			return "to spare the aiele still waiting on the rosewindow"
		"set_aiele":
			return "to set the aiele before the checker was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the rosewindow in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the aiele on the %s at %s." % [
			model["aiele"],
			role_short(str(model["aiele"])),
			place_label(str(model["aiele_room"])),
			model["aiele_hour"],
		],
		"%s (%s) turned the bartizan in the %s." % [
			model["bartizan"],
			role_short(str(model["bartizan"])),
			place_label(str(model["bartizan_room"])),
		],
		"The machiche was hung on the %s." % place_label(str(model["machiche_room"])),
		"The bartizan was widdroled at %s." % model["widdrol_hour"],
		"The tanto was khusimoled at %s." % model["khusimol_hour"],
		"The checker was hung at %s." % model["hang_hour"],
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
	return "Who cut the rosewindow, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the rosewindow in."


static func cast_line() -> String:
	return "Hamo, rosewindow hand    Ailred, aiele hand    Ceolwulf, bartizan clerk"


static func ready_line() -> String:
	return "Pin who cut the rosewindow, the room they cut it in, and the hour. Then submit."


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
