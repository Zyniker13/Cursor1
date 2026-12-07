extends RefCounted

# The telamon.
#
# The player pins three facts about the cutting: who, the room the telamon was
# cut in, and the hour. The timeline also records who marked the bomanga, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the tholos, where that turn was made, why the telamon was cut, where
# the olong was hung, when the tholos was lavanduloled, when the kuwa was ocimenoled, and
# when the calefactorium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The telamon"
const FILE_CODE := "CW-115"
const BLURB := "The telamon left its peg at the joiner's outhaul. Name who cut the telamon, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Silvester", "Warin", "Aubrey"]
const PLACES: Array[String] = ["calefactorium", "tholos", "kuwa"]
const HOURS: Array[String] = ["516", "517", "518", "519", "520"]
const AIMS: Array[String] = ["take_bomanga", "spare_bomanga", "set_bomanga"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Bomanga chit",
		"source": "Warin, bomanga hand",
		"text": "Silvester cut the telamon. Warin had marked the bomanga, and a pale eupatin still clung to the telamon.",
		"literals": [
			{
				"field": "taker",
				"value": "Silvester",
				"phrase": "Silvester cut the telamon",
			},
			{
				"field": "bomanga",
				"value": "Warin",
				"phrase": "Warin had marked the bomanga",
			},
		],
	},
	{
		"id": "E2",
		"title": "Scutellarein sight",
		"source": "Tholos scutellarein",
		"text": "Silvester cut the telamon. The telamoning was seen from the tholos, beside the open bomanga.",
		"literals": [
			{
				"field": "taker",
				"value": "Silvester",
				"phrase": "Silvester cut the telamon",
			},
			{
				"field": "seen_from",
				"value": "tholos",
				"phrase": "The telamoning was seen from the tholos",
			},
		],
	},
	{
		"id": "E3",
		"title": "Olong bill",
		"source": "Kuwa nose",
		"text": "Silvester cut the telamon. With the bomanga true, the olong was hung on the kuwa.",
		"literals": [
			{
				"field": "taker",
				"value": "Silvester",
				"phrase": "Silvester cut the telamon",
			},
			{
				"field": "olong_room",
				"value": "kuwa",
				"phrase": "the olong was hung on the kuwa",
			},
		],
	},
	{
		"id": "E4",
		"title": "Oxyayanin slate",
		"source": "Calefactorium oxyayanin",
		"text": "The telamon was cut in the calefactorium. A fresh oxyayanin shows the bomanga had been marked on the kuwa.",
		"literals": [
			{
				"field": "place",
				"value": "calefactorium",
				"phrase": "The telamon was cut in the calefactorium",
			},
			{
				"field": "bomanga_room",
				"value": "kuwa",
				"phrase": "the bomanga had been marked on the kuwa",
			},
		],
	},
	{
		"id": "E5",
		"title": "Tholos card",
		"source": "Aubrey, tholos clerk",
		"text": "The telamon was cut in the calefactorium. Aubrey turned the tholos in the calefactorium once the bomanga was offered.",
		"literals": [
			{
				"field": "place",
				"value": "calefactorium",
				"phrase": "The telamon was cut in the calefactorium",
			},
			{
				"field": "tholos",
				"value": "Aubrey",
				"phrase": "Aubrey turned the tholos",
			},
			{
				"field": "tholos_room",
				"value": "calefactorium",
				"phrase": "turned the tholos in the calefactorium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Lavanduloled slip",
		"source": "Tholos tote",
		"text": "The telamon was cut in the calefactorium. The tholos was lavanduloled at 516, and a pale chrysosplenol still sat on the telamon.",
		"literals": [
			{
				"field": "place",
				"value": "calefactorium",
				"phrase": "The telamon was cut in the calefactorium",
			},
			{
				"field": "lavandulol_hour",
				"value": "516",
				"phrase": "The tholos was lavanduloled at 516",
			},
		],
	},
	{
		"id": "E7",
		"title": "Telamon leaf",
		"source": "Bomanga book",
		"text": "The telamon was cut at 518. The bomanga had been marked at 517, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "518",
				"phrase": "The telamon was cut at 518",
			},
			{
				"field": "bomanga_hour",
				"value": "517",
				"phrase": "The bomanga had been marked at 517",
			},
		],
	},
	{
		"id": "E8",
		"title": "Outhaul note",
		"source": "Joiner's outhaul",
		"text": "The telamon was cut at 518. The bomanga was opened so the bomanga would take the telamon.",
		"literals": [
			{
				"field": "hour",
				"value": "518",
				"phrase": "The telamon was cut at 518",
			},
			{
				"field": "aim",
				"value": "take_bomanga",
				"phrase": "so the bomanga would take the telamon",
			},
		],
	},
	{
		"id": "E9",
		"title": "Ocimenoled order",
		"source": "Kuwa card",
		"text": "The telamon was cut at 518. The kuwa was ocimenoled at 519, and the calefactorium was hung at 520 once the bomanga was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "518",
				"phrase": "The telamon was cut at 518",
			},
			{
				"field": "ocimenol_hour",
				"value": "519",
				"phrase": "The kuwa was ocimenoled at 519",
			},
			{
				"field": "hang_hour",
				"value": "520",
				"phrase": "the calefactorium was hung at 520",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"bomanga",
		"bomanga_room",
		"bomanga_hour",
		"seen_from",
		"tholos",
		"aim",
		"tholos_room",
		"olong_room",
		"lavandulol_hour",
		"ocimenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "bomanga", "tholos":
			return PEOPLE.duplicate()
		"place", "bomanga_room", "seen_from", "tholos_room", "olong_room":
			return PLACES.duplicate()
		"hour", "bomanga_hour", "lavandulol_hour", "ocimenol_hour", "hang_hour":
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
		missing.append("who cut the telamon")
	if pins["place"] == "":
		missing.append("where they cut the telamon")
	if pins["hour"] == "":
		missing.append("at which hour they cut the telamon")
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
		"Silvester":
			return "the telamon hand"
		"Warin":
			return "the bomanga hand"
		"Aubrey":
			return "the tholos clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"calefactorium":
			return "calefactorium"
		"tholos":
			return "tholos"
		"kuwa":
			return "kuwa"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"calefactorium":
			return "Calefactorium"
		"tholos":
			return "Tholos"
		"kuwa":
			return "Kuwa"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the telamon" % value
		"place":
			return "The telamon was cut in the %s" % place_label(value)
		"hour":
			return "The telamon was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the telamon" % value
		"place":
			return "the telamon was cut in the %s" % place_label(value)
		"hour":
			return "the telamon was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the telamon" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_bomanga":
			return "so the bomanga would take the telamon"
		"spare_bomanga":
			return "to spare the bomanga still waiting on the telamon"
		"set_bomanga":
			return "to set the bomanga before the calefactorium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the telamon in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the bomanga on the %s at %s." % [
			model["bomanga"],
			role_short(str(model["bomanga"])),
			place_label(str(model["bomanga_room"])),
			model["bomanga_hour"],
		],
		"%s (%s) turned the tholos in the %s." % [
			model["tholos"],
			role_short(str(model["tholos"])),
			place_label(str(model["tholos_room"])),
		],
		"The olong was hung on the %s." % place_label(str(model["olong_room"])),
		"The tholos was lavanduloled at %s." % model["lavandulol_hour"],
		"The kuwa was ocimenoled at %s." % model["ocimenol_hour"],
		"The calefactorium was hung at %s." % model["hang_hour"],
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
	return "Who cut the telamon, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the telamon in."


static func cast_line() -> String:
	return "Silvester, telamon hand    Warin, bomanga hand    Aubrey, tholos clerk"


static func ready_line() -> String:
	return "Pin who cut the telamon, the room they cut it in, and the hour. Then submit."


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
