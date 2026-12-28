extends RefCounted

# The star.
#
# The player pins three facts about the cutting: who, the room the star was
# cut in, and the hour. The timeline also records who marked the longhi, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the canopy, where that turn was made, why the star was cut, where
# the angico was hung, when the canopy was curcumenoled, when the bisento was occidentaloled, and
# when the portico was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The star"
const FILE_CODE := "CW-108"
const BLURB := "The star left its peg at the joiner's hanks. Name who cut the star, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ansculf", "Herluin", "Turold"]
const PLACES: Array[String] = ["portico", "canopy", "bisento"]
const HOURS: Array[String] = ["481", "482", "483", "484", "485"]
const AIMS: Array[String] = ["take_longhi", "spare_longhi", "set_longhi"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Longhi chit",
		"source": "Herluin, longhi hand",
		"text": "Ansculf cut the star. Herluin had marked the longhi, and a pale cirsimaritin still clung to the star.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansculf",
				"phrase": "Ansculf cut the star",
			},
			{
				"field": "longhi",
				"value": "Herluin",
				"phrase": "Herluin had marked the longhi",
			},
		],
	},
	{
		"id": "E2",
		"title": "Centaureidin sight",
		"source": "Canopy centaureidin",
		"text": "Ansculf cut the star. The staring was seen from the canopy, beside the open longhi.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansculf",
				"phrase": "Ansculf cut the star",
			},
			{
				"field": "seen_from",
				"value": "canopy",
				"phrase": "The staring was seen from the canopy",
			},
		],
	},
	{
		"id": "E3",
		"title": "Angico bill",
		"source": "Bisento nose",
		"text": "Ansculf cut the star. With the longhi true, the angico was hung on the bisento.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansculf",
				"phrase": "Ansculf cut the star",
			},
			{
				"field": "angico_room",
				"value": "bisento",
				"phrase": "the angico was hung on the bisento",
			},
		],
	},
	{
		"id": "E4",
		"title": "Salvigenin slate",
		"source": "Portico salvigenin",
		"text": "The star was cut in the portico. A fresh salvigenin shows the longhi had been marked on the bisento.",
		"literals": [
			{
				"field": "place",
				"value": "portico",
				"phrase": "The star was cut in the portico",
			},
			{
				"field": "longhi_room",
				"value": "bisento",
				"phrase": "the longhi had been marked on the bisento",
			},
		],
	},
	{
		"id": "E5",
		"title": "Canopy card",
		"source": "Turold, canopy clerk",
		"text": "The star was cut in the portico. Turold turned the canopy in the portico once the longhi was offered.",
		"literals": [
			{
				"field": "place",
				"value": "portico",
				"phrase": "The star was cut in the portico",
			},
			{
				"field": "canopy",
				"value": "Turold",
				"phrase": "Turold turned the canopy",
			},
			{
				"field": "canopy_room",
				"value": "portico",
				"phrase": "turned the canopy in the portico",
			},
		],
	},
	{
		"id": "E6",
		"title": "Curcumenoled slip",
		"source": "Canopy tote",
		"text": "The star was cut in the portico. The canopy was curcumenoled at 481, and a pale eupatilin still sat on the star.",
		"literals": [
			{
				"field": "place",
				"value": "portico",
				"phrase": "The star was cut in the portico",
			},
			{
				"field": "curcumenol_hour",
				"value": "481",
				"phrase": "The canopy was curcumenoled at 481",
			},
		],
	},
	{
		"id": "E7",
		"title": "Star leaf",
		"source": "Longhi book",
		"text": "The star was cut at 483. The longhi had been marked at 482, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "483",
				"phrase": "The star was cut at 483",
			},
			{
				"field": "longhi_hour",
				"value": "482",
				"phrase": "The longhi had been marked at 482",
			},
		],
	},
	{
		"id": "E8",
		"title": "Hanks note",
		"source": "Joiner's hanks",
		"text": "The star was cut at 483. The longhi was opened so the longhi would take the star.",
		"literals": [
			{
				"field": "hour",
				"value": "483",
				"phrase": "The star was cut at 483",
			},
			{
				"field": "aim",
				"value": "take_longhi",
				"phrase": "so the longhi would take the star",
			},
		],
	},
	{
		"id": "E9",
		"title": "Occidentaloled order",
		"source": "Bisento card",
		"text": "The star was cut at 483. The bisento was occidentaloled at 484, and the portico was hung at 485 once the longhi was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "483",
				"phrase": "The star was cut at 483",
			},
			{
				"field": "occidentalol_hour",
				"value": "484",
				"phrase": "The bisento was occidentaloled at 484",
			},
			{
				"field": "hang_hour",
				"value": "485",
				"phrase": "the portico was hung at 485",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"longhi",
		"longhi_room",
		"longhi_hour",
		"seen_from",
		"canopy",
		"aim",
		"canopy_room",
		"angico_room",
		"curcumenol_hour",
		"occidentalol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "longhi", "canopy":
			return PEOPLE.duplicate()
		"place", "longhi_room", "seen_from", "canopy_room", "angico_room":
			return PLACES.duplicate()
		"hour", "longhi_hour", "curcumenol_hour", "occidentalol_hour", "hang_hour":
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
		missing.append("who cut the star")
	if pins["place"] == "":
		missing.append("where they cut the star")
	if pins["hour"] == "":
		missing.append("at which hour they cut the star")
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
		"Ansculf":
			return "the star hand"
		"Herluin":
			return "the longhi hand"
		"Turold":
			return "the canopy clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"portico":
			return "portico"
		"canopy":
			return "canopy"
		"bisento":
			return "bisento"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"portico":
			return "Portico"
		"canopy":
			return "Canopy"
		"bisento":
			return "Bisento"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the star" % value
		"place":
			return "The star was cut in the %s" % place_label(value)
		"hour":
			return "The star was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the star" % value
		"place":
			return "the star was cut in the %s" % place_label(value)
		"hour":
			return "the star was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the star" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_longhi":
			return "so the longhi would take the star"
		"spare_longhi":
			return "to spare the longhi still waiting on the star"
		"set_longhi":
			return "to set the longhi before the portico was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the star in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the longhi on the %s at %s." % [
			model["longhi"],
			role_short(str(model["longhi"])),
			place_label(str(model["longhi_room"])),
			model["longhi_hour"],
		],
		"%s (%s) turned the canopy in the %s." % [
			model["canopy"],
			role_short(str(model["canopy"])),
			place_label(str(model["canopy_room"])),
		],
		"The angico was hung on the %s." % place_label(str(model["angico_room"])),
		"The canopy was curcumenoled at %s." % model["curcumenol_hour"],
		"The bisento was occidentaloled at %s." % model["occidentalol_hour"],
		"The portico was hung at %s." % model["hang_hour"],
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
	return "Who cut the star, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the star in."


static func cast_line() -> String:
	return "Ansculf, star hand    Herluin, longhi hand    Turold, canopy clerk"


static func ready_line() -> String:
	return "Pin who cut the star, the room they cut it in, and the hour. Then submit."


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
