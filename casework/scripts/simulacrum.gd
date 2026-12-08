extends RefCounted

# The simulacrum.
#
# The player pins three facts about the cutting: who, the room the simulacrum was
# cut in, and the hour. The timeline also records who marked the canela, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the antefix, where that turn was made, why the simulacrum was cut, where
# the abiurana was hung, when the antefix was seychelleneed, when the jeddart was patchouleneed, and
# when the impluvium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The simulacrum"
const FILE_CODE := "CW-134"
const BLURB := "The simulacrum left its peg at the joiner's mouse. Name who cut the simulacrum, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ponce", "Walo", "Eudo"]
const PLACES: Array[String] = ["impluvium", "antefix", "jeddart"]
const HOURS: Array[String] = ["611", "612", "613", "614", "615"]
const AIMS: Array[String] = ["take_canela", "spare_canela", "set_canela"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Canela chit",
		"source": "Walo, canela hand",
		"text": "Ponce cut the simulacrum. Walo had marked the canela, and a pale neoxanthin still clung to the simulacrum.",
		"literals": [
			{
				"field": "taker",
				"value": "Ponce",
				"phrase": "Ponce cut the simulacrum",
			},
			{
				"field": "canela",
				"value": "Walo",
				"phrase": "Walo had marked the canela",
			},
		],
	},
	{
		"id": "E2",
		"title": "Echinenone sight",
		"source": "Antefix echinenone",
		"text": "Ponce cut the simulacrum. The simulacruming was seen from the antefix, beside the open canela.",
		"literals": [
			{
				"field": "taker",
				"value": "Ponce",
				"phrase": "Ponce cut the simulacrum",
			},
			{
				"field": "seen_from",
				"value": "antefix",
				"phrase": "The simulacruming was seen from the antefix",
			},
		],
	},
	{
		"id": "E3",
		"title": "Abiurana bill",
		"source": "Jeddart nose",
		"text": "Ponce cut the simulacrum. With the canela true, the abiurana was hung on the jeddart.",
		"literals": [
			{
				"field": "taker",
				"value": "Ponce",
				"phrase": "Ponce cut the simulacrum",
			},
			{
				"field": "abiurana_room",
				"value": "jeddart",
				"phrase": "the abiurana was hung on the jeddart",
			},
		],
	},
	{
		"id": "E4",
		"title": "Auroxanthin slate",
		"source": "Impluvium auroxanthin",
		"text": "The simulacrum was cut in the impluvium. A fresh auroxanthin shows the canela had been marked on the jeddart.",
		"literals": [
			{
				"field": "place",
				"value": "impluvium",
				"phrase": "The simulacrum was cut in the impluvium",
			},
			{
				"field": "canela_room",
				"value": "jeddart",
				"phrase": "the canela had been marked on the jeddart",
			},
		],
	},
	{
		"id": "E5",
		"title": "Antefix card",
		"source": "Eudo, antefix clerk",
		"text": "The simulacrum was cut in the impluvium. Eudo turned the antefix in the impluvium once the canela was offered.",
		"literals": [
			{
				"field": "place",
				"value": "impluvium",
				"phrase": "The simulacrum was cut in the impluvium",
			},
			{
				"field": "antefix",
				"value": "Eudo",
				"phrase": "Eudo turned the antefix",
			},
			{
				"field": "antefix_room",
				"value": "impluvium",
				"phrase": "turned the antefix in the impluvium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Seychelleneed slip",
		"source": "Antefix tote",
		"text": "The simulacrum was cut in the impluvium. The antefix was seychelleneed at 611, and a pale flavoxanthin still sat on the simulacrum.",
		"literals": [
			{
				"field": "place",
				"value": "impluvium",
				"phrase": "The simulacrum was cut in the impluvium",
			},
			{
				"field": "seychellene_hour",
				"value": "611",
				"phrase": "The antefix was seychelleneed at 611",
			},
		],
	},
	{
		"id": "E7",
		"title": "Simulacrum leaf",
		"source": "Canela book",
		"text": "The simulacrum was cut at 613. The canela had been marked at 612, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "613",
				"phrase": "The simulacrum was cut at 613",
			},
			{
				"field": "canela_hour",
				"value": "612",
				"phrase": "The canela had been marked at 612",
			},
		],
	},
	{
		"id": "E8",
		"title": "Mouse note",
		"source": "Joiner's mouse",
		"text": "The simulacrum was cut at 613. The canela was opened so the canela would take the simulacrum.",
		"literals": [
			{
				"field": "hour",
				"value": "613",
				"phrase": "The simulacrum was cut at 613",
			},
			{
				"field": "aim",
				"value": "take_canela",
				"phrase": "so the canela would take the simulacrum",
			},
		],
	},
	{
		"id": "E9",
		"title": "Patchouleneed order",
		"source": "Jeddart card",
		"text": "The simulacrum was cut at 613. The jeddart was patchouleneed at 614, and the impluvium was hung at 615 once the canela was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "613",
				"phrase": "The simulacrum was cut at 613",
			},
			{
				"field": "patchoulene_hour",
				"value": "614",
				"phrase": "The jeddart was patchouleneed at 614",
			},
			{
				"field": "hang_hour",
				"value": "615",
				"phrase": "the impluvium was hung at 615",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"canela",
		"canela_room",
		"canela_hour",
		"seen_from",
		"antefix",
		"aim",
		"antefix_room",
		"abiurana_room",
		"seychellene_hour",
		"patchoulene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "canela", "antefix":
			return PEOPLE.duplicate()
		"place", "canela_room", "seen_from", "antefix_room", "abiurana_room":
			return PLACES.duplicate()
		"hour", "canela_hour", "seychellene_hour", "patchoulene_hour", "hang_hour":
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
		missing.append("who cut the simulacrum")
	if pins["place"] == "":
		missing.append("where they cut the simulacrum")
	if pins["hour"] == "":
		missing.append("at which hour they cut the simulacrum")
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
		"Ponce":
			return "the simulacrum hand"
		"Walo":
			return "the canela hand"
		"Eudo":
			return "the antefix clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"impluvium":
			return "impluvium"
		"antefix":
			return "antefix"
		"jeddart":
			return "jeddart"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"impluvium":
			return "Impluvium"
		"antefix":
			return "Antefix"
		"jeddart":
			return "Jeddart"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the simulacrum" % value
		"place":
			return "The simulacrum was cut in the %s" % place_label(value)
		"hour":
			return "The simulacrum was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the simulacrum" % value
		"place":
			return "the simulacrum was cut in the %s" % place_label(value)
		"hour":
			return "the simulacrum was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the simulacrum" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_canela":
			return "so the canela would take the simulacrum"
		"spare_canela":
			return "to spare the canela still waiting on the simulacrum"
		"set_canela":
			return "to set the canela before the impluvium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the simulacrum in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the canela on the %s at %s." % [
			model["canela"],
			role_short(str(model["canela"])),
			place_label(str(model["canela_room"])),
			model["canela_hour"],
		],
		"%s (%s) turned the antefix in the %s." % [
			model["antefix"],
			role_short(str(model["antefix"])),
			place_label(str(model["antefix_room"])),
		],
		"The abiurana was hung on the %s." % place_label(str(model["abiurana_room"])),
		"The antefix was seychelleneed at %s." % model["seychellene_hour"],
		"The jeddart was patchouleneed at %s." % model["patchoulene_hour"],
		"The impluvium was hung at %s." % model["hang_hour"],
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
	return "Who cut the simulacrum, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the simulacrum in."


static func cast_line() -> String:
	return "Ponce, simulacrum hand    Walo, canela hand    Eudo, antefix clerk"


static func ready_line() -> String:
	return "Pin who cut the simulacrum, the room they cut it in, and the hour. Then submit."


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
