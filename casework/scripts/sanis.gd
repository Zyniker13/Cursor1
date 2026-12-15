extends RefCounted

# The sanis.
#
# The player pins three facts about the cutting: who, the room the sanis was
# cut in, and the hour. The timeline also records who marked the matai, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the sacring, where that turn was made, why the sanis was cut, where
# the rewarewa was hung, when the sacring was nootkateneed, when the bardiche was ledeneed, and
# when the cenaculum was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The sanis"
const FILE_CODE := "CW-140"
const BLURB := "The sanis left its peg at the joiner's shroudknot. Name who cut the sanis, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ansgot", "Baldric", "Frawin"]
const PLACES: Array[String] = ["cenaculum", "sacring", "bardiche"]
const HOURS: Array[String] = ["641", "642", "643", "644", "645"]
const AIMS: Array[String] = ["take_matai", "spare_matai", "set_matai"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Matai chit",
		"source": "Baldric, matai hand",
		"text": "Ansgot cut the sanis. Baldric had marked the matai, and a pale mutatoxanthin still clung to the sanis.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansgot",
				"phrase": "Ansgot cut the sanis",
			},
			{
				"field": "matai",
				"value": "Baldric",
				"phrase": "Baldric had marked the matai",
			},
		],
	},
	{
		"id": "E2",
		"title": "Trollixanthin sight",
		"source": "Sacring trollixanthin",
		"text": "Ansgot cut the sanis. The sanising was seen from the sacring, beside the open matai.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansgot",
				"phrase": "Ansgot cut the sanis",
			},
			{
				"field": "seen_from",
				"value": "sacring",
				"phrase": "The sanising was seen from the sacring",
			},
		],
	},
	{
		"id": "E3",
		"title": "Rewarewa bill",
		"source": "Bardiche nose",
		"text": "Ansgot cut the sanis. With the matai true, the rewarewa was hung on the bardiche.",
		"literals": [
			{
				"field": "taker",
				"value": "Ansgot",
				"phrase": "Ansgot cut the sanis",
			},
			{
				"field": "rewarewa_room",
				"value": "bardiche",
				"phrase": "the rewarewa was hung on the bardiche",
			},
		],
	},
	{
		"id": "E4",
		"title": "Rhodoxanthin slate",
		"source": "Cenaculum rhodoxanthin",
		"text": "The sanis was cut in the cenaculum. A fresh rhodoxanthin shows the matai had been marked on the bardiche.",
		"literals": [
			{
				"field": "place",
				"value": "cenaculum",
				"phrase": "The sanis was cut in the cenaculum",
			},
			{
				"field": "matai_room",
				"value": "bardiche",
				"phrase": "the matai had been marked on the bardiche",
			},
		],
	},
	{
		"id": "E5",
		"title": "Sacring card",
		"source": "Frawin, sacring clerk",
		"text": "The sanis was cut in the cenaculum. Frawin turned the sacring in the cenaculum once the matai was offered.",
		"literals": [
			{
				"field": "place",
				"value": "cenaculum",
				"phrase": "The sanis was cut in the cenaculum",
			},
			{
				"field": "sacring",
				"value": "Frawin",
				"phrase": "Frawin turned the sacring",
			},
			{
				"field": "sacring_room",
				"value": "cenaculum",
				"phrase": "turned the sacring in the cenaculum",
			},
		],
	},
	{
		"id": "E6",
		"title": "Nootkateneed slip",
		"source": "Sacring tote",
		"text": "The sanis was cut in the cenaculum. The sacring was nootkateneed at 641, and a pale taraxanthin still sat on the sanis.",
		"literals": [
			{
				"field": "place",
				"value": "cenaculum",
				"phrase": "The sanis was cut in the cenaculum",
			},
			{
				"field": "nootkatene_hour",
				"value": "641",
				"phrase": "The sacring was nootkateneed at 641",
			},
		],
	},
	{
		"id": "E7",
		"title": "Sanis leaf",
		"source": "Matai book",
		"text": "The sanis was cut at 643. The matai had been marked at 642, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "643",
				"phrase": "The sanis was cut at 643",
			},
			{
				"field": "matai_hour",
				"value": "642",
				"phrase": "The matai had been marked at 642",
			},
		],
	},
	{
		"id": "E8",
		"title": "Shroudknot note",
		"source": "Joiner's shroudknot",
		"text": "The sanis was cut at 643. The matai was opened so the matai would take the sanis.",
		"literals": [
			{
				"field": "hour",
				"value": "643",
				"phrase": "The sanis was cut at 643",
			},
			{
				"field": "aim",
				"value": "take_matai",
				"phrase": "so the matai would take the sanis",
			},
		],
	},
	{
		"id": "E9",
		"title": "Ledeneed order",
		"source": "Bardiche card",
		"text": "The sanis was cut at 643. The bardiche was ledeneed at 644, and the cenaculum was hung at 645 once the matai was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "643",
				"phrase": "The sanis was cut at 643",
			},
			{
				"field": "ledene_hour",
				"value": "644",
				"phrase": "The bardiche was ledeneed at 644",
			},
			{
				"field": "hang_hour",
				"value": "645",
				"phrase": "the cenaculum was hung at 645",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"matai",
		"matai_room",
		"matai_hour",
		"seen_from",
		"sacring",
		"aim",
		"sacring_room",
		"rewarewa_room",
		"nootkatene_hour",
		"ledene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "matai", "sacring":
			return PEOPLE.duplicate()
		"place", "matai_room", "seen_from", "sacring_room", "rewarewa_room":
			return PLACES.duplicate()
		"hour", "matai_hour", "nootkatene_hour", "ledene_hour", "hang_hour":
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
		missing.append("who cut the sanis")
	if pins["place"] == "":
		missing.append("where they cut the sanis")
	if pins["hour"] == "":
		missing.append("at which hour they cut the sanis")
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
		"Ansgot":
			return "the sanis hand"
		"Baldric":
			return "the matai hand"
		"Frawin":
			return "the sacring clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"cenaculum":
			return "cenaculum"
		"sacring":
			return "sacring"
		"bardiche":
			return "bardiche"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"cenaculum":
			return "Cenaculum"
		"sacring":
			return "Sacring"
		"bardiche":
			return "Bardiche"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sanis" % value
		"place":
			return "The sanis was cut in the %s" % place_label(value)
		"hour":
			return "The sanis was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the sanis" % value
		"place":
			return "the sanis was cut in the %s" % place_label(value)
		"hour":
			return "the sanis was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sanis" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_matai":
			return "so the matai would take the sanis"
		"spare_matai":
			return "to spare the matai still waiting on the sanis"
		"set_matai":
			return "to set the matai before the cenaculum was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the sanis in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the matai on the %s at %s." % [
			model["matai"],
			role_short(str(model["matai"])),
			place_label(str(model["matai_room"])),
			model["matai_hour"],
		],
		"%s (%s) turned the sacring in the %s." % [
			model["sacring"],
			role_short(str(model["sacring"])),
			place_label(str(model["sacring_room"])),
		],
		"The rewarewa was hung on the %s." % place_label(str(model["rewarewa_room"])),
		"The sacring was nootkateneed at %s." % model["nootkatene_hour"],
		"The bardiche was ledeneed at %s." % model["ledene_hour"],
		"The cenaculum was hung at %s." % model["hang_hour"],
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
	return "Who cut the sanis, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the sanis in."


static func cast_line() -> String:
	return "Ansgot, sanis hand    Baldric, matai hand    Frawin, sacring clerk"


static func ready_line() -> String:
	return "Pin who cut the sanis, the room they cut it in, and the hour. Then submit."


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
