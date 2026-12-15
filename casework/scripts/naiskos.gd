extends RefCounted

# The naiskos.
#
# The player pins three facts about the cutting: who, the room the naiskos was
# cut in, and the hour. The timeline also records who marked the mandioqueira, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the akroterion, where that turn was made, why the naiskos was cut, where
# the castanheira was hung, when the akroterion was zizaeneed, when the lochaber was khusimeneed, and
# when the oecus was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The naiskos"
const FILE_CODE := "CW-135"
const BLURB := "The naiskos left its peg at the joiner's laniard. Name who cut the naiskos, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Oddo", "Guanel", "Helto"]
const PLACES: Array[String] = ["oecus", "akroterion", "lochaber"]
const HOURS: Array[String] = ["616", "617", "618", "619", "620"]
const AIMS: Array[String] = ["take_mandioqueira", "spare_mandioqueira", "set_mandioqueira"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Mandioqueira chit",
		"source": "Guanel, mandioqueira hand",
		"text": "Oddo cut the naiskos. Guanel had marked the mandioqueira, and a pale carthamin still clung to the naiskos.",
		"literals": [
			{
				"field": "taker",
				"value": "Oddo",
				"phrase": "Oddo cut the naiskos",
			},
			{
				"field": "mandioqueira",
				"value": "Guanel",
				"phrase": "Guanel had marked the mandioqueira",
			},
		],
	},
	{
		"id": "E2",
		"title": "Fucoxanthin sight",
		"source": "Akroterion fucoxanthin",
		"text": "Oddo cut the naiskos. The naiskosing was seen from the akroterion, beside the open mandioqueira.",
		"literals": [
			{
				"field": "taker",
				"value": "Oddo",
				"phrase": "Oddo cut the naiskos",
			},
			{
				"field": "seen_from",
				"value": "akroterion",
				"phrase": "The naiskosing was seen from the akroterion",
			},
		],
	},
	{
		"id": "E3",
		"title": "Castanheira bill",
		"source": "Lochaber nose",
		"text": "Oddo cut the naiskos. With the mandioqueira true, the castanheira was hung on the lochaber.",
		"literals": [
			{
				"field": "taker",
				"value": "Oddo",
				"phrase": "Oddo cut the naiskos",
			},
			{
				"field": "castanheira_room",
				"value": "lochaber",
				"phrase": "the castanheira was hung on the lochaber",
			},
		],
	},
	{
		"id": "E4",
		"title": "Diadinoxanthin slate",
		"source": "Oecus diadinoxanthin",
		"text": "The naiskos was cut in the oecus. A fresh diadinoxanthin shows the mandioqueira had been marked on the lochaber.",
		"literals": [
			{
				"field": "place",
				"value": "oecus",
				"phrase": "The naiskos was cut in the oecus",
			},
			{
				"field": "mandioqueira_room",
				"value": "lochaber",
				"phrase": "the mandioqueira had been marked on the lochaber",
			},
		],
	},
	{
		"id": "E5",
		"title": "Akroterion card",
		"source": "Helto, akroterion clerk",
		"text": "The naiskos was cut in the oecus. Helto turned the akroterion in the oecus once the mandioqueira was offered.",
		"literals": [
			{
				"field": "place",
				"value": "oecus",
				"phrase": "The naiskos was cut in the oecus",
			},
			{
				"field": "akroterion",
				"value": "Helto",
				"phrase": "Helto turned the akroterion",
			},
			{
				"field": "akroterion_room",
				"value": "oecus",
				"phrase": "turned the akroterion in the oecus",
			},
		],
	},
	{
		"id": "E6",
		"title": "Zizaeneed slip",
		"source": "Akroterion tote",
		"text": "The naiskos was cut in the oecus. The akroterion was zizaeneed at 616, and a pale diatoxanthin still sat on the naiskos.",
		"literals": [
			{
				"field": "place",
				"value": "oecus",
				"phrase": "The naiskos was cut in the oecus",
			},
			{
				"field": "zizaene_hour",
				"value": "616",
				"phrase": "The akroterion was zizaeneed at 616",
			},
		],
	},
	{
		"id": "E7",
		"title": "Naiskos leaf",
		"source": "Mandioqueira book",
		"text": "The naiskos was cut at 618. The mandioqueira had been marked at 617, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "618",
				"phrase": "The naiskos was cut at 618",
			},
			{
				"field": "mandioqueira_hour",
				"value": "617",
				"phrase": "The mandioqueira had been marked at 617",
			},
		],
	},
	{
		"id": "E8",
		"title": "Laniard note",
		"source": "Joiner's laniard",
		"text": "The naiskos was cut at 618. The mandioqueira was opened so the mandioqueira would take the naiskos.",
		"literals": [
			{
				"field": "hour",
				"value": "618",
				"phrase": "The naiskos was cut at 618",
			},
			{
				"field": "aim",
				"value": "take_mandioqueira",
				"phrase": "so the mandioqueira would take the naiskos",
			},
		],
	},
	{
		"id": "E9",
		"title": "Khusimeneed order",
		"source": "Lochaber card",
		"text": "The naiskos was cut at 618. The lochaber was khusimeneed at 619, and the oecus was hung at 620 once the mandioqueira was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "618",
				"phrase": "The naiskos was cut at 618",
			},
			{
				"field": "khusimene_hour",
				"value": "619",
				"phrase": "The lochaber was khusimeneed at 619",
			},
			{
				"field": "hang_hour",
				"value": "620",
				"phrase": "the oecus was hung at 620",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"mandioqueira",
		"mandioqueira_room",
		"mandioqueira_hour",
		"seen_from",
		"akroterion",
		"aim",
		"akroterion_room",
		"castanheira_room",
		"zizaene_hour",
		"khusimene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "mandioqueira", "akroterion":
			return PEOPLE.duplicate()
		"place", "mandioqueira_room", "seen_from", "akroterion_room", "castanheira_room":
			return PLACES.duplicate()
		"hour", "mandioqueira_hour", "zizaene_hour", "khusimene_hour", "hang_hour":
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
		missing.append("who cut the naiskos")
	if pins["place"] == "":
		missing.append("where they cut the naiskos")
	if pins["hour"] == "":
		missing.append("at which hour they cut the naiskos")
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
		"Oddo":
			return "the naiskos hand"
		"Guanel":
			return "the mandioqueira hand"
		"Helto":
			return "the akroterion clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"oecus":
			return "oecus"
		"akroterion":
			return "akroterion"
		"lochaber":
			return "lochaber"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"oecus":
			return "Oecus"
		"akroterion":
			return "Akroterion"
		"lochaber":
			return "Lochaber"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the naiskos" % value
		"place":
			return "The naiskos was cut in the %s" % place_label(value)
		"hour":
			return "The naiskos was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the naiskos" % value
		"place":
			return "the naiskos was cut in the %s" % place_label(value)
		"hour":
			return "the naiskos was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the naiskos" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_mandioqueira":
			return "so the mandioqueira would take the naiskos"
		"spare_mandioqueira":
			return "to spare the mandioqueira still waiting on the naiskos"
		"set_mandioqueira":
			return "to set the mandioqueira before the oecus was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the naiskos in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the mandioqueira on the %s at %s." % [
			model["mandioqueira"],
			role_short(str(model["mandioqueira"])),
			place_label(str(model["mandioqueira_room"])),
			model["mandioqueira_hour"],
		],
		"%s (%s) turned the akroterion in the %s." % [
			model["akroterion"],
			role_short(str(model["akroterion"])),
			place_label(str(model["akroterion_room"])),
		],
		"The castanheira was hung on the %s." % place_label(str(model["castanheira_room"])),
		"The akroterion was zizaeneed at %s." % model["zizaene_hour"],
		"The lochaber was khusimeneed at %s." % model["khusimene_hour"],
		"The oecus was hung at %s." % model["hang_hour"],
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
	return "Who cut the naiskos, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the naiskos in."


static func cast_line() -> String:
	return "Oddo, naiskos hand    Guanel, mandioqueira hand    Helto, akroterion clerk"


static func ready_line() -> String:
	return "Pin who cut the naiskos, the room they cut it in, and the hour. Then submit."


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
