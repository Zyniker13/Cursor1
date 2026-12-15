extends RefCounted

# The menhir.
#
# The player pins three facts about the cutting: who, the room the menhir was
# cut in, and the hour. The timeline also records who marked the belian, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the lowside, where that turn was made, why the menhir was cut, where
# the alerce was hung, when the lowside was avaroneed, when the surujin was longifololed, and
# when the ossuary was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The menhir"
const FILE_CODE := "CW-164"
const BLURB := "The menhir left its peg at the joiner's swaying. Name who cut the menhir, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ceolnoth", "Aethelheard", "Aethelhard"]
const PLACES: Array[String] = ["ossuary", "lowside", "surujin"]
const HOURS: Array[String] = ["761", "762", "763", "764", "765"]
const AIMS: Array[String] = ["take_belian", "spare_belian", "set_belian"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Belian chit",
		"source": "Aethelheard, belian hand",
		"text": "Ceolnoth cut the menhir. Aethelheard had marked the belian, and a pale fumigatin still clung to the menhir.",
		"literals": [
			{
				"field": "taker",
				"value": "Ceolnoth",
				"phrase": "Ceolnoth cut the menhir",
			},
			{
				"field": "belian",
				"value": "Aethelheard",
				"phrase": "Aethelheard had marked the belian",
			},
		],
	},
	{
		"id": "E2",
		"title": "Rubroglaucin sight",
		"source": "Lowside rubroglaucin",
		"text": "Ceolnoth cut the menhir. The menhiring was seen from the lowside, beside the open belian.",
		"literals": [
			{
				"field": "taker",
				"value": "Ceolnoth",
				"phrase": "Ceolnoth cut the menhir",
			},
			{
				"field": "seen_from",
				"value": "lowside",
				"phrase": "The menhiring was seen from the lowside",
			},
		],
	},
	{
		"id": "E3",
		"title": "Alerce bill",
		"source": "Surujin nose",
		"text": "Ceolnoth cut the menhir. With the belian true, the alerce was hung on the surujin.",
		"literals": [
			{
				"field": "taker",
				"value": "Ceolnoth",
				"phrase": "Ceolnoth cut the menhir",
			},
			{
				"field": "alerce_room",
				"value": "surujin",
				"phrase": "the alerce was hung on the surujin",
			},
		],
	},
	{
		"id": "E4",
		"title": "Bostrycoidin slate",
		"source": "Ossuary bostrycoidin",
		"text": "The menhir was cut in the ossuary. A fresh bostrycoidin shows the belian had been marked on the surujin.",
		"literals": [
			{
				"field": "place",
				"value": "ossuary",
				"phrase": "The menhir was cut in the ossuary",
			},
			{
				"field": "belian_room",
				"value": "surujin",
				"phrase": "the belian had been marked on the surujin",
			},
		],
	},
	{
		"id": "E5",
		"title": "Lowside card",
		"source": "Aethelhard, lowside clerk",
		"text": "The menhir was cut in the ossuary. Aethelhard turned the lowside in the ossuary once the belian was offered.",
		"literals": [
			{
				"field": "place",
				"value": "ossuary",
				"phrase": "The menhir was cut in the ossuary",
			},
			{
				"field": "lowside",
				"value": "Aethelhard",
				"phrase": "Aethelhard turned the lowside",
			},
			{
				"field": "lowside_room",
				"value": "ossuary",
				"phrase": "turned the lowside in the ossuary",
			},
		],
	},
	{
		"id": "E6",
		"title": "Avaroneed slip",
		"source": "Lowside tote",
		"text": "The menhir was cut in the ossuary. The lowside was avaroneed at 761, and a pale phaeomelanin still sat on the menhir.",
		"literals": [
			{
				"field": "place",
				"value": "ossuary",
				"phrase": "The menhir was cut in the ossuary",
			},
			{
				"field": "avarone_hour",
				"value": "761",
				"phrase": "The lowside was avaroneed at 761",
			},
		],
	},
	{
		"id": "E7",
		"title": "Menhir leaf",
		"source": "Belian book",
		"text": "The menhir was cut at 763. The belian had been marked at 762, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "763",
				"phrase": "The menhir was cut at 763",
			},
			{
				"field": "belian_hour",
				"value": "762",
				"phrase": "The belian had been marked at 762",
			},
		],
	},
	{
		"id": "E8",
		"title": "Swaying note",
		"source": "Joiner's swaying",
		"text": "The menhir was cut at 763. The belian was opened so the belian would take the menhir.",
		"literals": [
			{
				"field": "hour",
				"value": "763",
				"phrase": "The menhir was cut at 763",
			},
			{
				"field": "aim",
				"value": "take_belian",
				"phrase": "so the belian would take the menhir",
			},
		],
	},
	{
		"id": "E9",
		"title": "Longifololed order",
		"source": "Surujin card",
		"text": "The menhir was cut at 763. The surujin was longifololed at 764, and the ossuary was hung at 765 once the belian was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "763",
				"phrase": "The menhir was cut at 763",
			},
			{
				"field": "longifolol_hour",
				"value": "764",
				"phrase": "The surujin was longifololed at 764",
			},
			{
				"field": "hang_hour",
				"value": "765",
				"phrase": "the ossuary was hung at 765",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"belian",
		"belian_room",
		"belian_hour",
		"seen_from",
		"lowside",
		"aim",
		"lowside_room",
		"alerce_room",
		"avarone_hour",
		"longifolol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "belian", "lowside":
			return PEOPLE.duplicate()
		"place", "belian_room", "seen_from", "lowside_room", "alerce_room":
			return PLACES.duplicate()
		"hour", "belian_hour", "avarone_hour", "longifolol_hour", "hang_hour":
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
		missing.append("who cut the menhir")
	if pins["place"] == "":
		missing.append("where they cut the menhir")
	if pins["hour"] == "":
		missing.append("at which hour they cut the menhir")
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
		"Ceolnoth":
			return "the menhir hand"
		"Aethelheard":
			return "the belian hand"
		"Aethelhard":
			return "the lowside clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"ossuary":
			return "ossuary"
		"lowside":
			return "lowside"
		"surujin":
			return "surujin"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"ossuary":
			return "Ossuary"
		"lowside":
			return "Lowside"
		"surujin":
			return "Surujin"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the menhir" % value
		"place":
			return "The menhir was cut in the %s" % place_label(value)
		"hour":
			return "The menhir was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the menhir" % value
		"place":
			return "the menhir was cut in the %s" % place_label(value)
		"hour":
			return "the menhir was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the menhir" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_belian":
			return "so the belian would take the menhir"
		"spare_belian":
			return "to spare the belian still waiting on the menhir"
		"set_belian":
			return "to set the belian before the ossuary was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the menhir in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the belian on the %s at %s." % [
			model["belian"],
			role_short(str(model["belian"])),
			place_label(str(model["belian_room"])),
			model["belian_hour"],
		],
		"%s (%s) turned the lowside in the %s." % [
			model["lowside"],
			role_short(str(model["lowside"])),
			place_label(str(model["lowside_room"])),
		],
		"The alerce was hung on the %s." % place_label(str(model["alerce_room"])),
		"The lowside was avaroneed at %s." % model["avarone_hour"],
		"The surujin was longifololed at %s." % model["longifolol_hour"],
		"The ossuary was hung at %s." % model["hang_hour"],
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
	return "Who cut the menhir, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the menhir in."


static func cast_line() -> String:
	return "Ceolnoth, menhir hand    Aethelheard, belian hand    Aethelhard, lowside clerk"


static func ready_line() -> String:
	return "Pin who cut the menhir, the room they cut it in, and the hour. Then submit."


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
