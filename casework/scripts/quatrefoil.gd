extends RefCounted

# The quatrefoil.
#
# The player pins three facts about the cutting: who, the room the quatrefoil was
# cut in, and the hour. The timeline also records who marked the okan, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the tympanum, where that turn was made, why the quatrefoil was cut, where
# the pauferro was hung, when the tympanum was myrceneed, when the shakuri was ocimeneed, and
# when the laundry was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The quatrefoil"
const FILE_CODE := "CW-84"
const BLURB := "The quatrefoil left its peg at the joiner's wad. Name who cut the quatrefoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Emelina", "Richenda", "Juliana"]
const PLACES: Array[String] = ["laundry", "tympanum", "shakuri"]
const HOURS: Array[String] = ["361", "362", "363", "364", "365"]
const AIMS: Array[String] = ["take_okan", "spare_okan", "set_okan"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Okan chit",
		"source": "Richenda, okan hand",
		"text": "Emelina cut the quatrefoil. Richenda had marked the okan, and a pale heraclenin still clung to the quatrefoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Emelina",
				"phrase": "Emelina cut the quatrefoil",
			},
			{
				"field": "okan",
				"value": "Richenda",
				"phrase": "Richenda had marked the okan",
			},
		],
	},
	{
		"id": "E2",
		"title": "Glyceollin sight",
		"source": "Tympanum glyceollin",
		"text": "Emelina cut the quatrefoil. The quatrefoiling was seen from the tympanum, beside the open okan.",
		"literals": [
			{
				"field": "taker",
				"value": "Emelina",
				"phrase": "Emelina cut the quatrefoil",
			},
			{
				"field": "seen_from",
				"value": "tympanum",
				"phrase": "The quatrefoiling was seen from the tympanum",
			},
		],
	},
	{
		"id": "E3",
		"title": "Pauferro bill",
		"source": "Shakuri nose",
		"text": "Emelina cut the quatrefoil. With the okan true, the pauferro was hung on the shakuri.",
		"literals": [
			{
				"field": "taker",
				"value": "Emelina",
				"phrase": "Emelina cut the quatrefoil",
			},
			{
				"field": "pauferro_room",
				"value": "shakuri",
				"phrase": "the pauferro was hung on the shakuri",
			},
		],
	},
	{
		"id": "E4",
		"title": "Nodakenin slate",
		"source": "Laundry nodakenin",
		"text": "The quatrefoil was cut in the laundry. A fresh nodakenin shows the okan had been marked on the shakuri.",
		"literals": [
			{
				"field": "place",
				"value": "laundry",
				"phrase": "The quatrefoil was cut in the laundry",
			},
			{
				"field": "okan_room",
				"value": "shakuri",
				"phrase": "the okan had been marked on the shakuri",
			},
		],
	},
	{
		"id": "E5",
		"title": "Tympanum card",
		"source": "Juliana, tympanum clerk",
		"text": "The quatrefoil was cut in the laundry. Juliana turned the tympanum in the laundry once the okan was offered.",
		"literals": [
			{
				"field": "place",
				"value": "laundry",
				"phrase": "The quatrefoil was cut in the laundry",
			},
			{
				"field": "tympanum",
				"value": "Juliana",
				"phrase": "Juliana turned the tympanum",
			},
			{
				"field": "tympanum_room",
				"value": "laundry",
				"phrase": "turned the tympanum in the laundry",
			},
		],
	},
	{
		"id": "E6",
		"title": "Myrceneed slip",
		"source": "Tympanum tote",
		"text": "The quatrefoil was cut in the laundry. The tympanum was myrceneed at 361, and a pale oxypeucedanin still sat on the quatrefoil.",
		"literals": [
			{
				"field": "place",
				"value": "laundry",
				"phrase": "The quatrefoil was cut in the laundry",
			},
			{
				"field": "myrcene_hour",
				"value": "361",
				"phrase": "The tympanum was myrceneed at 361",
			},
		],
	},
	{
		"id": "E7",
		"title": "Quatrefoil leaf",
		"source": "Okan book",
		"text": "The quatrefoil was cut at 363. The okan had been marked at 362, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "363",
				"phrase": "The quatrefoil was cut at 363",
			},
			{
				"field": "okan_hour",
				"value": "362",
				"phrase": "The okan had been marked at 362",
			},
		],
	},
	{
		"id": "E8",
		"title": "Wad note",
		"source": "Joiner's wad",
		"text": "The quatrefoil was cut at 363. The okan was opened so the okan would take the quatrefoil.",
		"literals": [
			{
				"field": "hour",
				"value": "363",
				"phrase": "The quatrefoil was cut at 363",
			},
			{
				"field": "aim",
				"value": "take_okan",
				"phrase": "so the okan would take the quatrefoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Ocimeneed order",
		"source": "Shakuri card",
		"text": "The quatrefoil was cut at 363. The shakuri was ocimeneed at 364, and the laundry was hung at 365 once the okan was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "363",
				"phrase": "The quatrefoil was cut at 363",
			},
			{
				"field": "ocimene_hour",
				"value": "364",
				"phrase": "The shakuri was ocimeneed at 364",
			},
			{
				"field": "hang_hour",
				"value": "365",
				"phrase": "the laundry was hung at 365",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"okan",
		"okan_room",
		"okan_hour",
		"seen_from",
		"tympanum",
		"aim",
		"tympanum_room",
		"pauferro_room",
		"myrcene_hour",
		"ocimene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "okan", "tympanum":
			return PEOPLE.duplicate()
		"place", "okan_room", "seen_from", "tympanum_room", "pauferro_room":
			return PLACES.duplicate()
		"hour", "okan_hour", "myrcene_hour", "ocimene_hour", "hang_hour":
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
		missing.append("who cut the quatrefoil")
	if pins["place"] == "":
		missing.append("where they cut the quatrefoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the quatrefoil")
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
		"Emelina":
			return "the quatrefoil hand"
		"Richenda":
			return "the okan hand"
		"Juliana":
			return "the tympanum clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"laundry":
			return "laundry"
		"tympanum":
			return "tympanum"
		"shakuri":
			return "shakuri"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"laundry":
			return "Laundry"
		"tympanum":
			return "Tympanum"
		"shakuri":
			return "Shakuri"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the quatrefoil" % value
		"place":
			return "The quatrefoil was cut in the %s" % place_label(value)
		"hour":
			return "The quatrefoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the quatrefoil" % value
		"place":
			return "the quatrefoil was cut in the %s" % place_label(value)
		"hour":
			return "the quatrefoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the quatrefoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_okan":
			return "so the okan would take the quatrefoil"
		"spare_okan":
			return "to spare the okan still waiting on the quatrefoil"
		"set_okan":
			return "to set the okan before the laundry was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the quatrefoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the okan on the %s at %s." % [
			model["okan"],
			role_short(str(model["okan"])),
			place_label(str(model["okan_room"])),
			model["okan_hour"],
		],
		"%s (%s) turned the tympanum in the %s." % [
			model["tympanum"],
			role_short(str(model["tympanum"])),
			place_label(str(model["tympanum_room"])),
		],
		"The pauferro was hung on the %s." % place_label(str(model["pauferro_room"])),
		"The tympanum was myrceneed at %s." % model["myrcene_hour"],
		"The shakuri was ocimeneed at %s." % model["ocimene_hour"],
		"The laundry was hung at %s." % model["hang_hour"],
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
	return "Who cut the quatrefoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the quatrefoil in."


static func cast_line() -> String:
	return "Emelina, quatrefoil hand    Richenda, okan hand    Juliana, tympanum clerk"


static func ready_line() -> String:
	return "Pin who cut the quatrefoil, the room they cut it in, and the hour. Then submit."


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
