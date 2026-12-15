extends RefCounted

# The zigzag.
#
# The player pins three facts about the cutting: who, the room the zigzag was
# cut in, and the hour. The timeline also records who marked the aninga, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the dossal, where that turn was made, why the zigzag was cut, where
# the jequitiba was hung, when the dossal was torreyoled, when the nata was nootkatoled, and
# when the vestiary was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The zigzag"
const FILE_CODE := "CW-107"
const BLURB := "The zigzag left its peg at the joiner's futtock. Name who cut the zigzag, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Maino", "Toli", "Tovi"]
const PLACES: Array[String] = ["vestiary", "dossal", "nata"]
const HOURS: Array[String] = ["476", "477", "478", "479", "480"]
const AIMS: Array[String] = ["take_aninga", "spare_aninga", "set_aninga"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Aninga chit",
		"source": "Toli, aninga hand",
		"text": "Maino cut the zigzag. Toli had marked the aninga, and a pale limocitrin still clung to the zigzag.",
		"literals": [
			{
				"field": "taker",
				"value": "Maino",
				"phrase": "Maino cut the zigzag",
			},
			{
				"field": "aninga",
				"value": "Toli",
				"phrase": "Toli had marked the aninga",
			},
		],
	},
	{
		"id": "E2",
		"title": "Datiscetin sight",
		"source": "Dossal datiscetin",
		"text": "Maino cut the zigzag. The zigzagging was seen from the dossal, beside the open aninga.",
		"literals": [
			{
				"field": "taker",
				"value": "Maino",
				"phrase": "Maino cut the zigzag",
			},
			{
				"field": "seen_from",
				"value": "dossal",
				"phrase": "The zigzagging was seen from the dossal",
			},
		],
	},
	{
		"id": "E3",
		"title": "Jequitiba bill",
		"source": "Nata nose",
		"text": "Maino cut the zigzag. With the aninga true, the jequitiba was hung on the nata.",
		"literals": [
			{
				"field": "taker",
				"value": "Maino",
				"phrase": "Maino cut the zigzag",
			},
			{
				"field": "jequitiba_room",
				"value": "nata",
				"phrase": "the jequitiba was hung on the nata",
			},
		],
	},
	{
		"id": "E4",
		"title": "Jaceidin slate",
		"source": "Vestiary jaceidin",
		"text": "The zigzag was cut in the vestiary. A fresh jaceidin shows the aninga had been marked on the nata.",
		"literals": [
			{
				"field": "place",
				"value": "vestiary",
				"phrase": "The zigzag was cut in the vestiary",
			},
			{
				"field": "aninga_room",
				"value": "nata",
				"phrase": "the aninga had been marked on the nata",
			},
		],
	},
	{
		"id": "E5",
		"title": "Dossal card",
		"source": "Tovi, dossal clerk",
		"text": "The zigzag was cut in the vestiary. Tovi turned the dossal in the vestiary once the aninga was offered.",
		"literals": [
			{
				"field": "place",
				"value": "vestiary",
				"phrase": "The zigzag was cut in the vestiary",
			},
			{
				"field": "dossal",
				"value": "Tovi",
				"phrase": "Tovi turned the dossal",
			},
			{
				"field": "dossal_room",
				"value": "vestiary",
				"phrase": "turned the dossal in the vestiary",
			},
		],
	},
	{
		"id": "E6",
		"title": "Torreyoled slip",
		"source": "Dossal tote",
		"text": "The zigzag was cut in the vestiary. The dossal was torreyoled at 476, and a pale robinetin still sat on the zigzag.",
		"literals": [
			{
				"field": "place",
				"value": "vestiary",
				"phrase": "The zigzag was cut in the vestiary",
			},
			{
				"field": "torreyol_hour",
				"value": "476",
				"phrase": "The dossal was torreyoled at 476",
			},
		],
	},
	{
		"id": "E7",
		"title": "Zigzag leaf",
		"source": "Aninga book",
		"text": "The zigzag was cut at 478. The aninga had been marked at 477, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "478",
				"phrase": "The zigzag was cut at 478",
			},
			{
				"field": "aninga_hour",
				"value": "477",
				"phrase": "The aninga had been marked at 477",
			},
		],
	},
	{
		"id": "E8",
		"title": "Futtock note",
		"source": "Joiner's futtock",
		"text": "The zigzag was cut at 478. The aninga was opened so the aninga would take the zigzag.",
		"literals": [
			{
				"field": "hour",
				"value": "478",
				"phrase": "The zigzag was cut at 478",
			},
			{
				"field": "aim",
				"value": "take_aninga",
				"phrase": "so the aninga would take the zigzag",
			},
		],
	},
	{
		"id": "E9",
		"title": "Nootkatoled order",
		"source": "Nata card",
		"text": "The zigzag was cut at 478. The nata was nootkatoled at 479, and the vestiary was hung at 480 once the aninga was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "478",
				"phrase": "The zigzag was cut at 478",
			},
			{
				"field": "nootkatol_hour",
				"value": "479",
				"phrase": "The nata was nootkatoled at 479",
			},
			{
				"field": "hang_hour",
				"value": "480",
				"phrase": "the vestiary was hung at 480",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"aninga",
		"aninga_room",
		"aninga_hour",
		"seen_from",
		"dossal",
		"aim",
		"dossal_room",
		"jequitiba_room",
		"torreyol_hour",
		"nootkatol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "aninga", "dossal":
			return PEOPLE.duplicate()
		"place", "aninga_room", "seen_from", "dossal_room", "jequitiba_room":
			return PLACES.duplicate()
		"hour", "aninga_hour", "torreyol_hour", "nootkatol_hour", "hang_hour":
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
		missing.append("who cut the zigzag")
	if pins["place"] == "":
		missing.append("where they cut the zigzag")
	if pins["hour"] == "":
		missing.append("at which hour they cut the zigzag")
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
		"Maino":
			return "the zigzag hand"
		"Toli":
			return "the aninga hand"
		"Tovi":
			return "the dossal clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"vestiary":
			return "vestiary"
		"dossal":
			return "dossal"
		"nata":
			return "nata"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"vestiary":
			return "Vestiary"
		"dossal":
			return "Dossal"
		"nata":
			return "Nata"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the zigzag" % value
		"place":
			return "The zigzag was cut in the %s" % place_label(value)
		"hour":
			return "The zigzag was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the zigzag" % value
		"place":
			return "the zigzag was cut in the %s" % place_label(value)
		"hour":
			return "the zigzag was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the zigzag" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_aninga":
			return "so the aninga would take the zigzag"
		"spare_aninga":
			return "to spare the aninga still waiting on the zigzag"
		"set_aninga":
			return "to set the aninga before the vestiary was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the zigzag in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the aninga on the %s at %s." % [
			model["aninga"],
			role_short(str(model["aninga"])),
			place_label(str(model["aninga_room"])),
			model["aninga_hour"],
		],
		"%s (%s) turned the dossal in the %s." % [
			model["dossal"],
			role_short(str(model["dossal"])),
			place_label(str(model["dossal_room"])),
		],
		"The jequitiba was hung on the %s." % place_label(str(model["jequitiba_room"])),
		"The dossal was torreyoled at %s." % model["torreyol_hour"],
		"The nata was nootkatoled at %s." % model["nootkatol_hour"],
		"The vestiary was hung at %s." % model["hang_hour"],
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
	return "Who cut the zigzag, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the zigzag in."


static func cast_line() -> String:
	return "Maino, zigzag hand    Toli, aninga hand    Tovi, dossal clerk"


static func ready_line() -> String:
	return "Pin who cut the zigzag, the room they cut it in, and the hour. Then submit."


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
