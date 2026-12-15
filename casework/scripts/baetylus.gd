extends RefCounted

# The baetylus.
#
# The player pins three facts about the cutting: who, the room the baetylus was
# cut in, and the hour. The timeline also records who marked the coachwood, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the arrowloop, where that turn was made, why the baetylus was cut, where
# the hinoki was hung, when the arrowloop was oppositoled, when the kusarifundo was warburganaled, and
# when the martyrium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The baetylus"
const FILE_CODE := "CW-162"
const BLURB := "The baetylus left its peg at the joiner's mousing. Name who cut the baetylus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Sigered", "Wigheard", "Wigmund"]
const PLACES: Array[String] = ["martyrium", "arrowloop", "kusarifundo"]
const HOURS: Array[String] = ["751", "752", "753", "754", "755"]
const AIMS: Array[String] = ["take_coachwood", "spare_coachwood", "set_coachwood"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Coachwood chit",
		"source": "Wigheard, coachwood hand",
		"text": "Sigered cut the baetylus. Wigheard had marked the coachwood, and a pale phomarin still clung to the baetylus.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigered",
				"phrase": "Sigered cut the baetylus",
			},
			{
				"field": "coachwood",
				"value": "Wigheard",
				"phrase": "Wigheard had marked the coachwood",
			},
		],
	},
	{
		"id": "E2",
		"title": "Pachybasin sight",
		"source": "Arrowloop pachybasin",
		"text": "Sigered cut the baetylus. The baetylusing was seen from the arrowloop, beside the open coachwood.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigered",
				"phrase": "Sigered cut the baetylus",
			},
			{
				"field": "seen_from",
				"value": "arrowloop",
				"phrase": "The baetylusing was seen from the arrowloop",
			},
		],
	},
	{
		"id": "E3",
		"title": "Hinoki bill",
		"source": "Kusarifundo nose",
		"text": "Sigered cut the baetylus. With the coachwood true, the hinoki was hung on the kusarifundo.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigered",
				"phrase": "Sigered cut the baetylus",
			},
			{
				"field": "hinoki_room",
				"value": "kusarifundo",
				"phrase": "the hinoki was hung on the kusarifundo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Flavomannin slate",
		"source": "Martyrium flavomannin",
		"text": "The baetylus was cut in the martyrium. A fresh flavomannin shows the coachwood had been marked on the kusarifundo.",
		"literals": [
			{
				"field": "place",
				"value": "martyrium",
				"phrase": "The baetylus was cut in the martyrium",
			},
			{
				"field": "coachwood_room",
				"value": "kusarifundo",
				"phrase": "the coachwood had been marked on the kusarifundo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Arrowloop card",
		"source": "Wigmund, arrowloop clerk",
		"text": "The baetylus was cut in the martyrium. Wigmund turned the arrowloop in the martyrium once the coachwood was offered.",
		"literals": [
			{
				"field": "place",
				"value": "martyrium",
				"phrase": "The baetylus was cut in the martyrium",
			},
			{
				"field": "arrowloop",
				"value": "Wigmund",
				"phrase": "Wigmund turned the arrowloop",
			},
			{
				"field": "arrowloop_room",
				"value": "martyrium",
				"phrase": "turned the arrowloop in the martyrium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Oppositoled slip",
		"source": "Arrowloop tote",
		"text": "The baetylus was cut in the martyrium. The arrowloop was oppositoled at 751, and a pale asperflavin still sat on the baetylus.",
		"literals": [
			{
				"field": "place",
				"value": "martyrium",
				"phrase": "The baetylus was cut in the martyrium",
			},
			{
				"field": "oppositol_hour",
				"value": "751",
				"phrase": "The arrowloop was oppositoled at 751",
			},
		],
	},
	{
		"id": "E7",
		"title": "Baetylus leaf",
		"source": "Coachwood book",
		"text": "The baetylus was cut at 753. The coachwood had been marked at 752, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "753",
				"phrase": "The baetylus was cut at 753",
			},
			{
				"field": "coachwood_hour",
				"value": "752",
				"phrase": "The coachwood had been marked at 752",
			},
		],
	},
	{
		"id": "E8",
		"title": "Mousing note",
		"source": "Joiner's mousing",
		"text": "The baetylus was cut at 753. The coachwood was opened so the coachwood would take the baetylus.",
		"literals": [
			{
				"field": "hour",
				"value": "753",
				"phrase": "The baetylus was cut at 753",
			},
			{
				"field": "aim",
				"value": "take_coachwood",
				"phrase": "so the coachwood would take the baetylus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Warburganaled order",
		"source": "Kusarifundo card",
		"text": "The baetylus was cut at 753. The kusarifundo was warburganaled at 754, and the martyrium was hung at 755 once the coachwood was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "753",
				"phrase": "The baetylus was cut at 753",
			},
			{
				"field": "warburganal_hour",
				"value": "754",
				"phrase": "The kusarifundo was warburganaled at 754",
			},
			{
				"field": "hang_hour",
				"value": "755",
				"phrase": "the martyrium was hung at 755",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"coachwood",
		"coachwood_room",
		"coachwood_hour",
		"seen_from",
		"arrowloop",
		"aim",
		"arrowloop_room",
		"hinoki_room",
		"oppositol_hour",
		"warburganal_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "coachwood", "arrowloop":
			return PEOPLE.duplicate()
		"place", "coachwood_room", "seen_from", "arrowloop_room", "hinoki_room":
			return PLACES.duplicate()
		"hour", "coachwood_hour", "oppositol_hour", "warburganal_hour", "hang_hour":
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
		missing.append("who cut the baetylus")
	if pins["place"] == "":
		missing.append("where they cut the baetylus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the baetylus")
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
		"Sigered":
			return "the baetylus hand"
		"Wigheard":
			return "the coachwood hand"
		"Wigmund":
			return "the arrowloop clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"martyrium":
			return "martyrium"
		"arrowloop":
			return "arrowloop"
		"kusarifundo":
			return "kusarifundo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"martyrium":
			return "Martyrium"
		"arrowloop":
			return "Arrowloop"
		"kusarifundo":
			return "Kusarifundo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the baetylus" % value
		"place":
			return "The baetylus was cut in the %s" % place_label(value)
		"hour":
			return "The baetylus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the baetylus" % value
		"place":
			return "the baetylus was cut in the %s" % place_label(value)
		"hour":
			return "the baetylus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the baetylus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_coachwood":
			return "so the coachwood would take the baetylus"
		"spare_coachwood":
			return "to spare the coachwood still waiting on the baetylus"
		"set_coachwood":
			return "to set the coachwood before the martyrium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the baetylus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the coachwood on the %s at %s." % [
			model["coachwood"],
			role_short(str(model["coachwood"])),
			place_label(str(model["coachwood_room"])),
			model["coachwood_hour"],
		],
		"%s (%s) turned the arrowloop in the %s." % [
			model["arrowloop"],
			role_short(str(model["arrowloop"])),
			place_label(str(model["arrowloop_room"])),
		],
		"The hinoki was hung on the %s." % place_label(str(model["hinoki_room"])),
		"The arrowloop was oppositoled at %s." % model["oppositol_hour"],
		"The kusarifundo was warburganaled at %s." % model["warburganal_hour"],
		"The martyrium was hung at %s." % model["hang_hour"],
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
	return "Who cut the baetylus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the baetylus in."


static func cast_line() -> String:
	return "Sigered, baetylus hand    Wigheard, coachwood hand    Wigmund, arrowloop clerk"


static func ready_line() -> String:
	return "Pin who cut the baetylus, the room they cut it in, and the hour. Then submit."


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
