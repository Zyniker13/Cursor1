extends RefCounted

# The tumulus.
#
# The player pins three facts about the cutting: who, the room the tumulus was
# cut in, and the hour. The timeline also records who marked the whitewood, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the glacis, where that turn was made, why the tumulus was cut, where
# the blackbean was hung, when the glacis was phytuberined, when the bo was solavetivoneed, and
# when the hypogeum was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The tumulus"
const FILE_CODE := "CW-167"
const BLURB := "The tumulus left its peg at the joiner's reeving. Name who cut the tumulus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Osred", "Oswulf", "Egbin"]
const PLACES: Array[String] = ["hypogeum", "glacis", "bo"]
const HOURS: Array[String] = ["776", "777", "778", "779", "780"]
const AIMS: Array[String] = ["take_whitewood", "spare_whitewood", "set_whitewood"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Whitewood chit",
		"source": "Oswulf, whitewood hand",
		"text": "Osred cut the tumulus. Oswulf had marked the whitewood, and a pale herqueinone still clung to the tumulus.",
		"literals": [
			{
				"field": "taker",
				"value": "Osred",
				"phrase": "Osred cut the tumulus",
			},
			{
				"field": "whitewood",
				"value": "Oswulf",
				"phrase": "Oswulf had marked the whitewood",
			},
		],
	},
	{
		"id": "E2",
		"title": "Atrovenetin sight",
		"source": "Glacis atrovenetin",
		"text": "Osred cut the tumulus. The tumulusing was seen from the glacis, beside the open whitewood.",
		"literals": [
			{
				"field": "taker",
				"value": "Osred",
				"phrase": "Osred cut the tumulus",
			},
			{
				"field": "seen_from",
				"value": "glacis",
				"phrase": "The tumulusing was seen from the glacis",
			},
		],
	},
	{
		"id": "E3",
		"title": "Blackbean bill",
		"source": "Bo nose",
		"text": "Osred cut the tumulus. With the whitewood true, the blackbean was hung on the bo.",
		"literals": [
			{
				"field": "taker",
				"value": "Osred",
				"phrase": "Osred cut the tumulus",
			},
			{
				"field": "blackbean_room",
				"value": "bo",
				"phrase": "the blackbean was hung on the bo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Purpurogenone slate",
		"source": "Hypogeum purpurogenone",
		"text": "The tumulus was cut in the hypogeum. A fresh purpurogenone shows the whitewood had been marked on the bo.",
		"literals": [
			{
				"field": "place",
				"value": "hypogeum",
				"phrase": "The tumulus was cut in the hypogeum",
			},
			{
				"field": "whitewood_room",
				"value": "bo",
				"phrase": "the whitewood had been marked on the bo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Glacis card",
		"source": "Egbin, glacis clerk",
		"text": "The tumulus was cut in the hypogeum. Egbin turned the glacis in the hypogeum once the whitewood was offered.",
		"literals": [
			{
				"field": "place",
				"value": "hypogeum",
				"phrase": "The tumulus was cut in the hypogeum",
			},
			{
				"field": "glacis",
				"value": "Egbin",
				"phrase": "Egbin turned the glacis",
			},
			{
				"field": "glacis_room",
				"value": "hypogeum",
				"phrase": "turned the glacis in the hypogeum",
			},
		],
	},
	{
		"id": "E6",
		"title": "Phytuberined slip",
		"source": "Glacis tote",
		"text": "The tumulus was cut in the hypogeum. The glacis was phytuberined at 776, and a pale duclauxin still sat on the tumulus.",
		"literals": [
			{
				"field": "place",
				"value": "hypogeum",
				"phrase": "The tumulus was cut in the hypogeum",
			},
			{
				"field": "phytuberin_hour",
				"value": "776",
				"phrase": "The glacis was phytuberined at 776",
			},
		],
	},
	{
		"id": "E7",
		"title": "Tumulus leaf",
		"source": "Whitewood book",
		"text": "The tumulus was cut at 778. The whitewood had been marked at 777, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "778",
				"phrase": "The tumulus was cut at 778",
			},
			{
				"field": "whitewood_hour",
				"value": "777",
				"phrase": "The whitewood had been marked at 777",
			},
		],
	},
	{
		"id": "E8",
		"title": "Reeving note",
		"source": "Joiner's reeving",
		"text": "The tumulus was cut at 778. The whitewood was opened so the whitewood would take the tumulus.",
		"literals": [
			{
				"field": "hour",
				"value": "778",
				"phrase": "The tumulus was cut at 778",
			},
			{
				"field": "aim",
				"value": "take_whitewood",
				"phrase": "so the whitewood would take the tumulus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Solavetivoneed order",
		"source": "Bo card",
		"text": "The tumulus was cut at 778. The bo was solavetivoneed at 779, and the hypogeum was hung at 780 once the whitewood was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "778",
				"phrase": "The tumulus was cut at 778",
			},
			{
				"field": "solavetivone_hour",
				"value": "779",
				"phrase": "The bo was solavetivoneed at 779",
			},
			{
				"field": "hang_hour",
				"value": "780",
				"phrase": "the hypogeum was hung at 780",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"whitewood",
		"whitewood_room",
		"whitewood_hour",
		"seen_from",
		"glacis",
		"aim",
		"glacis_room",
		"blackbean_room",
		"phytuberin_hour",
		"solavetivone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "whitewood", "glacis":
			return PEOPLE.duplicate()
		"place", "whitewood_room", "seen_from", "glacis_room", "blackbean_room":
			return PLACES.duplicate()
		"hour", "whitewood_hour", "phytuberin_hour", "solavetivone_hour", "hang_hour":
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
		missing.append("who cut the tumulus")
	if pins["place"] == "":
		missing.append("where they cut the tumulus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the tumulus")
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
		"Osred":
			return "the tumulus hand"
		"Oswulf":
			return "the whitewood hand"
		"Egbin":
			return "the glacis clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"hypogeum":
			return "hypogeum"
		"glacis":
			return "glacis"
		"bo":
			return "bo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"hypogeum":
			return "Hypogeum"
		"glacis":
			return "Glacis"
		"bo":
			return "Bo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the tumulus" % value
		"place":
			return "The tumulus was cut in the %s" % place_label(value)
		"hour":
			return "The tumulus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the tumulus" % value
		"place":
			return "the tumulus was cut in the %s" % place_label(value)
		"hour":
			return "the tumulus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the tumulus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_whitewood":
			return "so the whitewood would take the tumulus"
		"spare_whitewood":
			return "to spare the whitewood still waiting on the tumulus"
		"set_whitewood":
			return "to set the whitewood before the hypogeum was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the tumulus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the whitewood on the %s at %s." % [
			model["whitewood"],
			role_short(str(model["whitewood"])),
			place_label(str(model["whitewood_room"])),
			model["whitewood_hour"],
		],
		"%s (%s) turned the glacis in the %s." % [
			model["glacis"],
			role_short(str(model["glacis"])),
			place_label(str(model["glacis_room"])),
		],
		"The blackbean was hung on the %s." % place_label(str(model["blackbean_room"])),
		"The glacis was phytuberined at %s." % model["phytuberin_hour"],
		"The bo was solavetivoneed at %s." % model["solavetivone_hour"],
		"The hypogeum was hung at %s." % model["hang_hour"],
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
	return "Who cut the tumulus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the tumulus in."


static func cast_line() -> String:
	return "Osred, tumulus hand    Oswulf, whitewood hand    Egbin, glacis clerk"


static func ready_line() -> String:
	return "Pin who cut the tumulus, the room they cut it in, and the hour. Then submit."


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
