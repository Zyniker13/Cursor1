extends RefCounted

# The crocket.
#
# The player pins three facts about the cutting: who, the room the crocket was
# cut in, and the hour. The timeline also records who marked the sapelli, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the dormer, where that turn was made, why the crocket was cut, where
# the izombe was hung, when the dormer was oplodioled, when the katana was shiromodioled, and
# when the nightstair was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The crocket"
const FILE_CODE := "CW-111"
const BLURB := "The crocket left its peg at the joiner's buntline. Name who cut the crocket, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Durand", "Eustace", "Herbert"]
const PLACES: Array[String] = ["nightstair", "dormer", "katana"]
const HOURS: Array[String] = ["496", "497", "498", "499", "500"]
const AIMS: Array[String] = ["take_sapelli", "spare_sapelli", "set_sapelli"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Sapelli chit",
		"source": "Eustace, sapelli hand",
		"text": "Durand cut the crocket. Eustace had marked the sapelli, and a pale fustin still clung to the crocket.",
		"literals": [
			{
				"field": "taker",
				"value": "Durand",
				"phrase": "Durand cut the crocket",
			},
			{
				"field": "sapelli",
				"value": "Eustace",
				"phrase": "Eustace had marked the sapelli",
			},
		],
	},
	{
		"id": "E2",
		"title": "Diosmin sight",
		"source": "Dormer diosmin",
		"text": "Durand cut the crocket. The crocketing was seen from the dormer, beside the open sapelli.",
		"literals": [
			{
				"field": "taker",
				"value": "Durand",
				"phrase": "Durand cut the crocket",
			},
			{
				"field": "seen_from",
				"value": "dormer",
				"phrase": "The crocketing was seen from the dormer",
			},
		],
	},
	{
		"id": "E3",
		"title": "Izombe bill",
		"source": "Katana nose",
		"text": "Durand cut the crocket. With the sapelli true, the izombe was hung on the katana.",
		"literals": [
			{
				"field": "taker",
				"value": "Durand",
				"phrase": "Durand cut the crocket",
			},
			{
				"field": "izombe_room",
				"value": "katana",
				"phrase": "the izombe was hung on the katana",
			},
		],
	},
	{
		"id": "E4",
		"title": "Aromadendrin slate",
		"source": "Nightstair aromadendrin",
		"text": "The crocket was cut in the nightstair. A fresh aromadendrin shows the sapelli had been marked on the katana.",
		"literals": [
			{
				"field": "place",
				"value": "nightstair",
				"phrase": "The crocket was cut in the nightstair",
			},
			{
				"field": "sapelli_room",
				"value": "katana",
				"phrase": "the sapelli had been marked on the katana",
			},
		],
	},
	{
		"id": "E5",
		"title": "Dormer card",
		"source": "Herbert, dormer clerk",
		"text": "The crocket was cut in the nightstair. Herbert turned the dormer in the nightstair once the sapelli was offered.",
		"literals": [
			{
				"field": "place",
				"value": "nightstair",
				"phrase": "The crocket was cut in the nightstair",
			},
			{
				"field": "dormer",
				"value": "Herbert",
				"phrase": "Herbert turned the dormer",
			},
			{
				"field": "dormer_room",
				"value": "nightstair",
				"phrase": "turned the dormer in the nightstair",
			},
		],
	},
	{
		"id": "E6",
		"title": "Oplodioled slip",
		"source": "Dormer tote",
		"text": "The crocket was cut in the nightstair. The dormer was oplodioled at 496, and a pale eriodictyol still sat on the crocket.",
		"literals": [
			{
				"field": "place",
				"value": "nightstair",
				"phrase": "The crocket was cut in the nightstair",
			},
			{
				"field": "oplodiol_hour",
				"value": "496",
				"phrase": "The dormer was oplodioled at 496",
			},
		],
	},
	{
		"id": "E7",
		"title": "Crocket leaf",
		"source": "Sapelli book",
		"text": "The crocket was cut at 498. The sapelli had been marked at 497, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "498",
				"phrase": "The crocket was cut at 498",
			},
			{
				"field": "sapelli_hour",
				"value": "497",
				"phrase": "The sapelli had been marked at 497",
			},
		],
	},
	{
		"id": "E8",
		"title": "Buntline note",
		"source": "Joiner's buntline",
		"text": "The crocket was cut at 498. The sapelli was opened so the sapelli would take the crocket.",
		"literals": [
			{
				"field": "hour",
				"value": "498",
				"phrase": "The crocket was cut at 498",
			},
			{
				"field": "aim",
				"value": "take_sapelli",
				"phrase": "so the sapelli would take the crocket",
			},
		],
	},
	{
		"id": "E9",
		"title": "Shiromodioled order",
		"source": "Katana card",
		"text": "The crocket was cut at 498. The katana was shiromodioled at 499, and the nightstair was hung at 500 once the sapelli was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "498",
				"phrase": "The crocket was cut at 498",
			},
			{
				"field": "shiromodiol_hour",
				"value": "499",
				"phrase": "The katana was shiromodioled at 499",
			},
			{
				"field": "hang_hour",
				"value": "500",
				"phrase": "the nightstair was hung at 500",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"sapelli",
		"sapelli_room",
		"sapelli_hour",
		"seen_from",
		"dormer",
		"aim",
		"dormer_room",
		"izombe_room",
		"oplodiol_hour",
		"shiromodiol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "sapelli", "dormer":
			return PEOPLE.duplicate()
		"place", "sapelli_room", "seen_from", "dormer_room", "izombe_room":
			return PLACES.duplicate()
		"hour", "sapelli_hour", "oplodiol_hour", "shiromodiol_hour", "hang_hour":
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
		missing.append("who cut the crocket")
	if pins["place"] == "":
		missing.append("where they cut the crocket")
	if pins["hour"] == "":
		missing.append("at which hour they cut the crocket")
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
		"Durand":
			return "the crocket hand"
		"Eustace":
			return "the sapelli hand"
		"Herbert":
			return "the dormer clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"nightstair":
			return "nightstair"
		"dormer":
			return "dormer"
		"katana":
			return "katana"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"nightstair":
			return "Nightstair"
		"dormer":
			return "Dormer"
		"katana":
			return "Katana"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the crocket" % value
		"place":
			return "The crocket was cut in the %s" % place_label(value)
		"hour":
			return "The crocket was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the crocket" % value
		"place":
			return "the crocket was cut in the %s" % place_label(value)
		"hour":
			return "the crocket was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the crocket" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_sapelli":
			return "so the sapelli would take the crocket"
		"spare_sapelli":
			return "to spare the sapelli still waiting on the crocket"
		"set_sapelli":
			return "to set the sapelli before the nightstair was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the crocket in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the sapelli on the %s at %s." % [
			model["sapelli"],
			role_short(str(model["sapelli"])),
			place_label(str(model["sapelli_room"])),
			model["sapelli_hour"],
		],
		"%s (%s) turned the dormer in the %s." % [
			model["dormer"],
			role_short(str(model["dormer"])),
			place_label(str(model["dormer_room"])),
		],
		"The izombe was hung on the %s." % place_label(str(model["izombe_room"])),
		"The dormer was oplodioled at %s." % model["oplodiol_hour"],
		"The katana was shiromodioled at %s." % model["shiromodiol_hour"],
		"The nightstair was hung at %s." % model["hang_hour"],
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
	return "Who cut the crocket, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the crocket in."


static func cast_line() -> String:
	return "Durand, crocket hand    Eustace, sapelli hand    Herbert, dormer clerk"


static func ready_line() -> String:
	return "Pin who cut the crocket, the room they cut it in, and the hour. Then submit."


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
