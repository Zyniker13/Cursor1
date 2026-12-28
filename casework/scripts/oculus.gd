extends RefCounted

# The oculus.
#
# The player pins three facts about the cutting: who, the room the oculus was
# cut in, and the hour. The timeline also records who marked the abura, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the cupola, where that turn was made, why the oculus was cut, where
# the cerejeira was hung, when the cupola was isopulegoled, when the chona was piperitoled, and
# when the muniment was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The oculus"
const FILE_CODE := "CW-101"
const BLURB := "The oculus left its peg at the joiner's washer. Name who cut the oculus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ansketil", "Drogo", "Fulk"]
const PLACES: Array[String] = ["muniment", "cupola", "chona"]
const HOURS: Array[String] = ["446", "447", "448", "449", "450"]
const AIMS: Array[String] = ["take_abura", "spare_abura", "set_abura"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Abura chit",
		"source": "Drogo, abura hand",
		"text": "Ansketil cut the oculus. Drogo had marked the abura, and a pale sesibiricin still clung to the oculus.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansketil",
				"phrase": "Ansketil cut the oculus",
			},
			{
				"field": "abura",
				"value": "Drogo",
				"phrase": "Drogo had marked the abura",
			},
		],
	},
	{
		"id": "E2",
		"title": "Angenomalin sight",
		"source": "Cupola angenomalin",
		"text": "Ansketil cut the oculus. The oculusing was seen from the cupola, beside the open abura.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansketil",
				"phrase": "Ansketil cut the oculus",
			},
			{
				"field": "seen_from",
				"value": "cupola",
				"phrase": "The oculusing was seen from the cupola",
			},
		],
	},
	{
		"id": "E3",
		"title": "Cerejeira bill",
		"source": "Chona nose",
		"text": "Ansketil cut the oculus. With the abura true, the cerejeira was hung on the chona.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansketil",
				"phrase": "Ansketil cut the oculus",
			},
			{
				"field": "cerejeira_room",
				"value": "chona",
				"phrase": "the cerejeira was hung on the chona",
			},
		],
	},
	{
		"id": "E4",
		"title": "Disenecionyl slate",
		"source": "Muniment disenecionyl",
		"text": "The oculus was cut in the muniment. A fresh disenecionyl shows the abura had been marked on the chona.",
		"literals": [
			{
				"field": "place",
				"value": "muniment",
				"phrase": "The oculus was cut in the muniment",
			},
			{
				"field": "abura_room",
				"value": "chona",
				"phrase": "the abura had been marked on the chona",
			},
		],
	},
	{
		"id": "E5",
		"title": "Cupola card",
		"source": "Fulk, cupola clerk",
		"text": "The oculus was cut in the muniment. Fulk turned the cupola in the muniment once the abura was offered.",
		"literals": [
			{
				"field": "place",
				"value": "muniment",
				"phrase": "The oculus was cut in the muniment",
			},
			{
				"field": "cupola",
				"value": "Fulk",
				"phrase": "Fulk turned the cupola",
			},
			{
				"field": "cupola_room",
				"value": "muniment",
				"phrase": "turned the cupola in the muniment",
			},
		],
	},
	{
		"id": "E6",
		"title": "Isopulegoled slip",
		"source": "Cupola tote",
		"text": "The oculus was cut in the muniment. The cupola was isopulegoled at 446, and a pale pterysin still sat on the oculus.",
		"literals": [
			{
				"field": "place",
				"value": "muniment",
				"phrase": "The oculus was cut in the muniment",
			},
			{
				"field": "isopulegol_hour",
				"value": "446",
				"phrase": "The cupola was isopulegoled at 446",
			},
		],
	},
	{
		"id": "E7",
		"title": "Oculus leaf",
		"source": "Abura book",
		"text": "The oculus was cut at 448. The abura had been marked at 447, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "448",
				"phrase": "The oculus was cut at 448",
			},
			{
				"field": "abura_hour",
				"value": "447",
				"phrase": "The abura had been marked at 447",
			},
		],
	},
	{
		"id": "E8",
		"title": "Washer note",
		"source": "Joiner's washer",
		"text": "The oculus was cut at 448. The abura was opened so the abura would take the oculus.",
		"literals": [
			{
				"field": "hour",
				"value": "448",
				"phrase": "The oculus was cut at 448",
			},
			{
				"field": "aim",
				"value": "take_abura",
				"phrase": "so the abura would take the oculus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Piperitoled order",
		"source": "Chona card",
		"text": "The oculus was cut at 448. The chona was piperitoled at 449, and the muniment was hung at 450 once the abura was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "448",
				"phrase": "The oculus was cut at 448",
			},
			{
				"field": "piperitol_hour",
				"value": "449",
				"phrase": "The chona was piperitoled at 449",
			},
			{
				"field": "hang_hour",
				"value": "450",
				"phrase": "the muniment was hung at 450",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"abura",
		"abura_room",
		"abura_hour",
		"seen_from",
		"cupola",
		"aim",
		"cupola_room",
		"cerejeira_room",
		"isopulegol_hour",
		"piperitol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "abura", "cupola":
			return PEOPLE.duplicate()
		"place", "abura_room", "seen_from", "cupola_room", "cerejeira_room":
			return PLACES.duplicate()
		"hour", "abura_hour", "isopulegol_hour", "piperitol_hour", "hang_hour":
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
		missing.append("who cut the oculus")
	if pins["place"] == "":
		missing.append("where they cut the oculus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the oculus")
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
		"Ansketil":
			return "the oculus hand"
		"Drogo":
			return "the abura hand"
		"Fulk":
			return "the cupola clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"muniment":
			return "muniment"
		"cupola":
			return "cupola"
		"chona":
			return "chona"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"muniment":
			return "Muniment"
		"cupola":
			return "Cupola"
		"chona":
			return "Chona"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the oculus" % value
		"place":
			return "The oculus was cut in the %s" % place_label(value)
		"hour":
			return "The oculus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the oculus" % value
		"place":
			return "the oculus was cut in the %s" % place_label(value)
		"hour":
			return "the oculus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the oculus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_abura":
			return "so the abura would take the oculus"
		"spare_abura":
			return "to spare the abura still waiting on the oculus"
		"set_abura":
			return "to set the abura before the muniment was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the oculus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the abura on the %s at %s." % [
			model["abura"],
			role_short(str(model["abura"])),
			place_label(str(model["abura_room"])),
			model["abura_hour"],
		],
		"%s (%s) turned the cupola in the %s." % [
			model["cupola"],
			role_short(str(model["cupola"])),
			place_label(str(model["cupola_room"])),
		],
		"The cerejeira was hung on the %s." % place_label(str(model["cerejeira_room"])),
		"The cupola was isopulegoled at %s." % model["isopulegol_hour"],
		"The chona was piperitoled at %s." % model["piperitol_hour"],
		"The muniment was hung at %s." % model["hang_hour"],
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
	return "Who cut the oculus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the oculus in."


static func cast_line() -> String:
	return "Ansketil, oculus hand    Drogo, abura hand    Fulk, cupola clerk"


static func ready_line() -> String:
	return "Pin who cut the oculus, the room they cut it in, and the hour. Then submit."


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
