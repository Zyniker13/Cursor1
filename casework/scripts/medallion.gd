extends RefCounted

# The medallion.
#
# The player pins three facts about the cutting: who, the room the medallion was
# cut in, and the hour. The timeline also records who marked the keruing, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the shrine, where that turn was made, why the medallion was cut, where
# the letterwood was hung, when the shrine was eugenoled, when the kamanza was linalooled, and
# when the saucery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The medallion"
const FILE_CODE := "CW-82"
const BLURB := "The medallion left its peg at the joiner's dossil. Name who cut the medallion, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Melisende", "Christiana", "Petronilla"]
const PLACES: Array[String] = ["saucery", "shrine", "kamanza"]
const HOURS: Array[String] = ["351", "352", "353", "354", "355"]
const AIMS: Array[String] = ["take_keruing", "spare_keruing", "set_keruing"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Keruing chit",
		"source": "Christiana, keruing hand",
		"text": "Melisende cut the medallion. Christiana had marked the keruing, and a pale imperatorin still clung to the medallion.",
		"literals": [
			{
				"field": "taker",
				"value": "Melisende",
				"phrase": "Melisende cut the medallion",
			},
			{
				"field": "keruing",
				"value": "Christiana",
				"phrase": "Christiana had marked the keruing",
			},
		],
	},
	{
		"id": "E2",
		"title": "Bergapten sight",
		"source": "Shrine bergapten",
		"text": "Melisende cut the medallion. The medallioning was seen from the shrine, beside the open keruing.",
		"literals": [
			{
				"field": "taker",
				"value": "Melisende",
				"phrase": "Melisende cut the medallion",
			},
			{
				"field": "seen_from",
				"value": "shrine",
				"phrase": "The medallioning was seen from the shrine",
			},
		],
	},
	{
		"id": "E3",
		"title": "Letterwood bill",
		"source": "Kamanza nose",
		"text": "Melisende cut the medallion. With the keruing true, the letterwood was hung on the kamanza.",
		"literals": [
			{
				"field": "taker",
				"value": "Melisende",
				"phrase": "Melisende cut the medallion",
			},
			{
				"field": "letterwood_room",
				"value": "kamanza",
				"phrase": "the letterwood was hung on the kamanza",
			},
		],
	},
	{
		"id": "E4",
		"title": "Sphondin slate",
		"source": "Saucery sphondin",
		"text": "The medallion was cut in the saucery. A fresh sphondin shows the keruing had been marked on the kamanza.",
		"literals": [
			{
				"field": "place",
				"value": "saucery",
				"phrase": "The medallion was cut in the saucery",
			},
			{
				"field": "keruing_room",
				"value": "kamanza",
				"phrase": "the keruing had been marked on the kamanza",
			},
		],
	},
	{
		"id": "E5",
		"title": "Shrine card",
		"source": "Petronilla, shrine clerk",
		"text": "The medallion was cut in the saucery. Petronilla turned the shrine in the saucery once the keruing was offered.",
		"literals": [
			{
				"field": "place",
				"value": "saucery",
				"phrase": "The medallion was cut in the saucery",
			},
			{
				"field": "shrine",
				"value": "Petronilla",
				"phrase": "Petronilla turned the shrine",
			},
			{
				"field": "shrine_room",
				"value": "saucery",
				"phrase": "turned the shrine in the saucery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Eugenoled slip",
		"source": "Shrine tote",
		"text": "The medallion was cut in the saucery. The shrine was eugenoled at 351, and a pale xanthotoxin still sat on the medallion.",
		"literals": [
			{
				"field": "place",
				"value": "saucery",
				"phrase": "The medallion was cut in the saucery",
			},
			{
				"field": "eugenol_hour",
				"value": "351",
				"phrase": "The shrine was eugenoled at 351",
			},
		],
	},
	{
		"id": "E7",
		"title": "Medallion leaf",
		"source": "Keruing book",
		"text": "The medallion was cut at 353. The keruing had been marked at 352, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "353",
				"phrase": "The medallion was cut at 353",
			},
			{
				"field": "keruing_hour",
				"value": "352",
				"phrase": "The keruing had been marked at 352",
			},
		],
	},
	{
		"id": "E8",
		"title": "Dossil note",
		"source": "Joiner's dossil",
		"text": "The medallion was cut at 353. The keruing was opened so the keruing would take the medallion.",
		"literals": [
			{
				"field": "hour",
				"value": "353",
				"phrase": "The medallion was cut at 353",
			},
			{
				"field": "aim",
				"value": "take_keruing",
				"phrase": "so the keruing would take the medallion",
			},
		],
	},
	{
		"id": "E9",
		"title": "Linalooled order",
		"source": "Kamanza card",
		"text": "The medallion was cut at 353. The kamanza was linalooled at 354, and the saucery was hung at 355 once the keruing was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "353",
				"phrase": "The medallion was cut at 353",
			},
			{
				"field": "linalool_hour",
				"value": "354",
				"phrase": "The kamanza was linalooled at 354",
			},
			{
				"field": "hang_hour",
				"value": "355",
				"phrase": "the saucery was hung at 355",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"keruing",
		"keruing_room",
		"keruing_hour",
		"seen_from",
		"shrine",
		"aim",
		"shrine_room",
		"letterwood_room",
		"eugenol_hour",
		"linalool_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "keruing", "shrine":
			return PEOPLE.duplicate()
		"place", "keruing_room", "seen_from", "shrine_room", "letterwood_room":
			return PLACES.duplicate()
		"hour", "keruing_hour", "eugenol_hour", "linalool_hour", "hang_hour":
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
		missing.append("who cut the medallion")
	if pins["place"] == "":
		missing.append("where they cut the medallion")
	if pins["hour"] == "":
		missing.append("at which hour they cut the medallion")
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
		"Melisende":
			return "the medallion hand"
		"Christiana":
			return "the keruing hand"
		"Petronilla":
			return "the shrine clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"saucery":
			return "saucery"
		"shrine":
			return "shrine"
		"kamanza":
			return "kamanza"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"saucery":
			return "Saucery"
		"shrine":
			return "Shrine"
		"kamanza":
			return "Kamanza"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the medallion" % value
		"place":
			return "The medallion was cut in the %s" % place_label(value)
		"hour":
			return "The medallion was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the medallion" % value
		"place":
			return "the medallion was cut in the %s" % place_label(value)
		"hour":
			return "the medallion was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the medallion" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_keruing":
			return "so the keruing would take the medallion"
		"spare_keruing":
			return "to spare the keruing still waiting on the medallion"
		"set_keruing":
			return "to set the keruing before the saucery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the medallion in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the keruing on the %s at %s." % [
			model["keruing"],
			role_short(str(model["keruing"])),
			place_label(str(model["keruing_room"])),
			model["keruing_hour"],
		],
		"%s (%s) turned the shrine in the %s." % [
			model["shrine"],
			role_short(str(model["shrine"])),
			place_label(str(model["shrine_room"])),
		],
		"The letterwood was hung on the %s." % place_label(str(model["letterwood_room"])),
		"The shrine was eugenoled at %s." % model["eugenol_hour"],
		"The kamanza was linalooled at %s." % model["linalool_hour"],
		"The saucery was hung at %s." % model["hang_hour"],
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
	return "Who cut the medallion, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the medallion in."


static func cast_line() -> String:
	return "Melisende, medallion hand    Christiana, keruing hand    Petronilla, shrine clerk"


static func ready_line() -> String:
	return "Pin who cut the medallion, the room they cut it in, and the hour. Then submit."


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
