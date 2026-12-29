extends RefCounted

# The colossus.
#
# The player pins three facts about the cutting: who, the room the colossus was
# cut in, and the hour. The timeline also records who marked the imbiria, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the dome, where that turn was made, why the colossus was cut, where
# the canjerana was hung, when the dome was farneseneed, when the partisan was elemeneed, and
# when the bower was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The colossus"
const FILE_CODE := "CW-128"
const BLURB := "The colossus left its peg at the joiner's earring. Name who cut the colossus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wimund", "Ailward", "Ailwin"]
const PLACES: Array[String] = ["bower", "dome", "partisan"]
const HOURS: Array[String] = ["581", "582", "583", "584", "585"]
const AIMS: Array[String] = ["take_imbiria", "spare_imbiria", "set_imbiria"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Imbiria chit",
		"source": "Ailward, imbiria hand",
		"text": "Wimund cut the colossus. Ailward had marked the imbiria, and a pale nitidine still clung to the colossus.",
		"literals": [
			{
				"field": "taker",
				"value": "Wimund",
				"phrase": "Wimund cut the colossus",
			},
			{
				"field": "imbiria",
				"value": "Ailward",
				"phrase": "Ailward had marked the imbiria",
			},
		],
	},
	{
		"id": "E2",
		"title": "Fagaronine sight",
		"source": "Dome fagaronine",
		"text": "Wimund cut the colossus. The colossusing was seen from the dome, beside the open imbiria.",
		"literals": [
			{
				"field": "taker",
				"value": "Wimund",
				"phrase": "Wimund cut the colossus",
			},
			{
				"field": "seen_from",
				"value": "dome",
				"phrase": "The colossusing was seen from the dome",
			},
		],
	},
	{
		"id": "E3",
		"title": "Canjerana bill",
		"source": "Partisan nose",
		"text": "Wimund cut the colossus. With the imbiria true, the canjerana was hung on the partisan.",
		"literals": [
			{
				"field": "taker",
				"value": "Wimund",
				"phrase": "Wimund cut the colossus",
			},
			{
				"field": "canjerana_room",
				"value": "partisan",
				"phrase": "the canjerana was hung on the partisan",
			},
		],
	},
	{
		"id": "E4",
		"title": "Harmalol slate",
		"source": "Bower harmalol",
		"text": "The colossus was cut in the bower. A fresh harmalol shows the imbiria had been marked on the partisan.",
		"literals": [
			{
				"field": "place",
				"value": "bower",
				"phrase": "The colossus was cut in the bower",
			},
			{
				"field": "imbiria_room",
				"value": "partisan",
				"phrase": "the imbiria had been marked on the partisan",
			},
		],
	},
	{
		"id": "E5",
		"title": "Dome card",
		"source": "Ailwin, dome clerk",
		"text": "The colossus was cut in the bower. Ailwin turned the dome in the bower once the imbiria was offered.",
		"literals": [
			{
				"field": "place",
				"value": "bower",
				"phrase": "The colossus was cut in the bower",
			},
			{
				"field": "dome",
				"value": "Ailwin",
				"phrase": "Ailwin turned the dome",
			},
			{
				"field": "dome_room",
				"value": "bower",
				"phrase": "turned the dome in the bower",
			},
		],
	},
	{
		"id": "E6",
		"title": "Farneseneed slip",
		"source": "Dome tote",
		"text": "The colossus was cut in the bower. The dome was farneseneed at 581, and a pale harmine still sat on the colossus.",
		"literals": [
			{
				"field": "place",
				"value": "bower",
				"phrase": "The colossus was cut in the bower",
			},
			{
				"field": "farnesene_hour",
				"value": "581",
				"phrase": "The dome was farneseneed at 581",
			},
		],
	},
	{
		"id": "E7",
		"title": "Colossus leaf",
		"source": "Imbiria book",
		"text": "The colossus was cut at 583. The imbiria had been marked at 582, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "583",
				"phrase": "The colossus was cut at 583",
			},
			{
				"field": "imbiria_hour",
				"value": "582",
				"phrase": "The imbiria had been marked at 582",
			},
		],
	},
	{
		"id": "E8",
		"title": "Earring note",
		"source": "Joiner's earring",
		"text": "The colossus was cut at 583. The imbiria was opened so the imbiria would take the colossus.",
		"literals": [
			{
				"field": "hour",
				"value": "583",
				"phrase": "The colossus was cut at 583",
			},
			{
				"field": "aim",
				"value": "take_imbiria",
				"phrase": "so the imbiria would take the colossus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Elemeneed order",
		"source": "Partisan card",
		"text": "The colossus was cut at 583. The partisan was elemeneed at 584, and the bower was hung at 585 once the imbiria was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "583",
				"phrase": "The colossus was cut at 583",
			},
			{
				"field": "elemene_hour",
				"value": "584",
				"phrase": "The partisan was elemeneed at 584",
			},
			{
				"field": "hang_hour",
				"value": "585",
				"phrase": "the bower was hung at 585",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"imbiria",
		"imbiria_room",
		"imbiria_hour",
		"seen_from",
		"dome",
		"aim",
		"dome_room",
		"canjerana_room",
		"farnesene_hour",
		"elemene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "imbiria", "dome":
			return PEOPLE.duplicate()
		"place", "imbiria_room", "seen_from", "dome_room", "canjerana_room":
			return PLACES.duplicate()
		"hour", "imbiria_hour", "farnesene_hour", "elemene_hour", "hang_hour":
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
		missing.append("who cut the colossus")
	if pins["place"] == "":
		missing.append("where they cut the colossus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the colossus")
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
		"Wimund":
			return "the colossus hand"
		"Ailward":
			return "the imbiria hand"
		"Ailwin":
			return "the dome clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"bower":
			return "bower"
		"dome":
			return "dome"
		"partisan":
			return "partisan"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"bower":
			return "Bower"
		"dome":
			return "Dome"
		"partisan":
			return "Partisan"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the colossus" % value
		"place":
			return "The colossus was cut in the %s" % place_label(value)
		"hour":
			return "The colossus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the colossus" % value
		"place":
			return "the colossus was cut in the %s" % place_label(value)
		"hour":
			return "the colossus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the colossus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_imbiria":
			return "so the imbiria would take the colossus"
		"spare_imbiria":
			return "to spare the imbiria still waiting on the colossus"
		"set_imbiria":
			return "to set the imbiria before the bower was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the colossus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the imbiria on the %s at %s." % [
			model["imbiria"],
			role_short(str(model["imbiria"])),
			place_label(str(model["imbiria_room"])),
			model["imbiria_hour"],
		],
		"%s (%s) turned the dome in the %s." % [
			model["dome"],
			role_short(str(model["dome"])),
			place_label(str(model["dome_room"])),
		],
		"The canjerana was hung on the %s." % place_label(str(model["canjerana_room"])),
		"The dome was farneseneed at %s." % model["farnesene_hour"],
		"The partisan was elemeneed at %s." % model["elemene_hour"],
		"The bower was hung at %s." % model["hang_hour"],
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
	return "Who cut the colossus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the colossus in."


static func cast_line() -> String:
	return "Wimund, colossus hand    Ailward, imbiria hand    Ailwin, dome clerk"


static func ready_line() -> String:
	return "Pin who cut the colossus, the room they cut it in, and the hour. Then submit."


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
