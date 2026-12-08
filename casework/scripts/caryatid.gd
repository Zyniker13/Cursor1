extends RefCounted

# The caryatid.
#
# The player pins three facts about the cutting: who, the room the caryatid was
# cut in, and the hour. The timeline also records who marked the eyong, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the aedicula, where that turn was made, why the caryatid was cut, where
# the lotofa was hung, when the aedicula was allyltetramethoxybenzeneed, when the tetsubo was germacreneed, and
# when the praefurnium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The caryatid"
const FILE_CODE := "CW-120"
const BLURB := "The caryatid left its peg at the joiner's rattling. Name who cut the caryatid, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Amauri", "Ernis", "Rainer"]
const PLACES: Array[String] = ["praefurnium", "aedicula", "tetsubo"]
const HOURS: Array[String] = ["541", "542", "543", "544", "545"]
const AIMS: Array[String] = ["take_eyong", "spare_eyong", "set_eyong"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Eyong chit",
		"source": "Ernis, eyong hand",
		"text": "Amauri cut the caryatid. Ernis had marked the eyong, and a pale pelargonidin still clung to the caryatid.",
		"literals": [
			{
				"field": "taker",
				"value": "Amauri",
				"phrase": "Amauri cut the caryatid",
			},
			{
				"field": "eyong",
				"value": "Ernis",
				"phrase": "Ernis had marked the eyong",
			},
		],
	},
	{
		"id": "E2",
		"title": "Cyanidin sight",
		"source": "Aedicula cyanidin",
		"text": "Amauri cut the caryatid. The caryatiding was seen from the aedicula, beside the open eyong.",
		"literals": [
			{
				"field": "taker",
				"value": "Amauri",
				"phrase": "Amauri cut the caryatid",
			},
			{
				"field": "seen_from",
				"value": "aedicula",
				"phrase": "The caryatiding was seen from the aedicula",
			},
		],
	},
	{
		"id": "E3",
		"title": "Lotofa bill",
		"source": "Tetsubo nose",
		"text": "Amauri cut the caryatid. With the eyong true, the lotofa was hung on the tetsubo.",
		"literals": [
			{
				"field": "taker",
				"value": "Amauri",
				"phrase": "Amauri cut the caryatid",
			},
			{
				"field": "lotofa_room",
				"value": "tetsubo",
				"phrase": "the lotofa was hung on the tetsubo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Peonidin slate",
		"source": "Praefurnium peonidin",
		"text": "The caryatid was cut in the praefurnium. A fresh peonidin shows the eyong had been marked on the tetsubo.",
		"literals": [
			{
				"field": "place",
				"value": "praefurnium",
				"phrase": "The caryatid was cut in the praefurnium",
			},
			{
				"field": "eyong_room",
				"value": "tetsubo",
				"phrase": "the eyong had been marked on the tetsubo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Aedicula card",
		"source": "Rainer, aedicula clerk",
		"text": "The caryatid was cut in the praefurnium. Rainer turned the aedicula in the praefurnium once the eyong was offered.",
		"literals": [
			{
				"field": "place",
				"value": "praefurnium",
				"phrase": "The caryatid was cut in the praefurnium",
			},
			{
				"field": "aedicula",
				"value": "Rainer",
				"phrase": "Rainer turned the aedicula",
			},
			{
				"field": "aedicula_room",
				"value": "praefurnium",
				"phrase": "turned the aedicula in the praefurnium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Allyltetramethoxybenzeneed slip",
		"source": "Aedicula tote",
		"text": "The caryatid was cut in the praefurnium. The aedicula was allyltetramethoxybenzeneed at 541, and a pale delphinidin still sat on the caryatid.",
		"literals": [
			{
				"field": "place",
				"value": "praefurnium",
				"phrase": "The caryatid was cut in the praefurnium",
			},
			{
				"field": "allyltetramethoxybenzene_hour",
				"value": "541",
				"phrase": "The aedicula was allyltetramethoxybenzeneed at 541",
			},
		],
	},
	{
		"id": "E7",
		"title": "Caryatid leaf",
		"source": "Eyong book",
		"text": "The caryatid was cut at 543. The eyong had been marked at 542, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "543",
				"phrase": "The caryatid was cut at 543",
			},
			{
				"field": "eyong_hour",
				"value": "542",
				"phrase": "The eyong had been marked at 542",
			},
		],
	},
	{
		"id": "E8",
		"title": "Rattling note",
		"source": "Joiner's rattling",
		"text": "The caryatid was cut at 543. The eyong was opened so the eyong would take the caryatid.",
		"literals": [
			{
				"field": "hour",
				"value": "543",
				"phrase": "The caryatid was cut at 543",
			},
			{
				"field": "aim",
				"value": "take_eyong",
				"phrase": "so the eyong would take the caryatid",
			},
		],
	},
	{
		"id": "E9",
		"title": "Germacreneed order",
		"source": "Tetsubo card",
		"text": "The caryatid was cut at 543. The tetsubo was germacreneed at 544, and the praefurnium was hung at 545 once the eyong was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "543",
				"phrase": "The caryatid was cut at 543",
			},
			{
				"field": "germacrene_hour",
				"value": "544",
				"phrase": "The tetsubo was germacreneed at 544",
			},
			{
				"field": "hang_hour",
				"value": "545",
				"phrase": "the praefurnium was hung at 545",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"eyong",
		"eyong_room",
		"eyong_hour",
		"seen_from",
		"aedicula",
		"aim",
		"aedicula_room",
		"lotofa_room",
		"allyltetramethoxybenzene_hour",
		"germacrene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "eyong", "aedicula":
			return PEOPLE.duplicate()
		"place", "eyong_room", "seen_from", "aedicula_room", "lotofa_room":
			return PLACES.duplicate()
		"hour", "eyong_hour", "allyltetramethoxybenzene_hour", "germacrene_hour", "hang_hour":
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
		missing.append("who cut the caryatid")
	if pins["place"] == "":
		missing.append("where they cut the caryatid")
	if pins["hour"] == "":
		missing.append("at which hour they cut the caryatid")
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
		"Amauri":
			return "the caryatid hand"
		"Ernis":
			return "the eyong hand"
		"Rainer":
			return "the aedicula clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"praefurnium":
			return "praefurnium"
		"aedicula":
			return "aedicula"
		"tetsubo":
			return "tetsubo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"praefurnium":
			return "Praefurnium"
		"aedicula":
			return "Aedicula"
		"tetsubo":
			return "Tetsubo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the caryatid" % value
		"place":
			return "The caryatid was cut in the %s" % place_label(value)
		"hour":
			return "The caryatid was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the caryatid" % value
		"place":
			return "the caryatid was cut in the %s" % place_label(value)
		"hour":
			return "the caryatid was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the caryatid" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_eyong":
			return "so the eyong would take the caryatid"
		"spare_eyong":
			return "to spare the eyong still waiting on the caryatid"
		"set_eyong":
			return "to set the eyong before the praefurnium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the caryatid in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the eyong on the %s at %s." % [
			model["eyong"],
			role_short(str(model["eyong"])),
			place_label(str(model["eyong_room"])),
			model["eyong_hour"],
		],
		"%s (%s) turned the aedicula in the %s." % [
			model["aedicula"],
			role_short(str(model["aedicula"])),
			place_label(str(model["aedicula_room"])),
		],
		"The lotofa was hung on the %s." % place_label(str(model["lotofa_room"])),
		"The aedicula was allyltetramethoxybenzeneed at %s." % model["allyltetramethoxybenzene_hour"],
		"The tetsubo was germacreneed at %s." % model["germacrene_hour"],
		"The praefurnium was hung at %s." % model["hang_hour"],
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
	return "Who cut the caryatid, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the caryatid in."


static func cast_line() -> String:
	return "Amauri, caryatid hand    Ernis, eyong hand    Rainer, aedicula clerk"


static func ready_line() -> String:
	return "Pin who cut the caryatid, the room they cut it in, and the hour. Then submit."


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
