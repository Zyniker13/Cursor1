extends RefCounted

# The unifoil.
#
# The player pins three facts about the cutting: who, the room the unifoil was
# cut in, and the hour. The timeline also records who marked the ekki, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the tester, where that turn was made, why the unifoil was cut, where
# the muiracatiara was hung, when the tester was cineoleed, when the kozuchi was fencholed, and
# when the necessarium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The unifoil"
const FILE_CODE := "CW-92"
const BLURB := "The unifoil left its peg at the joiner's chime. Name who cut the unifoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wilfrid", "Oswald", "Edwin"]
const PLACES: Array[String] = ["necessarium", "tester", "kozuchi"]
const HOURS: Array[String] = ["401", "402", "403", "404", "405"]
const AIMS: Array[String] = ["take_ekki", "spare_ekki", "set_ekki"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Ekki chit",
		"source": "Oswald, ekki hand",
		"text": "Wilfrid cut the unifoil. Oswald had marked the ekki, and a pale visnadin still clung to the unifoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Wilfrid",
				"phrase": "Wilfrid cut the unifoil",
			},
			{
				"field": "ekki",
				"value": "Oswald",
				"phrase": "Oswald had marked the ekki",
			},
		],
	},
	{
		"id": "E2",
		"title": "Micromelin sight",
		"source": "Tester micromelin",
		"text": "Wilfrid cut the unifoil. The unifoiling was seen from the tester, beside the open ekki.",
		"literals": [
			{
				"field": "taker",
				"value": "Wilfrid",
				"phrase": "Wilfrid cut the unifoil",
			},
			{
				"field": "seen_from",
				"value": "tester",
				"phrase": "The unifoiling was seen from the tester",
			},
		],
	},
	{
		"id": "E3",
		"title": "Muiracatiara bill",
		"source": "Kozuchi nose",
		"text": "Wilfrid cut the unifoil. With the ekki true, the muiracatiara was hung on the kozuchi.",
		"literals": [
			{
				"field": "taker",
				"value": "Wilfrid",
				"phrase": "Wilfrid cut the unifoil",
			},
			{
				"field": "muiracatiara_room",
				"value": "kozuchi",
				"phrase": "the muiracatiara was hung on the kozuchi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Rutaretin slate",
		"source": "Necessarium rutaretin",
		"text": "The unifoil was cut in the necessarium. A fresh rutaretin shows the ekki had been marked on the kozuchi.",
		"literals": [
			{
				"field": "place",
				"value": "necessarium",
				"phrase": "The unifoil was cut in the necessarium",
			},
			{
				"field": "ekki_room",
				"value": "kozuchi",
				"phrase": "the ekki had been marked on the kozuchi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Tester card",
		"source": "Edwin, tester clerk",
		"text": "The unifoil was cut in the necessarium. Edwin turned the tester in the necessarium once the ekki was offered.",
		"literals": [
			{
				"field": "place",
				"value": "necessarium",
				"phrase": "The unifoil was cut in the necessarium",
			},
			{
				"field": "tester",
				"value": "Edwin",
				"phrase": "Edwin turned the tester",
			},
			{
				"field": "tester_room",
				"value": "necessarium",
				"phrase": "turned the tester in the necessarium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cineoleed slip",
		"source": "Tester tote",
		"text": "The unifoil was cut in the necessarium. The tester was cineoleed at 401, and a pale samidin still sat on the unifoil.",
		"literals": [
			{
				"field": "place",
				"value": "necessarium",
				"phrase": "The unifoil was cut in the necessarium",
			},
			{
				"field": "cineole_hour",
				"value": "401",
				"phrase": "The tester was cineoleed at 401",
			},
		],
	},
	{
		"id": "E7",
		"title": "Unifoil leaf",
		"source": "Ekki book",
		"text": "The unifoil was cut at 403. The ekki had been marked at 402, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "403",
				"phrase": "The unifoil was cut at 403",
			},
			{
				"field": "ekki_hour",
				"value": "402",
				"phrase": "The ekki had been marked at 402",
			},
		],
	},
	{
		"id": "E8",
		"title": "Chime note",
		"source": "Joiner's chime",
		"text": "The unifoil was cut at 403. The ekki was opened so the ekki would take the unifoil.",
		"literals": [
			{
				"field": "hour",
				"value": "403",
				"phrase": "The unifoil was cut at 403",
			},
			{
				"field": "aim",
				"value": "take_ekki",
				"phrase": "so the ekki would take the unifoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Fencholed order",
		"source": "Kozuchi card",
		"text": "The unifoil was cut at 403. The kozuchi was fencholed at 404, and the necessarium was hung at 405 once the ekki was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "403",
				"phrase": "The unifoil was cut at 403",
			},
			{
				"field": "fenchol_hour",
				"value": "404",
				"phrase": "The kozuchi was fencholed at 404",
			},
			{
				"field": "hang_hour",
				"value": "405",
				"phrase": "the necessarium was hung at 405",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"ekki",
		"ekki_room",
		"ekki_hour",
		"seen_from",
		"tester",
		"aim",
		"tester_room",
		"muiracatiara_room",
		"cineole_hour",
		"fenchol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "ekki", "tester":
			return PEOPLE.duplicate()
		"place", "ekki_room", "seen_from", "tester_room", "muiracatiara_room":
			return PLACES.duplicate()
		"hour", "ekki_hour", "cineole_hour", "fenchol_hour", "hang_hour":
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
		missing.append("who cut the unifoil")
	if pins["place"] == "":
		missing.append("where they cut the unifoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the unifoil")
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
		"Wilfrid":
			return "the unifoil hand"
		"Oswald":
			return "the ekki hand"
		"Edwin":
			return "the tester clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"necessarium":
			return "necessarium"
		"tester":
			return "tester"
		"kozuchi":
			return "kozuchi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"necessarium":
			return "Necessarium"
		"tester":
			return "Tester"
		"kozuchi":
			return "Kozuchi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the unifoil" % value
		"place":
			return "The unifoil was cut in the %s" % place_label(value)
		"hour":
			return "The unifoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the unifoil" % value
		"place":
			return "the unifoil was cut in the %s" % place_label(value)
		"hour":
			return "the unifoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the unifoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_ekki":
			return "so the ekki would take the unifoil"
		"spare_ekki":
			return "to spare the ekki still waiting on the unifoil"
		"set_ekki":
			return "to set the ekki before the necessarium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the unifoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the ekki on the %s at %s." % [
			model["ekki"],
			role_short(str(model["ekki"])),
			place_label(str(model["ekki_room"])),
			model["ekki_hour"],
		],
		"%s (%s) turned the tester in the %s." % [
			model["tester"],
			role_short(str(model["tester"])),
			place_label(str(model["tester_room"])),
		],
		"The muiracatiara was hung on the %s." % place_label(str(model["muiracatiara_room"])),
		"The tester was cineoleed at %s." % model["cineole_hour"],
		"The kozuchi was fencholed at %s." % model["fenchol_hour"],
		"The necessarium was hung at %s." % model["hang_hour"],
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
	return "Who cut the unifoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the unifoil in."


static func cast_line() -> String:
	return "Wilfrid, unifoil hand    Oswald, ekki hand    Edwin, tester clerk"


static func ready_line() -> String:
	return "Pin who cut the unifoil, the room they cut it in, and the hour. Then submit."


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
