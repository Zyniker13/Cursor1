extends RefCounted

# The patera.
#
# The player pins three facts about the cutting: who, the room the patera was
# cut in, and the hour. The timeline also records who marked the movingui, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the garth, where that turn was made, why the patera was cut, where
# the satinwood was hung, when the garth was nerolied, when the yariganna was poonaced, and
# when the wardrobe was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The patera"
const FILE_CODE := "CW-78"
const BLURB := "The patera left its peg at the joiner's shive. Name who cut the patera, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Baldwin", "Hawise", "Ranulf"]
const PLACES: Array[String] = ["wardrobe", "garth", "yariganna"]
const HOURS: Array[String] = ["331", "332", "333", "334", "335"]
const AIMS: Array[String] = ["take_movingui", "spare_movingui", "set_movingui"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Movingui chit",
		"source": "Hawise, movingui hand",
		"text": "Baldwin cut the patera. Hawise had marked the movingui, and a pale derrone still clung to the patera.",
		"literals": [
			{
				"field": "taker",
				"value": "Baldwin",
				"phrase": "Baldwin cut the patera",
			},
			{
				"field": "movingui",
				"value": "Hawise",
				"phrase": "Hawise had marked the movingui",
			},
		],
	},
	{
		"id": "E2",
		"title": "Glycitin sight",
		"source": "Garth glycitin",
		"text": "Baldwin cut the patera. The pateraing was seen from the garth, beside the open movingui.",
		"literals": [
			{
				"field": "taker",
				"value": "Baldwin",
				"phrase": "Baldwin cut the patera",
			},
			{
				"field": "seen_from",
				"value": "garth",
				"phrase": "The pateraing was seen from the garth",
			},
		],
	},
	{
		"id": "E3",
		"title": "Satinwood bill",
		"source": "Yariganna nose",
		"text": "Baldwin cut the patera. With the movingui true, the satinwood was hung on the yariganna.",
		"literals": [
			{
				"field": "taker",
				"value": "Baldwin",
				"phrase": "Baldwin cut the patera",
			},
			{
				"field": "satinwood_room",
				"value": "yariganna",
				"phrase": "the satinwood was hung on the yariganna",
			},
		],
	},
	{
		"id": "E4",
		"title": "Osajin slate",
		"source": "Wardrobe osajin",
		"text": "The patera was cut in the wardrobe. A fresh osajin shows the movingui had been marked on the yariganna.",
		"literals": [
			{
				"field": "place",
				"value": "wardrobe",
				"phrase": "The patera was cut in the wardrobe",
			},
			{
				"field": "movingui_room",
				"value": "yariganna",
				"phrase": "the movingui had been marked on the yariganna",
			},
		],
	},
	{
		"id": "E5",
		"title": "Garth card",
		"source": "Ranulf, garth clerk",
		"text": "The patera was cut in the wardrobe. Ranulf turned the garth in the wardrobe once the movingui was offered.",
		"literals": [
			{
				"field": "place",
				"value": "wardrobe",
				"phrase": "The patera was cut in the wardrobe",
			},
			{
				"field": "garth",
				"value": "Ranulf",
				"phrase": "Ranulf turned the garth",
			},
			{
				"field": "garth_room",
				"value": "wardrobe",
				"phrase": "turned the garth in the wardrobe",
			},
		],
	},
	{
		"id": "E6",
		"title": "Nerolied slip",
		"source": "Garth tote",
		"text": "The patera was cut in the wardrobe. The garth was nerolied at 331, and a pale psoralidin still sat on the patera.",
		"literals": [
			{
				"field": "place",
				"value": "wardrobe",
				"phrase": "The patera was cut in the wardrobe",
			},
			{
				"field": "neroli_hour",
				"value": "331",
				"phrase": "The garth was nerolied at 331",
			},
		],
	},
	{
		"id": "E7",
		"title": "Patera leaf",
		"source": "Movingui book",
		"text": "The patera was cut at 333. The movingui had been marked at 332, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "333",
				"phrase": "The patera was cut at 333",
			},
			{
				"field": "movingui_hour",
				"value": "332",
				"phrase": "The movingui had been marked at 332",
			},
		],
	},
	{
		"id": "E8",
		"title": "Shive note",
		"source": "Joiner's shive",
		"text": "The patera was cut at 333. The movingui was opened so the movingui would take the patera.",
		"literals": [
			{
				"field": "hour",
				"value": "333",
				"phrase": "The patera was cut at 333",
			},
			{
				"field": "aim",
				"value": "take_movingui",
				"phrase": "so the movingui would take the patera",
			},
		],
	},
	{
		"id": "E9",
		"title": "Poonaced order",
		"source": "Yariganna card",
		"text": "The patera was cut at 333. The yariganna was poonaced at 334, and the wardrobe was hung at 335 once the movingui was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "333",
				"phrase": "The patera was cut at 333",
			},
			{
				"field": "poonac_hour",
				"value": "334",
				"phrase": "The yariganna was poonaced at 334",
			},
			{
				"field": "hang_hour",
				"value": "335",
				"phrase": "the wardrobe was hung at 335",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"movingui",
		"movingui_room",
		"movingui_hour",
		"seen_from",
		"garth",
		"aim",
		"garth_room",
		"satinwood_room",
		"neroli_hour",
		"poonac_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "movingui", "garth":
			return PEOPLE.duplicate()
		"place", "movingui_room", "seen_from", "garth_room", "satinwood_room":
			return PLACES.duplicate()
		"hour", "movingui_hour", "neroli_hour", "poonac_hour", "hang_hour":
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
		missing.append("who cut the patera")
	if pins["place"] == "":
		missing.append("where they cut the patera")
	if pins["hour"] == "":
		missing.append("at which hour they cut the patera")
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
		"Baldwin":
			return "the patera hand"
		"Hawise":
			return "the movingui hand"
		"Ranulf":
			return "the garth clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"wardrobe":
			return "wardrobe"
		"garth":
			return "garth"
		"yariganna":
			return "yariganna"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"wardrobe":
			return "Wardrobe"
		"garth":
			return "Garth"
		"yariganna":
			return "Yariganna"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the patera" % value
		"place":
			return "The patera was cut in the %s" % place_label(value)
		"hour":
			return "The patera was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the patera" % value
		"place":
			return "the patera was cut in the %s" % place_label(value)
		"hour":
			return "the patera was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the patera" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_movingui":
			return "so the movingui would take the patera"
		"spare_movingui":
			return "to spare the movingui still waiting on the patera"
		"set_movingui":
			return "to set the movingui before the wardrobe was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the patera in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the movingui on the %s at %s." % [
			model["movingui"],
			role_short(str(model["movingui"])),
			place_label(str(model["movingui_room"])),
			model["movingui_hour"],
		],
		"%s (%s) turned the garth in the %s." % [
			model["garth"],
			role_short(str(model["garth"])),
			place_label(str(model["garth_room"])),
		],
		"The satinwood was hung on the %s." % place_label(str(model["satinwood_room"])),
		"The garth was nerolied at %s." % model["neroli_hour"],
		"The yariganna was poonaced at %s." % model["poonac_hour"],
		"The wardrobe was hung at %s." % model["hang_hour"],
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
	return "Who cut the patera, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the patera in."


static func cast_line() -> String:
	return "Baldwin, patera hand    Hawise, movingui hand    Ranulf, garth clerk"


static func ready_line() -> String:
	return "Pin who cut the patera, the room they cut it in, and the hour. Then submit."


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
