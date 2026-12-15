extends RefCounted

# The species.
#
# The player pins three facts about the cutting: who, the room the species was
# cut in, and the hour. The timeline also records who marked the marri, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the alure, where that turn was made, why the species was cut, where
# the tuart was hung, when the alure was fomannosined, when the corsesque was clavukerined, and
# when the megaron was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The species"
const FILE_CODE := "CW-159"
const BLURB := "The species left its peg at the joiner's catspaw. Name who cut the species, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Eadsige", "Leofgifu", "Wulfgifu"]
const PLACES: Array[String] = ["megaron", "alure", "corsesque"]
const HOURS: Array[String] = ["736", "737", "738", "739", "740"]
const AIMS: Array[String] = ["take_marri", "spare_marri", "set_marri"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Marri chit",
		"source": "Leofgifu, marri hand",
		"text": "Eadsige cut the species. Leofgifu had marked the marri, and a pale austdiol still clung to the species.",
		"literals": [
			{
				"field": "taker",
				"value": "Eadsige",
				"phrase": "Eadsige cut the species",
			},
			{
				"field": "marri",
				"value": "Leofgifu",
				"phrase": "Leofgifu had marked the marri",
			},
		],
	},
	{
		"id": "E2",
		"title": "Tajixanthone sight",
		"source": "Alure tajixanthone",
		"text": "Eadsige cut the species. The speciesing was seen from the alure, beside the open marri.",
		"literals": [
			{
				"field": "taker",
				"value": "Eadsige",
				"phrase": "Eadsige cut the species",
			},
			{
				"field": "seen_from",
				"value": "alure",
				"phrase": "The speciesing was seen from the alure",
			},
		],
	},
	{
		"id": "E3",
		"title": "Tuart bill",
		"source": "Corsesque nose",
		"text": "Eadsige cut the species. With the marri true, the tuart was hung on the corsesque.",
		"literals": [
			{
				"field": "taker",
				"value": "Eadsige",
				"phrase": "Eadsige cut the species",
			},
			{
				"field": "tuart_room",
				"value": "corsesque",
				"phrase": "the tuart was hung on the corsesque",
			},
		],
	},
	{
		"id": "E4",
		"title": "Sterigmatin slate",
		"source": "Megaron sterigmatin",
		"text": "The species was cut in the megaron. A fresh sterigmatin shows the marri had been marked on the corsesque.",
		"literals": [
			{
				"field": "place",
				"value": "megaron",
				"phrase": "The species was cut in the megaron",
			},
			{
				"field": "marri_room",
				"value": "corsesque",
				"phrase": "the marri had been marked on the corsesque",
			},
		],
	},
	{
		"id": "E5",
		"title": "Alure card",
		"source": "Wulfgifu, alure clerk",
		"text": "The species was cut in the megaron. Wulfgifu turned the alure in the megaron once the marri was offered.",
		"literals": [
			{
				"field": "place",
				"value": "megaron",
				"phrase": "The species was cut in the megaron",
			},
			{
				"field": "alure",
				"value": "Wulfgifu",
				"phrase": "Wulfgifu turned the alure",
			},
			{
				"field": "alure_room",
				"value": "megaron",
				"phrase": "turned the alure in the megaron",
			},
		],
	},
	{
		"id": "E6",
		"title": "Fomannosined slip",
		"source": "Alure tote",
		"text": "The species was cut in the megaron. The alure was fomannosined at 736, and a pale shamixanthone still sat on the species.",
		"literals": [
			{
				"field": "place",
				"value": "megaron",
				"phrase": "The species was cut in the megaron",
			},
			{
				"field": "fomannosin_hour",
				"value": "736",
				"phrase": "The alure was fomannosined at 736",
			},
		],
	},
	{
		"id": "E7",
		"title": "Species leaf",
		"source": "Marri book",
		"text": "The species was cut at 738. The marri had been marked at 737, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "738",
				"phrase": "The species was cut at 738",
			},
			{
				"field": "marri_hour",
				"value": "737",
				"phrase": "The marri had been marked at 737",
			},
		],
	},
	{
		"id": "E8",
		"title": "Catspaw note",
		"source": "Joiner's catspaw",
		"text": "The species was cut at 738. The marri was opened so the marri would take the species.",
		"literals": [
			{
				"field": "hour",
				"value": "738",
				"phrase": "The species was cut at 738",
			},
			{
				"field": "aim",
				"value": "take_marri",
				"phrase": "so the marri would take the species",
			},
		],
	},
	{
		"id": "E9",
		"title": "Clavukerined order",
		"source": "Corsesque card",
		"text": "The species was cut at 738. The corsesque was clavukerined at 739, and the megaron was hung at 740 once the marri was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "738",
				"phrase": "The species was cut at 738",
			},
			{
				"field": "clavukerin_hour",
				"value": "739",
				"phrase": "The corsesque was clavukerined at 739",
			},
			{
				"field": "hang_hour",
				"value": "740",
				"phrase": "the megaron was hung at 740",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"marri",
		"marri_room",
		"marri_hour",
		"seen_from",
		"alure",
		"aim",
		"alure_room",
		"tuart_room",
		"fomannosin_hour",
		"clavukerin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "marri", "alure":
			return PEOPLE.duplicate()
		"place", "marri_room", "seen_from", "alure_room", "tuart_room":
			return PLACES.duplicate()
		"hour", "marri_hour", "fomannosin_hour", "clavukerin_hour", "hang_hour":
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
		missing.append("who cut the species")
	if pins["place"] == "":
		missing.append("where they cut the species")
	if pins["hour"] == "":
		missing.append("at which hour they cut the species")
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
		"Eadsige":
			return "the species hand"
		"Leofgifu":
			return "the marri hand"
		"Wulfgifu":
			return "the alure clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"megaron":
			return "megaron"
		"alure":
			return "alure"
		"corsesque":
			return "corsesque"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"megaron":
			return "Megaron"
		"alure":
			return "Alure"
		"corsesque":
			return "Corsesque"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the species" % value
		"place":
			return "The species was cut in the %s" % place_label(value)
		"hour":
			return "The species was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the species" % value
		"place":
			return "the species was cut in the %s" % place_label(value)
		"hour":
			return "the species was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the species" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_marri":
			return "so the marri would take the species"
		"spare_marri":
			return "to spare the marri still waiting on the species"
		"set_marri":
			return "to set the marri before the megaron was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the species in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the marri on the %s at %s." % [
			model["marri"],
			role_short(str(model["marri"])),
			place_label(str(model["marri_room"])),
			model["marri_hour"],
		],
		"%s (%s) turned the alure in the %s." % [
			model["alure"],
			role_short(str(model["alure"])),
			place_label(str(model["alure_room"])),
		],
		"The tuart was hung on the %s." % place_label(str(model["tuart_room"])),
		"The alure was fomannosined at %s." % model["fomannosin_hour"],
		"The corsesque was clavukerined at %s." % model["clavukerin_hour"],
		"The megaron was hung at %s." % model["hang_hour"],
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
	return "Who cut the species, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the species in."


static func cast_line() -> String:
	return "Eadsige, species hand    Leofgifu, marri hand    Wulfgifu, alure clerk"


static func ready_line() -> String:
	return "Pin who cut the species, the room they cut it in, and the hour. Then submit."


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
