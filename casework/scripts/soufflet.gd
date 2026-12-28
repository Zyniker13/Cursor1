extends RefCounted

# The soufflet.
#
# The player pins three facts about the cutting: who, the room the soufflet was
# cut in, and the hour. The timeline also records who marked the kosipo, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the anchorage, where that turn was made, why the soufflet was cut, where
# the garapeira was hung, when the anchorage was eudesmoled, when the atari was cadinoled, and
# when the caldarium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The soufflet"
const FILE_CODE := "CW-96"
const BLURB := "The soufflet left its peg at the joiner's kevel. Name who cut the soufflet, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wulfric", "Godric", "Aethelstan"]
const PLACES: Array[String] = ["caldarium", "anchorage", "atari"]
const HOURS: Array[String] = ["421", "422", "423", "424", "425"]
const AIMS: Array[String] = ["take_kosipo", "spare_kosipo", "set_kosipo"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Kosipo chit",
		"source": "Godric, kosipo hand",
		"text": "Wulfric cut the soufflet. Godric had marked the kosipo, and a pale nordentatin still clung to the soufflet.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfric",
				"phrase": "Wulfric cut the soufflet",
			},
			{
				"field": "kosipo",
				"value": "Godric",
				"phrase": "Godric had marked the kosipo",
			},
		],
	},
	{
		"id": "E2",
		"title": "Clausarin sight",
		"source": "Anchorage clausarin",
		"text": "Wulfric cut the soufflet. The souffleting was seen from the anchorage, beside the open kosipo.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfric",
				"phrase": "Wulfric cut the soufflet",
			},
			{
				"field": "seen_from",
				"value": "anchorage",
				"phrase": "The souffleting was seen from the anchorage",
			},
		],
	},
	{
		"id": "E3",
		"title": "Garapeira bill",
		"source": "Atari nose",
		"text": "Wulfric cut the soufflet. With the kosipo true, the garapeira was hung on the atari.",
		"literals": [
			{
				"field": "taker",
				"value": "Wulfric",
				"phrase": "Wulfric cut the soufflet",
			},
			{
				"field": "garapeira_room",
				"value": "atari",
				"phrase": "the garapeira was hung on the atari",
			},
		],
	},
	{
		"id": "E4",
		"title": "Xanthyletin slate",
		"source": "Caldarium xanthyletin",
		"text": "The soufflet was cut in the caldarium. A fresh xanthyletin shows the kosipo had been marked on the atari.",
		"literals": [
			{
				"field": "place",
				"value": "caldarium",
				"phrase": "The soufflet was cut in the caldarium",
			},
			{
				"field": "kosipo_room",
				"value": "atari",
				"phrase": "the kosipo had been marked on the atari",
			},
		],
	},
	{
		"id": "E5",
		"title": "Anchorage card",
		"source": "Aethelstan, anchorage clerk",
		"text": "The soufflet was cut in the caldarium. Aethelstan turned the anchorage in the caldarium once the kosipo was offered.",
		"literals": [
			{
				"field": "place",
				"value": "caldarium",
				"phrase": "The soufflet was cut in the caldarium",
			},
			{
				"field": "anchorage",
				"value": "Aethelstan",
				"phrase": "Aethelstan turned the anchorage",
			},
			{
				"field": "anchorage_room",
				"value": "caldarium",
				"phrase": "turned the anchorage in the caldarium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Eudesmoled slip",
		"source": "Anchorage tote",
		"text": "The soufflet was cut in the caldarium. The anchorage was eudesmoled at 421, and a pale poncitrin still sat on the soufflet.",
		"literals": [
			{
				"field": "place",
				"value": "caldarium",
				"phrase": "The soufflet was cut in the caldarium",
			},
			{
				"field": "eudesmol_hour",
				"value": "421",
				"phrase": "The anchorage was eudesmoled at 421",
			},
		],
	},
	{
		"id": "E7",
		"title": "Soufflet leaf",
		"source": "Kosipo book",
		"text": "The soufflet was cut at 423. The kosipo had been marked at 422, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "423",
				"phrase": "The soufflet was cut at 423",
			},
			{
				"field": "kosipo_hour",
				"value": "422",
				"phrase": "The kosipo had been marked at 422",
			},
		],
	},
	{
		"id": "E8",
		"title": "Kevel note",
		"source": "Joiner's kevel",
		"text": "The soufflet was cut at 423. The kosipo was opened so the kosipo would take the soufflet.",
		"literals": [
			{
				"field": "hour",
				"value": "423",
				"phrase": "The soufflet was cut at 423",
			},
			{
				"field": "aim",
				"value": "take_kosipo",
				"phrase": "so the kosipo would take the soufflet",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cadinoled order",
		"source": "Atari card",
		"text": "The soufflet was cut at 423. The atari was cadinoled at 424, and the caldarium was hung at 425 once the kosipo was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "423",
				"phrase": "The soufflet was cut at 423",
			},
			{
				"field": "cadinol_hour",
				"value": "424",
				"phrase": "The atari was cadinoled at 424",
			},
			{
				"field": "hang_hour",
				"value": "425",
				"phrase": "the caldarium was hung at 425",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"kosipo",
		"kosipo_room",
		"kosipo_hour",
		"seen_from",
		"anchorage",
		"aim",
		"anchorage_room",
		"garapeira_room",
		"eudesmol_hour",
		"cadinol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "kosipo", "anchorage":
			return PEOPLE.duplicate()
		"place", "kosipo_room", "seen_from", "anchorage_room", "garapeira_room":
			return PLACES.duplicate()
		"hour", "kosipo_hour", "eudesmol_hour", "cadinol_hour", "hang_hour":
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
		missing.append("who cut the soufflet")
	if pins["place"] == "":
		missing.append("where they cut the soufflet")
	if pins["hour"] == "":
		missing.append("at which hour they cut the soufflet")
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
		"Wulfric":
			return "the soufflet hand"
		"Godric":
			return "the kosipo hand"
		"Aethelstan":
			return "the anchorage clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"caldarium":
			return "caldarium"
		"anchorage":
			return "anchorage"
		"atari":
			return "atari"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"caldarium":
			return "Caldarium"
		"anchorage":
			return "Anchorage"
		"atari":
			return "Atari"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the soufflet" % value
		"place":
			return "The soufflet was cut in the %s" % place_label(value)
		"hour":
			return "The soufflet was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the soufflet" % value
		"place":
			return "the soufflet was cut in the %s" % place_label(value)
		"hour":
			return "the soufflet was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the soufflet" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_kosipo":
			return "so the kosipo would take the soufflet"
		"spare_kosipo":
			return "to spare the kosipo still waiting on the soufflet"
		"set_kosipo":
			return "to set the kosipo before the caldarium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the soufflet in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the kosipo on the %s at %s." % [
			model["kosipo"],
			role_short(str(model["kosipo"])),
			place_label(str(model["kosipo_room"])),
			model["kosipo_hour"],
		],
		"%s (%s) turned the anchorage in the %s." % [
			model["anchorage"],
			role_short(str(model["anchorage"])),
			place_label(str(model["anchorage_room"])),
		],
		"The garapeira was hung on the %s." % place_label(str(model["garapeira_room"])),
		"The anchorage was eudesmoled at %s." % model["eudesmol_hour"],
		"The atari was cadinoled at %s." % model["cadinol_hour"],
		"The caldarium was hung at %s." % model["hang_hour"],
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
	return "Who cut the soufflet, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the soufflet in."


static func cast_line() -> String:
	return "Wulfric, soufflet hand    Godric, kosipo hand    Aethelstan, anchorage clerk"


static func ready_line() -> String:
	return "Pin who cut the soufflet, the room they cut it in, and the hour. Then submit."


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
