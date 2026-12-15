extends RefCounted

# The simulacra.
#
# The player pins three facts about the cutting: who, the room the simulacra was
# cut in, and the hour. The timeline also records who marked the sequoia, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the balistraria, where that turn was made, why the simulacra was cut, where
# the redwood was hung, when the balistraria was sterpureneed, when the pollaxe was protoilludeneed, and
# when the opisthodomos was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The simulacra"
const FILE_CODE := "CW-157"
const BLURB := "The simulacra left its peg at the joiner's traveler. Name who cut the simulacra, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Coenwulf", "Cynewulf", "Ecgberht"]
const PLACES: Array[String] = ["opisthodomos", "balistraria", "pollaxe"]
const HOURS: Array[String] = ["726", "727", "728", "729", "730"]
const AIMS: Array[String] = ["take_sequoia", "spare_sequoia", "set_sequoia"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Sequoia chit",
		"source": "Cynewulf, sequoia hand",
		"text": "Coenwulf cut the simulacra. Cynewulf had marked the sequoia, and a pale chrysalodin still clung to the simulacra.",
		"literals": [
			{
				"field": "taker",
				"value": "Coenwulf",
				"phrase": "Coenwulf cut the simulacra",
			},
			{
				"field": "sequoia",
				"value": "Cynewulf",
				"phrase": "Cynewulf had marked the sequoia",
			},
		],
	},
	{
		"id": "E2",
		"title": "Laccaic sight",
		"source": "Balistraria laccaic",
		"text": "Coenwulf cut the simulacra. The simulacraing was seen from the balistraria, beside the open sequoia.",
		"literals": [
			{
				"field": "taker",
				"value": "Coenwulf",
				"phrase": "Coenwulf cut the simulacra",
			},
			{
				"field": "seen_from",
				"value": "balistraria",
				"phrase": "The simulacraing was seen from the balistraria",
			},
		],
	},
	{
		"id": "E3",
		"title": "Redwood bill",
		"source": "Pollaxe nose",
		"text": "Coenwulf cut the simulacra. With the sequoia true, the redwood was hung on the pollaxe.",
		"literals": [
			{
				"field": "taker",
				"value": "Coenwulf",
				"phrase": "Coenwulf cut the simulacra",
			},
			{
				"field": "redwood_room",
				"value": "pollaxe",
				"phrase": "the redwood was hung on the pollaxe",
			},
		],
	},
	{
		"id": "E4",
		"title": "Oxysporone slate",
		"source": "Opisthodomos oxysporone",
		"text": "The simulacra was cut in the opisthodomos. A fresh oxysporone shows the sequoia had been marked on the pollaxe.",
		"literals": [
			{
				"field": "place",
				"value": "opisthodomos",
				"phrase": "The simulacra was cut in the opisthodomos",
			},
			{
				"field": "sequoia_room",
				"value": "pollaxe",
				"phrase": "the sequoia had been marked on the pollaxe",
			},
		],
	},
	{
		"id": "E5",
		"title": "Balistraria card",
		"source": "Ecgberht, balistraria clerk",
		"text": "The simulacra was cut in the opisthodomos. Ecgberht turned the balistraria in the opisthodomos once the sequoia was offered.",
		"literals": [
			{
				"field": "place",
				"value": "opisthodomos",
				"phrase": "The simulacra was cut in the opisthodomos",
			},
			{
				"field": "balistraria",
				"value": "Ecgberht",
				"phrase": "Ecgberht turned the balistraria",
			},
			{
				"field": "balistraria_room",
				"value": "opisthodomos",
				"phrase": "turned the balistraria in the opisthodomos",
			},
		],
	},
	{
		"id": "E6",
		"title": "Sterpureneed slip",
		"source": "Balistraria tote",
		"text": "The simulacra was cut in the opisthodomos. The balistraria was sterpureneed at 726, and a pale carminic still sat on the simulacra.",
		"literals": [
			{
				"field": "place",
				"value": "opisthodomos",
				"phrase": "The simulacra was cut in the opisthodomos",
			},
			{
				"field": "sterpurene_hour",
				"value": "726",
				"phrase": "The balistraria was sterpureneed at 726",
			},
		],
	},
	{
		"id": "E7",
		"title": "Simulacra leaf",
		"source": "Sequoia book",
		"text": "The simulacra was cut at 728. The sequoia had been marked at 727, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "728",
				"phrase": "The simulacra was cut at 728",
			},
			{
				"field": "sequoia_hour",
				"value": "727",
				"phrase": "The sequoia had been marked at 727",
			},
		],
	},
	{
		"id": "E8",
		"title": "Traveler note",
		"source": "Joiner's traveler",
		"text": "The simulacra was cut at 728. The sequoia was opened so the sequoia would take the simulacra.",
		"literals": [
			{
				"field": "hour",
				"value": "728",
				"phrase": "The simulacra was cut at 728",
			},
			{
				"field": "aim",
				"value": "take_sequoia",
				"phrase": "so the sequoia would take the simulacra",
			},
		],
	},
	{
		"id": "E9",
		"title": "Protoilludeneed order",
		"source": "Pollaxe card",
		"text": "The simulacra was cut at 728. The pollaxe was protoilludeneed at 729, and the opisthodomos was hung at 730 once the sequoia was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "728",
				"phrase": "The simulacra was cut at 728",
			},
			{
				"field": "protoilludene_hour",
				"value": "729",
				"phrase": "The pollaxe was protoilludeneed at 729",
			},
			{
				"field": "hang_hour",
				"value": "730",
				"phrase": "the opisthodomos was hung at 730",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"sequoia",
		"sequoia_room",
		"sequoia_hour",
		"seen_from",
		"balistraria",
		"aim",
		"balistraria_room",
		"redwood_room",
		"sterpurene_hour",
		"protoilludene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "sequoia", "balistraria":
			return PEOPLE.duplicate()
		"place", "sequoia_room", "seen_from", "balistraria_room", "redwood_room":
			return PLACES.duplicate()
		"hour", "sequoia_hour", "sterpurene_hour", "protoilludene_hour", "hang_hour":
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
		missing.append("who cut the simulacra")
	if pins["place"] == "":
		missing.append("where they cut the simulacra")
	if pins["hour"] == "":
		missing.append("at which hour they cut the simulacra")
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
		"Coenwulf":
			return "the simulacra hand"
		"Cynewulf":
			return "the sequoia hand"
		"Ecgberht":
			return "the balistraria clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"opisthodomos":
			return "opisthodomos"
		"balistraria":
			return "balistraria"
		"pollaxe":
			return "pollaxe"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"opisthodomos":
			return "Opisthodomos"
		"balistraria":
			return "Balistraria"
		"pollaxe":
			return "Pollaxe"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the simulacra" % value
		"place":
			return "The simulacra was cut in the %s" % place_label(value)
		"hour":
			return "The simulacra was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the simulacra" % value
		"place":
			return "the simulacra was cut in the %s" % place_label(value)
		"hour":
			return "the simulacra was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the simulacra" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_sequoia":
			return "so the sequoia would take the simulacra"
		"spare_sequoia":
			return "to spare the sequoia still waiting on the simulacra"
		"set_sequoia":
			return "to set the sequoia before the opisthodomos was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the simulacra in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the sequoia on the %s at %s." % [
			model["sequoia"],
			role_short(str(model["sequoia"])),
			place_label(str(model["sequoia_room"])),
			model["sequoia_hour"],
		],
		"%s (%s) turned the balistraria in the %s." % [
			model["balistraria"],
			role_short(str(model["balistraria"])),
			place_label(str(model["balistraria_room"])),
		],
		"The redwood was hung on the %s." % place_label(str(model["redwood_room"])),
		"The balistraria was sterpureneed at %s." % model["sterpurene_hour"],
		"The pollaxe was protoilludeneed at %s." % model["protoilludene_hour"],
		"The opisthodomos was hung at %s." % model["hang_hour"],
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
	return "Who cut the simulacra, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the simulacra in."


static func cast_line() -> String:
	return "Coenwulf, simulacra hand    Cynewulf, sequoia hand    Ecgberht, balistraria clerk"


static func ready_line() -> String:
	return "Pin who cut the simulacra, the room they cut it in, and the hour. Then submit."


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
