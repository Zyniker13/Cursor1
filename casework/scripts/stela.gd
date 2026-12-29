extends RefCounted

# The stela.
#
# The player pins three facts about the cutting: who, the room the stela was
# cut in, and the hour. The timeline also records who marked the khaya, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the escarp, where that turn was made, why the stela was cut, where
# the zelkova was hung, when the escarp was artabsined, when the shikomizue was damsined, and
# when the sepulchre was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The stela"
const FILE_CODE := "CW-169"
const BLURB := "The stela left its peg at the joiner's snaking. Name who cut the stela, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Egferth", "Egfrid", "Egfrith"]
const PLACES: Array[String] = ["sepulchre", "escarp", "shikomizue"]
const HOURS: Array[String] = ["786", "787", "788", "789", "790"]
const AIMS: Array[String] = ["take_khaya", "spare_khaya", "set_khaya"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Khaya chit",
		"source": "Egfrid, khaya hand",
		"text": "Egferth cut the stela. Egfrid had marked the khaya, and a pale monascin still clung to the stela.",
		"literals": [
			{
				"field": "taker",
				"value": "Egferth",
				"phrase": "Egferth cut the stela",
			},
			{
				"field": "khaya",
				"value": "Egfrid",
				"phrase": "Egfrid had marked the khaya",
			},
		],
	},
	{
		"id": "E2",
		"title": "Draconin sight",
		"source": "Escarp draconin",
		"text": "Egferth cut the stela. The stelaing was seen from the escarp, beside the open khaya.",
		"literals": [
			{
				"field": "taker",
				"value": "Egferth",
				"phrase": "Egferth cut the stela",
			},
			{
				"field": "seen_from",
				"value": "escarp",
				"phrase": "The stelaing was seen from the escarp",
			},
		],
	},
	{
		"id": "E3",
		"title": "Zelkova bill",
		"source": "Shikomizue nose",
		"text": "Egferth cut the stela. With the khaya true, the zelkova was hung on the shikomizue.",
		"literals": [
			{
				"field": "taker",
				"value": "Egferth",
				"phrase": "Egferth cut the stela",
			},
			{
				"field": "zelkova_room",
				"value": "shikomizue",
				"phrase": "the zelkova was hung on the shikomizue",
			},
		],
	},
	{
		"id": "E4",
		"title": "Bulgarhodin slate",
		"source": "Sepulchre bulgarhodin",
		"text": "The stela was cut in the sepulchre. A fresh bulgarhodin shows the khaya had been marked on the shikomizue.",
		"literals": [
			{
				"field": "place",
				"value": "sepulchre",
				"phrase": "The stela was cut in the sepulchre",
			},
			{
				"field": "khaya_room",
				"value": "shikomizue",
				"phrase": "the khaya had been marked on the shikomizue",
			},
		],
	},
	{
		"id": "E5",
		"title": "Escarp card",
		"source": "Egfrith, escarp clerk",
		"text": "The stela was cut in the sepulchre. Egfrith turned the escarp in the sepulchre once the khaya was offered.",
		"literals": [
			{
				"field": "place",
				"value": "sepulchre",
				"phrase": "The stela was cut in the sepulchre",
			},
			{
				"field": "escarp",
				"value": "Egfrith",
				"phrase": "Egfrith turned the escarp",
			},
			{
				"field": "escarp_room",
				"value": "sepulchre",
				"phrase": "turned the escarp in the sepulchre",
			},
		],
	},
	{
		"id": "E6",
		"title": "Artabsined slip",
		"source": "Escarp tote",
		"text": "The stela was cut in the sepulchre. The escarp was artabsined at 786, and a pale dramada still sat on the stela.",
		"literals": [
			{
				"field": "place",
				"value": "sepulchre",
				"phrase": "The stela was cut in the sepulchre",
			},
			{
				"field": "artabsin_hour",
				"value": "786",
				"phrase": "The escarp was artabsined at 786",
			},
		],
	},
	{
		"id": "E7",
		"title": "Stela leaf",
		"source": "Khaya book",
		"text": "The stela was cut at 788. The khaya had been marked at 787, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "788",
				"phrase": "The stela was cut at 788",
			},
			{
				"field": "khaya_hour",
				"value": "787",
				"phrase": "The khaya had been marked at 787",
			},
		],
	},
	{
		"id": "E8",
		"title": "Snaking note",
		"source": "Joiner's snaking",
		"text": "The stela was cut at 788. The khaya was opened so the khaya would take the stela.",
		"literals": [
			{
				"field": "hour",
				"value": "788",
				"phrase": "The stela was cut at 788",
			},
			{
				"field": "aim",
				"value": "take_khaya",
				"phrase": "so the khaya would take the stela",
			},
		],
	},
	{
		"id": "E9",
		"title": "Damsined order",
		"source": "Shikomizue card",
		"text": "The stela was cut at 788. The shikomizue was damsined at 789, and the sepulchre was hung at 790 once the khaya was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "788",
				"phrase": "The stela was cut at 788",
			},
			{
				"field": "damsin_hour",
				"value": "789",
				"phrase": "The shikomizue was damsined at 789",
			},
			{
				"field": "hang_hour",
				"value": "790",
				"phrase": "the sepulchre was hung at 790",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"khaya",
		"khaya_room",
		"khaya_hour",
		"seen_from",
		"escarp",
		"aim",
		"escarp_room",
		"zelkova_room",
		"artabsin_hour",
		"damsin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "khaya", "escarp":
			return PEOPLE.duplicate()
		"place", "khaya_room", "seen_from", "escarp_room", "zelkova_room":
			return PLACES.duplicate()
		"hour", "khaya_hour", "artabsin_hour", "damsin_hour", "hang_hour":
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
		missing.append("who cut the stela")
	if pins["place"] == "":
		missing.append("where they cut the stela")
	if pins["hour"] == "":
		missing.append("at which hour they cut the stela")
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
		"Egferth":
			return "the stela hand"
		"Egfrid":
			return "the khaya hand"
		"Egfrith":
			return "the escarp clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"sepulchre":
			return "sepulchre"
		"escarp":
			return "escarp"
		"shikomizue":
			return "shikomizue"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"sepulchre":
			return "Sepulchre"
		"escarp":
			return "Escarp"
		"shikomizue":
			return "Shikomizue"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the stela" % value
		"place":
			return "The stela was cut in the %s" % place_label(value)
		"hour":
			return "The stela was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the stela" % value
		"place":
			return "the stela was cut in the %s" % place_label(value)
		"hour":
			return "the stela was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the stela" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_khaya":
			return "so the khaya would take the stela"
		"spare_khaya":
			return "to spare the khaya still waiting on the stela"
		"set_khaya":
			return "to set the khaya before the sepulchre was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the stela in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the khaya on the %s at %s." % [
			model["khaya"],
			role_short(str(model["khaya"])),
			place_label(str(model["khaya_room"])),
			model["khaya_hour"],
		],
		"%s (%s) turned the escarp in the %s." % [
			model["escarp"],
			role_short(str(model["escarp"])),
			place_label(str(model["escarp_room"])),
		],
		"The zelkova was hung on the %s." % place_label(str(model["zelkova_room"])),
		"The escarp was artabsined at %s." % model["artabsin_hour"],
		"The shikomizue was damsined at %s." % model["damsin_hour"],
		"The sepulchre was hung at %s." % model["hang_hour"],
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
	return "Who cut the stela, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the stela in."


static func cast_line() -> String:
	return "Egferth, stela hand    Egfrid, khaya hand    Egfrith, escarp clerk"


static func ready_line() -> String:
	return "Pin who cut the stela, the room they cut it in, and the hour. Then submit."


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
