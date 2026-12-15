extends RefCounted

# The bucranium.
#
# The player pins three facts about the cutting: who, the room the bucranium was
# cut in, and the hour. The timeline also records who marked the awoura, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the aedicule, where that turn was made, why the bucranium was cut, where
# the imbuia was hung, when the aedicule was ipsdienoled, when the hanbo was umbelluloled, and
# when the novices was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The bucranium"
const FILE_CODE := "CW-116"
const BLURB := "The bucranium left its peg at the joiner's euphroe. Name who cut the bucranium, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Joscelin", "Pagan", "Saer"]
const PLACES: Array[String] = ["novices", "aedicule", "hanbo"]
const HOURS: Array[String] = ["521", "522", "523", "524", "525"]
const AIMS: Array[String] = ["take_awoura", "spare_awoura", "set_awoura"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Awoura chit",
		"source": "Pagan, awoura hand",
		"text": "Joscelin cut the bucranium. Pagan had marked the awoura, and a pale axillarin still clung to the bucranium.",
		"literals": [
			{
				"field": "taker",
				"value": "Joscelin",
				"phrase": "Joscelin cut the bucranium",
			},
			{
				"field": "awoura",
				"value": "Pagan",
				"phrase": "Pagan had marked the awoura",
			},
		],
	},
	{
		"id": "E2",
		"title": "Quercetagetin sight",
		"source": "Aedicule quercetagetin",
		"text": "Joscelin cut the bucranium. The bucraniuming was seen from the aedicule, beside the open awoura.",
		"literals": [
			{
				"field": "taker",
				"value": "Joscelin",
				"phrase": "Joscelin cut the bucranium",
			},
			{
				"field": "seen_from",
				"value": "aedicule",
				"phrase": "The bucraniuming was seen from the aedicule",
			},
		],
	},
	{
		"id": "E3",
		"title": "Imbuia bill",
		"source": "Hanbo nose",
		"text": "Joscelin cut the bucranium. With the awoura true, the imbuia was hung on the hanbo.",
		"literals": [
			{
				"field": "taker",
				"value": "Joscelin",
				"phrase": "Joscelin cut the bucranium",
			},
			{
				"field": "imbuia_room",
				"value": "hanbo",
				"phrase": "the imbuia was hung on the hanbo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Cernuoside slate",
		"source": "Novices cernuoside",
		"text": "The bucranium was cut in the novices. A fresh cernuoside shows the awoura had been marked on the hanbo.",
		"literals": [
			{
				"field": "place",
				"value": "novices",
				"phrase": "The bucranium was cut in the novices",
			},
			{
				"field": "awoura_room",
				"value": "hanbo",
				"phrase": "the awoura had been marked on the hanbo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Aedicule card",
		"source": "Saer, aedicule clerk",
		"text": "The bucranium was cut in the novices. Saer turned the aedicule in the novices once the awoura was offered.",
		"literals": [
			{
				"field": "place",
				"value": "novices",
				"phrase": "The bucranium was cut in the novices",
			},
			{
				"field": "aedicule",
				"value": "Saer",
				"phrase": "Saer turned the aedicule",
			},
			{
				"field": "aedicule_room",
				"value": "novices",
				"phrase": "turned the aedicule in the novices",
			},
		],
	},
	{
		"id": "E6",
		"title": "Ipsdienoled slip",
		"source": "Aedicule tote",
		"text": "The bucranium was cut in the novices. The aedicule was ipsdienoled at 521, and a pale patuletin still sat on the bucranium.",
		"literals": [
			{
				"field": "place",
				"value": "novices",
				"phrase": "The bucranium was cut in the novices",
			},
			{
				"field": "ipsdienol_hour",
				"value": "521",
				"phrase": "The aedicule was ipsdienoled at 521",
			},
		],
	},
	{
		"id": "E7",
		"title": "Bucranium leaf",
		"source": "Awoura book",
		"text": "The bucranium was cut at 523. The awoura had been marked at 522, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "523",
				"phrase": "The bucranium was cut at 523",
			},
			{
				"field": "awoura_hour",
				"value": "522",
				"phrase": "The awoura had been marked at 522",
			},
		],
	},
	{
		"id": "E8",
		"title": "Euphroe note",
		"source": "Joiner's euphroe",
		"text": "The bucranium was cut at 523. The awoura was opened so the awoura would take the bucranium.",
		"literals": [
			{
				"field": "hour",
				"value": "523",
				"phrase": "The bucranium was cut at 523",
			},
			{
				"field": "aim",
				"value": "take_awoura",
				"phrase": "so the awoura would take the bucranium",
			},
		],
	},
	{
		"id": "E9",
		"title": "Umbelluloled order",
		"source": "Hanbo card",
		"text": "The bucranium was cut at 523. The hanbo was umbelluloled at 524, and the novices was hung at 525 once the awoura was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "523",
				"phrase": "The bucranium was cut at 523",
			},
			{
				"field": "umbellulol_hour",
				"value": "524",
				"phrase": "The hanbo was umbelluloled at 524",
			},
			{
				"field": "hang_hour",
				"value": "525",
				"phrase": "the novices was hung at 525",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"awoura",
		"awoura_room",
		"awoura_hour",
		"seen_from",
		"aedicule",
		"aim",
		"aedicule_room",
		"imbuia_room",
		"ipsdienol_hour",
		"umbellulol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "awoura", "aedicule":
			return PEOPLE.duplicate()
		"place", "awoura_room", "seen_from", "aedicule_room", "imbuia_room":
			return PLACES.duplicate()
		"hour", "awoura_hour", "ipsdienol_hour", "umbellulol_hour", "hang_hour":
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
		missing.append("who cut the bucranium")
	if pins["place"] == "":
		missing.append("where they cut the bucranium")
	if pins["hour"] == "":
		missing.append("at which hour they cut the bucranium")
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
		"Joscelin":
			return "the bucranium hand"
		"Pagan":
			return "the awoura hand"
		"Saer":
			return "the aedicule clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"novices":
			return "novices"
		"aedicule":
			return "aedicule"
		"hanbo":
			return "hanbo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"novices":
			return "Novices"
		"aedicule":
			return "Aedicule"
		"hanbo":
			return "Hanbo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the bucranium" % value
		"place":
			return "The bucranium was cut in the %s" % place_label(value)
		"hour":
			return "The bucranium was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the bucranium" % value
		"place":
			return "the bucranium was cut in the %s" % place_label(value)
		"hour":
			return "the bucranium was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the bucranium" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_awoura":
			return "so the awoura would take the bucranium"
		"spare_awoura":
			return "to spare the awoura still waiting on the bucranium"
		"set_awoura":
			return "to set the awoura before the novices was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the bucranium in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the awoura on the %s at %s." % [
			model["awoura"],
			role_short(str(model["awoura"])),
			place_label(str(model["awoura_room"])),
			model["awoura_hour"],
		],
		"%s (%s) turned the aedicule in the %s." % [
			model["aedicule"],
			role_short(str(model["aedicule"])),
			place_label(str(model["aedicule_room"])),
		],
		"The imbuia was hung on the %s." % place_label(str(model["imbuia_room"])),
		"The aedicule was ipsdienoled at %s." % model["ipsdienol_hour"],
		"The hanbo was umbelluloled at %s." % model["umbellulol_hour"],
		"The novices was hung at %s." % model["hang_hour"],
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
	return "Who cut the bucranium, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the bucranium in."


static func cast_line() -> String:
	return "Joscelin, bucranium hand    Pagan, awoura hand    Saer, aedicule clerk"


static func ready_line() -> String:
	return "Pin who cut the bucranium, the room they cut it in, and the hour. Then submit."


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
