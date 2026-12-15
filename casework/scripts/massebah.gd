extends RefCounted

# The massebah.
#
# The player pins three facts about the cutting: who, the room the massebah was
# cut in, and the hour. The timeline also records who marked the sugi, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the lychnoscope, where that turn was made, why the massebah was cut, where
# the keyaki was hung, when the lychnoscope was polygodialed, when the manriki was albicanoled, and
# when the cathedra was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The massebah"
const FILE_CODE := "CW-163"
const BLURB := "The massebah left its peg at the joiner's dogging. Name who cut the massebah, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wulfred", "Beorhtwulf", "Beorhtsige"]
const PLACES: Array[String] = ["cathedra", "lychnoscope", "manriki"]
const HOURS: Array[String] = ["756", "757", "758", "759", "760"]
const AIMS: Array[String] = ["take_sugi", "spare_sugi", "set_sugi"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Sugi chit",
		"source": "Beorhtwulf, sugi hand",
		"text": "Wulfred cut the massebah. Beorhtwulf had marked the sugi, and a pale atrochrysone still clung to the massebah.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfred",
				"phrase": "Wulfred cut the massebah",
			},
			{
				"field": "sugi",
				"value": "Beorhtwulf",
				"phrase": "Beorhtwulf had marked the sugi",
			},
		],
	},
	{
		"id": "E2",
		"title": "Dermoxanthone sight",
		"source": "Lychnoscope dermoxanthone",
		"text": "Wulfred cut the massebah. The massebahing was seen from the lychnoscope, beside the open sugi.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfred",
				"phrase": "Wulfred cut the massebah",
			},
			{
				"field": "seen_from",
				"value": "lychnoscope",
				"phrase": "The massebahing was seen from the lychnoscope",
			},
		],
	},
	{
		"id": "E3",
		"title": "Keyaki bill",
		"source": "Manriki nose",
		"text": "Wulfred cut the massebah. With the sugi true, the keyaki was hung on the manriki.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfred",
				"phrase": "Wulfred cut the massebah",
			},
			{
				"field": "keyaki_room",
				"value": "manriki",
				"phrase": "the keyaki was hung on the manriki",
			},
		],
	},
	{
		"id": "E4",
		"title": "Oosporein slate",
		"source": "Cathedra oosporein",
		"text": "The massebah was cut in the cathedra. A fresh oosporein shows the sugi had been marked on the manriki.",
		"literals": [
			{
				"field": "place",
				"value": "cathedra",
				"phrase": "The massebah was cut in the cathedra",
			},
			{
				"field": "sugi_room",
				"value": "manriki",
				"phrase": "the sugi had been marked on the manriki",
			},
		],
	},
	{
		"id": "E5",
		"title": "Lychnoscope card",
		"source": "Beorhtsige, lychnoscope clerk",
		"text": "The massebah was cut in the cathedra. Beorhtsige turned the lychnoscope in the cathedra once the sugi was offered.",
		"literals": [
			{
				"field": "place",
				"value": "cathedra",
				"phrase": "The massebah was cut in the cathedra",
			},
			{
				"field": "lychnoscope",
				"value": "Beorhtsige",
				"phrase": "Beorhtsige turned the lychnoscope",
			},
			{
				"field": "lychnoscope_room",
				"value": "cathedra",
				"phrase": "turned the lychnoscope in the cathedra",
			},
		],
	},
	{
		"id": "E6",
		"title": "Polygodialed slip",
		"source": "Lychnoscope tote",
		"text": "The massebah was cut in the cathedra. The lychnoscope was polygodialed at 756, and a pale phoenicin still sat on the massebah.",
		"literals": [
			{
				"field": "place",
				"value": "cathedra",
				"phrase": "The massebah was cut in the cathedra",
			},
			{
				"field": "polygodial_hour",
				"value": "756",
				"phrase": "The lychnoscope was polygodialed at 756",
			},
		],
	},
	{
		"id": "E7",
		"title": "Massebah leaf",
		"source": "Sugi book",
		"text": "The massebah was cut at 758. The sugi had been marked at 757, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "758",
				"phrase": "The massebah was cut at 758",
			},
			{
				"field": "sugi_hour",
				"value": "757",
				"phrase": "The sugi had been marked at 757",
			},
		],
	},
	{
		"id": "E8",
		"title": "Dogging note",
		"source": "Joiner's dogging",
		"text": "The massebah was cut at 758. The sugi was opened so the sugi would take the massebah.",
		"literals": [
			{
				"field": "hour",
				"value": "758",
				"phrase": "The massebah was cut at 758",
			},
			{
				"field": "aim",
				"value": "take_sugi",
				"phrase": "so the sugi would take the massebah",
			},
		],
	},
	{
		"id": "E9",
		"title": "Albicanoled order",
		"source": "Manriki card",
		"text": "The massebah was cut at 758. The manriki was albicanoled at 759, and the cathedra was hung at 760 once the sugi was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "758",
				"phrase": "The massebah was cut at 758",
			},
			{
				"field": "albicanol_hour",
				"value": "759",
				"phrase": "The manriki was albicanoled at 759",
			},
			{
				"field": "hang_hour",
				"value": "760",
				"phrase": "the cathedra was hung at 760",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"sugi",
		"sugi_room",
		"sugi_hour",
		"seen_from",
		"lychnoscope",
		"aim",
		"lychnoscope_room",
		"keyaki_room",
		"polygodial_hour",
		"albicanol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "sugi", "lychnoscope":
			return PEOPLE.duplicate()
		"place", "sugi_room", "seen_from", "lychnoscope_room", "keyaki_room":
			return PLACES.duplicate()
		"hour", "sugi_hour", "polygodial_hour", "albicanol_hour", "hang_hour":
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
		missing.append("who cut the massebah")
	if pins["place"] == "":
		missing.append("where they cut the massebah")
	if pins["hour"] == "":
		missing.append("at which hour they cut the massebah")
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
		"Wulfred":
			return "the massebah hand"
		"Beorhtwulf":
			return "the sugi hand"
		"Beorhtsige":
			return "the lychnoscope clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"cathedra":
			return "cathedra"
		"lychnoscope":
			return "lychnoscope"
		"manriki":
			return "manriki"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"cathedra":
			return "Cathedra"
		"lychnoscope":
			return "Lychnoscope"
		"manriki":
			return "Manriki"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the massebah" % value
		"place":
			return "The massebah was cut in the %s" % place_label(value)
		"hour":
			return "The massebah was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the massebah" % value
		"place":
			return "the massebah was cut in the %s" % place_label(value)
		"hour":
			return "the massebah was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the massebah" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_sugi":
			return "so the sugi would take the massebah"
		"spare_sugi":
			return "to spare the sugi still waiting on the massebah"
		"set_sugi":
			return "to set the sugi before the cathedra was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the massebah in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the sugi on the %s at %s." % [
			model["sugi"],
			role_short(str(model["sugi"])),
			place_label(str(model["sugi_room"])),
			model["sugi_hour"],
		],
		"%s (%s) turned the lychnoscope in the %s." % [
			model["lychnoscope"],
			role_short(str(model["lychnoscope"])),
			place_label(str(model["lychnoscope_room"])),
		],
		"The keyaki was hung on the %s." % place_label(str(model["keyaki_room"])),
		"The lychnoscope was polygodialed at %s." % model["polygodial_hour"],
		"The manriki was albicanoled at %s." % model["albicanol_hour"],
		"The cathedra was hung at %s." % model["hang_hour"],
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
	return "Who cut the massebah, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the massebah in."


static func cast_line() -> String:
	return "Wulfred, massebah hand    Beorhtwulf, sugi hand    Beorhtsige, lychnoscope clerk"


static func ready_line() -> String:
	return "Pin who cut the massebah, the room they cut it in, and the hour. Then submit."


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
