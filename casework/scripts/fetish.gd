extends RefCounted

# The fetish.
#
# The player pins three facts about the cutting: who, the room the fetish was
# cut in, and the hour. The timeline also records who marked the mangeao, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the eaves, where that turn was made, why the fetish was cut, where
# the pauroxo was hung, when the eaves was citraled, when the couse was neraled, and
# when the prothesis was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The fetish"
const FILE_CODE := "CW-144"
const BLURB := "The fetish left its peg at the joiner's spanish. Name who cut the fetish, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Winemar", "Ansfrid", "Ansger"]
const PLACES: Array[String] = ["prothesis", "eaves", "couse"]
const HOURS: Array[String] = ["661", "662", "663", "664", "665"]
const AIMS: Array[String] = ["take_mangeao", "spare_mangeao", "set_mangeao"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Mangeao chit",
		"source": "Ansfrid, mangeao hand",
		"text": "Winemar cut the fetish. Ansfrid had marked the mangeao, and a pale muscaflavin still clung to the fetish.",
		"literals": [
			{
				"field": "taker",
				"value": "Winemar",
				"phrase": "Winemar cut the fetish",
			},
			{
				"field": "mangeao",
				"value": "Ansfrid",
				"phrase": "Ansfrid had marked the mangeao",
			},
		],
	},
	{
		"id": "E2",
		"title": "Muscaaurin sight",
		"source": "Eaves muscaaurin",
		"text": "Winemar cut the fetish. The fetishing was seen from the eaves, beside the open mangeao.",
		"literals": [
			{
				"field": "taker",
				"value": "Winemar",
				"phrase": "Winemar cut the fetish",
			},
			{
				"field": "seen_from",
				"value": "eaves",
				"phrase": "The fetishing was seen from the eaves",
			},
		],
	},
	{
		"id": "E3",
		"title": "Pauroxo bill",
		"source": "Couse nose",
		"text": "Winemar cut the fetish. With the mangeao true, the pauroxo was hung on the couse.",
		"literals": [
			{
				"field": "taker",
				"value": "Winemar",
				"phrase": "Winemar cut the fetish",
			},
			{
				"field": "pauroxo_room",
				"value": "couse",
				"phrase": "the pauroxo was hung on the couse",
			},
		],
	},
	{
		"id": "E4",
		"title": "Humulone slate",
		"source": "Prothesis humulone",
		"text": "The fetish was cut in the prothesis. A fresh humulone shows the mangeao had been marked on the couse.",
		"literals": [
			{
				"field": "place",
				"value": "prothesis",
				"phrase": "The fetish was cut in the prothesis",
			},
			{
				"field": "mangeao_room",
				"value": "couse",
				"phrase": "the mangeao had been marked on the couse",
			},
		],
	},
	{
		"id": "E5",
		"title": "Eaves card",
		"source": "Ansger, eaves clerk",
		"text": "The fetish was cut in the prothesis. Ansger turned the eaves in the prothesis once the mangeao was offered.",
		"literals": [
			{
				"field": "place",
				"value": "prothesis",
				"phrase": "The fetish was cut in the prothesis",
			},
			{
				"field": "eaves",
				"value": "Ansger",
				"phrase": "Ansger turned the eaves",
			},
			{
				"field": "eaves_room",
				"value": "prothesis",
				"phrase": "turned the eaves in the prothesis",
			},
		],
	},
	{
		"id": "E6",
		"title": "Citraled slip",
		"source": "Eaves tote",
		"text": "The fetish was cut in the prothesis. The eaves was citraled at 661, and a pale dopaxanthin still sat on the fetish.",
		"literals": [
			{
				"field": "place",
				"value": "prothesis",
				"phrase": "The fetish was cut in the prothesis",
			},
			{
				"field": "citral_hour",
				"value": "661",
				"phrase": "The eaves was citraled at 661",
			},
		],
	},
	{
		"id": "E7",
		"title": "Fetish leaf",
		"source": "Mangeao book",
		"text": "The fetish was cut at 663. The mangeao had been marked at 662, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "663",
				"phrase": "The fetish was cut at 663",
			},
			{
				"field": "mangeao_hour",
				"value": "662",
				"phrase": "The mangeao had been marked at 662",
			},
		],
	},
	{
		"id": "E8",
		"title": "Spanish note",
		"source": "Joiner's spanish",
		"text": "The fetish was cut at 663. The mangeao was opened so the mangeao would take the fetish.",
		"literals": [
			{
				"field": "hour",
				"value": "663",
				"phrase": "The fetish was cut at 663",
			},
			{
				"field": "aim",
				"value": "take_mangeao",
				"phrase": "so the mangeao would take the fetish",
			},
		],
	},
	{
		"id": "E9",
		"title": "Neraled order",
		"source": "Couse card",
		"text": "The fetish was cut at 663. The couse was neraled at 664, and the prothesis was hung at 665 once the mangeao was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "663",
				"phrase": "The fetish was cut at 663",
			},
			{
				"field": "neral_hour",
				"value": "664",
				"phrase": "The couse was neraled at 664",
			},
			{
				"field": "hang_hour",
				"value": "665",
				"phrase": "the prothesis was hung at 665",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"mangeao",
		"mangeao_room",
		"mangeao_hour",
		"seen_from",
		"eaves",
		"aim",
		"eaves_room",
		"pauroxo_room",
		"citral_hour",
		"neral_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "mangeao", "eaves":
			return PEOPLE.duplicate()
		"place", "mangeao_room", "seen_from", "eaves_room", "pauroxo_room":
			return PLACES.duplicate()
		"hour", "mangeao_hour", "citral_hour", "neral_hour", "hang_hour":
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
		missing.append("who cut the fetish")
	if pins["place"] == "":
		missing.append("where they cut the fetish")
	if pins["hour"] == "":
		missing.append("at which hour they cut the fetish")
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
		"Winemar":
			return "the fetish hand"
		"Ansfrid":
			return "the mangeao hand"
		"Ansger":
			return "the eaves clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"prothesis":
			return "prothesis"
		"eaves":
			return "eaves"
		"couse":
			return "couse"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"prothesis":
			return "Prothesis"
		"eaves":
			return "Eaves"
		"couse":
			return "Couse"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the fetish" % value
		"place":
			return "The fetish was cut in the %s" % place_label(value)
		"hour":
			return "The fetish was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the fetish" % value
		"place":
			return "the fetish was cut in the %s" % place_label(value)
		"hour":
			return "the fetish was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the fetish" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_mangeao":
			return "so the mangeao would take the fetish"
		"spare_mangeao":
			return "to spare the mangeao still waiting on the fetish"
		"set_mangeao":
			return "to set the mangeao before the prothesis was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the fetish in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the mangeao on the %s at %s." % [
			model["mangeao"],
			role_short(str(model["mangeao"])),
			place_label(str(model["mangeao_room"])),
			model["mangeao_hour"],
		],
		"%s (%s) turned the eaves in the %s." % [
			model["eaves"],
			role_short(str(model["eaves"])),
			place_label(str(model["eaves_room"])),
		],
		"The pauroxo was hung on the %s." % place_label(str(model["pauroxo_room"])),
		"The eaves was citraled at %s." % model["citral_hour"],
		"The couse was neraled at %s." % model["neral_hour"],
		"The prothesis was hung at %s." % model["hang_hour"],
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
	return "Who cut the fetish, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the fetish in."


static func cast_line() -> String:
	return "Winemar, fetish hand    Ansfrid, mangeao hand    Ansger, eaves clerk"


static func ready_line() -> String:
	return "Pin who cut the fetish, the room they cut it in, and the hour. Then submit."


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
