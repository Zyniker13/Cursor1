extends RefCounted

# The korai.
#
# The player pins three facts about the cutting: who, the room the korai was
# cut in, and the hour. The timeline also records who marked the messmate, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the battlement, where that turn was made, why the korai was cut, where
# the stringybark was hung, when the battlement was africanoled, when the chigiriki was dactyloled, and
# when the prostas was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The korai"
const FILE_CODE := "CW-161"
const BLURB := "The korai left its peg at the joiner's grummet. Name who cut the korai, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wulfled", "Sigeferth", "Ealdgyth"]
const PLACES: Array[String] = ["prostas", "battlement", "chigiriki"]
const HOURS: Array[String] = ["746", "747", "748", "749", "750"]
const AIMS: Array[String] = ["take_messmate", "spare_messmate", "set_messmate"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Messmate chit",
		"source": "Sigeferth, messmate hand",
		"text": "Wulfled cut the korai. Sigeferth had marked the messmate, and a pale torosachrysone still clung to the korai.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfled",
				"phrase": "Wulfled cut the korai",
			},
			{
				"field": "messmate",
				"value": "Sigeferth",
				"phrase": "Sigeferth had marked the messmate",
			},
		],
	},
	{
		"id": "E2",
		"title": "Citreorosein sight",
		"source": "Battlement citreorosein",
		"text": "Wulfled cut the korai. The koraiing was seen from the battlement, beside the open messmate.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfled",
				"phrase": "Wulfled cut the korai",
			},
			{
				"field": "seen_from",
				"value": "battlement",
				"phrase": "The koraiing was seen from the battlement",
			},
		],
	},
	{
		"id": "E3",
		"title": "Stringybark bill",
		"source": "Chigiriki nose",
		"text": "Wulfled cut the korai. With the messmate true, the stringybark was hung on the chigiriki.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfled",
				"phrase": "Wulfled cut the korai",
			},
			{
				"field": "stringybark_room",
				"value": "chigiriki",
				"phrase": "the stringybark was hung on the chigiriki",
			},
		],
	},
	{
		"id": "E4",
		"title": "Viocristin slate",
		"source": "Prostas viocristin",
		"text": "The korai was cut in the prostas. A fresh viocristin shows the messmate had been marked on the chigiriki.",
		"literals": [
			{
				"field": "place",
				"value": "prostas",
				"phrase": "The korai was cut in the prostas",
			},
			{
				"field": "messmate_room",
				"value": "chigiriki",
				"phrase": "the messmate had been marked on the chigiriki",
			},
		],
	},
	{
		"id": "E5",
		"title": "Battlement card",
		"source": "Ealdgyth, battlement clerk",
		"text": "The korai was cut in the prostas. Ealdgyth turned the battlement in the prostas once the messmate was offered.",
		"literals": [
			{
				"field": "place",
				"value": "prostas",
				"phrase": "The korai was cut in the prostas",
			},
			{
				"field": "battlement",
				"value": "Ealdgyth",
				"phrase": "Ealdgyth turned the battlement",
			},
			{
				"field": "battlement_room",
				"value": "prostas",
				"phrase": "turned the battlement in the prostas",
			},
		],
	},
	{
		"id": "E6",
		"title": "Africanoled slip",
		"source": "Battlement tote",
		"text": "The korai was cut in the prostas. The battlement was africanoled at 746, and a pale rubrocristin still sat on the korai.",
		"literals": [
			{
				"field": "place",
				"value": "prostas",
				"phrase": "The korai was cut in the prostas",
			},
			{
				"field": "africanol_hour",
				"value": "746",
				"phrase": "The battlement was africanoled at 746",
			},
		],
	},
	{
		"id": "E7",
		"title": "Korai leaf",
		"source": "Messmate book",
		"text": "The korai was cut at 748. The messmate had been marked at 747, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "748",
				"phrase": "The korai was cut at 748",
			},
			{
				"field": "messmate_hour",
				"value": "747",
				"phrase": "The messmate had been marked at 747",
			},
		],
	},
	{
		"id": "E8",
		"title": "Grummet note",
		"source": "Joiner's grummet",
		"text": "The korai was cut at 748. The messmate was opened so the messmate would take the korai.",
		"literals": [
			{
				"field": "hour",
				"value": "748",
				"phrase": "The korai was cut at 748",
			},
			{
				"field": "aim",
				"value": "take_messmate",
				"phrase": "so the messmate would take the korai",
			},
		],
	},
	{
		"id": "E9",
		"title": "Dactyloled order",
		"source": "Chigiriki card",
		"text": "The korai was cut at 748. The chigiriki was dactyloled at 749, and the prostas was hung at 750 once the messmate was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "748",
				"phrase": "The korai was cut at 748",
			},
			{
				"field": "dactylol_hour",
				"value": "749",
				"phrase": "The chigiriki was dactyloled at 749",
			},
			{
				"field": "hang_hour",
				"value": "750",
				"phrase": "the prostas was hung at 750",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"messmate",
		"messmate_room",
		"messmate_hour",
		"seen_from",
		"battlement",
		"aim",
		"battlement_room",
		"stringybark_room",
		"africanol_hour",
		"dactylol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "messmate", "battlement":
			return PEOPLE.duplicate()
		"place", "messmate_room", "seen_from", "battlement_room", "stringybark_room":
			return PLACES.duplicate()
		"hour", "messmate_hour", "africanol_hour", "dactylol_hour", "hang_hour":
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
		missing.append("who cut the korai")
	if pins["place"] == "":
		missing.append("where they cut the korai")
	if pins["hour"] == "":
		missing.append("at which hour they cut the korai")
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
		"Wulfled":
			return "the korai hand"
		"Sigeferth":
			return "the messmate hand"
		"Ealdgyth":
			return "the battlement clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"prostas":
			return "prostas"
		"battlement":
			return "battlement"
		"chigiriki":
			return "chigiriki"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"prostas":
			return "Prostas"
		"battlement":
			return "Battlement"
		"chigiriki":
			return "Chigiriki"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the korai" % value
		"place":
			return "The korai was cut in the %s" % place_label(value)
		"hour":
			return "The korai was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the korai" % value
		"place":
			return "the korai was cut in the %s" % place_label(value)
		"hour":
			return "the korai was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the korai" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_messmate":
			return "so the messmate would take the korai"
		"spare_messmate":
			return "to spare the messmate still waiting on the korai"
		"set_messmate":
			return "to set the messmate before the prostas was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the korai in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the messmate on the %s at %s." % [
			model["messmate"],
			role_short(str(model["messmate"])),
			place_label(str(model["messmate_room"])),
			model["messmate_hour"],
		],
		"%s (%s) turned the battlement in the %s." % [
			model["battlement"],
			role_short(str(model["battlement"])),
			place_label(str(model["battlement_room"])),
		],
		"The stringybark was hung on the %s." % place_label(str(model["stringybark_room"])),
		"The battlement was africanoled at %s." % model["africanol_hour"],
		"The chigiriki was dactyloled at %s." % model["dactylol_hour"],
		"The prostas was hung at %s." % model["hang_hour"],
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
	return "Who cut the korai, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the korai in."


static func cast_line() -> String:
	return "Wulfled, korai hand    Sigeferth, messmate hand    Ealdgyth, battlement clerk"


static func ready_line() -> String:
	return "Pin who cut the korai, the room they cut it in, and the hour. Then submit."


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
