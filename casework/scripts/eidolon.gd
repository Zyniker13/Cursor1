extends RefCounted

# The eidolon.
#
# The player pins three facts about the cutting: who, the room the eidolon was
# cut in, and the hour. The timeline also records who marked the muirapiranga, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the acroterion, where that turn was made, why the eidolon was cut, where
# the amescla was hung, when the acroterion was rotundeneed, when the partizan was sativeneed, and
# when the peristylium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The eidolon"
const FILE_CODE := "CW-133"
const BLURB := "The eidolon left its peg at the joiner's bending. Name who cut the eidolon, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Guibert", "Gunter", "Jordan"]
const PLACES: Array[String] = ["peristylium", "acroterion", "partizan"]
const HOURS: Array[String] = ["606", "607", "608", "609", "610"]
const AIMS: Array[String] = ["take_muirapiranga", "spare_muirapiranga", "set_muirapiranga"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Muirapiranga chit",
		"source": "Gunter, muirapiranga hand",
		"text": "Guibert cut the eidolon. Gunter had marked the muirapiranga, and a pale tiliroside still clung to the eidolon.",
		"literals": [
			{
				"field": "taker",
				"value": "Guibert",
				"phrase": "Guibert cut the eidolon",
			},
			{
				"field": "muirapiranga",
				"value": "Gunter",
				"phrase": "Gunter had marked the muirapiranga",
			},
		],
	},
	{
		"id": "E2",
		"title": "Narcissin sight",
		"source": "Acroterion narcissin",
		"text": "Guibert cut the eidolon. The eidoloning was seen from the acroterion, beside the open muirapiranga.",
		"literals": [
			{
				"field": "taker",
				"value": "Guibert",
				"phrase": "Guibert cut the eidolon",
			},
			{
				"field": "seen_from",
				"value": "acroterion",
				"phrase": "The eidoloning was seen from the acroterion",
			},
		],
	},
	{
		"id": "E3",
		"title": "Amescla bill",
		"source": "Partizan nose",
		"text": "Guibert cut the eidolon. With the muirapiranga true, the amescla was hung on the partizan.",
		"literals": [
			{
				"field": "taker",
				"value": "Guibert",
				"phrase": "Guibert cut the eidolon",
			},
			{
				"field": "amescla_room",
				"value": "partizan",
				"phrase": "the amescla was hung on the partizan",
			},
		],
	},
	{
		"id": "E4",
		"title": "Antheraxanthin slate",
		"source": "Peristylium antheraxanthin",
		"text": "The eidolon was cut in the peristylium. A fresh antheraxanthin shows the muirapiranga had been marked on the partizan.",
		"literals": [
			{
				"field": "place",
				"value": "peristylium",
				"phrase": "The eidolon was cut in the peristylium",
			},
			{
				"field": "muirapiranga_room",
				"value": "partizan",
				"phrase": "the muirapiranga had been marked on the partizan",
			},
		],
	},
	{
		"id": "E5",
		"title": "Acroterion card",
		"source": "Jordan, acroterion clerk",
		"text": "The eidolon was cut in the peristylium. Jordan turned the acroterion in the peristylium once the muirapiranga was offered.",
		"literals": [
			{
				"field": "place",
				"value": "peristylium",
				"phrase": "The eidolon was cut in the peristylium",
			},
			{
				"field": "acroterion",
				"value": "Jordan",
				"phrase": "Jordan turned the acroterion",
			},
			{
				"field": "acroterion_room",
				"value": "peristylium",
				"phrase": "turned the acroterion in the peristylium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Rotundeneed slip",
		"source": "Acroterion tote",
		"text": "The eidolon was cut in the peristylium. The acroterion was rotundeneed at 606, and a pale lutein still sat on the eidolon.",
		"literals": [
			{
				"field": "place",
				"value": "peristylium",
				"phrase": "The eidolon was cut in the peristylium",
			},
			{
				"field": "rotundene_hour",
				"value": "606",
				"phrase": "The acroterion was rotundeneed at 606",
			},
		],
	},
	{
		"id": "E7",
		"title": "Eidolon leaf",
		"source": "Muirapiranga book",
		"text": "The eidolon was cut at 608. The muirapiranga had been marked at 607, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "608",
				"phrase": "The eidolon was cut at 608",
			},
			{
				"field": "muirapiranga_hour",
				"value": "607",
				"phrase": "The muirapiranga had been marked at 607",
			},
		],
	},
	{
		"id": "E8",
		"title": "Bending note",
		"source": "Joiner's bending",
		"text": "The eidolon was cut at 608. The muirapiranga was opened so the muirapiranga would take the eidolon.",
		"literals": [
			{
				"field": "hour",
				"value": "608",
				"phrase": "The eidolon was cut at 608",
			},
			{
				"field": "aim",
				"value": "take_muirapiranga",
				"phrase": "so the muirapiranga would take the eidolon",
			},
		],
	},
	{
		"id": "E9",
		"title": "Sativeneed order",
		"source": "Partizan card",
		"text": "The eidolon was cut at 608. The partizan was sativeneed at 609, and the peristylium was hung at 610 once the muirapiranga was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "608",
				"phrase": "The eidolon was cut at 608",
			},
			{
				"field": "sativene_hour",
				"value": "609",
				"phrase": "The partizan was sativeneed at 609",
			},
			{
				"field": "hang_hour",
				"value": "610",
				"phrase": "the peristylium was hung at 610",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"muirapiranga",
		"muirapiranga_room",
		"muirapiranga_hour",
		"seen_from",
		"acroterion",
		"aim",
		"acroterion_room",
		"amescla_room",
		"rotundene_hour",
		"sativene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "muirapiranga", "acroterion":
			return PEOPLE.duplicate()
		"place", "muirapiranga_room", "seen_from", "acroterion_room", "amescla_room":
			return PLACES.duplicate()
		"hour", "muirapiranga_hour", "rotundene_hour", "sativene_hour", "hang_hour":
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
		missing.append("who cut the eidolon")
	if pins["place"] == "":
		missing.append("where they cut the eidolon")
	if pins["hour"] == "":
		missing.append("at which hour they cut the eidolon")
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
		"Guibert":
			return "the eidolon hand"
		"Gunter":
			return "the muirapiranga hand"
		"Jordan":
			return "the acroterion clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"peristylium":
			return "peristylium"
		"acroterion":
			return "acroterion"
		"partizan":
			return "partizan"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"peristylium":
			return "Peristylium"
		"acroterion":
			return "Acroterion"
		"partizan":
			return "Partizan"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the eidolon" % value
		"place":
			return "The eidolon was cut in the %s" % place_label(value)
		"hour":
			return "The eidolon was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the eidolon" % value
		"place":
			return "the eidolon was cut in the %s" % place_label(value)
		"hour":
			return "the eidolon was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the eidolon" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_muirapiranga":
			return "so the muirapiranga would take the eidolon"
		"spare_muirapiranga":
			return "to spare the muirapiranga still waiting on the eidolon"
		"set_muirapiranga":
			return "to set the muirapiranga before the peristylium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the eidolon in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the muirapiranga on the %s at %s." % [
			model["muirapiranga"],
			role_short(str(model["muirapiranga"])),
			place_label(str(model["muirapiranga_room"])),
			model["muirapiranga_hour"],
		],
		"%s (%s) turned the acroterion in the %s." % [
			model["acroterion"],
			role_short(str(model["acroterion"])),
			place_label(str(model["acroterion_room"])),
		],
		"The amescla was hung on the %s." % place_label(str(model["amescla_room"])),
		"The acroterion was rotundeneed at %s." % model["rotundene_hour"],
		"The partizan was sativeneed at %s." % model["sativene_hour"],
		"The peristylium was hung at %s." % model["hang_hour"],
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
	return "Who cut the eidolon, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the eidolon in."


static func cast_line() -> String:
	return "Guibert, eidolon hand    Gunter, muirapiranga hand    Jordan, acroterion clerk"


static func ready_line() -> String:
	return "Pin who cut the eidolon, the room they cut it in, and the hour. Then submit."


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
