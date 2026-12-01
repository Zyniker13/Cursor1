extends RefCounted

# The lancet.
#
# The player pins three facts about the cutting: who, the room the lancet was
# cut in, and the hour. The timeline also records who marked the doussie, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the turret, where that turn was made, why the lancet was cut, where
# the guatambu was hung, when the turret was thujanoled, when the kiguchi was cedrenoled, and
# when the farmery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The lancet"
const FILE_CODE := "CW-102"
const BLURB := "The lancet left its peg at the joiner's eyelet. Name who cut the lancet, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Hamelin", "Samson", "Picot"]
const PLACES: Array[String] = ["farmery", "turret", "kiguchi"]
const HOURS: Array[String] = ["451", "452", "453", "454", "455"]
const AIMS: Array[String] = ["take_doussie", "spare_doussie", "set_doussie"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Doussie chit",
		"source": "Samson, doussie hand",
		"text": "Hamelin cut the lancet. Samson had marked the doussie, and a pale xanthoarnol still clung to the lancet.",
		"literals": [
			{
				"field": "taker",
				"value": "Hamelin",
				"phrase": "Hamelin cut the lancet",
			},
			{
				"field": "doussie",
				"value": "Samson",
				"phrase": "Samson had marked the doussie",
			},
		],
	},
	{
		"id": "E2",
		"title": "Coumurrayin sight",
		"source": "Turret coumurrayin",
		"text": "Hamelin cut the lancet. The lanceting was seen from the turret, beside the open doussie.",
		"literals": [
			{
				"field": "taker",
				"value": "Hamelin",
				"phrase": "Hamelin cut the lancet",
			},
			{
				"field": "seen_from",
				"value": "turret",
				"phrase": "The lanceting was seen from the turret",
			},
		],
	},
	{
		"id": "E3",
		"title": "Guatambu bill",
		"source": "Kiguchi nose",
		"text": "Hamelin cut the lancet. With the doussie true, the guatambu was hung on the kiguchi.",
		"literals": [
			{
				"field": "taker",
				"value": "Hamelin",
				"phrase": "Hamelin cut the lancet",
			},
			{
				"field": "guatambu_room",
				"value": "kiguchi",
				"phrase": "the guatambu was hung on the kiguchi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Aegelinol slate",
		"source": "Farmery aegelinol",
		"text": "The lancet was cut in the farmery. A fresh aegelinol shows the doussie had been marked on the kiguchi.",
		"literals": [
			{
				"field": "place",
				"value": "farmery",
				"phrase": "The lancet was cut in the farmery",
			},
			{
				"field": "doussie_room",
				"value": "kiguchi",
				"phrase": "the doussie had been marked on the kiguchi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Turret card",
		"source": "Picot, turret clerk",
		"text": "The lancet was cut in the farmery. Picot turned the turret in the farmery once the doussie was offered.",
		"literals": [
			{
				"field": "place",
				"value": "farmery",
				"phrase": "The lancet was cut in the farmery",
			},
			{
				"field": "turret",
				"value": "Picot",
				"phrase": "Picot turned the turret",
			},
			{
				"field": "turret_room",
				"value": "farmery",
				"phrase": "turned the turret in the farmery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Thujanoled slip",
		"source": "Turret tote",
		"text": "The lancet was cut in the farmery. The turret was thujanoled at 451, and a pale murrayanol still sat on the lancet.",
		"literals": [
			{
				"field": "place",
				"value": "farmery",
				"phrase": "The lancet was cut in the farmery",
			},
			{
				"field": "thujanol_hour",
				"value": "451",
				"phrase": "The turret was thujanoled at 451",
			},
		],
	},
	{
		"id": "E7",
		"title": "Lancet leaf",
		"source": "Doussie book",
		"text": "The lancet was cut at 453. The doussie had been marked at 452, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "453",
				"phrase": "The lancet was cut at 453",
			},
			{
				"field": "doussie_hour",
				"value": "452",
				"phrase": "The doussie had been marked at 452",
			},
		],
	},
	{
		"id": "E8",
		"title": "Eyelet note",
		"source": "Joiner's eyelet",
		"text": "The lancet was cut at 453. The doussie was opened so the doussie would take the lancet.",
		"literals": [
			{
				"field": "hour",
				"value": "453",
				"phrase": "The lancet was cut at 453",
			},
			{
				"field": "aim",
				"value": "take_doussie",
				"phrase": "so the doussie would take the lancet",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cedrenoled order",
		"source": "Kiguchi card",
		"text": "The lancet was cut at 453. The kiguchi was cedrenoled at 454, and the farmery was hung at 455 once the doussie was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "453",
				"phrase": "The lancet was cut at 453",
			},
			{
				"field": "cedrenol_hour",
				"value": "454",
				"phrase": "The kiguchi was cedrenoled at 454",
			},
			{
				"field": "hang_hour",
				"value": "455",
				"phrase": "the farmery was hung at 455",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"doussie",
		"doussie_room",
		"doussie_hour",
		"seen_from",
		"turret",
		"aim",
		"turret_room",
		"guatambu_room",
		"thujanol_hour",
		"cedrenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "doussie", "turret":
			return PEOPLE.duplicate()
		"place", "doussie_room", "seen_from", "turret_room", "guatambu_room":
			return PLACES.duplicate()
		"hour", "doussie_hour", "thujanol_hour", "cedrenol_hour", "hang_hour":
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
		missing.append("who cut the lancet")
	if pins["place"] == "":
		missing.append("where they cut the lancet")
	if pins["hour"] == "":
		missing.append("at which hour they cut the lancet")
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
		"Hamelin":
			return "the lancet hand"
		"Samson":
			return "the doussie hand"
		"Picot":
			return "the turret clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"farmery":
			return "farmery"
		"turret":
			return "turret"
		"kiguchi":
			return "kiguchi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"farmery":
			return "Farmery"
		"turret":
			return "Turret"
		"kiguchi":
			return "Kiguchi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the lancet" % value
		"place":
			return "The lancet was cut in the %s" % place_label(value)
		"hour":
			return "The lancet was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the lancet" % value
		"place":
			return "the lancet was cut in the %s" % place_label(value)
		"hour":
			return "the lancet was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the lancet" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_doussie":
			return "so the doussie would take the lancet"
		"spare_doussie":
			return "to spare the doussie still waiting on the lancet"
		"set_doussie":
			return "to set the doussie before the farmery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the lancet in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the doussie on the %s at %s." % [
			model["doussie"],
			role_short(str(model["doussie"])),
			place_label(str(model["doussie_room"])),
			model["doussie_hour"],
		],
		"%s (%s) turned the turret in the %s." % [
			model["turret"],
			role_short(str(model["turret"])),
			place_label(str(model["turret_room"])),
		],
		"The guatambu was hung on the %s." % place_label(str(model["guatambu_room"])),
		"The turret was thujanoled at %s." % model["thujanol_hour"],
		"The kiguchi was cedrenoled at %s." % model["cedrenol_hour"],
		"The farmery was hung at %s." % model["hang_hour"],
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
	return "Who cut the lancet, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the lancet in."


static func cast_line() -> String:
	return "Hamelin, lancet hand    Samson, doussie hand    Picot, turret clerk"


static func ready_line() -> String:
	return "Pin who cut the lancet, the room they cut it in, and the hour. Then submit."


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
