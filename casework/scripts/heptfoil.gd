extends RefCounted

# The heptfoil.
#
# The player pins three facts about the cutting: who, the room the heptfoil was
# cut in, and the hour. The timeline also records who marked the guarea, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the carrel, where that turn was made, why the heptfoil was cut, where
# the andiroba was hung, when the carrel was estragoleed, when the tataki was fenchoneed, and
# when the armoury was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The heptfoil"
const FILE_CODE := "CW-87"
const BLURB := "The heptfoil left its peg at the joiner's bouchon. Name who cut the heptfoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Basilia", "Dionisia", "Johanna"]
const PLACES: Array[String] = ["armoury", "carrel", "tataki"]
const HOURS: Array[String] = ["376", "377", "378", "379", "380"]
const AIMS: Array[String] = ["take_guarea", "spare_guarea", "set_guarea"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Guarea chit",
		"source": "Dionisia, guarea hand",
		"text": "Basilia cut the heptfoil. Dionisia had marked the guarea, and a pale esculetin still clung to the heptfoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Basilia",
				"phrase": "Basilia cut the heptfoil",
			},
			{
				"field": "guarea",
				"value": "Dionisia",
				"phrase": "Dionisia had marked the guarea",
			},
		],
	},
	{
		"id": "E2",
		"title": "Scopoletin sight",
		"source": "Carrel scopoletin",
		"text": "Basilia cut the heptfoil. The heptfoiling was seen from the carrel, beside the open guarea.",
		"literals": [
			{
				"field": "taker",
				"value": "Basilia",
				"phrase": "Basilia cut the heptfoil",
			},
			{
				"field": "seen_from",
				"value": "carrel",
				"phrase": "The heptfoiling was seen from the carrel",
			},
		],
	},
	{
		"id": "E3",
		"title": "Andiroba bill",
		"source": "Tataki nose",
		"text": "Basilia cut the heptfoil. With the guarea true, the andiroba was hung on the tataki.",
		"literals": [
			{
				"field": "taker",
				"value": "Basilia",
				"phrase": "Basilia cut the heptfoil",
			},
			{
				"field": "andiroba_room",
				"value": "tataki",
				"phrase": "the andiroba was hung on the tataki",
			},
		],
	},
	{
		"id": "E4",
		"title": "Daphnetin slate",
		"source": "Armoury daphnetin",
		"text": "The heptfoil was cut in the armoury. A fresh daphnetin shows the guarea had been marked on the tataki.",
		"literals": [
			{
				"field": "place",
				"value": "armoury",
				"phrase": "The heptfoil was cut in the armoury",
			},
			{
				"field": "guarea_room",
				"value": "tataki",
				"phrase": "the guarea had been marked on the tataki",
			},
		],
	},
	{
		"id": "E5",
		"title": "Carrel card",
		"source": "Johanna, carrel clerk",
		"text": "The heptfoil was cut in the armoury. Johanna turned the carrel in the armoury once the guarea was offered.",
		"literals": [
			{
				"field": "place",
				"value": "armoury",
				"phrase": "The heptfoil was cut in the armoury",
			},
			{
				"field": "carrel",
				"value": "Johanna",
				"phrase": "Johanna turned the carrel",
			},
			{
				"field": "carrel_room",
				"value": "armoury",
				"phrase": "turned the carrel in the armoury",
			},
		],
	},
	{
		"id": "E6",
		"title": "Estragoleed slip",
		"source": "Carrel tote",
		"text": "The heptfoil was cut in the armoury. The carrel was estragoleed at 376, and a pale fraxetin still sat on the heptfoil.",
		"literals": [
			{
				"field": "place",
				"value": "armoury",
				"phrase": "The heptfoil was cut in the armoury",
			},
			{
				"field": "estragole_hour",
				"value": "376",
				"phrase": "The carrel was estragoleed at 376",
			},
		],
	},
	{
		"id": "E7",
		"title": "Heptfoil leaf",
		"source": "Guarea book",
		"text": "The heptfoil was cut at 378. The guarea had been marked at 377, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "378",
				"phrase": "The heptfoil was cut at 378",
			},
			{
				"field": "guarea_hour",
				"value": "377",
				"phrase": "The guarea had been marked at 377",
			},
		],
	},
	{
		"id": "E8",
		"title": "Bouchon note",
		"source": "Joiner's bouchon",
		"text": "The heptfoil was cut at 378. The guarea was opened so the guarea would take the heptfoil.",
		"literals": [
			{
				"field": "hour",
				"value": "378",
				"phrase": "The heptfoil was cut at 378",
			},
			{
				"field": "aim",
				"value": "take_guarea",
				"phrase": "so the guarea would take the heptfoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Fenchoneed order",
		"source": "Tataki card",
		"text": "The heptfoil was cut at 378. The tataki was fenchoneed at 379, and the armoury was hung at 380 once the guarea was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "378",
				"phrase": "The heptfoil was cut at 378",
			},
			{
				"field": "fenchone_hour",
				"value": "379",
				"phrase": "The tataki was fenchoneed at 379",
			},
			{
				"field": "hang_hour",
				"value": "380",
				"phrase": "the armoury was hung at 380",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"guarea",
		"guarea_room",
		"guarea_hour",
		"seen_from",
		"carrel",
		"aim",
		"carrel_room",
		"andiroba_room",
		"estragole_hour",
		"fenchone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "guarea", "carrel":
			return PEOPLE.duplicate()
		"place", "guarea_room", "seen_from", "carrel_room", "andiroba_room":
			return PLACES.duplicate()
		"hour", "guarea_hour", "estragole_hour", "fenchone_hour", "hang_hour":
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
		missing.append("who cut the heptfoil")
	if pins["place"] == "":
		missing.append("where they cut the heptfoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the heptfoil")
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
		"Basilia":
			return "the heptfoil hand"
		"Dionisia":
			return "the guarea hand"
		"Johanna":
			return "the carrel clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"armoury":
			return "armoury"
		"carrel":
			return "carrel"
		"tataki":
			return "tataki"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"armoury":
			return "Armoury"
		"carrel":
			return "Carrel"
		"tataki":
			return "Tataki"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the heptfoil" % value
		"place":
			return "The heptfoil was cut in the %s" % place_label(value)
		"hour":
			return "The heptfoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the heptfoil" % value
		"place":
			return "the heptfoil was cut in the %s" % place_label(value)
		"hour":
			return "the heptfoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the heptfoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_guarea":
			return "so the guarea would take the heptfoil"
		"spare_guarea":
			return "to spare the guarea still waiting on the heptfoil"
		"set_guarea":
			return "to set the guarea before the armoury was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the heptfoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the guarea on the %s at %s." % [
			model["guarea"],
			role_short(str(model["guarea"])),
			place_label(str(model["guarea_room"])),
			model["guarea_hour"],
		],
		"%s (%s) turned the carrel in the %s." % [
			model["carrel"],
			role_short(str(model["carrel"])),
			place_label(str(model["carrel_room"])),
		],
		"The andiroba was hung on the %s." % place_label(str(model["andiroba_room"])),
		"The carrel was estragoleed at %s." % model["estragole_hour"],
		"The tataki was fenchoneed at %s." % model["fenchone_hour"],
		"The armoury was hung at %s." % model["hang_hour"],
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
	return "Who cut the heptfoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the heptfoil in."


static func cast_line() -> String:
	return "Basilia, heptfoil hand    Dionisia, guarea hand    Johanna, carrel clerk"


static func ready_line() -> String:
	return "Pin who cut the heptfoil, the room they cut it in, and the hour. Then submit."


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
