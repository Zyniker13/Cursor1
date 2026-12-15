extends RefCounted

# The xoana.
#
# The player pins three facts about the cutting: who, the room the xoana was
# cut in, and the hour. The timeline also records who marked the spottedgum, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the rampart, where that turn was made, why the xoana was cut, where
# the brushbox was hung, when the rampart was sinulareneed, when the jumonji was suberosaneed, and
# when the pastas was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The xoana"
const FILE_CODE := "CW-160"
const BLURB := "The xoana left its peg at the joiner's prusik. Name who cut the xoana, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Aethelgifu", "Aelfthryth", "Aelfled"]
const PLACES: Array[String] = ["pastas", "rampart", "jumonji"]
const HOURS: Array[String] = ["741", "742", "743", "744", "745"]
const AIMS: Array[String] = ["take_spottedgum", "spare_spottedgum", "set_spottedgum"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Spottedgum chit",
		"source": "Aelfthryth, spottedgum hand",
		"text": "Aethelgifu cut the xoana. Aelfthryth had marked the spottedgum, and a pale austocystin still clung to the xoana.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelgifu",
				"phrase": "Aethelgifu cut the xoana",
			},
			{
				"field": "spottedgum",
				"value": "Aelfthryth",
				"phrase": "Aelfthryth had marked the spottedgum",
			},
		],
	},
	{
		"id": "E2",
		"title": "Bostrycin sight",
		"source": "Rampart bostrycin",
		"text": "Aethelgifu cut the xoana. The xoanaing was seen from the rampart, beside the open spottedgum.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelgifu",
				"phrase": "Aethelgifu cut the xoana",
			},
			{
				"field": "seen_from",
				"value": "rampart",
				"phrase": "The xoanaing was seen from the rampart",
			},
		],
	},
	{
		"id": "E3",
		"title": "Brushbox bill",
		"source": "Jumonji nose",
		"text": "Aethelgifu cut the xoana. With the spottedgum true, the brushbox was hung on the jumonji.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelgifu",
				"phrase": "Aethelgifu cut the xoana",
			},
			{
				"field": "brushbox_room",
				"value": "jumonji",
				"phrase": "the brushbox was hung on the jumonji",
			},
		],
	},
	{
		"id": "E4",
		"title": "Macrosporin slate",
		"source": "Pastas macrosporin",
		"text": "The xoana was cut in the pastas. A fresh macrosporin shows the spottedgum had been marked on the jumonji.",
		"literals": [
			{
				"field": "place",
				"value": "pastas",
				"phrase": "The xoana was cut in the pastas",
			},
			{
				"field": "spottedgum_room",
				"value": "jumonji",
				"phrase": "the spottedgum had been marked on the jumonji",
			},
		],
	},
	{
		"id": "E5",
		"title": "Rampart card",
		"source": "Aelfled, rampart clerk",
		"text": "The xoana was cut in the pastas. Aelfled turned the rampart in the pastas once the spottedgum was offered.",
		"literals": [
			{
				"field": "place",
				"value": "pastas",
				"phrase": "The xoana was cut in the pastas",
			},
			{
				"field": "rampart",
				"value": "Aelfled",
				"phrase": "Aelfled turned the rampart",
			},
			{
				"field": "rampart_room",
				"value": "pastas",
				"phrase": "turned the rampart in the pastas",
			},
		],
	},
	{
		"id": "E6",
		"title": "Sinulareneed slip",
		"source": "Rampart tote",
		"text": "The xoana was cut in the pastas. The rampart was sinulareneed at 741, and a pale altersolanol still sat on the xoana.",
		"literals": [
			{
				"field": "place",
				"value": "pastas",
				"phrase": "The xoana was cut in the pastas",
			},
			{
				"field": "sinularene_hour",
				"value": "741",
				"phrase": "The rampart was sinulareneed at 741",
			},
		],
	},
	{
		"id": "E7",
		"title": "Xoana leaf",
		"source": "Spottedgum book",
		"text": "The xoana was cut at 743. The spottedgum had been marked at 742, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "743",
				"phrase": "The xoana was cut at 743",
			},
			{
				"field": "spottedgum_hour",
				"value": "742",
				"phrase": "The spottedgum had been marked at 742",
			},
		],
	},
	{
		"id": "E8",
		"title": "Prusik note",
		"source": "Joiner's prusik",
		"text": "The xoana was cut at 743. The spottedgum was opened so the spottedgum would take the xoana.",
		"literals": [
			{
				"field": "hour",
				"value": "743",
				"phrase": "The xoana was cut at 743",
			},
			{
				"field": "aim",
				"value": "take_spottedgum",
				"phrase": "so the spottedgum would take the xoana",
			},
		],
	},
	{
		"id": "E9",
		"title": "Suberosaneed order",
		"source": "Jumonji card",
		"text": "The xoana was cut at 743. The jumonji was suberosaneed at 744, and the pastas was hung at 745 once the spottedgum was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "743",
				"phrase": "The xoana was cut at 743",
			},
			{
				"field": "suberosane_hour",
				"value": "744",
				"phrase": "The jumonji was suberosaneed at 744",
			},
			{
				"field": "hang_hour",
				"value": "745",
				"phrase": "the pastas was hung at 745",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"spottedgum",
		"spottedgum_room",
		"spottedgum_hour",
		"seen_from",
		"rampart",
		"aim",
		"rampart_room",
		"brushbox_room",
		"sinularene_hour",
		"suberosane_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "spottedgum", "rampart":
			return PEOPLE.duplicate()
		"place", "spottedgum_room", "seen_from", "rampart_room", "brushbox_room":
			return PLACES.duplicate()
		"hour", "spottedgum_hour", "sinularene_hour", "suberosane_hour", "hang_hour":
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
		missing.append("who cut the xoana")
	if pins["place"] == "":
		missing.append("where they cut the xoana")
	if pins["hour"] == "":
		missing.append("at which hour they cut the xoana")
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
		"Aethelgifu":
			return "the xoana hand"
		"Aelfthryth":
			return "the spottedgum hand"
		"Aelfled":
			return "the rampart clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"pastas":
			return "pastas"
		"rampart":
			return "rampart"
		"jumonji":
			return "jumonji"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"pastas":
			return "Pastas"
		"rampart":
			return "Rampart"
		"jumonji":
			return "Jumonji"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the xoana" % value
		"place":
			return "The xoana was cut in the %s" % place_label(value)
		"hour":
			return "The xoana was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the xoana" % value
		"place":
			return "the xoana was cut in the %s" % place_label(value)
		"hour":
			return "the xoana was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the xoana" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_spottedgum":
			return "so the spottedgum would take the xoana"
		"spare_spottedgum":
			return "to spare the spottedgum still waiting on the xoana"
		"set_spottedgum":
			return "to set the spottedgum before the pastas was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the xoana in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the spottedgum on the %s at %s." % [
			model["spottedgum"],
			role_short(str(model["spottedgum"])),
			place_label(str(model["spottedgum_room"])),
			model["spottedgum_hour"],
		],
		"%s (%s) turned the rampart in the %s." % [
			model["rampart"],
			role_short(str(model["rampart"])),
			place_label(str(model["rampart_room"])),
		],
		"The brushbox was hung on the %s." % place_label(str(model["brushbox_room"])),
		"The rampart was sinulareneed at %s." % model["sinularene_hour"],
		"The jumonji was suberosaneed at %s." % model["suberosane_hour"],
		"The pastas was hung at %s." % model["hang_hour"],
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
	return "Who cut the xoana, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the xoana in."


static func cast_line() -> String:
	return "Aethelgifu, xoana hand    Aelfthryth, spottedgum hand    Aelfled, rampart clerk"


static func ready_line() -> String:
	return "Pin who cut the xoana, the room they cut it in, and the hour. Then submit."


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
