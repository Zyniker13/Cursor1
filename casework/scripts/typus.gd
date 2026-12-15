extends RefCounted

# The typus.
#
# The player pins three facts about the cutting: who, the room the typus was
# cut in, and the hour. The timeline also records who marked the blackwood, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the loophole, where that turn was made, why the typus was cut, where
# the mogno was hung, when the loophole was illudoled, when the poleaxe was illudined, and
# when the adyton was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The typus"
const FILE_CODE := "CW-158"
const BLURB := "The typus left its peg at the joiner's nipper. Name who cut the typus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wiglaf", "Beornwulf", "Burgred"]
const PLACES: Array[String] = ["adyton", "loophole", "poleaxe"]
const HOURS: Array[String] = ["731", "732", "733", "734", "735"]
const AIMS: Array[String] = ["take_blackwood", "spare_blackwood", "set_blackwood"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Blackwood chit",
		"source": "Beornwulf, blackwood hand",
		"text": "Wiglaf cut the typus. Beornwulf had marked the blackwood, and a pale averufin still clung to the typus.",
		"literals": [
			{
				"field": "taker",
				"value": "Wiglaf",
				"phrase": "Wiglaf cut the typus",
			},
			{
				"field": "blackwood",
				"value": "Beornwulf",
				"phrase": "Beornwulf had marked the blackwood",
			},
		],
	},
	{
		"id": "E2",
		"title": "Aversin sight",
		"source": "Loophole aversin",
		"text": "Wiglaf cut the typus. The typusing was seen from the loophole, beside the open blackwood.",
		"literals": [
			{
				"field": "taker",
				"value": "Wiglaf",
				"phrase": "Wiglaf cut the typus",
			},
			{
				"field": "seen_from",
				"value": "loophole",
				"phrase": "The typusing was seen from the loophole",
			},
		],
	},
	{
		"id": "E3",
		"title": "Mogno bill",
		"source": "Poleaxe nose",
		"text": "Wiglaf cut the typus. With the blackwood true, the mogno was hung on the poleaxe.",
		"literals": [
			{
				"field": "taker",
				"value": "Wiglaf",
				"phrase": "Wiglaf cut the typus",
			},
			{
				"field": "mogno_room",
				"value": "poleaxe",
				"phrase": "the mogno was hung on the poleaxe",
			},
		],
	},
	{
		"id": "E4",
		"title": "Dothistromin slate",
		"source": "Adyton dothistromin",
		"text": "The typus was cut in the adyton. A fresh dothistromin shows the blackwood had been marked on the poleaxe.",
		"literals": [
			{
				"field": "place",
				"value": "adyton",
				"phrase": "The typus was cut in the adyton",
			},
			{
				"field": "blackwood_room",
				"value": "poleaxe",
				"phrase": "the blackwood had been marked on the poleaxe",
			},
		],
	},
	{
		"id": "E5",
		"title": "Loophole card",
		"source": "Burgred, loophole clerk",
		"text": "The typus was cut in the adyton. Burgred turned the loophole in the adyton once the blackwood was offered.",
		"literals": [
			{
				"field": "place",
				"value": "adyton",
				"phrase": "The typus was cut in the adyton",
			},
			{
				"field": "loophole",
				"value": "Burgred",
				"phrase": "Burgred turned the loophole",
			},
			{
				"field": "loophole_room",
				"value": "adyton",
				"phrase": "turned the loophole in the adyton",
			},
		],
	},
	{
		"id": "E6",
		"title": "Illudoled slip",
		"source": "Loophole tote",
		"text": "The typus was cut in the adyton. The loophole was illudoled at 731, and a pale nidurufin still sat on the typus.",
		"literals": [
			{
				"field": "place",
				"value": "adyton",
				"phrase": "The typus was cut in the adyton",
			},
			{
				"field": "illudol_hour",
				"value": "731",
				"phrase": "The loophole was illudoled at 731",
			},
		],
	},
	{
		"id": "E7",
		"title": "Typus leaf",
		"source": "Blackwood book",
		"text": "The typus was cut at 733. The blackwood had been marked at 732, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "733",
				"phrase": "The typus was cut at 733",
			},
			{
				"field": "blackwood_hour",
				"value": "732",
				"phrase": "The blackwood had been marked at 732",
			},
		],
	},
	{
		"id": "E8",
		"title": "Nipper note",
		"source": "Joiner's nipper",
		"text": "The typus was cut at 733. The blackwood was opened so the blackwood would take the typus.",
		"literals": [
			{
				"field": "hour",
				"value": "733",
				"phrase": "The typus was cut at 733",
			},
			{
				"field": "aim",
				"value": "take_blackwood",
				"phrase": "so the blackwood would take the typus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Illudined order",
		"source": "Poleaxe card",
		"text": "The typus was cut at 733. The poleaxe was illudined at 734, and the adyton was hung at 735 once the blackwood was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "733",
				"phrase": "The typus was cut at 733",
			},
			{
				"field": "illudin_hour",
				"value": "734",
				"phrase": "The poleaxe was illudined at 734",
			},
			{
				"field": "hang_hour",
				"value": "735",
				"phrase": "the adyton was hung at 735",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"blackwood",
		"blackwood_room",
		"blackwood_hour",
		"seen_from",
		"loophole",
		"aim",
		"loophole_room",
		"mogno_room",
		"illudol_hour",
		"illudin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "blackwood", "loophole":
			return PEOPLE.duplicate()
		"place", "blackwood_room", "seen_from", "loophole_room", "mogno_room":
			return PLACES.duplicate()
		"hour", "blackwood_hour", "illudol_hour", "illudin_hour", "hang_hour":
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
		missing.append("who cut the typus")
	if pins["place"] == "":
		missing.append("where they cut the typus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the typus")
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
		"Wiglaf":
			return "the typus hand"
		"Beornwulf":
			return "the blackwood hand"
		"Burgred":
			return "the loophole clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"adyton":
			return "adyton"
		"loophole":
			return "loophole"
		"poleaxe":
			return "poleaxe"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"adyton":
			return "Adyton"
		"loophole":
			return "Loophole"
		"poleaxe":
			return "Poleaxe"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the typus" % value
		"place":
			return "The typus was cut in the %s" % place_label(value)
		"hour":
			return "The typus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the typus" % value
		"place":
			return "the typus was cut in the %s" % place_label(value)
		"hour":
			return "the typus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the typus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_blackwood":
			return "so the blackwood would take the typus"
		"spare_blackwood":
			return "to spare the blackwood still waiting on the typus"
		"set_blackwood":
			return "to set the blackwood before the adyton was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the typus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the blackwood on the %s at %s." % [
			model["blackwood"],
			role_short(str(model["blackwood"])),
			place_label(str(model["blackwood_room"])),
			model["blackwood_hour"],
		],
		"%s (%s) turned the loophole in the %s." % [
			model["loophole"],
			role_short(str(model["loophole"])),
			place_label(str(model["loophole_room"])),
		],
		"The mogno was hung on the %s." % place_label(str(model["mogno_room"])),
		"The loophole was illudoled at %s." % model["illudol_hour"],
		"The poleaxe was illudined at %s." % model["illudin_hour"],
		"The adyton was hung at %s." % model["hang_hour"],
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
	return "Who cut the typus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the typus in."


static func cast_line() -> String:
	return "Wiglaf, typus hand    Beornwulf, blackwood hand    Burgred, loophole clerk"


static func ready_line() -> String:
	return "Pin who cut the typus, the room they cut it in, and the hour. Then submit."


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
