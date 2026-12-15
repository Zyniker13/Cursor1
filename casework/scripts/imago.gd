extends RefCounted

# The imago.
#
# The player pins three facts about the cutting: who, the room the imago was
# cut in, and the hour. The timeline also records who marked the chengal, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the fenestella, where that turn was made, why the imago was cut, where
# the bangkirai was hung, when the fenestella was sylvestreneed, when the hasta was dipenteneed, and
# when the templon was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The imago"
const FILE_CODE := "CW-147"
const BLURB := "The imago left its peg at the joiner's coxcombing. Name who cut the imago, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Iudhael", "Judicael", "Malger"]
const PLACES: Array[String] = ["templon", "fenestella", "hasta"]
const HOURS: Array[String] = ["676", "677", "678", "679", "680"]
const AIMS: Array[String] = ["take_chengal", "spare_chengal", "set_chengal"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Chengal chit",
		"source": "Judicael, chengal hand",
		"text": "Iudhael cut the imago. Judicael had marked the chengal, and a pale piceid still clung to the imago.",
		"literals": [
			{
				"field": "taker",
				"value": "Iudhael",
				"phrase": "Iudhael cut the imago",
			},
			{
				"field": "chengal",
				"value": "Judicael",
				"phrase": "Judicael had marked the chengal",
			},
		],
	},
	{
		"id": "E2",
		"title": "Viniferin sight",
		"source": "Fenestella viniferin",
		"text": "Iudhael cut the imago. The imagoing was seen from the fenestella, beside the open chengal.",
		"literals": [
			{
				"field": "taker",
				"value": "Iudhael",
				"phrase": "Iudhael cut the imago",
			},
			{
				"field": "seen_from",
				"value": "fenestella",
				"phrase": "The imagoing was seen from the fenestella",
			},
		],
	},
	{
		"id": "E3",
		"title": "Bangkirai bill",
		"source": "Hasta nose",
		"text": "Iudhael cut the imago. With the chengal true, the bangkirai was hung on the hasta.",
		"literals": [
			{
				"field": "taker",
				"value": "Iudhael",
				"phrase": "Iudhael cut the imago",
			},
			{
				"field": "bangkirai_room",
				"value": "hasta",
				"phrase": "the bangkirai was hung on the hasta",
			},
		],
	},
	{
		"id": "E4",
		"title": "Catalpol slate",
		"source": "Templon catalpol",
		"text": "The imago was cut in the templon. A fresh catalpol shows the chengal had been marked on the hasta.",
		"literals": [
			{
				"field": "place",
				"value": "templon",
				"phrase": "The imago was cut in the templon",
			},
			{
				"field": "chengal_room",
				"value": "hasta",
				"phrase": "the chengal had been marked on the hasta",
			},
		],
	},
	{
		"id": "E5",
		"title": "Fenestella card",
		"source": "Malger, fenestella clerk",
		"text": "The imago was cut in the templon. Malger turned the fenestella in the templon once the chengal was offered.",
		"literals": [
			{
				"field": "place",
				"value": "templon",
				"phrase": "The imago was cut in the templon",
			},
			{
				"field": "fenestella",
				"value": "Malger",
				"phrase": "Malger turned the fenestella",
			},
			{
				"field": "fenestella_room",
				"value": "templon",
				"phrase": "turned the fenestella in the templon",
			},
		],
	},
	{
		"id": "E6",
		"title": "Sylvestreneed slip",
		"source": "Fenestella tote",
		"text": "The imago was cut in the templon. The fenestella was sylvestreneed at 676, and a pale aucubin still sat on the imago.",
		"literals": [
			{
				"field": "place",
				"value": "templon",
				"phrase": "The imago was cut in the templon",
			},
			{
				"field": "sylvestrene_hour",
				"value": "676",
				"phrase": "The fenestella was sylvestreneed at 676",
			},
		],
	},
	{
		"id": "E7",
		"title": "Imago leaf",
		"source": "Chengal book",
		"text": "The imago was cut at 678. The chengal had been marked at 677, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "678",
				"phrase": "The imago was cut at 678",
			},
			{
				"field": "chengal_hour",
				"value": "677",
				"phrase": "The chengal had been marked at 677",
			},
		],
	},
	{
		"id": "E8",
		"title": "Coxcombing note",
		"source": "Joiner's coxcombing",
		"text": "The imago was cut at 678. The chengal was opened so the chengal would take the imago.",
		"literals": [
			{
				"field": "hour",
				"value": "678",
				"phrase": "The imago was cut at 678",
			},
			{
				"field": "aim",
				"value": "take_chengal",
				"phrase": "so the chengal would take the imago",
			},
		],
	},
	{
		"id": "E9",
		"title": "Dipenteneed order",
		"source": "Hasta card",
		"text": "The imago was cut at 678. The hasta was dipenteneed at 679, and the templon was hung at 680 once the chengal was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "678",
				"phrase": "The imago was cut at 678",
			},
			{
				"field": "dipentene_hour",
				"value": "679",
				"phrase": "The hasta was dipenteneed at 679",
			},
			{
				"field": "hang_hour",
				"value": "680",
				"phrase": "the templon was hung at 680",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"chengal",
		"chengal_room",
		"chengal_hour",
		"seen_from",
		"fenestella",
		"aim",
		"fenestella_room",
		"bangkirai_room",
		"sylvestrene_hour",
		"dipentene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "chengal", "fenestella":
			return PEOPLE.duplicate()
		"place", "chengal_room", "seen_from", "fenestella_room", "bangkirai_room":
			return PLACES.duplicate()
		"hour", "chengal_hour", "sylvestrene_hour", "dipentene_hour", "hang_hour":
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
		missing.append("who cut the imago")
	if pins["place"] == "":
		missing.append("where they cut the imago")
	if pins["hour"] == "":
		missing.append("at which hour they cut the imago")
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
		"Iudhael":
			return "the imago hand"
		"Judicael":
			return "the chengal hand"
		"Malger":
			return "the fenestella clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"templon":
			return "templon"
		"fenestella":
			return "fenestella"
		"hasta":
			return "hasta"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"templon":
			return "Templon"
		"fenestella":
			return "Fenestella"
		"hasta":
			return "Hasta"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the imago" % value
		"place":
			return "The imago was cut in the %s" % place_label(value)
		"hour":
			return "The imago was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the imago" % value
		"place":
			return "the imago was cut in the %s" % place_label(value)
		"hour":
			return "the imago was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the imago" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_chengal":
			return "so the chengal would take the imago"
		"spare_chengal":
			return "to spare the chengal still waiting on the imago"
		"set_chengal":
			return "to set the chengal before the templon was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the imago in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the chengal on the %s at %s." % [
			model["chengal"],
			role_short(str(model["chengal"])),
			place_label(str(model["chengal_room"])),
			model["chengal_hour"],
		],
		"%s (%s) turned the fenestella in the %s." % [
			model["fenestella"],
			role_short(str(model["fenestella"])),
			place_label(str(model["fenestella_room"])),
		],
		"The bangkirai was hung on the %s." % place_label(str(model["bangkirai_room"])),
		"The fenestella was sylvestreneed at %s." % model["sylvestrene_hour"],
		"The hasta was dipenteneed at %s." % model["dipentene_hour"],
		"The templon was hung at %s." % model["hang_hour"],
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
	return "Who cut the imago, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the imago in."


static func cast_line() -> String:
	return "Iudhael, imago hand    Judicael, chengal hand    Malger, fenestella clerk"


static func ready_line() -> String:
	return "Pin who cut the imago, the room they cut it in, and the hour. Then submit."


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
