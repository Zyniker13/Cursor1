extends RefCounted

# The boss.
#
# The player pins three facts about the cutting: who, the room the boss was
# cut in, and the hour. The timeline also records who marked the kempas, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the sanctuary, where that turn was made, why the boss was cut, where
# the snakewood was hung, when the sanctuary was cajuputed, when the kushihiki was citronellaed, and
# when the spicery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The boss"
const FILE_CODE := "CW-81"
const BLURB := "The boss left its peg at the joiner's faucet. Name who cut the boss, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Sybil", "Sibyl", "Idonea"]
const PLACES: Array[String] = ["spicery", "sanctuary", "kushihiki"]
const HOURS: Array[String] = ["346", "347", "348", "349", "350"]
const AIMS: Array[String] = ["take_kempas", "spare_kempas", "set_kempas"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Kempas chit",
		"source": "Sibyl, kempas hand",
		"text": "Sybil cut the boss. Sibyl had marked the kempas, and a pale psoralen still clung to the boss.",
		"literals": [
			{
				"field": "taker",
				"value": "Sybil",
				"phrase": "Sybil cut the boss",
			},
			{
				"field": "kempas",
				"value": "Sibyl",
				"phrase": "Sibyl had marked the kempas",
			},
		],
	},
	{
		"id": "E2",
		"title": "Bakuchiol sight",
		"source": "Sanctuary bakuchiol",
		"text": "Sybil cut the boss. The bossing was seen from the sanctuary, beside the open kempas.",
		"literals": [
			{
				"field": "taker",
				"value": "Sybil",
				"phrase": "Sybil cut the boss",
			},
			{
				"field": "seen_from",
				"value": "sanctuary",
				"phrase": "The bossing was seen from the sanctuary",
			},
		],
	},
	{
		"id": "E3",
		"title": "Snakewood bill",
		"source": "Kushihiki nose",
		"text": "Sybil cut the boss. With the kempas true, the snakewood was hung on the kushihiki.",
		"literals": [
			{
				"field": "taker",
				"value": "Sybil",
				"phrase": "Sybil cut the boss",
			},
			{
				"field": "snakewood_room",
				"value": "kushihiki",
				"phrase": "the snakewood was hung on the kushihiki",
			},
		],
	},
	{
		"id": "E4",
		"title": "Angelicin slate",
		"source": "Spicery angelicin",
		"text": "The boss was cut in the spicery. A fresh angelicin shows the kempas had been marked on the kushihiki.",
		"literals": [
			{
				"field": "place",
				"value": "spicery",
				"phrase": "The boss was cut in the spicery",
			},
			{
				"field": "kempas_room",
				"value": "kushihiki",
				"phrase": "the kempas had been marked on the kushihiki",
			},
		],
	},
	{
		"id": "E5",
		"title": "Sanctuary card",
		"source": "Idonea, sanctuary clerk",
		"text": "The boss was cut in the spicery. Idonea turned the sanctuary in the spicery once the kempas was offered.",
		"literals": [
			{
				"field": "place",
				"value": "spicery",
				"phrase": "The boss was cut in the spicery",
			},
			{
				"field": "sanctuary",
				"value": "Idonea",
				"phrase": "Idonea turned the sanctuary",
			},
			{
				"field": "sanctuary_room",
				"value": "spicery",
				"phrase": "turned the sanctuary in the spicery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cajuputed slip",
		"source": "Sanctuary tote",
		"text": "The boss was cut in the spicery. The sanctuary was cajuputed at 346, and a pale isobavachalcone still sat on the boss.",
		"literals": [
			{
				"field": "place",
				"value": "spicery",
				"phrase": "The boss was cut in the spicery",
			},
			{
				"field": "cajuput_hour",
				"value": "346",
				"phrase": "The sanctuary was cajuputed at 346",
			},
		],
	},
	{
		"id": "E7",
		"title": "Boss leaf",
		"source": "Kempas book",
		"text": "The boss was cut at 348. The kempas had been marked at 347, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "348",
				"phrase": "The boss was cut at 348",
			},
			{
				"field": "kempas_hour",
				"value": "347",
				"phrase": "The kempas had been marked at 347",
			},
		],
	},
	{
		"id": "E8",
		"title": "Faucet note",
		"source": "Joiner's faucet",
		"text": "The boss was cut at 348. The kempas was opened so the kempas would take the boss.",
		"literals": [
			{
				"field": "hour",
				"value": "348",
				"phrase": "The boss was cut at 348",
			},
			{
				"field": "aim",
				"value": "take_kempas",
				"phrase": "so the kempas would take the boss",
			},
		],
	},
	{
		"id": "E9",
		"title": "Citronellaed order",
		"source": "Kushihiki card",
		"text": "The boss was cut at 348. The kushihiki was citronellaed at 349, and the spicery was hung at 350 once the kempas was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "348",
				"phrase": "The boss was cut at 348",
			},
			{
				"field": "citronella_hour",
				"value": "349",
				"phrase": "The kushihiki was citronellaed at 349",
			},
			{
				"field": "hang_hour",
				"value": "350",
				"phrase": "the spicery was hung at 350",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"kempas",
		"kempas_room",
		"kempas_hour",
		"seen_from",
		"sanctuary",
		"aim",
		"sanctuary_room",
		"snakewood_room",
		"cajuput_hour",
		"citronella_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "kempas", "sanctuary":
			return PEOPLE.duplicate()
		"place", "kempas_room", "seen_from", "sanctuary_room", "snakewood_room":
			return PLACES.duplicate()
		"hour", "kempas_hour", "cajuput_hour", "citronella_hour", "hang_hour":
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
		missing.append("who cut the boss")
	if pins["place"] == "":
		missing.append("where they cut the boss")
	if pins["hour"] == "":
		missing.append("at which hour they cut the boss")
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
		"Sybil":
			return "the boss hand"
		"Sibyl":
			return "the kempas hand"
		"Idonea":
			return "the sanctuary clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"spicery":
			return "spicery"
		"sanctuary":
			return "sanctuary"
		"kushihiki":
			return "kushihiki"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"spicery":
			return "Spicery"
		"sanctuary":
			return "Sanctuary"
		"kushihiki":
			return "Kushihiki"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the boss" % value
		"place":
			return "The boss was cut in the %s" % place_label(value)
		"hour":
			return "The boss was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the boss" % value
		"place":
			return "the boss was cut in the %s" % place_label(value)
		"hour":
			return "the boss was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the boss" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_kempas":
			return "so the kempas would take the boss"
		"spare_kempas":
			return "to spare the kempas still waiting on the boss"
		"set_kempas":
			return "to set the kempas before the spicery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the boss in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the kempas on the %s at %s." % [
			model["kempas"],
			role_short(str(model["kempas"])),
			place_label(str(model["kempas_room"])),
			model["kempas_hour"],
		],
		"%s (%s) turned the sanctuary in the %s." % [
			model["sanctuary"],
			role_short(str(model["sanctuary"])),
			place_label(str(model["sanctuary_room"])),
		],
		"The snakewood was hung on the %s." % place_label(str(model["snakewood_room"])),
		"The sanctuary was cajuputed at %s." % model["cajuput_hour"],
		"The kushihiki was citronellaed at %s." % model["citronella_hour"],
		"The spicery was hung at %s." % model["hang_hour"],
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
	return "Who cut the boss, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the boss in."


static func cast_line() -> String:
	return "Sybil, boss hand    Sibyl, kempas hand    Idonea, sanctuary clerk"


static func ready_line() -> String:
	return "Pin who cut the boss, the room they cut it in, and the hour. Then submit."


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
