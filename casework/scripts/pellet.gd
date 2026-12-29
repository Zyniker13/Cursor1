extends RefCounted

# The pellet.
#
# The player pins three facts about the cutting: who, the room the pellet was
# cut in, and the hour. The timeline also records who marked the kotibe, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the minaret, where that turn was made, why the pellet was cut, where
# the cedrorana was hung, when the minaret was humuloled, when the nodachi was myrcenoled, and
# when the guesten was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The pellet"
const FILE_CODE := "CW-106"
const BLURB := "The pellet left its peg at the joiner's sister. Name who cut the pellet, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Erneis", "Girold", "Juhel"]
const PLACES: Array[String] = ["guesten", "minaret", "nodachi"]
const HOURS: Array[String] = ["471", "472", "473", "474", "475"]
const AIMS: Array[String] = ["take_kotibe", "spare_kotibe", "set_kotibe"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Kotibe chit",
		"source": "Girold, kotibe hand",
		"text": "Erneis cut the pellet. Girold had marked the kotibe, and a pale gossypetin still clung to the pellet.",
		"literals": [
			{
				"field": "taker",
				"value": "Erneis",
				"phrase": "Erneis cut the pellet",
			},
			{
				"field": "kotibe",
				"value": "Girold",
				"phrase": "Girold had marked the kotibe",
			},
		],
	},
	{
		"id": "E2",
		"title": "Rhamnetin sight",
		"source": "Minaret rhamnetin",
		"text": "Erneis cut the pellet. The pelleting was seen from the minaret, beside the open kotibe.",
		"literals": [
			{
				"field": "taker",
				"value": "Erneis",
				"phrase": "Erneis cut the pellet",
			},
			{
				"field": "seen_from",
				"value": "minaret",
				"phrase": "The pelleting was seen from the minaret",
			},
		],
	},
	{
		"id": "E3",
		"title": "Cedrorana bill",
		"source": "Nodachi nose",
		"text": "Erneis cut the pellet. With the kotibe true, the cedrorana was hung on the nodachi.",
		"literals": [
			{
				"field": "taker",
				"value": "Erneis",
				"phrase": "Erneis cut the pellet",
			},
			{
				"field": "cedrorana_room",
				"value": "nodachi",
				"phrase": "the cedrorana was hung on the nodachi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Herbacetin slate",
		"source": "Guesten herbacetin",
		"text": "The pellet was cut in the guesten. A fresh herbacetin shows the kotibe had been marked on the nodachi.",
		"literals": [
			{
				"field": "place",
				"value": "guesten",
				"phrase": "The pellet was cut in the guesten",
			},
			{
				"field": "kotibe_room",
				"value": "nodachi",
				"phrase": "the kotibe had been marked on the nodachi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Minaret card",
		"source": "Juhel, minaret clerk",
		"text": "The pellet was cut in the guesten. Juhel turned the minaret in the guesten once the kotibe was offered.",
		"literals": [
			{
				"field": "place",
				"value": "guesten",
				"phrase": "The pellet was cut in the guesten",
			},
			{
				"field": "minaret",
				"value": "Juhel",
				"phrase": "Juhel turned the minaret",
			},
			{
				"field": "minaret_room",
				"value": "guesten",
				"phrase": "turned the minaret in the guesten",
			},
		],
	},
	{
		"id": "E6",
		"title": "Humuloled slip",
		"source": "Minaret tote",
		"text": "The pellet was cut in the guesten. The minaret was humuloled at 471, and a pale tamarixetin still sat on the pellet.",
		"literals": [
			{
				"field": "place",
				"value": "guesten",
				"phrase": "The pellet was cut in the guesten",
			},
			{
				"field": "humulol_hour",
				"value": "471",
				"phrase": "The minaret was humuloled at 471",
			},
		],
	},
	{
		"id": "E7",
		"title": "Pellet leaf",
		"source": "Kotibe book",
		"text": "The pellet was cut at 473. The kotibe had been marked at 472, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "473",
				"phrase": "The pellet was cut at 473",
			},
			{
				"field": "kotibe_hour",
				"value": "472",
				"phrase": "The kotibe had been marked at 472",
			},
		],
	},
	{
		"id": "E8",
		"title": "Sister note",
		"source": "Joiner's sister",
		"text": "The pellet was cut at 473. The kotibe was opened so the kotibe would take the pellet.",
		"literals": [
			{
				"field": "hour",
				"value": "473",
				"phrase": "The pellet was cut at 473",
			},
			{
				"field": "aim",
				"value": "take_kotibe",
				"phrase": "so the kotibe would take the pellet",
			},
		],
	},
	{
		"id": "E9",
		"title": "Myrcenoled order",
		"source": "Nodachi card",
		"text": "The pellet was cut at 473. The nodachi was myrcenoled at 474, and the guesten was hung at 475 once the kotibe was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "473",
				"phrase": "The pellet was cut at 473",
			},
			{
				"field": "myrcenol_hour",
				"value": "474",
				"phrase": "The nodachi was myrcenoled at 474",
			},
			{
				"field": "hang_hour",
				"value": "475",
				"phrase": "the guesten was hung at 475",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"kotibe",
		"kotibe_room",
		"kotibe_hour",
		"seen_from",
		"minaret",
		"aim",
		"minaret_room",
		"cedrorana_room",
		"humulol_hour",
		"myrcenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "kotibe", "minaret":
			return PEOPLE.duplicate()
		"place", "kotibe_room", "seen_from", "minaret_room", "cedrorana_room":
			return PLACES.duplicate()
		"hour", "kotibe_hour", "humulol_hour", "myrcenol_hour", "hang_hour":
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
		missing.append("who cut the pellet")
	if pins["place"] == "":
		missing.append("where they cut the pellet")
	if pins["hour"] == "":
		missing.append("at which hour they cut the pellet")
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
		"Erneis":
			return "the pellet hand"
		"Girold":
			return "the kotibe hand"
		"Juhel":
			return "the minaret clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"guesten":
			return "guesten"
		"minaret":
			return "minaret"
		"nodachi":
			return "nodachi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"guesten":
			return "Guesten"
		"minaret":
			return "Minaret"
		"nodachi":
			return "Nodachi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the pellet" % value
		"place":
			return "The pellet was cut in the %s" % place_label(value)
		"hour":
			return "The pellet was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the pellet" % value
		"place":
			return "the pellet was cut in the %s" % place_label(value)
		"hour":
			return "the pellet was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the pellet" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_kotibe":
			return "so the kotibe would take the pellet"
		"spare_kotibe":
			return "to spare the kotibe still waiting on the pellet"
		"set_kotibe":
			return "to set the kotibe before the guesten was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the pellet in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the kotibe on the %s at %s." % [
			model["kotibe"],
			role_short(str(model["kotibe"])),
			place_label(str(model["kotibe_room"])),
			model["kotibe_hour"],
		],
		"%s (%s) turned the minaret in the %s." % [
			model["minaret"],
			role_short(str(model["minaret"])),
			place_label(str(model["minaret_room"])),
		],
		"The cedrorana was hung on the %s." % place_label(str(model["cedrorana_room"])),
		"The minaret was humuloled at %s." % model["humulol_hour"],
		"The nodachi was myrcenoled at %s." % model["myrcenol_hour"],
		"The guesten was hung at %s." % model["hang_hour"],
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
	return "Who cut the pellet, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the pellet in."


static func cast_line() -> String:
	return "Erneis, pellet hand    Girold, kotibe hand    Juhel, minaret clerk"


static func ready_line() -> String:
	return "Pin who cut the pellet, the room they cut it in, and the hour. Then submit."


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
