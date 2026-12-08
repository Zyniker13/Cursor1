extends RefCounted

# The atlantid.
#
# The player pins three facts about the cutting: who, the room the atlantid was
# cut in, and the hour. The timeline also records who marked the aniere, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the exedra, where that turn was made, why the atlantid was cut, where
# the mukulungu was hung, when the exedra was copaeneed, when the vouge was longifoleneed, and
# when the unctorium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The atlantid"
const FILE_CODE := "CW-124"
const BLURB := "The atlantid left its peg at the joiner's knittle. Name who cut the atlantid, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Waldin", "Anketil", "Ascelin"]
const PLACES: Array[String] = ["unctorium", "exedra", "vouge"]
const HOURS: Array[String] = ["561", "562", "563", "564", "565"]
const AIMS: Array[String] = ["take_aniere", "spare_aniere", "set_aniere"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Aniere chit",
		"source": "Anketil, aniere hand",
		"text": "Waldin cut the atlantid. Anketil had marked the aniere, and a pale eupafolin still clung to the atlantid.",
		"literals": [
			{
				"field": "taker",
				"value": "Waldin",
				"phrase": "Waldin cut the atlantid",
			},
			{
				"field": "aniere",
				"value": "Anketil",
				"phrase": "Anketil had marked the aniere",
			},
		],
	},
	{
		"id": "E2",
		"title": "Cirsimarin sight",
		"source": "Exedra cirsimarin",
		"text": "Waldin cut the atlantid. The atlantiding was seen from the exedra, beside the open aniere.",
		"literals": [
			{
				"field": "taker",
				"value": "Waldin",
				"phrase": "Waldin cut the atlantid",
			},
			{
				"field": "seen_from",
				"value": "exedra",
				"phrase": "The atlantiding was seen from the exedra",
			},
		],
	},
	{
		"id": "E3",
		"title": "Mukulungu bill",
		"source": "Vouge nose",
		"text": "Waldin cut the atlantid. With the aniere true, the mukulungu was hung on the vouge.",
		"literals": [
			{
				"field": "taker",
				"value": "Waldin",
				"phrase": "Waldin cut the atlantid",
			},
			{
				"field": "mukulungu_room",
				"value": "vouge",
				"phrase": "the mukulungu was hung on the vouge",
			},
		],
	},
	{
		"id": "E4",
		"title": "Pedalitin slate",
		"source": "Unctorium pedalitin",
		"text": "The atlantid was cut in the unctorium. A fresh pedalitin shows the aniere had been marked on the vouge.",
		"literals": [
			{
				"field": "place",
				"value": "unctorium",
				"phrase": "The atlantid was cut in the unctorium",
			},
			{
				"field": "aniere_room",
				"value": "vouge",
				"phrase": "the aniere had been marked on the vouge",
			},
		],
	},
	{
		"id": "E5",
		"title": "Exedra card",
		"source": "Ascelin, exedra clerk",
		"text": "The atlantid was cut in the unctorium. Ascelin turned the exedra in the unctorium once the aniere was offered.",
		"literals": [
			{
				"field": "place",
				"value": "unctorium",
				"phrase": "The atlantid was cut in the unctorium",
			},
			{
				"field": "exedra",
				"value": "Ascelin",
				"phrase": "Ascelin turned the exedra",
			},
			{
				"field": "exedra_room",
				"value": "unctorium",
				"phrase": "turned the exedra in the unctorium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Copaeneed slip",
		"source": "Exedra tote",
		"text": "The atlantid was cut in the unctorium. The exedra was copaeneed at 561, and a pale dinatin still sat on the atlantid.",
		"literals": [
			{
				"field": "place",
				"value": "unctorium",
				"phrase": "The atlantid was cut in the unctorium",
			},
			{
				"field": "copaene_hour",
				"value": "561",
				"phrase": "The exedra was copaeneed at 561",
			},
		],
	},
	{
		"id": "E7",
		"title": "Atlantid leaf",
		"source": "Aniere book",
		"text": "The atlantid was cut at 563. The aniere had been marked at 562, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "563",
				"phrase": "The atlantid was cut at 563",
			},
			{
				"field": "aniere_hour",
				"value": "562",
				"phrase": "The aniere had been marked at 562",
			},
		],
	},
	{
		"id": "E8",
		"title": "Knittle note",
		"source": "Joiner's knittle",
		"text": "The atlantid was cut at 563. The aniere was opened so the aniere would take the atlantid.",
		"literals": [
			{
				"field": "hour",
				"value": "563",
				"phrase": "The atlantid was cut at 563",
			},
			{
				"field": "aim",
				"value": "take_aniere",
				"phrase": "so the aniere would take the atlantid",
			},
		],
	},
	{
		"id": "E9",
		"title": "Longifoleneed order",
		"source": "Vouge card",
		"text": "The atlantid was cut at 563. The vouge was longifoleneed at 564, and the unctorium was hung at 565 once the aniere was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "563",
				"phrase": "The atlantid was cut at 563",
			},
			{
				"field": "longifolene_hour",
				"value": "564",
				"phrase": "The vouge was longifoleneed at 564",
			},
			{
				"field": "hang_hour",
				"value": "565",
				"phrase": "the unctorium was hung at 565",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"aniere",
		"aniere_room",
		"aniere_hour",
		"seen_from",
		"exedra",
		"aim",
		"exedra_room",
		"mukulungu_room",
		"copaene_hour",
		"longifolene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "aniere", "exedra":
			return PEOPLE.duplicate()
		"place", "aniere_room", "seen_from", "exedra_room", "mukulungu_room":
			return PLACES.duplicate()
		"hour", "aniere_hour", "copaene_hour", "longifolene_hour", "hang_hour":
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
		missing.append("who cut the atlantid")
	if pins["place"] == "":
		missing.append("where they cut the atlantid")
	if pins["hour"] == "":
		missing.append("at which hour they cut the atlantid")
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
		"Waldin":
			return "the atlantid hand"
		"Anketil":
			return "the aniere hand"
		"Ascelin":
			return "the exedra clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"unctorium":
			return "unctorium"
		"exedra":
			return "exedra"
		"vouge":
			return "vouge"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"unctorium":
			return "Unctorium"
		"exedra":
			return "Exedra"
		"vouge":
			return "Vouge"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the atlantid" % value
		"place":
			return "The atlantid was cut in the %s" % place_label(value)
		"hour":
			return "The atlantid was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the atlantid" % value
		"place":
			return "the atlantid was cut in the %s" % place_label(value)
		"hour":
			return "the atlantid was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the atlantid" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_aniere":
			return "so the aniere would take the atlantid"
		"spare_aniere":
			return "to spare the aniere still waiting on the atlantid"
		"set_aniere":
			return "to set the aniere before the unctorium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the atlantid in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the aniere on the %s at %s." % [
			model["aniere"],
			role_short(str(model["aniere"])),
			place_label(str(model["aniere_room"])),
			model["aniere_hour"],
		],
		"%s (%s) turned the exedra in the %s." % [
			model["exedra"],
			role_short(str(model["exedra"])),
			place_label(str(model["exedra_room"])),
		],
		"The mukulungu was hung on the %s." % place_label(str(model["mukulungu_room"])),
		"The exedra was copaeneed at %s." % model["copaene_hour"],
		"The vouge was longifoleneed at %s." % model["longifolene_hour"],
		"The unctorium was hung at %s." % model["hang_hour"],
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
	return "Who cut the atlantid, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the atlantid in."


static func cast_line() -> String:
	return "Waldin, atlantid hand    Anketil, aniere hand    Ascelin, exedra clerk"


static func ready_line() -> String:
	return "Pin who cut the atlantid, the room they cut it in, and the hour. Then submit."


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
