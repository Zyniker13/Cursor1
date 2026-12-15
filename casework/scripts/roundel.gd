extends RefCounted

# The roundel.
#
# The player pins three facts about the cutting: who, the room the roundel was
# cut in, and the hour. The timeline also records who marked the utile, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the reliquary, where that turn was made, why the roundel was cut, where
# the lacewood was hung, when the reliquary was turpentineed, when the mentori was kajeputed, and
# when the ewery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The roundel"
const FILE_CODE := "CW-80"
const BLURB := "The roundel left its peg at the joiner's tompion. Name who cut the roundel, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Piers", "Lettice", "Millicent"]
const PLACES: Array[String] = ["ewery", "reliquary", "mentori"]
const HOURS: Array[String] = ["341", "342", "343", "344", "345"]
const AIMS: Array[String] = ["take_utile", "spare_utile", "set_utile"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Utile chit",
		"source": "Lettice, utile hand",
		"text": "Piers cut the roundel. Lettice had marked the utile, and a pale corylifol still clung to the roundel.",
		"literals": [
			{
				"field": "taker",
				"value": "Piers",
				"phrase": "Piers cut the roundel",
			},
			{
				"field": "utile",
				"value": "Lettice",
				"phrase": "Lettice had marked the utile",
			},
		],
	},
	{
		"id": "E2",
		"title": "Dalbergioidin sight",
		"source": "Reliquary dalbergioidin",
		"text": "Piers cut the roundel. The roundeling was seen from the reliquary, beside the open utile.",
		"literals": [
			{
				"field": "taker",
				"value": "Piers",
				"phrase": "Piers cut the roundel",
			},
			{
				"field": "seen_from",
				"value": "reliquary",
				"phrase": "The roundeling was seen from the reliquary",
			},
		],
	},
	{
		"id": "E3",
		"title": "Lacewood bill",
		"source": "Mentori nose",
		"text": "Piers cut the roundel. With the utile true, the lacewood was hung on the mentori.",
		"literals": [
			{
				"field": "taker",
				"value": "Piers",
				"phrase": "Piers cut the roundel",
			},
			{
				"field": "lacewood_room",
				"value": "mentori",
				"phrase": "the lacewood was hung on the mentori",
			},
		],
	},
	{
		"id": "E4",
		"title": "Bavachin slate",
		"source": "Ewery bavachin",
		"text": "The roundel was cut in the ewery. A fresh bavachin shows the utile had been marked on the mentori.",
		"literals": [
			{
				"field": "place",
				"value": "ewery",
				"phrase": "The roundel was cut in the ewery",
			},
			{
				"field": "utile_room",
				"value": "mentori",
				"phrase": "the utile had been marked on the mentori",
			},
		],
	},
	{
		"id": "E5",
		"title": "Reliquary card",
		"source": "Millicent, reliquary clerk",
		"text": "The roundel was cut in the ewery. Millicent turned the reliquary in the ewery once the utile was offered.",
		"literals": [
			{
				"field": "place",
				"value": "ewery",
				"phrase": "The roundel was cut in the ewery",
			},
			{
				"field": "reliquary",
				"value": "Millicent",
				"phrase": "Millicent turned the reliquary",
			},
			{
				"field": "reliquary_room",
				"value": "ewery",
				"phrase": "turned the reliquary in the ewery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Turpentineed slip",
		"source": "Reliquary tote",
		"text": "The roundel was cut in the ewery. The reliquary was turpentineed at 341, and a pale secundiflorol still sat on the roundel.",
		"literals": [
			{
				"field": "place",
				"value": "ewery",
				"phrase": "The roundel was cut in the ewery",
			},
			{
				"field": "turpentine_hour",
				"value": "341",
				"phrase": "The reliquary was turpentineed at 341",
			},
		],
	},
	{
		"id": "E7",
		"title": "Roundel leaf",
		"source": "Utile book",
		"text": "The roundel was cut at 343. The utile had been marked at 342, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "343",
				"phrase": "The roundel was cut at 343",
			},
			{
				"field": "utile_hour",
				"value": "342",
				"phrase": "The utile had been marked at 342",
			},
		],
	},
	{
		"id": "E8",
		"title": "Tompion note",
		"source": "Joiner's tompion",
		"text": "The roundel was cut at 343. The utile was opened so the utile would take the roundel.",
		"literals": [
			{
				"field": "hour",
				"value": "343",
				"phrase": "The roundel was cut at 343",
			},
			{
				"field": "aim",
				"value": "take_utile",
				"phrase": "so the utile would take the roundel",
			},
		],
	},
	{
		"id": "E9",
		"title": "Kajeputed order",
		"source": "Mentori card",
		"text": "The roundel was cut at 343. The mentori was kajeputed at 344, and the ewery was hung at 345 once the utile was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "343",
				"phrase": "The roundel was cut at 343",
			},
			{
				"field": "kajeput_hour",
				"value": "344",
				"phrase": "The mentori was kajeputed at 344",
			},
			{
				"field": "hang_hour",
				"value": "345",
				"phrase": "the ewery was hung at 345",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"utile",
		"utile_room",
		"utile_hour",
		"seen_from",
		"reliquary",
		"aim",
		"reliquary_room",
		"lacewood_room",
		"turpentine_hour",
		"kajeput_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "utile", "reliquary":
			return PEOPLE.duplicate()
		"place", "utile_room", "seen_from", "reliquary_room", "lacewood_room":
			return PLACES.duplicate()
		"hour", "utile_hour", "turpentine_hour", "kajeput_hour", "hang_hour":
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
		missing.append("who cut the roundel")
	if pins["place"] == "":
		missing.append("where they cut the roundel")
	if pins["hour"] == "":
		missing.append("at which hour they cut the roundel")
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
		"Piers":
			return "the roundel hand"
		"Lettice":
			return "the utile hand"
		"Millicent":
			return "the reliquary clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"ewery":
			return "ewery"
		"reliquary":
			return "reliquary"
		"mentori":
			return "mentori"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"ewery":
			return "Ewery"
		"reliquary":
			return "Reliquary"
		"mentori":
			return "Mentori"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the roundel" % value
		"place":
			return "The roundel was cut in the %s" % place_label(value)
		"hour":
			return "The roundel was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the roundel" % value
		"place":
			return "the roundel was cut in the %s" % place_label(value)
		"hour":
			return "the roundel was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the roundel" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_utile":
			return "so the utile would take the roundel"
		"spare_utile":
			return "to spare the utile still waiting on the roundel"
		"set_utile":
			return "to set the utile before the ewery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the roundel in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the utile on the %s at %s." % [
			model["utile"],
			role_short(str(model["utile"])),
			place_label(str(model["utile_room"])),
			model["utile_hour"],
		],
		"%s (%s) turned the reliquary in the %s." % [
			model["reliquary"],
			role_short(str(model["reliquary"])),
			place_label(str(model["reliquary_room"])),
		],
		"The lacewood was hung on the %s." % place_label(str(model["lacewood_room"])),
		"The reliquary was turpentineed at %s." % model["turpentine_hour"],
		"The mentori was kajeputed at %s." % model["kajeput_hour"],
		"The ewery was hung at %s." % model["hang_hour"],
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
	return "Who cut the roundel, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the roundel in."


static func cast_line() -> String:
	return "Piers, roundel hand    Lettice, utile hand    Millicent, reliquary clerk"


static func ready_line() -> String:
	return "Pin who cut the roundel, the room they cut it in, and the hour. Then submit."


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
