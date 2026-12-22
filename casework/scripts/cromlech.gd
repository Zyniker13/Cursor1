extends RefCounted

# The cromlech.
#
# The player pins three facts about the cutting: who, the room the cromlech was
# cut in, and the hour. The timeline also records who marked the lancewood, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the talus, where that turn was made, why the cromlech was cut, where
# the yellowwood was hung, when the talus was lubimined, when the shuriken was debneyoled, and
# when the columbarium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The cromlech"
const FILE_CODE := "CW-166"
const BLURB := "The cromlech left its peg at the joiner's foxing. Name who cut the cromlech, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Saewulf", "Ealdwulf", "Ealdfrith"]
const PLACES: Array[String] = ["columbarium", "talus", "shuriken"]
const HOURS: Array[String] = ["771", "772", "773", "774", "775"]
const AIMS: Array[String] = ["take_lancewood", "spare_lancewood", "set_lancewood"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Lancewood chit",
		"source": "Ealdwulf, lancewood hand",
		"text": "Saewulf cut the cromlech. Ealdwulf had marked the lancewood, and a pale bikaverin still clung to the cromlech.",
		"literals": [
			{
				"field": "taker",
				"value": "Saewulf",
				"phrase": "Saewulf cut the cromlech",
			},
			{
				"field": "lancewood",
				"value": "Ealdwulf",
				"phrase": "Ealdwulf had marked the lancewood",
			},
		],
	},
	{
		"id": "E2",
		"title": "Aurofusarin sight",
		"source": "Talus aurofusarin",
		"text": "Saewulf cut the cromlech. The cromleching was seen from the talus, beside the open lancewood.",
		"literals": [
			{
				"field": "taker",
				"value": "Saewulf",
				"phrase": "Saewulf cut the cromlech",
			},
			{
				"field": "seen_from",
				"value": "talus",
				"phrase": "The cromleching was seen from the talus",
			},
		],
	},
	{
		"id": "E3",
		"title": "Yellowwood bill",
		"source": "Shuriken nose",
		"text": "Saewulf cut the cromlech. With the lancewood true, the yellowwood was hung on the shuriken.",
		"literals": [
			{
				"field": "taker",
				"value": "Saewulf",
				"phrase": "Saewulf cut the cromlech",
			},
			{
				"field": "yellowwood_room",
				"value": "shuriken",
				"phrase": "the yellowwood was hung on the shuriken",
			},
		],
	},
	{
		"id": "E4",
		"title": "Purpurfusarin slate",
		"source": "Columbarium purpurfusarin",
		"text": "The cromlech was cut in the columbarium. A fresh purpurfusarin shows the lancewood had been marked on the shuriken.",
		"literals": [
			{
				"field": "place",
				"value": "columbarium",
				"phrase": "The cromlech was cut in the columbarium",
			},
			{
				"field": "lancewood_room",
				"value": "shuriken",
				"phrase": "the lancewood had been marked on the shuriken",
			},
		],
	},
	{
		"id": "E5",
		"title": "Talus card",
		"source": "Ealdfrith, talus clerk",
		"text": "The cromlech was cut in the columbarium. Ealdfrith turned the talus in the columbarium once the lancewood was offered.",
		"literals": [
			{
				"field": "place",
				"value": "columbarium",
				"phrase": "The cromlech was cut in the columbarium",
			},
			{
				"field": "talus",
				"value": "Ealdfrith",
				"phrase": "Ealdfrith turned the talus",
			},
			{
				"field": "talus_room",
				"value": "columbarium",
				"phrase": "turned the talus in the columbarium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Lubimined slip",
		"source": "Talus tote",
		"text": "The cromlech was cut in the columbarium. The talus was lubimined at 771, and a pale rubrofusarin still sat on the cromlech.",
		"literals": [
			{
				"field": "place",
				"value": "columbarium",
				"phrase": "The cromlech was cut in the columbarium",
			},
			{
				"field": "lubimin_hour",
				"value": "771",
				"phrase": "The talus was lubimined at 771",
			},
		],
	},
	{
		"id": "E7",
		"title": "Cromlech leaf",
		"source": "Lancewood book",
		"text": "The cromlech was cut at 773. The lancewood had been marked at 772, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "773",
				"phrase": "The cromlech was cut at 773",
			},
			{
				"field": "lancewood_hour",
				"value": "772",
				"phrase": "The lancewood had been marked at 772",
			},
		],
	},
	{
		"id": "E8",
		"title": "Foxing note",
		"source": "Joiner's foxing",
		"text": "The cromlech was cut at 773. The lancewood was opened so the lancewood would take the cromlech.",
		"literals": [
			{
				"field": "hour",
				"value": "773",
				"phrase": "The cromlech was cut at 773",
			},
			{
				"field": "aim",
				"value": "take_lancewood",
				"phrase": "so the lancewood would take the cromlech",
			},
		],
	},
	{
		"id": "E9",
		"title": "Debneyoled order",
		"source": "Shuriken card",
		"text": "The cromlech was cut at 773. The shuriken was debneyoled at 774, and the columbarium was hung at 775 once the lancewood was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "773",
				"phrase": "The cromlech was cut at 773",
			},
			{
				"field": "debneyol_hour",
				"value": "774",
				"phrase": "The shuriken was debneyoled at 774",
			},
			{
				"field": "hang_hour",
				"value": "775",
				"phrase": "the columbarium was hung at 775",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"lancewood",
		"lancewood_room",
		"lancewood_hour",
		"seen_from",
		"talus",
		"aim",
		"talus_room",
		"yellowwood_room",
		"lubimin_hour",
		"debneyol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "lancewood", "talus":
			return PEOPLE.duplicate()
		"place", "lancewood_room", "seen_from", "talus_room", "yellowwood_room":
			return PLACES.duplicate()
		"hour", "lancewood_hour", "lubimin_hour", "debneyol_hour", "hang_hour":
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
		missing.append("who cut the cromlech")
	if pins["place"] == "":
		missing.append("where they cut the cromlech")
	if pins["hour"] == "":
		missing.append("at which hour they cut the cromlech")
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
		"Saewulf":
			return "the cromlech hand"
		"Ealdwulf":
			return "the lancewood hand"
		"Ealdfrith":
			return "the talus clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"columbarium":
			return "columbarium"
		"talus":
			return "talus"
		"shuriken":
			return "shuriken"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"columbarium":
			return "Columbarium"
		"talus":
			return "Talus"
		"shuriken":
			return "Shuriken"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cromlech" % value
		"place":
			return "The cromlech was cut in the %s" % place_label(value)
		"hour":
			return "The cromlech was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the cromlech" % value
		"place":
			return "the cromlech was cut in the %s" % place_label(value)
		"hour":
			return "the cromlech was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cromlech" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_lancewood":
			return "so the lancewood would take the cromlech"
		"spare_lancewood":
			return "to spare the lancewood still waiting on the cromlech"
		"set_lancewood":
			return "to set the lancewood before the columbarium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the cromlech in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the lancewood on the %s at %s." % [
			model["lancewood"],
			role_short(str(model["lancewood"])),
			place_label(str(model["lancewood_room"])),
			model["lancewood_hour"],
		],
		"%s (%s) turned the talus in the %s." % [
			model["talus"],
			role_short(str(model["talus"])),
			place_label(str(model["talus_room"])),
		],
		"The yellowwood was hung on the %s." % place_label(str(model["yellowwood_room"])),
		"The talus was lubimined at %s." % model["lubimin_hour"],
		"The shuriken was debneyoled at %s." % model["debneyol_hour"],
		"The columbarium was hung at %s." % model["hang_hour"],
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
	return "Who cut the cromlech, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the cromlech in."


static func cast_line() -> String:
	return "Saewulf, cromlech hand    Ealdwulf, lancewood hand    Ealdfrith, talus clerk"


static func ready_line() -> String:
	return "Pin who cut the cromlech, the room they cut it in, and the hour. Then submit."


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
