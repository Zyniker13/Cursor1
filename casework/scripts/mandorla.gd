extends RefCounted

# The mandorla.
#
# The player pins three facts about the cutting: who, the room the mandorla was
# cut in, and the hour. The timeline also records who marked the zebrano, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the fleche, where that turn was made, why the mandorla was cut, where
# the amburana was hung, when the fleche was sabinoled, when the shiage was thujoled, and
# when the parlor was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The mandorla"
const FILE_CODE := "CW-100"
const BLURB := "The mandorla left its peg at the joiner's clench. Name who cut the mandorla, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Herfast", "Thorold", "Wigod"]
const PLACES: Array[String] = ["parlor", "fleche", "shiage"]
const HOURS: Array[String] = ["441", "442", "443", "444", "445"]
const AIMS: Array[String] = ["take_zebrano", "spare_zebrano", "set_zebrano"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Zebrano chit",
		"source": "Thorold, zebrano hand",
		"text": "Herfast cut the mandorla. Thorold had marked the zebrano, and a pale cedrelopsin still clung to the mandorla.",
		"literals": [
			{
				"field": "taker",
				"value": "Herfast",
				"phrase": "Herfast cut the mandorla",
			},
			{
				"field": "zebrano",
				"value": "Thorold",
				"phrase": "Thorold had marked the zebrano",
			},
		],
	},
	{
		"id": "E2",
		"title": "Umbelliprenin sight",
		"source": "Fleche umbelliprenin",
		"text": "Herfast cut the mandorla. The mandorlaing was seen from the fleche, beside the open zebrano.",
		"literals": [
			{
				"field": "taker",
				"value": "Herfast",
				"phrase": "Herfast cut the mandorla",
			},
			{
				"field": "seen_from",
				"value": "fleche",
				"phrase": "The mandorlaing was seen from the fleche",
			},
		],
	},
	{
		"id": "E3",
		"title": "Amburana bill",
		"source": "Shiage nose",
		"text": "Herfast cut the mandorla. With the zebrano true, the amburana was hung on the shiage.",
		"literals": [
			{
				"field": "taker",
				"value": "Herfast",
				"phrase": "Herfast cut the mandorla",
			},
			{
				"field": "amburana_room",
				"value": "shiage",
				"phrase": "the amburana was hung on the shiage",
			},
		],
	},
	{
		"id": "E4",
		"title": "Trichoclin slate",
		"source": "Parlor trichoclin",
		"text": "The mandorla was cut in the parlor. A fresh trichoclin shows the zebrano had been marked on the shiage.",
		"literals": [
			{
				"field": "place",
				"value": "parlor",
				"phrase": "The mandorla was cut in the parlor",
			},
			{
				"field": "zebrano_room",
				"value": "shiage",
				"phrase": "the zebrano had been marked on the shiage",
			},
		],
	},
	{
		"id": "E5",
		"title": "Fleche card",
		"source": "Wigod, fleche clerk",
		"text": "The mandorla was cut in the parlor. Wigod turned the fleche in the parlor once the zebrano was offered.",
		"literals": [
			{
				"field": "place",
				"value": "parlor",
				"phrase": "The mandorla was cut in the parlor",
			},
			{
				"field": "fleche",
				"value": "Wigod",
				"phrase": "Wigod turned the fleche",
			},
			{
				"field": "fleche_room",
				"value": "parlor",
				"phrase": "turned the fleche in the parlor",
			},
		],
	},
	{
		"id": "E6",
		"title": "Sabinoled slip",
		"source": "Fleche tote",
		"text": "The mandorla was cut in the parlor. The fleche was sabinoled at 441, and a pale prangolarin still sat on the mandorla.",
		"literals": [
			{
				"field": "place",
				"value": "parlor",
				"phrase": "The mandorla was cut in the parlor",
			},
			{
				"field": "sabinol_hour",
				"value": "441",
				"phrase": "The fleche was sabinoled at 441",
			},
		],
	},
	{
		"id": "E7",
		"title": "Mandorla leaf",
		"source": "Zebrano book",
		"text": "The mandorla was cut at 443. The zebrano had been marked at 442, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "443",
				"phrase": "The mandorla was cut at 443",
			},
			{
				"field": "zebrano_hour",
				"value": "442",
				"phrase": "The zebrano had been marked at 442",
			},
		],
	},
	{
		"id": "E8",
		"title": "Clench note",
		"source": "Joiner's clench",
		"text": "The mandorla was cut at 443. The zebrano was opened so the zebrano would take the mandorla.",
		"literals": [
			{
				"field": "hour",
				"value": "443",
				"phrase": "The mandorla was cut at 443",
			},
			{
				"field": "aim",
				"value": "take_zebrano",
				"phrase": "so the zebrano would take the mandorla",
			},
		],
	},
	{
		"id": "E9",
		"title": "Thujoled order",
		"source": "Shiage card",
		"text": "The mandorla was cut at 443. The shiage was thujoled at 444, and the parlor was hung at 445 once the zebrano was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "443",
				"phrase": "The mandorla was cut at 443",
			},
			{
				"field": "thujol_hour",
				"value": "444",
				"phrase": "The shiage was thujoled at 444",
			},
			{
				"field": "hang_hour",
				"value": "445",
				"phrase": "the parlor was hung at 445",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"zebrano",
		"zebrano_room",
		"zebrano_hour",
		"seen_from",
		"fleche",
		"aim",
		"fleche_room",
		"amburana_room",
		"sabinol_hour",
		"thujol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "zebrano", "fleche":
			return PEOPLE.duplicate()
		"place", "zebrano_room", "seen_from", "fleche_room", "amburana_room":
			return PLACES.duplicate()
		"hour", "zebrano_hour", "sabinol_hour", "thujol_hour", "hang_hour":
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
		missing.append("who cut the mandorla")
	if pins["place"] == "":
		missing.append("where they cut the mandorla")
	if pins["hour"] == "":
		missing.append("at which hour they cut the mandorla")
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
		"Herfast":
			return "the mandorla hand"
		"Thorold":
			return "the zebrano hand"
		"Wigod":
			return "the fleche clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"parlor":
			return "parlor"
		"fleche":
			return "fleche"
		"shiage":
			return "shiage"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"parlor":
			return "Parlor"
		"fleche":
			return "Fleche"
		"shiage":
			return "Shiage"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the mandorla" % value
		"place":
			return "The mandorla was cut in the %s" % place_label(value)
		"hour":
			return "The mandorla was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the mandorla" % value
		"place":
			return "the mandorla was cut in the %s" % place_label(value)
		"hour":
			return "the mandorla was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the mandorla" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_zebrano":
			return "so the zebrano would take the mandorla"
		"spare_zebrano":
			return "to spare the zebrano still waiting on the mandorla"
		"set_zebrano":
			return "to set the zebrano before the parlor was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the mandorla in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the zebrano on the %s at %s." % [
			model["zebrano"],
			role_short(str(model["zebrano"])),
			place_label(str(model["zebrano_room"])),
			model["zebrano_hour"],
		],
		"%s (%s) turned the fleche in the %s." % [
			model["fleche"],
			role_short(str(model["fleche"])),
			place_label(str(model["fleche_room"])),
		],
		"The amburana was hung on the %s." % place_label(str(model["amburana_room"])),
		"The fleche was sabinoled at %s." % model["sabinol_hour"],
		"The shiage was thujoled at %s." % model["thujol_hour"],
		"The parlor was hung at %s." % model["hang_hour"],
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
	return "Who cut the mandorla, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the mandorla in."


static func cast_line() -> String:
	return "Herfast, mandorla hand    Thorold, zebrano hand    Wigod, fleche clerk"


static func ready_line() -> String:
	return "Pin who cut the mandorla, the room they cut it in, and the hour. Then submit."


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
