extends RefCounted

# The ballflower.
#
# The player pins three facts about the cutting: who, the room the ballflower was
# cut in, and the hour. The timeline also records who marked the antiaris, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the belvedere, where that turn was made, why the ballflower was cut, where
# the chakte was hung, when the belvedere was valerianoled, when the wakizashi was palustroled, and
# when the hostry was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The ballflower"
const FILE_CODE := "CW-104"
const BLURB := "The ballflower left its peg at the joiner's lizard. Name who cut the ballflower, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ordgar", "Osferth", "Toki"]
const PLACES: Array[String] = ["hostry", "belvedere", "wakizashi"]
const HOURS: Array[String] = ["461", "462", "463", "464", "465"]
const AIMS: Array[String] = ["take_antiaris", "spare_antiaris", "set_antiaris"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Antiaris chit",
		"source": "Osferth, antiaris hand",
		"text": "Ordgar cut the ballflower. Osferth had marked the antiaris, and a pale cnidimol still clung to the ballflower.",
		"literals": [
			{
				"field": "taker",
				"value": "Ordgar",
				"phrase": "Ordgar cut the ballflower",
			},
			{
				"field": "antiaris",
				"value": "Osferth",
				"phrase": "Osferth had marked the antiaris",
			},
		],
	},
	{
		"id": "E2",
		"title": "Ammein sight",
		"source": "Belvedere ammein",
		"text": "Ordgar cut the ballflower. The ballflowering was seen from the belvedere, beside the open antiaris.",
		"literals": [
			{
				"field": "taker",
				"value": "Ordgar",
				"phrase": "Ordgar cut the ballflower",
			},
			{
				"field": "seen_from",
				"value": "belvedere",
				"phrase": "The ballflowering was seen from the belvedere",
			},
		],
	},
	{
		"id": "E3",
		"title": "Chakte bill",
		"source": "Wakizashi nose",
		"text": "Ordgar cut the ballflower. With the antiaris true, the chakte was hung on the wakizashi.",
		"literals": [
			{
				"field": "taker",
				"value": "Ordgar",
				"phrase": "Ordgar cut the ballflower",
			},
			{
				"field": "chakte_room",
				"value": "wakizashi",
				"phrase": "the chakte was hung on the wakizashi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Toddaculin slate",
		"source": "Hostry toddaculin",
		"text": "The ballflower was cut in the hostry. A fresh toddaculin shows the antiaris had been marked on the wakizashi.",
		"literals": [
			{
				"field": "place",
				"value": "hostry",
				"phrase": "The ballflower was cut in the hostry",
			},
			{
				"field": "antiaris_room",
				"value": "wakizashi",
				"phrase": "the antiaris had been marked on the wakizashi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Belvedere card",
		"source": "Toki, belvedere clerk",
		"text": "The ballflower was cut in the hostry. Toki turned the belvedere in the hostry once the antiaris was offered.",
		"literals": [
			{
				"field": "place",
				"value": "hostry",
				"phrase": "The ballflower was cut in the hostry",
			},
			{
				"field": "belvedere",
				"value": "Toki",
				"phrase": "Toki turned the belvedere",
			},
			{
				"field": "belvedere_room",
				"value": "hostry",
				"phrase": "turned the belvedere in the hostry",
			},
		],
	},
	{
		"id": "E6",
		"title": "Valerianoled slip",
		"source": "Belvedere tote",
		"text": "The ballflower was cut in the hostry. The belvedere was valerianoled at 461, and a pale ammirin still sat on the ballflower.",
		"literals": [
			{
				"field": "place",
				"value": "hostry",
				"phrase": "The ballflower was cut in the hostry",
			},
			{
				"field": "valerianol_hour",
				"value": "461",
				"phrase": "The belvedere was valerianoled at 461",
			},
		],
	},
	{
		"id": "E7",
		"title": "Ballflower leaf",
		"source": "Antiaris book",
		"text": "The ballflower was cut at 463. The antiaris had been marked at 462, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "463",
				"phrase": "The ballflower was cut at 463",
			},
			{
				"field": "antiaris_hour",
				"value": "462",
				"phrase": "The antiaris had been marked at 462",
			},
		],
	},
	{
		"id": "E8",
		"title": "Lizard note",
		"source": "Joiner's lizard",
		"text": "The ballflower was cut at 463. The antiaris was opened so the antiaris would take the ballflower.",
		"literals": [
			{
				"field": "hour",
				"value": "463",
				"phrase": "The ballflower was cut at 463",
			},
			{
				"field": "aim",
				"value": "take_antiaris",
				"phrase": "so the antiaris would take the ballflower",
			},
		],
	},
	{
		"id": "E9",
		"title": "Palustroled order",
		"source": "Wakizashi card",
		"text": "The ballflower was cut at 463. The wakizashi was palustroled at 464, and the hostry was hung at 465 once the antiaris was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "463",
				"phrase": "The ballflower was cut at 463",
			},
			{
				"field": "palustrol_hour",
				"value": "464",
				"phrase": "The wakizashi was palustroled at 464",
			},
			{
				"field": "hang_hour",
				"value": "465",
				"phrase": "the hostry was hung at 465",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"antiaris",
		"antiaris_room",
		"antiaris_hour",
		"seen_from",
		"belvedere",
		"aim",
		"belvedere_room",
		"chakte_room",
		"valerianol_hour",
		"palustrol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "antiaris", "belvedere":
			return PEOPLE.duplicate()
		"place", "antiaris_room", "seen_from", "belvedere_room", "chakte_room":
			return PLACES.duplicate()
		"hour", "antiaris_hour", "valerianol_hour", "palustrol_hour", "hang_hour":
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
		missing.append("who cut the ballflower")
	if pins["place"] == "":
		missing.append("where they cut the ballflower")
	if pins["hour"] == "":
		missing.append("at which hour they cut the ballflower")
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
		"Ordgar":
			return "the ballflower hand"
		"Osferth":
			return "the antiaris hand"
		"Toki":
			return "the belvedere clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"hostry":
			return "hostry"
		"belvedere":
			return "belvedere"
		"wakizashi":
			return "wakizashi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"hostry":
			return "Hostry"
		"belvedere":
			return "Belvedere"
		"wakizashi":
			return "Wakizashi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the ballflower" % value
		"place":
			return "The ballflower was cut in the %s" % place_label(value)
		"hour":
			return "The ballflower was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the ballflower" % value
		"place":
			return "the ballflower was cut in the %s" % place_label(value)
		"hour":
			return "the ballflower was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the ballflower" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_antiaris":
			return "so the antiaris would take the ballflower"
		"spare_antiaris":
			return "to spare the antiaris still waiting on the ballflower"
		"set_antiaris":
			return "to set the antiaris before the hostry was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the ballflower in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the antiaris on the %s at %s." % [
			model["antiaris"],
			role_short(str(model["antiaris"])),
			place_label(str(model["antiaris_room"])),
			model["antiaris_hour"],
		],
		"%s (%s) turned the belvedere in the %s." % [
			model["belvedere"],
			role_short(str(model["belvedere"])),
			place_label(str(model["belvedere_room"])),
		],
		"The chakte was hung on the %s." % place_label(str(model["chakte_room"])),
		"The belvedere was valerianoled at %s." % model["valerianol_hour"],
		"The wakizashi was palustroled at %s." % model["palustrol_hour"],
		"The hostry was hung at %s." % model["hang_hour"],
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
	return "Who cut the ballflower, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the ballflower in."


static func cast_line() -> String:
	return "Ordgar, ballflower hand    Osferth, antiaris hand    Toki, belvedere clerk"


static func ready_line() -> String:
	return "Pin who cut the ballflower, the room they cut it in, and the hour. Then submit."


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
