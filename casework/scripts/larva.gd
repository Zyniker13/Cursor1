extends RefCounted

# The larva.
#
# The player pins three facts about the cutting: who, the room the larva was
# cut in, and the hour. The timeline also records who marked the tupelo, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the machicolation, where that turn was made, why the larva was cut, where
# the willow was hung, when the machicolation was hirsuteneed, when the daneaxe was quadroneed, and
# when the lararium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The larva"
const FILE_CODE := "CW-156"
const BLURB := "The larva left its peg at the joiner's batten. Name who cut the larva, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wulfhere", "Aethelbald", "Aethelberht"]
const PLACES: Array[String] = ["lararium", "machicolation", "daneaxe"]
const HOURS: Array[String] = ["721", "722", "723", "724", "725"]
const AIMS: Array[String] = ["take_tupelo", "spare_tupelo", "set_tupelo"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Tupelo chit",
		"source": "Aethelbald, tupelo hand",
		"text": "Wulfhere cut the larva. Aethelbald had marked the tupelo, and a pale copareolatin still clung to the larva.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfhere",
				"phrase": "Wulfhere cut the larva",
			},
			{
				"field": "tupelo",
				"value": "Aethelbald",
				"phrase": "Aethelbald had marked the tupelo",
			},
		],
	},
	{
		"id": "E2",
		"title": "Knipholone sight",
		"source": "Machicolation knipholone",
		"text": "Wulfhere cut the larva. The larvaing was seen from the machicolation, beside the open tupelo.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfhere",
				"phrase": "Wulfhere cut the larva",
			},
			{
				"field": "seen_from",
				"value": "machicolation",
				"phrase": "The larvaing was seen from the machicolation",
			},
		],
	},
	{
		"id": "E3",
		"title": "Willow bill",
		"source": "Daneaxe nose",
		"text": "Wulfhere cut the larva. With the tupelo true, the willow was hung on the daneaxe.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfhere",
				"phrase": "Wulfhere cut the larva",
			},
			{
				"field": "willow_room",
				"value": "daneaxe",
				"phrase": "the willow was hung on the daneaxe",
			},
		],
	},
	{
		"id": "E4",
		"title": "Aloesaponarin slate",
		"source": "Lararium aloesaponarin",
		"text": "The larva was cut in the lararium. A fresh aloesaponarin shows the tupelo had been marked on the daneaxe.",
		"literals": [
			{
				"field": "place",
				"value": "lararium",
				"phrase": "The larva was cut in the lararium",
			},
			{
				"field": "tupelo_room",
				"value": "daneaxe",
				"phrase": "the tupelo had been marked on the daneaxe",
			},
		],
	},
	{
		"id": "E5",
		"title": "Machicolation card",
		"source": "Aethelberht, machicolation clerk",
		"text": "The larva was cut in the lararium. Aethelberht turned the machicolation in the lararium once the tupelo was offered.",
		"literals": [
			{
				"field": "place",
				"value": "lararium",
				"phrase": "The larva was cut in the lararium",
			},
			{
				"field": "machicolation",
				"value": "Aethelberht",
				"phrase": "Aethelberht turned the machicolation",
			},
			{
				"field": "machicolation_room",
				"value": "lararium",
				"phrase": "turned the machicolation in the lararium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Hirsuteneed slip",
		"source": "Machicolation tote",
		"text": "The larva was cut in the lararium. The machicolation was hirsuteneed at 721, and a pale aloechrysone still sat on the larva.",
		"literals": [
			{
				"field": "place",
				"value": "lararium",
				"phrase": "The larva was cut in the lararium",
			},
			{
				"field": "hirsutene_hour",
				"value": "721",
				"phrase": "The machicolation was hirsuteneed at 721",
			},
		],
	},
	{
		"id": "E7",
		"title": "Larva leaf",
		"source": "Tupelo book",
		"text": "The larva was cut at 723. The tupelo had been marked at 722, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "723",
				"phrase": "The larva was cut at 723",
			},
			{
				"field": "tupelo_hour",
				"value": "722",
				"phrase": "The tupelo had been marked at 722",
			},
		],
	},
	{
		"id": "E8",
		"title": "Batten note",
		"source": "Joiner's batten",
		"text": "The larva was cut at 723. The tupelo was opened so the tupelo would take the larva.",
		"literals": [
			{
				"field": "hour",
				"value": "723",
				"phrase": "The larva was cut at 723",
			},
			{
				"field": "aim",
				"value": "take_tupelo",
				"phrase": "so the tupelo would take the larva",
			},
		],
	},
	{
		"id": "E9",
		"title": "Quadroneed order",
		"source": "Daneaxe card",
		"text": "The larva was cut at 723. The daneaxe was quadroneed at 724, and the lararium was hung at 725 once the tupelo was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "723",
				"phrase": "The larva was cut at 723",
			},
			{
				"field": "quadrone_hour",
				"value": "724",
				"phrase": "The daneaxe was quadroneed at 724",
			},
			{
				"field": "hang_hour",
				"value": "725",
				"phrase": "the lararium was hung at 725",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"tupelo",
		"tupelo_room",
		"tupelo_hour",
		"seen_from",
		"machicolation",
		"aim",
		"machicolation_room",
		"willow_room",
		"hirsutene_hour",
		"quadrone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "tupelo", "machicolation":
			return PEOPLE.duplicate()
		"place", "tupelo_room", "seen_from", "machicolation_room", "willow_room":
			return PLACES.duplicate()
		"hour", "tupelo_hour", "hirsutene_hour", "quadrone_hour", "hang_hour":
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
		missing.append("who cut the larva")
	if pins["place"] == "":
		missing.append("where they cut the larva")
	if pins["hour"] == "":
		missing.append("at which hour they cut the larva")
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
		"Wulfhere":
			return "the larva hand"
		"Aethelbald":
			return "the tupelo hand"
		"Aethelberht":
			return "the machicolation clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"lararium":
			return "lararium"
		"machicolation":
			return "machicolation"
		"daneaxe":
			return "daneaxe"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"lararium":
			return "Lararium"
		"machicolation":
			return "Machicolation"
		"daneaxe":
			return "Daneaxe"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the larva" % value
		"place":
			return "The larva was cut in the %s" % place_label(value)
		"hour":
			return "The larva was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the larva" % value
		"place":
			return "the larva was cut in the %s" % place_label(value)
		"hour":
			return "the larva was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the larva" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_tupelo":
			return "so the tupelo would take the larva"
		"spare_tupelo":
			return "to spare the tupelo still waiting on the larva"
		"set_tupelo":
			return "to set the tupelo before the lararium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the larva in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the tupelo on the %s at %s." % [
			model["tupelo"],
			role_short(str(model["tupelo"])),
			place_label(str(model["tupelo_room"])),
			model["tupelo_hour"],
		],
		"%s (%s) turned the machicolation in the %s." % [
			model["machicolation"],
			role_short(str(model["machicolation"])),
			place_label(str(model["machicolation_room"])),
		],
		"The willow was hung on the %s." % place_label(str(model["willow_room"])),
		"The machicolation was hirsuteneed at %s." % model["hirsutene_hour"],
		"The daneaxe was quadroneed at %s." % model["quadrone_hour"],
		"The lararium was hung at %s." % model["hang_hour"],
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
	return "Who cut the larva, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the larva in."


static func cast_line() -> String:
	return "Wulfhere, larva hand    Aethelbald, tupelo hand    Aethelberht, machicolation clerk"


static func ready_line() -> String:
	return "Pin who cut the larva, the room they cut it in, and the hour. Then submit."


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
