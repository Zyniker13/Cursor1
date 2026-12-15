extends RefCounted

# The agalma.
#
# The player pins three facts about the cutting: who, the room the agalma was
# cut in, and the hour. The timeline also records who marked the pequi, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the aetoma, where that turn was made, why the agalma was cut, where
# the tanibuca was hung, when the aetoma was eremophileneed, when the corseque was cypereneed, and
# when the xystus was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The agalma"
const FILE_CODE := "CW-132"
const BLURB := "The agalma left its peg at the joiner's splicing. Name who cut the agalma, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wihomarc", "Wybert", "Yvon"]
const PLACES: Array[String] = ["xystus", "aetoma", "corseque"]
const HOURS: Array[String] = ["601", "602", "603", "604", "605"]
const AIMS: Array[String] = ["take_pequi", "spare_pequi", "set_pequi"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Pequi chit",
		"source": "Wybert, pequi hand",
		"text": "Wihomarc cut the agalma. Wybert had marked the pequi, and a pale quercitrin still clung to the agalma.",
		"literals": [
			{
				"field": "taker",
				"value": "Wihomarc",
				"phrase": "Wihomarc cut the agalma",
			},
			{
				"field": "pequi",
				"value": "Wybert",
				"phrase": "Wybert had marked the pequi",
			},
		],
	},
	{
		"id": "E2",
		"title": "Myricitrin sight",
		"source": "Aetoma myricitrin",
		"text": "Wihomarc cut the agalma. The agalmaing was seen from the aetoma, beside the open pequi.",
		"literals": [
			{
				"field": "taker",
				"value": "Wihomarc",
				"phrase": "Wihomarc cut the agalma",
			},
			{
				"field": "seen_from",
				"value": "aetoma",
				"phrase": "The agalmaing was seen from the aetoma",
			},
		],
	},
	{
		"id": "E3",
		"title": "Tanibuca bill",
		"source": "Corseque nose",
		"text": "Wihomarc cut the agalma. With the pequi true, the tanibuca was hung on the corseque.",
		"literals": [
			{
				"field": "taker",
				"value": "Wihomarc",
				"phrase": "Wihomarc cut the agalma",
			},
			{
				"field": "tanibuca_room",
				"value": "corseque",
				"phrase": "the tanibuca was hung on the corseque",
			},
		],
	},
	{
		"id": "E4",
		"title": "Populnin slate",
		"source": "Xystus populnin",
		"text": "The agalma was cut in the xystus. A fresh populnin shows the pequi had been marked on the corseque.",
		"literals": [
			{
				"field": "place",
				"value": "xystus",
				"phrase": "The agalma was cut in the xystus",
			},
			{
				"field": "pequi_room",
				"value": "corseque",
				"phrase": "the pequi had been marked on the corseque",
			},
		],
	},
	{
		"id": "E5",
		"title": "Aetoma card",
		"source": "Yvon, aetoma clerk",
		"text": "The agalma was cut in the xystus. Yvon turned the aetoma in the xystus once the pequi was offered.",
		"literals": [
			{
				"field": "place",
				"value": "xystus",
				"phrase": "The agalma was cut in the xystus",
			},
			{
				"field": "aetoma",
				"value": "Yvon",
				"phrase": "Yvon turned the aetoma",
			},
			{
				"field": "aetoma_room",
				"value": "xystus",
				"phrase": "turned the aetoma in the xystus",
			},
		],
	},
	{
		"id": "E6",
		"title": "Eremophileneed slip",
		"source": "Aetoma tote",
		"text": "The agalma was cut in the xystus. The aetoma was eremophileneed at 601, and a pale kaempferitrin still sat on the agalma.",
		"literals": [
			{
				"field": "place",
				"value": "xystus",
				"phrase": "The agalma was cut in the xystus",
			},
			{
				"field": "eremophilene_hour",
				"value": "601",
				"phrase": "The aetoma was eremophileneed at 601",
			},
		],
	},
	{
		"id": "E7",
		"title": "Agalma leaf",
		"source": "Pequi book",
		"text": "The agalma was cut at 603. The pequi had been marked at 602, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "603",
				"phrase": "The agalma was cut at 603",
			},
			{
				"field": "pequi_hour",
				"value": "602",
				"phrase": "The pequi had been marked at 602",
			},
		],
	},
	{
		"id": "E8",
		"title": "Splicing note",
		"source": "Joiner's splicing",
		"text": "The agalma was cut at 603. The pequi was opened so the pequi would take the agalma.",
		"literals": [
			{
				"field": "hour",
				"value": "603",
				"phrase": "The agalma was cut at 603",
			},
			{
				"field": "aim",
				"value": "take_pequi",
				"phrase": "so the pequi would take the agalma",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cypereneed order",
		"source": "Corseque card",
		"text": "The agalma was cut at 603. The corseque was cypereneed at 604, and the xystus was hung at 605 once the pequi was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "603",
				"phrase": "The agalma was cut at 603",
			},
			{
				"field": "cyperene_hour",
				"value": "604",
				"phrase": "The corseque was cypereneed at 604",
			},
			{
				"field": "hang_hour",
				"value": "605",
				"phrase": "the xystus was hung at 605",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"pequi",
		"pequi_room",
		"pequi_hour",
		"seen_from",
		"aetoma",
		"aim",
		"aetoma_room",
		"tanibuca_room",
		"eremophilene_hour",
		"cyperene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "pequi", "aetoma":
			return PEOPLE.duplicate()
		"place", "pequi_room", "seen_from", "aetoma_room", "tanibuca_room":
			return PLACES.duplicate()
		"hour", "pequi_hour", "eremophilene_hour", "cyperene_hour", "hang_hour":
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
		missing.append("who cut the agalma")
	if pins["place"] == "":
		missing.append("where they cut the agalma")
	if pins["hour"] == "":
		missing.append("at which hour they cut the agalma")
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
		"Wihomarc":
			return "the agalma hand"
		"Wybert":
			return "the pequi hand"
		"Yvon":
			return "the aetoma clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"xystus":
			return "xystus"
		"aetoma":
			return "aetoma"
		"corseque":
			return "corseque"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"xystus":
			return "Xystus"
		"aetoma":
			return "Aetoma"
		"corseque":
			return "Corseque"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the agalma" % value
		"place":
			return "The agalma was cut in the %s" % place_label(value)
		"hour":
			return "The agalma was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the agalma" % value
		"place":
			return "the agalma was cut in the %s" % place_label(value)
		"hour":
			return "the agalma was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the agalma" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_pequi":
			return "so the pequi would take the agalma"
		"spare_pequi":
			return "to spare the pequi still waiting on the agalma"
		"set_pequi":
			return "to set the pequi before the xystus was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the agalma in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the pequi on the %s at %s." % [
			model["pequi"],
			role_short(str(model["pequi"])),
			place_label(str(model["pequi_room"])),
			model["pequi_hour"],
		],
		"%s (%s) turned the aetoma in the %s." % [
			model["aetoma"],
			role_short(str(model["aetoma"])),
			place_label(str(model["aetoma_room"])),
		],
		"The tanibuca was hung on the %s." % place_label(str(model["tanibuca_room"])),
		"The aetoma was eremophileneed at %s." % model["eremophilene_hour"],
		"The corseque was cypereneed at %s." % model["cyperene_hour"],
		"The xystus was hung at %s." % model["hang_hour"],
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
	return "Who cut the agalma, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the agalma in."


static func cast_line() -> String:
	return "Wihomarc, agalma hand    Wybert, pequi hand    Yvon, aetoma clerk"


static func ready_line() -> String:
	return "Pin who cut the agalma, the room they cut it in, and the hour. Then submit."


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
