extends RefCounted

# The kolossos.
#
# The player pins three facts about the cutting: who, the room the kolossos was
# cut in, and the hour. The timeline also records who marked the kauri, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the sanctusbell, where that turn was made, why the kolossos was cut, where
# the totara was hung, when the sanctusbell was calameneneed, when the plancon was calacoreneed, and
# when the cenatio was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The kolossos"
const FILE_CODE := "CW-139"
const BLURB := "The kolossos left its peg at the joiner's splice. Name who cut the kolossos, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Quentin", "Reynold", "Vincent"]
const PLACES: Array[String] = ["cenatio", "sanctusbell", "plancon"]
const HOURS: Array[String] = ["636", "637", "638", "639", "640"]
const AIMS: Array[String] = ["take_kauri", "spare_kauri", "set_kauri"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Kauri chit",
		"source": "Reynold, kauri hand",
		"text": "Quentin cut the kolossos. Reynold had marked the kauri, and a pale pyrrhoxanthin still clung to the kolossos.",
		"literals": [
			{
				"field": "taker",
				"value": "Quentin",
				"phrase": "Quentin cut the kolossos",
			},
			{
				"field": "kauri",
				"value": "Reynold",
				"phrase": "Reynold had marked the kauri",
			},
		],
	},
	{
		"id": "E2",
		"title": "Gyroxanthin sight",
		"source": "Sanctusbell gyroxanthin",
		"text": "Quentin cut the kolossos. The kolossosing was seen from the sanctusbell, beside the open kauri.",
		"literals": [
			{
				"field": "taker",
				"value": "Quentin",
				"phrase": "Quentin cut the kolossos",
			},
			{
				"field": "seen_from",
				"value": "sanctusbell",
				"phrase": "The kolossosing was seen from the sanctusbell",
			},
		],
	},
	{
		"id": "E3",
		"title": "Totara bill",
		"source": "Plancon nose",
		"text": "Quentin cut the kolossos. With the kauri true, the totara was hung on the plancon.",
		"literals": [
			{
				"field": "taker",
				"value": "Quentin",
				"phrase": "Quentin cut the kolossos",
			},
			{
				"field": "totara_room",
				"value": "plancon",
				"phrase": "the totara was hung on the plancon",
			},
		],
	},
	{
		"id": "E4",
		"title": "Ostroxanthin slate",
		"source": "Cenatio ostroxanthin",
		"text": "The kolossos was cut in the cenatio. A fresh ostroxanthin shows the kauri had been marked on the plancon.",
		"literals": [
			{
				"field": "place",
				"value": "cenatio",
				"phrase": "The kolossos was cut in the cenatio",
			},
			{
				"field": "kauri_room",
				"value": "plancon",
				"phrase": "the kauri had been marked on the plancon",
			},
		],
	},
	{
		"id": "E5",
		"title": "Sanctusbell card",
		"source": "Vincent, sanctusbell clerk",
		"text": "The kolossos was cut in the cenatio. Vincent turned the sanctusbell in the cenatio once the kauri was offered.",
		"literals": [
			{
				"field": "place",
				"value": "cenatio",
				"phrase": "The kolossos was cut in the cenatio",
			},
			{
				"field": "sanctusbell",
				"value": "Vincent",
				"phrase": "Vincent turned the sanctusbell",
			},
			{
				"field": "sanctusbell_room",
				"value": "cenatio",
				"phrase": "turned the sanctusbell in the cenatio",
			},
		],
	},
	{
		"id": "E6",
		"title": "Calameneneed slip",
		"source": "Sanctusbell tote",
		"text": "The kolossos was cut in the cenatio. The sanctusbell was calameneneed at 636, and a pale microxanthin still sat on the kolossos.",
		"literals": [
			{
				"field": "place",
				"value": "cenatio",
				"phrase": "The kolossos was cut in the cenatio",
			},
			{
				"field": "calamenene_hour",
				"value": "636",
				"phrase": "The sanctusbell was calameneneed at 636",
			},
		],
	},
	{
		"id": "E7",
		"title": "Kolossos leaf",
		"source": "Kauri book",
		"text": "The kolossos was cut at 638. The kauri had been marked at 637, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "638",
				"phrase": "The kolossos was cut at 638",
			},
			{
				"field": "kauri_hour",
				"value": "637",
				"phrase": "The kauri had been marked at 637",
			},
		],
	},
	{
		"id": "E8",
		"title": "Splice note",
		"source": "Joiner's splice",
		"text": "The kolossos was cut at 638. The kauri was opened so the kauri would take the kolossos.",
		"literals": [
			{
				"field": "hour",
				"value": "638",
				"phrase": "The kolossos was cut at 638",
			},
			{
				"field": "aim",
				"value": "take_kauri",
				"phrase": "so the kauri would take the kolossos",
			},
		],
	},
	{
		"id": "E9",
		"title": "Calacoreneed order",
		"source": "Plancon card",
		"text": "The kolossos was cut at 638. The plancon was calacoreneed at 639, and the cenatio was hung at 640 once the kauri was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "638",
				"phrase": "The kolossos was cut at 638",
			},
			{
				"field": "calacorene_hour",
				"value": "639",
				"phrase": "The plancon was calacoreneed at 639",
			},
			{
				"field": "hang_hour",
				"value": "640",
				"phrase": "the cenatio was hung at 640",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"kauri",
		"kauri_room",
		"kauri_hour",
		"seen_from",
		"sanctusbell",
		"aim",
		"sanctusbell_room",
		"totara_room",
		"calamenene_hour",
		"calacorene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "kauri", "sanctusbell":
			return PEOPLE.duplicate()
		"place", "kauri_room", "seen_from", "sanctusbell_room", "totara_room":
			return PLACES.duplicate()
		"hour", "kauri_hour", "calamenene_hour", "calacorene_hour", "hang_hour":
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
		missing.append("who cut the kolossos")
	if pins["place"] == "":
		missing.append("where they cut the kolossos")
	if pins["hour"] == "":
		missing.append("at which hour they cut the kolossos")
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
		"Quentin":
			return "the kolossos hand"
		"Reynold":
			return "the kauri hand"
		"Vincent":
			return "the sanctusbell clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"cenatio":
			return "cenatio"
		"sanctusbell":
			return "sanctusbell"
		"plancon":
			return "plancon"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"cenatio":
			return "Cenatio"
		"sanctusbell":
			return "Sanctusbell"
		"plancon":
			return "Plancon"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the kolossos" % value
		"place":
			return "The kolossos was cut in the %s" % place_label(value)
		"hour":
			return "The kolossos was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the kolossos" % value
		"place":
			return "the kolossos was cut in the %s" % place_label(value)
		"hour":
			return "the kolossos was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the kolossos" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_kauri":
			return "so the kauri would take the kolossos"
		"spare_kauri":
			return "to spare the kauri still waiting on the kolossos"
		"set_kauri":
			return "to set the kauri before the cenatio was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the kolossos in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the kauri on the %s at %s." % [
			model["kauri"],
			role_short(str(model["kauri"])),
			place_label(str(model["kauri_room"])),
			model["kauri_hour"],
		],
		"%s (%s) turned the sanctusbell in the %s." % [
			model["sanctusbell"],
			role_short(str(model["sanctusbell"])),
			place_label(str(model["sanctusbell_room"])),
		],
		"The totara was hung on the %s." % place_label(str(model["totara_room"])),
		"The sanctusbell was calameneneed at %s." % model["calamenene_hour"],
		"The plancon was calacoreneed at %s." % model["calacorene_hour"],
		"The cenatio was hung at %s." % model["hang_hour"],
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
	return "Who cut the kolossos, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the kolossos in."


static func cast_line() -> String:
	return "Quentin, kolossos hand    Reynold, kauri hand    Vincent, sanctusbell clerk"


static func ready_line() -> String:
	return "Pin who cut the kolossos, the room they cut it in, and the hour. Then submit."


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
