extends RefCounted

# The sexfoil.
#
# The player pins three facts about the cutting: who, the room the sexfoil was
# cut in, and the hour. The timeline also records who marked the afzelia, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the baldachin, where that turn was made, why the sexfoil was cut, where
# the cumaru was hung, when the baldachin was carvacroled, when the mukomachi was thymoed, and
# when the linhay was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The sexfoil"
const FILE_CODE := "CW-86"
const BLURB := "The sexfoil left its peg at the joiner's stoppel. Name who cut the sexfoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Elizabeth", "Isolde", "Helewise"]
const PLACES: Array[String] = ["linhay", "baldachin", "mukomachi"]
const HOURS: Array[String] = ["371", "372", "373", "374", "375"]
const AIMS: Array[String] = ["take_afzelia", "spare_afzelia", "set_afzelia"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Afzelia chit",
		"source": "Isolde, afzelia hand",
		"text": "Elizabeth cut the sexfoil. Isolde had marked the afzelia, and a pale ammoidin still clung to the sexfoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Elizabeth",
				"phrase": "Elizabeth cut the sexfoil",
			},
			{
				"field": "afzelia",
				"value": "Isolde",
				"phrase": "Isolde had marked the afzelia",
			},
		],
	},
	{
		"id": "E2",
		"title": "Marmesin sight",
		"source": "Baldachin marmesin",
		"text": "Elizabeth cut the sexfoil. The sexfoiling was seen from the baldachin, beside the open afzelia.",
		"literals": [
			{
				"field": "taker",
				"value": "Elizabeth",
				"phrase": "Elizabeth cut the sexfoil",
			},
			{
				"field": "seen_from",
				"value": "baldachin",
				"phrase": "The sexfoiling was seen from the baldachin",
			},
		],
	},
	{
		"id": "E3",
		"title": "Cumaru bill",
		"source": "Mukomachi nose",
		"text": "Elizabeth cut the sexfoil. With the afzelia true, the cumaru was hung on the mukomachi.",
		"literals": [
			{
				"field": "taker",
				"value": "Elizabeth",
				"phrase": "Elizabeth cut the sexfoil",
			},
			{
				"field": "cumaru_room",
				"value": "mukomachi",
				"phrase": "the cumaru was hung on the mukomachi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Umbelliferone slate",
		"source": "Linhay umbelliferone",
		"text": "The sexfoil was cut in the linhay. A fresh umbelliferone shows the afzelia had been marked on the mukomachi.",
		"literals": [
			{
				"field": "place",
				"value": "linhay",
				"phrase": "The sexfoil was cut in the linhay",
			},
			{
				"field": "afzelia_room",
				"value": "mukomachi",
				"phrase": "the afzelia had been marked on the mukomachi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Baldachin card",
		"source": "Helewise, baldachin clerk",
		"text": "The sexfoil was cut in the linhay. Helewise turned the baldachin in the linhay once the afzelia was offered.",
		"literals": [
			{
				"field": "place",
				"value": "linhay",
				"phrase": "The sexfoil was cut in the linhay",
			},
			{
				"field": "baldachin",
				"value": "Helewise",
				"phrase": "Helewise turned the baldachin",
			},
			{
				"field": "baldachin_room",
				"value": "linhay",
				"phrase": "turned the baldachin in the linhay",
			},
		],
	},
	{
		"id": "E6",
		"title": "Carvacroled slip",
		"source": "Baldachin tote",
		"text": "The sexfoil was cut in the linhay. The baldachin was carvacroled at 371, and a pale ammidin still sat on the sexfoil.",
		"literals": [
			{
				"field": "place",
				"value": "linhay",
				"phrase": "The sexfoil was cut in the linhay",
			},
			{
				"field": "carvacrol_hour",
				"value": "371",
				"phrase": "The baldachin was carvacroled at 371",
			},
		],
	},
	{
		"id": "E7",
		"title": "Sexfoil leaf",
		"source": "Afzelia book",
		"text": "The sexfoil was cut at 373. The afzelia had been marked at 372, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "373",
				"phrase": "The sexfoil was cut at 373",
			},
			{
				"field": "afzelia_hour",
				"value": "372",
				"phrase": "The afzelia had been marked at 372",
			},
		],
	},
	{
		"id": "E8",
		"title": "Stoppel note",
		"source": "Joiner's stoppel",
		"text": "The sexfoil was cut at 373. The afzelia was opened so the afzelia would take the sexfoil.",
		"literals": [
			{
				"field": "hour",
				"value": "373",
				"phrase": "The sexfoil was cut at 373",
			},
			{
				"field": "aim",
				"value": "take_afzelia",
				"phrase": "so the afzelia would take the sexfoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Thymoed order",
		"source": "Mukomachi card",
		"text": "The sexfoil was cut at 373. The mukomachi was thymoed at 374, and the linhay was hung at 375 once the afzelia was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "373",
				"phrase": "The sexfoil was cut at 373",
			},
			{
				"field": "thymol_hour",
				"value": "374",
				"phrase": "The mukomachi was thymoed at 374",
			},
			{
				"field": "hang_hour",
				"value": "375",
				"phrase": "the linhay was hung at 375",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"afzelia",
		"afzelia_room",
		"afzelia_hour",
		"seen_from",
		"baldachin",
		"aim",
		"baldachin_room",
		"cumaru_room",
		"carvacrol_hour",
		"thymol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "afzelia", "baldachin":
			return PEOPLE.duplicate()
		"place", "afzelia_room", "seen_from", "baldachin_room", "cumaru_room":
			return PLACES.duplicate()
		"hour", "afzelia_hour", "carvacrol_hour", "thymol_hour", "hang_hour":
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
		missing.append("who cut the sexfoil")
	if pins["place"] == "":
		missing.append("where they cut the sexfoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the sexfoil")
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
		"Elizabeth":
			return "the sexfoil hand"
		"Isolde":
			return "the afzelia hand"
		"Helewise":
			return "the baldachin clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"linhay":
			return "linhay"
		"baldachin":
			return "baldachin"
		"mukomachi":
			return "mukomachi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"linhay":
			return "Linhay"
		"baldachin":
			return "Baldachin"
		"mukomachi":
			return "Mukomachi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sexfoil" % value
		"place":
			return "The sexfoil was cut in the %s" % place_label(value)
		"hour":
			return "The sexfoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the sexfoil" % value
		"place":
			return "the sexfoil was cut in the %s" % place_label(value)
		"hour":
			return "the sexfoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sexfoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_afzelia":
			return "so the afzelia would take the sexfoil"
		"spare_afzelia":
			return "to spare the afzelia still waiting on the sexfoil"
		"set_afzelia":
			return "to set the afzelia before the linhay was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the sexfoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the afzelia on the %s at %s." % [
			model["afzelia"],
			role_short(str(model["afzelia"])),
			place_label(str(model["afzelia_room"])),
			model["afzelia_hour"],
		],
		"%s (%s) turned the baldachin in the %s." % [
			model["baldachin"],
			role_short(str(model["baldachin"])),
			place_label(str(model["baldachin_room"])),
		],
		"The cumaru was hung on the %s." % place_label(str(model["cumaru_room"])),
		"The baldachin was carvacroled at %s." % model["carvacrol_hour"],
		"The mukomachi was thymoed at %s." % model["thymol_hour"],
		"The linhay was hung at %s." % model["hang_hour"],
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
	return "Who cut the sexfoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the sexfoil in."


static func cast_line() -> String:
	return "Elizabeth, sexfoil hand    Isolde, afzelia hand    Helewise, baldachin clerk"


static func ready_line() -> String:
	return "Pin who cut the sexfoil, the room they cut it in, and the hour. Then submit."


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
