extends RefCounted

# The cippus.
#
# The player pins three facts about the cutting: who, the room the cippus was
# cut in, and the hour. The timeline also records who marked the curupixa, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the rhenish, where that turn was made, why the cippus was cut, where
# the timborana was hung, when the rhenish was campheneed, when the trident was careneed, and
# when the hospitium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The cippus"
const FILE_CODE := "CW-130"
const BLURB := "The cippus left its peg at the joiner's reeftackle. Name who cut the cippus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ranulph", "Roland", "Rolf"]
const PLACES: Array[String] = ["hospitium", "rhenish", "trident"]
const HOURS: Array[String] = ["591", "592", "593", "594", "595"]
const AIMS: Array[String] = ["take_curupixa", "spare_curupixa", "set_curupixa"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Curupixa chit",
		"source": "Roland, curupixa hand",
		"text": "Ranulph cut the cippus. Roland had marked the curupixa, and a pale crocetin still clung to the cippus.",
		"literals": [
			{
				"field": "taker",
				"value": "Ranulph",
				"phrase": "Ranulph cut the cippus",
			},
			{
				"field": "curupixa",
				"value": "Roland",
				"phrase": "Roland had marked the curupixa",
			},
		],
	},
	{
		"id": "E2",
		"title": "Capsanthin sight",
		"source": "Rhenish capsanthin",
		"text": "Ranulph cut the cippus. The cippusing was seen from the rhenish, beside the open curupixa.",
		"literals": [
			{
				"field": "taker",
				"value": "Ranulph",
				"phrase": "Ranulph cut the cippus",
			},
			{
				"field": "seen_from",
				"value": "rhenish",
				"phrase": "The cippusing was seen from the rhenish",
			},
		],
	},
	{
		"id": "E3",
		"title": "Timborana bill",
		"source": "Trident nose",
		"text": "Ranulph cut the cippus. With the curupixa true, the timborana was hung on the trident.",
		"literals": [
			{
				"field": "taker",
				"value": "Ranulph",
				"phrase": "Ranulph cut the cippus",
			},
			{
				"field": "timborana_room",
				"value": "trident",
				"phrase": "the timborana was hung on the trident",
			},
		],
	},
	{
		"id": "E4",
		"title": "Violaxanthin slate",
		"source": "Hospitium violaxanthin",
		"text": "The cippus was cut in the hospitium. A fresh violaxanthin shows the curupixa had been marked on the trident.",
		"literals": [
			{
				"field": "place",
				"value": "hospitium",
				"phrase": "The cippus was cut in the hospitium",
			},
			{
				"field": "curupixa_room",
				"value": "trident",
				"phrase": "the curupixa had been marked on the trident",
			},
		],
	},
	{
		"id": "E5",
		"title": "Rhenish card",
		"source": "Rolf, rhenish clerk",
		"text": "The cippus was cut in the hospitium. Rolf turned the rhenish in the hospitium once the curupixa was offered.",
		"literals": [
			{
				"field": "place",
				"value": "hospitium",
				"phrase": "The cippus was cut in the hospitium",
			},
			{
				"field": "rhenish",
				"value": "Rolf",
				"phrase": "Rolf turned the rhenish",
			},
			{
				"field": "rhenish_room",
				"value": "hospitium",
				"phrase": "turned the rhenish in the hospitium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Campheneed slip",
		"source": "Rhenish tote",
		"text": "The cippus was cut in the hospitium. The rhenish was campheneed at 591, and a pale capsorubin still sat on the cippus.",
		"literals": [
			{
				"field": "place",
				"value": "hospitium",
				"phrase": "The cippus was cut in the hospitium",
			},
			{
				"field": "camphene_hour",
				"value": "591",
				"phrase": "The rhenish was campheneed at 591",
			},
		],
	},
	{
		"id": "E7",
		"title": "Cippus leaf",
		"source": "Curupixa book",
		"text": "The cippus was cut at 593. The curupixa had been marked at 592, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "593",
				"phrase": "The cippus was cut at 593",
			},
			{
				"field": "curupixa_hour",
				"value": "592",
				"phrase": "The curupixa had been marked at 592",
			},
		],
	},
	{
		"id": "E8",
		"title": "Reeftackle note",
		"source": "Joiner's reeftackle",
		"text": "The cippus was cut at 593. The curupixa was opened so the curupixa would take the cippus.",
		"literals": [
			{
				"field": "hour",
				"value": "593",
				"phrase": "The cippus was cut at 593",
			},
			{
				"field": "aim",
				"value": "take_curupixa",
				"phrase": "so the curupixa would take the cippus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Careneed order",
		"source": "Trident card",
		"text": "The cippus was cut at 593. The trident was careneed at 594, and the hospitium was hung at 595 once the curupixa was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "593",
				"phrase": "The cippus was cut at 593",
			},
			{
				"field": "carene_hour",
				"value": "594",
				"phrase": "The trident was careneed at 594",
			},
			{
				"field": "hang_hour",
				"value": "595",
				"phrase": "the hospitium was hung at 595",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"curupixa",
		"curupixa_room",
		"curupixa_hour",
		"seen_from",
		"rhenish",
		"aim",
		"rhenish_room",
		"timborana_room",
		"camphene_hour",
		"carene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "curupixa", "rhenish":
			return PEOPLE.duplicate()
		"place", "curupixa_room", "seen_from", "rhenish_room", "timborana_room":
			return PLACES.duplicate()
		"hour", "curupixa_hour", "camphene_hour", "carene_hour", "hang_hour":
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
		missing.append("who cut the cippus")
	if pins["place"] == "":
		missing.append("where they cut the cippus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the cippus")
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
		"Ranulph":
			return "the cippus hand"
		"Roland":
			return "the curupixa hand"
		"Rolf":
			return "the rhenish clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"hospitium":
			return "hospitium"
		"rhenish":
			return "rhenish"
		"trident":
			return "trident"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"hospitium":
			return "Hospitium"
		"rhenish":
			return "Rhenish"
		"trident":
			return "Trident"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cippus" % value
		"place":
			return "The cippus was cut in the %s" % place_label(value)
		"hour":
			return "The cippus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the cippus" % value
		"place":
			return "the cippus was cut in the %s" % place_label(value)
		"hour":
			return "the cippus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cippus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_curupixa":
			return "so the curupixa would take the cippus"
		"spare_curupixa":
			return "to spare the curupixa still waiting on the cippus"
		"set_curupixa":
			return "to set the curupixa before the hospitium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the cippus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the curupixa on the %s at %s." % [
			model["curupixa"],
			role_short(str(model["curupixa"])),
			place_label(str(model["curupixa_room"])),
			model["curupixa_hour"],
		],
		"%s (%s) turned the rhenish in the %s." % [
			model["rhenish"],
			role_short(str(model["rhenish"])),
			place_label(str(model["rhenish_room"])),
		],
		"The timborana was hung on the %s." % place_label(str(model["timborana_room"])),
		"The rhenish was campheneed at %s." % model["camphene_hour"],
		"The trident was careneed at %s." % model["carene_hour"],
		"The hospitium was hung at %s." % model["hang_hour"],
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
	return "Who cut the cippus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the cippus in."


static func cast_line() -> String:
	return "Ranulph, cippus hand    Roland, curupixa hand    Rolf, rhenish clerk"


static func ready_line() -> String:
	return "Pin who cut the cippus, the room they cut it in, and the hour. Then submit."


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
