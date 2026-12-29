extends RefCounted

# The grotesque.
#
# The player pins three facts about the cutting: who, the room the grotesque was
# cut in, and the hour. The timeline also records who marked the etimoe, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the lantern, where that turn was made, why the grotesque was cut, where
# the niove was hung, when the lantern was shyobunoled, when the jutte was hedycaryoled, and
# when the dayroom was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The grotesque"
const FILE_CODE := "CW-114"
const BLURB := "The grotesque left its peg at the joiner's downhaul. Name who cut the grotesque, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Waleran", "Brian", "Drew"]
const PLACES: Array[String] = ["dayroom", "lantern", "jutte"]
const HOURS: Array[String] = ["511", "512", "513", "514", "515"]
const AIMS: Array[String] = ["take_etimoe", "spare_etimoe", "set_etimoe"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Etimoe chit",
		"source": "Brian, etimoe hand",
		"text": "Waleran cut the grotesque. Brian had marked the etimoe, and a pale nepetin still clung to the grotesque.",
		"literals": [
			{
				"field": "taker",
				"value": "Waleran",
				"phrase": "Waleran cut the grotesque",
			},
			{
				"field": "etimoe",
				"value": "Brian",
				"phrase": "Brian had marked the etimoe",
			},
		],
	},
	{
		"id": "E2",
		"title": "Cirsiliol sight",
		"source": "Lantern cirsiliol",
		"text": "Waleran cut the grotesque. The grotesqueing was seen from the lantern, beside the open etimoe.",
		"literals": [
			{
				"field": "taker",
				"value": "Waleran",
				"phrase": "Waleran cut the grotesque",
			},
			{
				"field": "seen_from",
				"value": "lantern",
				"phrase": "The grotesqueing was seen from the lantern",
			},
		],
	},
	{
		"id": "E3",
		"title": "Niove bill",
		"source": "Jutte nose",
		"text": "Waleran cut the grotesque. With the etimoe true, the niove was hung on the jutte.",
		"literals": [
			{
				"field": "taker",
				"value": "Waleran",
				"phrase": "Waleran cut the grotesque",
			},
			{
				"field": "niove_room",
				"value": "jutte",
				"phrase": "the niove was hung on the jutte",
			},
		],
	},
	{
		"id": "E4",
		"title": "Hispidulin slate",
		"source": "Dayroom hispidulin",
		"text": "The grotesque was cut in the dayroom. A fresh hispidulin shows the etimoe had been marked on the jutte.",
		"literals": [
			{
				"field": "place",
				"value": "dayroom",
				"phrase": "The grotesque was cut in the dayroom",
			},
			{
				"field": "etimoe_room",
				"value": "jutte",
				"phrase": "the etimoe had been marked on the jutte",
			},
		],
	},
	{
		"id": "E5",
		"title": "Lantern card",
		"source": "Drew, lantern clerk",
		"text": "The grotesque was cut in the dayroom. Drew turned the lantern in the dayroom once the etimoe was offered.",
		"literals": [
			{
				"field": "place",
				"value": "dayroom",
				"phrase": "The grotesque was cut in the dayroom",
			},
			{
				"field": "lantern",
				"value": "Drew",
				"phrase": "Drew turned the lantern",
			},
			{
				"field": "lantern_room",
				"value": "dayroom",
				"phrase": "turned the lantern in the dayroom",
			},
		],
	},
	{
		"id": "E6",
		"title": "Shyobunoled slip",
		"source": "Lantern tote",
		"text": "The grotesque was cut in the dayroom. The lantern was shyobunoled at 511, and a pale sideritoflavone still sat on the grotesque.",
		"literals": [
			{
				"field": "place",
				"value": "dayroom",
				"phrase": "The grotesque was cut in the dayroom",
			},
			{
				"field": "shyobunol_hour",
				"value": "511",
				"phrase": "The lantern was shyobunoled at 511",
			},
		],
	},
	{
		"id": "E7",
		"title": "Grotesque leaf",
		"source": "Etimoe book",
		"text": "The grotesque was cut at 513. The etimoe had been marked at 512, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "513",
				"phrase": "The grotesque was cut at 513",
			},
			{
				"field": "etimoe_hour",
				"value": "512",
				"phrase": "The etimoe had been marked at 512",
			},
		],
	},
	{
		"id": "E8",
		"title": "Downhaul note",
		"source": "Joiner's downhaul",
		"text": "The grotesque was cut at 513. The etimoe was opened so the etimoe would take the grotesque.",
		"literals": [
			{
				"field": "hour",
				"value": "513",
				"phrase": "The grotesque was cut at 513",
			},
			{
				"field": "aim",
				"value": "take_etimoe",
				"phrase": "so the etimoe would take the grotesque",
			},
		],
	},
	{
		"id": "E9",
		"title": "Hedycaryoled order",
		"source": "Jutte card",
		"text": "The grotesque was cut at 513. The jutte was hedycaryoled at 514, and the dayroom was hung at 515 once the etimoe was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "513",
				"phrase": "The grotesque was cut at 513",
			},
			{
				"field": "hedycaryol_hour",
				"value": "514",
				"phrase": "The jutte was hedycaryoled at 514",
			},
			{
				"field": "hang_hour",
				"value": "515",
				"phrase": "the dayroom was hung at 515",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"etimoe",
		"etimoe_room",
		"etimoe_hour",
		"seen_from",
		"lantern",
		"aim",
		"lantern_room",
		"niove_room",
		"shyobunol_hour",
		"hedycaryol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "etimoe", "lantern":
			return PEOPLE.duplicate()
		"place", "etimoe_room", "seen_from", "lantern_room", "niove_room":
			return PLACES.duplicate()
		"hour", "etimoe_hour", "shyobunol_hour", "hedycaryol_hour", "hang_hour":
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
		missing.append("who cut the grotesque")
	if pins["place"] == "":
		missing.append("where they cut the grotesque")
	if pins["hour"] == "":
		missing.append("at which hour they cut the grotesque")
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
		"Waleran":
			return "the grotesque hand"
		"Brian":
			return "the etimoe hand"
		"Drew":
			return "the lantern clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"dayroom":
			return "dayroom"
		"lantern":
			return "lantern"
		"jutte":
			return "jutte"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"dayroom":
			return "Dayroom"
		"lantern":
			return "Lantern"
		"jutte":
			return "Jutte"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the grotesque" % value
		"place":
			return "The grotesque was cut in the %s" % place_label(value)
		"hour":
			return "The grotesque was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the grotesque" % value
		"place":
			return "the grotesque was cut in the %s" % place_label(value)
		"hour":
			return "the grotesque was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the grotesque" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_etimoe":
			return "so the etimoe would take the grotesque"
		"spare_etimoe":
			return "to spare the etimoe still waiting on the grotesque"
		"set_etimoe":
			return "to set the etimoe before the dayroom was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the grotesque in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the etimoe on the %s at %s." % [
			model["etimoe"],
			role_short(str(model["etimoe"])),
			place_label(str(model["etimoe_room"])),
			model["etimoe_hour"],
		],
		"%s (%s) turned the lantern in the %s." % [
			model["lantern"],
			role_short(str(model["lantern"])),
			place_label(str(model["lantern_room"])),
		],
		"The niove was hung on the %s." % place_label(str(model["niove_room"])),
		"The lantern was shyobunoled at %s." % model["shyobunol_hour"],
		"The jutte was hedycaryoled at %s." % model["hedycaryol_hour"],
		"The dayroom was hung at %s." % model["hang_hour"],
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
	return "Who cut the grotesque, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the grotesque in."


static func cast_line() -> String:
	return "Waleran, grotesque hand    Brian, etimoe hand    Drew, lantern clerk"


static func ready_line() -> String:
	return "Pin who cut the grotesque, the room they cut it in, and the hour. Then submit."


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
