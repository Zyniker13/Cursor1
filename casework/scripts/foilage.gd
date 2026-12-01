extends RefCounted

# The foilage.
#
# The player pins three facts about the cutting: who, the room the foilage was
# cut in, and the hour. The timeline also records who marked the bilinga, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the belfry, where that turn was made, why the foilage was cut, where
# the chechen was hung, when the belfry was viridifloroled, when the uchigane was ledoled, and
# when the almonry was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The foilage"
const FILE_CODE := "CW-94"
const BLURB := "The foilage left its peg at the joiner's deadeye. Name who cut the foilage, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Uhtred", "Bertram", "Maurice"]
const PLACES: Array[String] = ["almonry", "belfry", "uchigane"]
const HOURS: Array[String] = ["411", "412", "413", "414", "415"]
const AIMS: Array[String] = ["take_bilinga", "spare_bilinga", "set_bilinga"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Bilinga chit",
		"source": "Bertram, bilinga hand",
		"text": "Uhtred cut the foilage. Bertram had marked the bilinga, and a pale bergamottin still clung to the foilage.",
		"literals": [
			{
				"field": "taker",
				"value": "Uhtred",
				"phrase": "Uhtred cut the foilage",
			},
			{
				"field": "bilinga",
				"value": "Bertram",
				"phrase": "Bertram had marked the bilinga",
			},
		],
	},
	{
		"id": "E2",
		"title": "Cnidilin sight",
		"source": "Belfry cnidilin",
		"text": "Uhtred cut the foilage. The foilageing was seen from the belfry, beside the open bilinga.",
		"literals": [
			{
				"field": "taker",
				"value": "Uhtred",
				"phrase": "Uhtred cut the foilage",
			},
			{
				"field": "seen_from",
				"value": "belfry",
				"phrase": "The foilageing was seen from the belfry",
			},
		],
	},
	{
		"id": "E3",
		"title": "Chechen bill",
		"source": "Uchigane nose",
		"text": "Uhtred cut the foilage. With the bilinga true, the chechen was hung on the uchigane.",
		"literals": [
			{
				"field": "taker",
				"value": "Uhtred",
				"phrase": "Uhtred cut the foilage",
			},
			{
				"field": "chechen_room",
				"value": "uchigane",
				"phrase": "the chechen was hung on the uchigane",
			},
		],
	},
	{
		"id": "E4",
		"title": "Fraxidin slate",
		"source": "Almonry fraxidin",
		"text": "The foilage was cut in the almonry. A fresh fraxidin shows the bilinga had been marked on the uchigane.",
		"literals": [
			{
				"field": "place",
				"value": "almonry",
				"phrase": "The foilage was cut in the almonry",
			},
			{
				"field": "bilinga_room",
				"value": "uchigane",
				"phrase": "the bilinga had been marked on the uchigane",
			},
		],
	},
	{
		"id": "E5",
		"title": "Belfry card",
		"source": "Maurice, belfry clerk",
		"text": "The foilage was cut in the almonry. Maurice turned the belfry in the almonry once the bilinga was offered.",
		"literals": [
			{
				"field": "place",
				"value": "almonry",
				"phrase": "The foilage was cut in the almonry",
			},
			{
				"field": "belfry",
				"value": "Maurice",
				"phrase": "Maurice turned the belfry",
			},
			{
				"field": "belfry_room",
				"value": "almonry",
				"phrase": "turned the belfry in the almonry",
			},
		],
	},
	{
		"id": "E6",
		"title": "Viridifloroled slip",
		"source": "Belfry tote",
		"text": "The foilage was cut in the almonry. The belfry was viridifloroled at 411, and a pale deltoin still sat on the foilage.",
		"literals": [
			{
				"field": "place",
				"value": "almonry",
				"phrase": "The foilage was cut in the almonry",
			},
			{
				"field": "viridiflorol_hour",
				"value": "411",
				"phrase": "The belfry was viridifloroled at 411",
			},
		],
	},
	{
		"id": "E7",
		"title": "Foilage leaf",
		"source": "Bilinga book",
		"text": "The foilage was cut at 413. The bilinga had been marked at 412, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "413",
				"phrase": "The foilage was cut at 413",
			},
			{
				"field": "bilinga_hour",
				"value": "412",
				"phrase": "The bilinga had been marked at 412",
			},
		],
	},
	{
		"id": "E8",
		"title": "Deadeye note",
		"source": "Joiner's deadeye",
		"text": "The foilage was cut at 413. The bilinga was opened so the bilinga would take the foilage.",
		"literals": [
			{
				"field": "hour",
				"value": "413",
				"phrase": "The foilage was cut at 413",
			},
			{
				"field": "aim",
				"value": "take_bilinga",
				"phrase": "so the bilinga would take the foilage",
			},
		],
	},
	{
		"id": "E9",
		"title": "Ledoled order",
		"source": "Uchigane card",
		"text": "The foilage was cut at 413. The uchigane was ledoled at 414, and the almonry was hung at 415 once the bilinga was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "413",
				"phrase": "The foilage was cut at 413",
			},
			{
				"field": "ledol_hour",
				"value": "414",
				"phrase": "The uchigane was ledoled at 414",
			},
			{
				"field": "hang_hour",
				"value": "415",
				"phrase": "the almonry was hung at 415",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"bilinga",
		"bilinga_room",
		"bilinga_hour",
		"seen_from",
		"belfry",
		"aim",
		"belfry_room",
		"chechen_room",
		"viridiflorol_hour",
		"ledol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "bilinga", "belfry":
			return PEOPLE.duplicate()
		"place", "bilinga_room", "seen_from", "belfry_room", "chechen_room":
			return PLACES.duplicate()
		"hour", "bilinga_hour", "viridiflorol_hour", "ledol_hour", "hang_hour":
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
		missing.append("who cut the foilage")
	if pins["place"] == "":
		missing.append("where they cut the foilage")
	if pins["hour"] == "":
		missing.append("at which hour they cut the foilage")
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
		"Uhtred":
			return "the foilage hand"
		"Bertram":
			return "the bilinga hand"
		"Maurice":
			return "the belfry clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"almonry":
			return "almonry"
		"belfry":
			return "belfry"
		"uchigane":
			return "uchigane"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"almonry":
			return "Almonry"
		"belfry":
			return "Belfry"
		"uchigane":
			return "Uchigane"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the foilage" % value
		"place":
			return "The foilage was cut in the %s" % place_label(value)
		"hour":
			return "The foilage was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the foilage" % value
		"place":
			return "the foilage was cut in the %s" % place_label(value)
		"hour":
			return "the foilage was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the foilage" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_bilinga":
			return "so the bilinga would take the foilage"
		"spare_bilinga":
			return "to spare the bilinga still waiting on the foilage"
		"set_bilinga":
			return "to set the bilinga before the almonry was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the foilage in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the bilinga on the %s at %s." % [
			model["bilinga"],
			role_short(str(model["bilinga"])),
			place_label(str(model["bilinga_room"])),
			model["bilinga_hour"],
		],
		"%s (%s) turned the belfry in the %s." % [
			model["belfry"],
			role_short(str(model["belfry"])),
			place_label(str(model["belfry_room"])),
		],
		"The chechen was hung on the %s." % place_label(str(model["chechen_room"])),
		"The belfry was viridifloroled at %s." % model["viridiflorol_hour"],
		"The uchigane was ledoled at %s." % model["ledol_hour"],
		"The almonry was hung at %s." % model["hang_hour"],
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
	return "Who cut the foilage, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the foilage in."


static func cast_line() -> String:
	return "Uhtred, foilage hand    Bertram, bilinga hand    Maurice, belfry clerk"


static func ready_line() -> String:
	return "Pin who cut the foilage, the room they cut it in, and the hour. Then submit."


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
