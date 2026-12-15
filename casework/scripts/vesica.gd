extends RefCounted

# The vesica.
#
# The player pins three facts about the cutting: who, the room the vesica was
# cut in, and the hour. The timeline also records who marked the ilomba, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the confessio, where that turn was made, why the vesica was cut, where
# the louro was hung, when the confessio was citronelloled, when the tsuki was carveoled, and
# when the warming was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The vesica"
const FILE_CODE := "CW-98"
const BLURB := "The vesica left its peg at the joiner's cringle. Name who cut the vesica, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Gerard", "Hubert", "Oswin"]
const PLACES: Array[String] = ["warming", "confessio", "tsuki"]
const HOURS: Array[String] = ["431", "432", "433", "434", "435"]
const AIMS: Array[String] = ["take_ilomba", "spare_ilomba", "set_ilomba"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Ilomba chit",
		"source": "Hubert, ilomba hand",
		"text": "Gerard cut the vesica. Hubert had marked the ilomba, and a pale geiparvarin still clung to the vesica.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerard",
				"phrase": "Gerard cut the vesica",
			},
			{
				"field": "ilomba",
				"value": "Hubert",
				"phrase": "Hubert had marked the ilomba",
			},
		],
	},
	{
		"id": "E2",
		"title": "Marmelide sight",
		"source": "Confessio marmelide",
		"text": "Gerard cut the vesica. The vesicaing was seen from the confessio, beside the open ilomba.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerard",
				"phrase": "Gerard cut the vesica",
			},
			{
				"field": "seen_from",
				"value": "confessio",
				"phrase": "The vesicaing was seen from the confessio",
			},
		],
	},
	{
		"id": "E3",
		"title": "Louro bill",
		"source": "Tsuki nose",
		"text": "Gerard cut the vesica. With the ilomba true, the louro was hung on the tsuki.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerard",
				"phrase": "Gerard cut the vesica",
			},
			{
				"field": "louro_room",
				"value": "tsuki",
				"phrase": "the louro was hung on the tsuki",
			},
		],
	},
	{
		"id": "E4",
		"title": "Felopterin slate",
		"source": "Warming felopterin",
		"text": "The vesica was cut in the warming. A fresh felopterin shows the ilomba had been marked on the tsuki.",
		"literals": [
			{
				"field": "place",
				"value": "warming",
				"phrase": "The vesica was cut in the warming",
			},
			{
				"field": "ilomba_room",
				"value": "tsuki",
				"phrase": "the ilomba had been marked on the tsuki",
			},
		],
	},
	{
		"id": "E5",
		"title": "Confessio card",
		"source": "Oswin, confessio clerk",
		"text": "The vesica was cut in the warming. Oswin turned the confessio in the warming once the ilomba was offered.",
		"literals": [
			{
				"field": "place",
				"value": "warming",
				"phrase": "The vesica was cut in the warming",
			},
			{
				"field": "confessio",
				"value": "Oswin",
				"phrase": "Oswin turned the confessio",
			},
			{
				"field": "confessio_room",
				"value": "warming",
				"phrase": "turned the confessio in the warming",
			},
		],
	},
	{
		"id": "E6",
		"title": "Citronelloled slip",
		"source": "Confessio tote",
		"text": "The vesica was cut in the warming. The confessio was citronelloled at 431, and a pale chalepensin still sat on the vesica.",
		"literals": [
			{
				"field": "place",
				"value": "warming",
				"phrase": "The vesica was cut in the warming",
			},
			{
				"field": "citronellol_hour",
				"value": "431",
				"phrase": "The confessio was citronelloled at 431",
			},
		],
	},
	{
		"id": "E7",
		"title": "Vesica leaf",
		"source": "Ilomba book",
		"text": "The vesica was cut at 433. The ilomba had been marked at 432, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "433",
				"phrase": "The vesica was cut at 433",
			},
			{
				"field": "ilomba_hour",
				"value": "432",
				"phrase": "The ilomba had been marked at 432",
			},
		],
	},
	{
		"id": "E8",
		"title": "Cringle note",
		"source": "Joiner's cringle",
		"text": "The vesica was cut at 433. The ilomba was opened so the ilomba would take the vesica.",
		"literals": [
			{
				"field": "hour",
				"value": "433",
				"phrase": "The vesica was cut at 433",
			},
			{
				"field": "aim",
				"value": "take_ilomba",
				"phrase": "so the ilomba would take the vesica",
			},
		],
	},
	{
		"id": "E9",
		"title": "Carveoled order",
		"source": "Tsuki card",
		"text": "The vesica was cut at 433. The tsuki was carveoled at 434, and the warming was hung at 435 once the ilomba was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "433",
				"phrase": "The vesica was cut at 433",
			},
			{
				"field": "carveol_hour",
				"value": "434",
				"phrase": "The tsuki was carveoled at 434",
			},
			{
				"field": "hang_hour",
				"value": "435",
				"phrase": "the warming was hung at 435",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"ilomba",
		"ilomba_room",
		"ilomba_hour",
		"seen_from",
		"confessio",
		"aim",
		"confessio_room",
		"louro_room",
		"citronellol_hour",
		"carveol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "ilomba", "confessio":
			return PEOPLE.duplicate()
		"place", "ilomba_room", "seen_from", "confessio_room", "louro_room":
			return PLACES.duplicate()
		"hour", "ilomba_hour", "citronellol_hour", "carveol_hour", "hang_hour":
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
		missing.append("who cut the vesica")
	if pins["place"] == "":
		missing.append("where they cut the vesica")
	if pins["hour"] == "":
		missing.append("at which hour they cut the vesica")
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
		"Gerard":
			return "the vesica hand"
		"Hubert":
			return "the ilomba hand"
		"Oswin":
			return "the confessio clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"warming":
			return "warming"
		"confessio":
			return "confessio"
		"tsuki":
			return "tsuki"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"warming":
			return "Warming"
		"confessio":
			return "Confessio"
		"tsuki":
			return "Tsuki"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the vesica" % value
		"place":
			return "The vesica was cut in the %s" % place_label(value)
		"hour":
			return "The vesica was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the vesica" % value
		"place":
			return "the vesica was cut in the %s" % place_label(value)
		"hour":
			return "the vesica was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the vesica" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_ilomba":
			return "so the ilomba would take the vesica"
		"spare_ilomba":
			return "to spare the ilomba still waiting on the vesica"
		"set_ilomba":
			return "to set the ilomba before the warming was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the vesica in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the ilomba on the %s at %s." % [
			model["ilomba"],
			role_short(str(model["ilomba"])),
			place_label(str(model["ilomba_room"])),
			model["ilomba_hour"],
		],
		"%s (%s) turned the confessio in the %s." % [
			model["confessio"],
			role_short(str(model["confessio"])),
			place_label(str(model["confessio_room"])),
		],
		"The louro was hung on the %s." % place_label(str(model["louro_room"])),
		"The confessio was citronelloled at %s." % model["citronellol_hour"],
		"The tsuki was carveoled at %s." % model["carveol_hour"],
		"The warming was hung at %s." % model["hang_hour"],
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
	return "Who cut the vesica, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the vesica in."


static func cast_line() -> String:
	return "Gerard, vesica hand    Hubert, ilomba hand    Oswin, confessio clerk"


static func ready_line() -> String:
	return "Pin who cut the vesica, the room they cut it in, and the hour. Then submit."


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
