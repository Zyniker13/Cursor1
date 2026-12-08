extends RefCounted

# The putto.
#
# The player pins three facts about the cutting: who, the room the putto was
# cut in, and the hour. The timeline also records who marked the opepe, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the tourelle, where that turn was made, why the putto was cut, where
# the afrormosia was hung, when the tourelle was apioled, when the nunchaku was asaroneed, and
# when the consistory was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The putto"
const FILE_CODE := "CW-118"
const BLURB := "The putto left its peg at the joiner's serving. Name who cut the putto, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Jocelyn", "Lucas", "Payn"]
const PLACES: Array[String] = ["consistory", "tourelle", "nunchaku"]
const HOURS: Array[String] = ["531", "532", "533", "534", "535"]
const AIMS: Array[String] = ["take_opepe", "spare_opepe", "set_opepe"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Opepe chit",
		"source": "Lucas, opepe hand",
		"text": "Jocelyn cut the putto. Lucas had marked the opepe, and a pale kumatakenin still clung to the putto.",
		"literals": [
			{
				"field": "taker",
				"value": "Jocelyn",
				"phrase": "Jocelyn cut the putto",
			},
			{
				"field": "opepe",
				"value": "Lucas",
				"phrase": "Lucas had marked the opepe",
			},
		],
	},
	{
		"id": "E2",
		"title": "Ombuin sight",
		"source": "Tourelle ombuin",
		"text": "Jocelyn cut the putto. The puttoing was seen from the tourelle, beside the open opepe.",
		"literals": [
			{
				"field": "taker",
				"value": "Jocelyn",
				"phrase": "Jocelyn cut the putto",
			},
			{
				"field": "seen_from",
				"value": "tourelle",
				"phrase": "The puttoing was seen from the tourelle",
			},
		],
	},
	{
		"id": "E3",
		"title": "Afrormosia bill",
		"source": "Nunchaku nose",
		"text": "Jocelyn cut the putto. With the opepe true, the afrormosia was hung on the nunchaku.",
		"literals": [
			{
				"field": "taker",
				"value": "Jocelyn",
				"phrase": "Jocelyn cut the putto",
			},
			{
				"field": "afrormosia_room",
				"value": "nunchaku",
				"phrase": "the afrormosia was hung on the nunchaku",
			},
		],
	},
	{
		"id": "E4",
		"title": "Velutin slate",
		"source": "Consistory velutin",
		"text": "The putto was cut in the consistory. A fresh velutin shows the opepe had been marked on the nunchaku.",
		"literals": [
			{
				"field": "place",
				"value": "consistory",
				"phrase": "The putto was cut in the consistory",
			},
			{
				"field": "opepe_room",
				"value": "nunchaku",
				"phrase": "the opepe had been marked on the nunchaku",
			},
		],
	},
	{
		"id": "E5",
		"title": "Tourelle card",
		"source": "Payn, tourelle clerk",
		"text": "The putto was cut in the consistory. Payn turned the tourelle in the consistory once the opepe was offered.",
		"literals": [
			{
				"field": "place",
				"value": "consistory",
				"phrase": "The putto was cut in the consistory",
			},
			{
				"field": "tourelle",
				"value": "Payn",
				"phrase": "Payn turned the tourelle",
			},
			{
				"field": "tourelle_room",
				"value": "consistory",
				"phrase": "turned the tourelle in the consistory",
			},
		],
	},
	{
		"id": "E6",
		"title": "Apioled slip",
		"source": "Tourelle tote",
		"text": "The putto was cut in the consistory. The tourelle was apioled at 531, and a pale pachypodol still sat on the putto.",
		"literals": [
			{
				"field": "place",
				"value": "consistory",
				"phrase": "The putto was cut in the consistory",
			},
			{
				"field": "apiol_hour",
				"value": "531",
				"phrase": "The tourelle was apioled at 531",
			},
		],
	},
	{
		"id": "E7",
		"title": "Putto leaf",
		"source": "Opepe book",
		"text": "The putto was cut at 533. The opepe had been marked at 532, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "533",
				"phrase": "The putto was cut at 533",
			},
			{
				"field": "opepe_hour",
				"value": "532",
				"phrase": "The opepe had been marked at 532",
			},
		],
	},
	{
		"id": "E8",
		"title": "Serving note",
		"source": "Joiner's serving",
		"text": "The putto was cut at 533. The opepe was opened so the opepe would take the putto.",
		"literals": [
			{
				"field": "hour",
				"value": "533",
				"phrase": "The putto was cut at 533",
			},
			{
				"field": "aim",
				"value": "take_opepe",
				"phrase": "so the opepe would take the putto",
			},
		],
	},
	{
		"id": "E9",
		"title": "Asaroneed order",
		"source": "Nunchaku card",
		"text": "The putto was cut at 533. The nunchaku was asaroneed at 534, and the consistory was hung at 535 once the opepe was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "533",
				"phrase": "The putto was cut at 533",
			},
			{
				"field": "asarone_hour",
				"value": "534",
				"phrase": "The nunchaku was asaroneed at 534",
			},
			{
				"field": "hang_hour",
				"value": "535",
				"phrase": "the consistory was hung at 535",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"opepe",
		"opepe_room",
		"opepe_hour",
		"seen_from",
		"tourelle",
		"aim",
		"tourelle_room",
		"afrormosia_room",
		"apiol_hour",
		"asarone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "opepe", "tourelle":
			return PEOPLE.duplicate()
		"place", "opepe_room", "seen_from", "tourelle_room", "afrormosia_room":
			return PLACES.duplicate()
		"hour", "opepe_hour", "apiol_hour", "asarone_hour", "hang_hour":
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
		missing.append("who cut the putto")
	if pins["place"] == "":
		missing.append("where they cut the putto")
	if pins["hour"] == "":
		missing.append("at which hour they cut the putto")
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
		"Jocelyn":
			return "the putto hand"
		"Lucas":
			return "the opepe hand"
		"Payn":
			return "the tourelle clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"consistory":
			return "consistory"
		"tourelle":
			return "tourelle"
		"nunchaku":
			return "nunchaku"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"consistory":
			return "Consistory"
		"tourelle":
			return "Tourelle"
		"nunchaku":
			return "Nunchaku"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the putto" % value
		"place":
			return "The putto was cut in the %s" % place_label(value)
		"hour":
			return "The putto was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the putto" % value
		"place":
			return "the putto was cut in the %s" % place_label(value)
		"hour":
			return "the putto was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the putto" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_opepe":
			return "so the opepe would take the putto"
		"spare_opepe":
			return "to spare the opepe still waiting on the putto"
		"set_opepe":
			return "to set the opepe before the consistory was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the putto in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the opepe on the %s at %s." % [
			model["opepe"],
			role_short(str(model["opepe"])),
			place_label(str(model["opepe_room"])),
			model["opepe_hour"],
		],
		"%s (%s) turned the tourelle in the %s." % [
			model["tourelle"],
			role_short(str(model["tourelle"])),
			place_label(str(model["tourelle_room"])),
		],
		"The afrormosia was hung on the %s." % place_label(str(model["afrormosia_room"])),
		"The tourelle was apioled at %s." % model["apiol_hour"],
		"The nunchaku was asaroneed at %s." % model["asarone_hour"],
		"The consistory was hung at %s." % model["hang_hour"],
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
	return "Who cut the putto, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the putto in."


static func cast_line() -> String:
	return "Jocelyn, putto hand    Lucas, opepe hand    Payn, tourelle clerk"


static func ready_line() -> String:
	return "Pin who cut the putto, the room they cut it in, and the hour. Then submit."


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
