extends RefCounted

# The naos.
#
# The player pins three facts about the cutting: who, the room the naos was
# cut in, and the hour. The timeline also records who marked the sassafras, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the stringcourse, where that turn was made, why the naos was cut, where
# the basswood was hung, when the stringcourse was cloveneed, when the verutum was pentaleneneed, and
# when the vestibulum was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The naos"
const FILE_CODE := "CW-155"
const BLURB := "The naos left its peg at the joiner's gammoning. Name who cut the naos, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Egbert", "Offa", "Peada"]
const PLACES: Array[String] = ["vestibulum", "stringcourse", "verutum"]
const HOURS: Array[String] = ["716", "717", "718", "719", "720"]
const AIMS: Array[String] = ["take_sassafras", "spare_sassafras", "set_sassafras"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Sassafras chit",
		"source": "Offa, sassafras hand",
		"text": "Egbert cut the naos. Offa had marked the sassafras, and a pale aurantioobtusin still clung to the naos.",
		"literals": [
			{
				"field": "taker",
				"value": "Egbert",
				"phrase": "Egbert cut the naos",
			},
			{
				"field": "sassafras",
				"value": "Offa",
				"phrase": "Offa had marked the sassafras",
			},
		],
	},
	{
		"id": "E2",
		"title": "Chrysoobtusin sight",
		"source": "Stringcourse chrysoobtusin",
		"text": "Egbert cut the naos. The naosing was seen from the stringcourse, beside the open sassafras.",
		"literals": [
			{
				"field": "taker",
				"value": "Egbert",
				"phrase": "Egbert cut the naos",
			},
			{
				"field": "seen_from",
				"value": "stringcourse",
				"phrase": "The naosing was seen from the stringcourse",
			},
		],
	},
	{
		"id": "E3",
		"title": "Basswood bill",
		"source": "Verutum nose",
		"text": "Egbert cut the naos. With the sassafras true, the basswood was hung on the verutum.",
		"literals": [
			{
				"field": "taker",
				"value": "Egbert",
				"phrase": "Egbert cut the naos",
			},
			{
				"field": "basswood_room",
				"value": "verutum",
				"phrase": "the basswood was hung on the verutum",
			},
		],
	},
	{
		"id": "E4",
		"title": "Mollugin slate",
		"source": "Vestibulum mollugin",
		"text": "The naos was cut in the vestibulum. A fresh mollugin shows the sassafras had been marked on the verutum.",
		"literals": [
			{
				"field": "place",
				"value": "vestibulum",
				"phrase": "The naos was cut in the vestibulum",
			},
			{
				"field": "sassafras_room",
				"value": "verutum",
				"phrase": "the sassafras had been marked on the verutum",
			},
		],
	},
	{
		"id": "E5",
		"title": "Stringcourse card",
		"source": "Peada, stringcourse clerk",
		"text": "The naos was cut in the vestibulum. Peada turned the stringcourse in the vestibulum once the sassafras was offered.",
		"literals": [
			{
				"field": "place",
				"value": "vestibulum",
				"phrase": "The naos was cut in the vestibulum",
			},
			{
				"field": "stringcourse",
				"value": "Peada",
				"phrase": "Peada turned the stringcourse",
			},
			{
				"field": "stringcourse_room",
				"value": "vestibulum",
				"phrase": "turned the stringcourse in the vestibulum",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cloveneed slip",
		"source": "Stringcourse tote",
		"text": "The naos was cut in the vestibulum. The stringcourse was cloveneed at 716, and a pale galiosin still sat on the naos.",
		"literals": [
			{
				"field": "place",
				"value": "vestibulum",
				"phrase": "The naos was cut in the vestibulum",
			},
			{
				"field": "clovene_hour",
				"value": "716",
				"phrase": "The stringcourse was cloveneed at 716",
			},
		],
	},
	{
		"id": "E7",
		"title": "Naos leaf",
		"source": "Sassafras book",
		"text": "The naos was cut at 718. The sassafras had been marked at 717, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "718",
				"phrase": "The naos was cut at 718",
			},
			{
				"field": "sassafras_hour",
				"value": "717",
				"phrase": "The sassafras had been marked at 717",
			},
		],
	},
	{
		"id": "E8",
		"title": "Gammoning note",
		"source": "Joiner's gammoning",
		"text": "The naos was cut at 718. The sassafras was opened so the sassafras would take the naos.",
		"literals": [
			{
				"field": "hour",
				"value": "718",
				"phrase": "The naos was cut at 718",
			},
			{
				"field": "aim",
				"value": "take_sassafras",
				"phrase": "so the sassafras would take the naos",
			},
		],
	},
	{
		"id": "E9",
		"title": "Pentaleneneed order",
		"source": "Verutum card",
		"text": "The naos was cut at 718. The verutum was pentaleneneed at 719, and the vestibulum was hung at 720 once the sassafras was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "718",
				"phrase": "The naos was cut at 718",
			},
			{
				"field": "pentalenene_hour",
				"value": "719",
				"phrase": "The verutum was pentaleneneed at 719",
			},
			{
				"field": "hang_hour",
				"value": "720",
				"phrase": "the vestibulum was hung at 720",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"sassafras",
		"sassafras_room",
		"sassafras_hour",
		"seen_from",
		"stringcourse",
		"aim",
		"stringcourse_room",
		"basswood_room",
		"clovene_hour",
		"pentalenene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "sassafras", "stringcourse":
			return PEOPLE.duplicate()
		"place", "sassafras_room", "seen_from", "stringcourse_room", "basswood_room":
			return PLACES.duplicate()
		"hour", "sassafras_hour", "clovene_hour", "pentalenene_hour", "hang_hour":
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
		missing.append("who cut the naos")
	if pins["place"] == "":
		missing.append("where they cut the naos")
	if pins["hour"] == "":
		missing.append("at which hour they cut the naos")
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
		"Egbert":
			return "the naos hand"
		"Offa":
			return "the sassafras hand"
		"Peada":
			return "the stringcourse clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"vestibulum":
			return "vestibulum"
		"stringcourse":
			return "stringcourse"
		"verutum":
			return "verutum"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"vestibulum":
			return "Vestibulum"
		"stringcourse":
			return "Stringcourse"
		"verutum":
			return "Verutum"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the naos" % value
		"place":
			return "The naos was cut in the %s" % place_label(value)
		"hour":
			return "The naos was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the naos" % value
		"place":
			return "the naos was cut in the %s" % place_label(value)
		"hour":
			return "the naos was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the naos" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_sassafras":
			return "so the sassafras would take the naos"
		"spare_sassafras":
			return "to spare the sassafras still waiting on the naos"
		"set_sassafras":
			return "to set the sassafras before the vestibulum was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the naos in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the sassafras on the %s at %s." % [
			model["sassafras"],
			role_short(str(model["sassafras"])),
			place_label(str(model["sassafras_room"])),
			model["sassafras_hour"],
		],
		"%s (%s) turned the stringcourse in the %s." % [
			model["stringcourse"],
			role_short(str(model["stringcourse"])),
			place_label(str(model["stringcourse_room"])),
		],
		"The basswood was hung on the %s." % place_label(str(model["basswood_room"])),
		"The stringcourse was cloveneed at %s." % model["clovene_hour"],
		"The verutum was pentaleneneed at %s." % model["pentalenene_hour"],
		"The vestibulum was hung at %s." % model["hang_hour"],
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
	return "Who cut the naos, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the naos in."


static func cast_line() -> String:
	return "Egbert, naos hand    Offa, sassafras hand    Peada, stringcourse clerk"


static func ready_line() -> String:
	return "Pin who cut the naos, the room they cut it in, and the hour. Then submit."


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
