extends RefCounted

# The stylite.
#
# The player pins three facts about the cutting: who, the room the stylite was
# cut in, and the hour. The timeline also records who marked the lingue, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the mirador, where that turn was made, why the stylite was cut, where
# the kambala was hung, when the mirador was thujopseneed, when the fauchard was cedreneed, and
# when the olearium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The stylite"
const FILE_CODE := "CW-125"
const BLURB := "The stylite left its peg at the joiner's selvagee. Name who cut the stylite, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Fawkes", "Gamel", "Harding"]
const PLACES: Array[String] = ["olearium", "mirador", "fauchard"]
const HOURS: Array[String] = ["566", "567", "568", "569", "570"]
const AIMS: Array[String] = ["take_lingue", "spare_lingue", "set_lingue"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Lingue chit",
		"source": "Gamel, lingue hand",
		"text": "Fawkes cut the stylite. Gamel had marked the lingue, and a pale nodifloretin still clung to the stylite.",
		"literals": [
			{
				"field": "taker",
				"value": "Fawkes",
				"phrase": "Fawkes cut the stylite",
			},
			{
				"field": "lingue",
				"value": "Gamel",
				"phrase": "Gamel had marked the lingue",
			},
		],
	},
	{
		"id": "E2",
		"title": "Agehoustin sight",
		"source": "Mirador agehoustin",
		"text": "Fawkes cut the stylite. The styliteing was seen from the mirador, beside the open lingue.",
		"literals": [
			{
				"field": "taker",
				"value": "Fawkes",
				"phrase": "Fawkes cut the stylite",
			},
			{
				"field": "seen_from",
				"value": "mirador",
				"phrase": "The styliteing was seen from the mirador",
			},
		],
	},
	{
		"id": "E3",
		"title": "Kambala bill",
		"source": "Fauchard nose",
		"text": "Fawkes cut the stylite. With the lingue true, the kambala was hung on the fauchard.",
		"literals": [
			{
				"field": "taker",
				"value": "Fawkes",
				"phrase": "Fawkes cut the stylite",
			},
			{
				"field": "kambala_room",
				"value": "fauchard",
				"phrase": "the kambala was hung on the fauchard",
			},
		],
	},
	{
		"id": "E4",
		"title": "Azaleatin slate",
		"source": "Olearium azaleatin",
		"text": "The stylite was cut in the olearium. A fresh azaleatin shows the lingue had been marked on the fauchard.",
		"literals": [
			{
				"field": "place",
				"value": "olearium",
				"phrase": "The stylite was cut in the olearium",
			},
			{
				"field": "lingue_room",
				"value": "fauchard",
				"phrase": "the lingue had been marked on the fauchard",
			},
		],
	},
	{
		"id": "E5",
		"title": "Mirador card",
		"source": "Harding, mirador clerk",
		"text": "The stylite was cut in the olearium. Harding turned the mirador in the olearium once the lingue was offered.",
		"literals": [
			{
				"field": "place",
				"value": "olearium",
				"phrase": "The stylite was cut in the olearium",
			},
			{
				"field": "mirador",
				"value": "Harding",
				"phrase": "Harding turned the mirador",
			},
			{
				"field": "mirador_room",
				"value": "olearium",
				"phrase": "turned the mirador in the olearium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Thujopseneed slip",
		"source": "Mirador tote",
		"text": "The stylite was cut in the olearium. The mirador was thujopseneed at 566, and a pale sexangularetin still sat on the stylite.",
		"literals": [
			{
				"field": "place",
				"value": "olearium",
				"phrase": "The stylite was cut in the olearium",
			},
			{
				"field": "thujopsene_hour",
				"value": "566",
				"phrase": "The mirador was thujopseneed at 566",
			},
		],
	},
	{
		"id": "E7",
		"title": "Stylite leaf",
		"source": "Lingue book",
		"text": "The stylite was cut at 568. The lingue had been marked at 567, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "568",
				"phrase": "The stylite was cut at 568",
			},
			{
				"field": "lingue_hour",
				"value": "567",
				"phrase": "The lingue had been marked at 567",
			},
		],
	},
	{
		"id": "E8",
		"title": "Selvagee note",
		"source": "Joiner's selvagee",
		"text": "The stylite was cut at 568. The lingue was opened so the lingue would take the stylite.",
		"literals": [
			{
				"field": "hour",
				"value": "568",
				"phrase": "The stylite was cut at 568",
			},
			{
				"field": "aim",
				"value": "take_lingue",
				"phrase": "so the lingue would take the stylite",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cedreneed order",
		"source": "Fauchard card",
		"text": "The stylite was cut at 568. The fauchard was cedreneed at 569, and the olearium was hung at 570 once the lingue was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "568",
				"phrase": "The stylite was cut at 568",
			},
			{
				"field": "cedrene_hour",
				"value": "569",
				"phrase": "The fauchard was cedreneed at 569",
			},
			{
				"field": "hang_hour",
				"value": "570",
				"phrase": "the olearium was hung at 570",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"lingue",
		"lingue_room",
		"lingue_hour",
		"seen_from",
		"mirador",
		"aim",
		"mirador_room",
		"kambala_room",
		"thujopsene_hour",
		"cedrene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "lingue", "mirador":
			return PEOPLE.duplicate()
		"place", "lingue_room", "seen_from", "mirador_room", "kambala_room":
			return PLACES.duplicate()
		"hour", "lingue_hour", "thujopsene_hour", "cedrene_hour", "hang_hour":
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
		missing.append("who cut the stylite")
	if pins["place"] == "":
		missing.append("where they cut the stylite")
	if pins["hour"] == "":
		missing.append("at which hour they cut the stylite")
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
		"Fawkes":
			return "the stylite hand"
		"Gamel":
			return "the lingue hand"
		"Harding":
			return "the mirador clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"olearium":
			return "olearium"
		"mirador":
			return "mirador"
		"fauchard":
			return "fauchard"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"olearium":
			return "Olearium"
		"mirador":
			return "Mirador"
		"fauchard":
			return "Fauchard"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the stylite" % value
		"place":
			return "The stylite was cut in the %s" % place_label(value)
		"hour":
			return "The stylite was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the stylite" % value
		"place":
			return "the stylite was cut in the %s" % place_label(value)
		"hour":
			return "the stylite was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the stylite" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_lingue":
			return "so the lingue would take the stylite"
		"spare_lingue":
			return "to spare the lingue still waiting on the stylite"
		"set_lingue":
			return "to set the lingue before the olearium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the stylite in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the lingue on the %s at %s." % [
			model["lingue"],
			role_short(str(model["lingue"])),
			place_label(str(model["lingue_room"])),
			model["lingue_hour"],
		],
		"%s (%s) turned the mirador in the %s." % [
			model["mirador"],
			role_short(str(model["mirador"])),
			place_label(str(model["mirador_room"])),
		],
		"The kambala was hung on the %s." % place_label(str(model["kambala_room"])),
		"The mirador was thujopseneed at %s." % model["thujopsene_hour"],
		"The fauchard was cedreneed at %s." % model["cedrene_hour"],
		"The olearium was hung at %s." % model["hang_hour"],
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
	return "Who cut the stylite, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the stylite in."


static func cast_line() -> String:
	return "Fawkes, stylite hand    Gamel, lingue hand    Harding, mirador clerk"


static func ready_line() -> String:
	return "Pin who cut the stylite, the room they cut it in, and the hour. Then submit."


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
