extends RefCounted

# The cultus.
#
# The player pins three facts about the cutting: who, the room the cultus was
# cut in, and the hour. The timeline also records who marked the rimu, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the verge, where that turn was made, why the cultus was cut, where
# the tawa was hung, when the verge was eudesmeneed, when the ahlspiess was vetiveneed, and
# when the diaconicon was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The cultus"
const FILE_CODE := "CW-143"
const BLURB := "The cultus left its peg at the joiner's turk. Name who cut the cultus, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Rainard", "Sigar", "Theodoric"]
const PLACES: Array[String] = ["diaconicon", "verge", "ahlspiess"]
const HOURS: Array[String] = ["656", "657", "658", "659", "660"]
const AIMS: Array[String] = ["take_rimu", "spare_rimu", "set_rimu"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Rimu chit",
		"source": "Sigar, rimu hand",
		"text": "Rainard cut the cultus. Sigar had marked the rimu, and a pale celosianin still clung to the cultus.",
		"literals": [
			{
				"field": "taker",
				"value": "Rainard",
				"phrase": "Rainard cut the cultus",
			},
			{
				"field": "rimu",
				"value": "Sigar",
				"phrase": "Sigar had marked the rimu",
			},
		],
	},
	{
		"id": "E2",
		"title": "Miraxanthin sight",
		"source": "Verge miraxanthin",
		"text": "Rainard cut the cultus. The cultusing was seen from the verge, beside the open rimu.",
		"literals": [
			{
				"field": "taker",
				"value": "Rainard",
				"phrase": "Rainard cut the cultus",
			},
			{
				"field": "seen_from",
				"value": "verge",
				"phrase": "The cultusing was seen from the verge",
			},
		],
	},
	{
		"id": "E3",
		"title": "Tawa bill",
		"source": "Ahlspiess nose",
		"text": "Rainard cut the cultus. With the rimu true, the tawa was hung on the ahlspiess.",
		"literals": [
			{
				"field": "taker",
				"value": "Rainard",
				"phrase": "Rainard cut the cultus",
			},
			{
				"field": "tawa_room",
				"value": "ahlspiess",
				"phrase": "the tawa was hung on the ahlspiess",
			},
		],
	},
	{
		"id": "E4",
		"title": "Bougainvillein slate",
		"source": "Diaconicon bougainvillein",
		"text": "The cultus was cut in the diaconicon. A fresh bougainvillein shows the rimu had been marked on the ahlspiess.",
		"literals": [
			{
				"field": "place",
				"value": "diaconicon",
				"phrase": "The cultus was cut in the diaconicon",
			},
			{
				"field": "rimu_room",
				"value": "ahlspiess",
				"phrase": "the rimu had been marked on the ahlspiess",
			},
		],
	},
	{
		"id": "E5",
		"title": "Verge card",
		"source": "Theodoric, verge clerk",
		"text": "The cultus was cut in the diaconicon. Theodoric turned the verge in the diaconicon once the rimu was offered.",
		"literals": [
			{
				"field": "place",
				"value": "diaconicon",
				"phrase": "The cultus was cut in the diaconicon",
			},
			{
				"field": "verge",
				"value": "Theodoric",
				"phrase": "Theodoric turned the verge",
			},
			{
				"field": "verge_room",
				"value": "diaconicon",
				"phrase": "turned the verge in the diaconicon",
			},
		],
	},
	{
		"id": "E6",
		"title": "Eudesmeneed slip",
		"source": "Verge tote",
		"text": "The cultus was cut in the diaconicon. The verge was eudesmeneed at 656, and a pale portulacaxanthin still sat on the cultus.",
		"literals": [
			{
				"field": "place",
				"value": "diaconicon",
				"phrase": "The cultus was cut in the diaconicon",
			},
			{
				"field": "eudesmene_hour",
				"value": "656",
				"phrase": "The verge was eudesmeneed at 656",
			},
		],
	},
	{
		"id": "E7",
		"title": "Cultus leaf",
		"source": "Rimu book",
		"text": "The cultus was cut at 658. The rimu had been marked at 657, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "658",
				"phrase": "The cultus was cut at 658",
			},
			{
				"field": "rimu_hour",
				"value": "657",
				"phrase": "The rimu had been marked at 657",
			},
		],
	},
	{
		"id": "E8",
		"title": "Turk note",
		"source": "Joiner's turk",
		"text": "The cultus was cut at 658. The rimu was opened so the rimu would take the cultus.",
		"literals": [
			{
				"field": "hour",
				"value": "658",
				"phrase": "The cultus was cut at 658",
			},
			{
				"field": "aim",
				"value": "take_rimu",
				"phrase": "so the rimu would take the cultus",
			},
		],
	},
	{
		"id": "E9",
		"title": "Vetiveneed order",
		"source": "Ahlspiess card",
		"text": "The cultus was cut at 658. The ahlspiess was vetiveneed at 659, and the diaconicon was hung at 660 once the rimu was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "658",
				"phrase": "The cultus was cut at 658",
			},
			{
				"field": "vetivene_hour",
				"value": "659",
				"phrase": "The ahlspiess was vetiveneed at 659",
			},
			{
				"field": "hang_hour",
				"value": "660",
				"phrase": "the diaconicon was hung at 660",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"rimu",
		"rimu_room",
		"rimu_hour",
		"seen_from",
		"verge",
		"aim",
		"verge_room",
		"tawa_room",
		"eudesmene_hour",
		"vetivene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "rimu", "verge":
			return PEOPLE.duplicate()
		"place", "rimu_room", "seen_from", "verge_room", "tawa_room":
			return PLACES.duplicate()
		"hour", "rimu_hour", "eudesmene_hour", "vetivene_hour", "hang_hour":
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
		missing.append("who cut the cultus")
	if pins["place"] == "":
		missing.append("where they cut the cultus")
	if pins["hour"] == "":
		missing.append("at which hour they cut the cultus")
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
		"Rainard":
			return "the cultus hand"
		"Sigar":
			return "the rimu hand"
		"Theodoric":
			return "the verge clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"diaconicon":
			return "diaconicon"
		"verge":
			return "verge"
		"ahlspiess":
			return "ahlspiess"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"diaconicon":
			return "Diaconicon"
		"verge":
			return "Verge"
		"ahlspiess":
			return "Ahlspiess"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cultus" % value
		"place":
			return "The cultus was cut in the %s" % place_label(value)
		"hour":
			return "The cultus was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the cultus" % value
		"place":
			return "the cultus was cut in the %s" % place_label(value)
		"hour":
			return "the cultus was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the cultus" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_rimu":
			return "so the rimu would take the cultus"
		"spare_rimu":
			return "to spare the rimu still waiting on the cultus"
		"set_rimu":
			return "to set the rimu before the diaconicon was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the cultus in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the rimu on the %s at %s." % [
			model["rimu"],
			role_short(str(model["rimu"])),
			place_label(str(model["rimu_room"])),
			model["rimu_hour"],
		],
		"%s (%s) turned the verge in the %s." % [
			model["verge"],
			role_short(str(model["verge"])),
			place_label(str(model["verge_room"])),
		],
		"The tawa was hung on the %s." % place_label(str(model["tawa_room"])),
		"The verge was eudesmeneed at %s." % model["eudesmene_hour"],
		"The ahlspiess was vetiveneed at %s." % model["vetivene_hour"],
		"The diaconicon was hung at %s." % model["hang_hour"],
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
	return "Who cut the cultus, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the cultus in."


static func cast_line() -> String:
	return "Rainard, cultus hand    Sigar, rimu hand    Theodoric, verge clerk"


static func ready_line() -> String:
	return "Pin who cut the cultus, the room they cut it in, and the hour. Then submit."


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
