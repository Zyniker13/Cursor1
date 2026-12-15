extends RefCounted

# The eikon.
#
# The player pins three facts about the cutting: who, the room the eikon was
# cut in, and the hour. The timeline also records who marked the karri, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the barge, where that turn was made, why the eikon was cut, where
# the blackbutt was hung, when the barge was bulneseneed, when the korseke was cubebeneed, and
# when the maenianum was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The eikon"
const FILE_CODE := "CW-142"
const BLURB := "The eikon left its peg at the joiner's matthew. Name who cut the eikon, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Gundulf", "Ingulf", "Lanfranc"]
const PLACES: Array[String] = ["maenianum", "barge", "korseke"]
const HOURS: Array[String] = ["651", "652", "653", "654", "655"]
const AIMS: Array[String] = ["take_karri", "spare_karri", "set_karri"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Karri chit",
		"source": "Ingulf, karri hand",
		"text": "Gundulf cut the eikon. Ingulf had marked the karri, and a pale vulgaxanthin still clung to the eikon.",
		"literals": [
			{
				"field": "taker",
				"value": "Gundulf",
				"phrase": "Gundulf cut the eikon",
			},
			{
				"field": "karri",
				"value": "Ingulf",
				"phrase": "Ingulf had marked the karri",
			},
		],
	},
	{
		"id": "E2",
		"title": "Indicaxanthin sight",
		"source": "Barge indicaxanthin",
		"text": "Gundulf cut the eikon. The eikoning was seen from the barge, beside the open karri.",
		"literals": [
			{
				"field": "taker",
				"value": "Gundulf",
				"phrase": "Gundulf cut the eikon",
			},
			{
				"field": "seen_from",
				"value": "barge",
				"phrase": "The eikoning was seen from the barge",
			},
		],
	},
	{
		"id": "E3",
		"title": "Blackbutt bill",
		"source": "Korseke nose",
		"text": "Gundulf cut the eikon. With the karri true, the blackbutt was hung on the korseke.",
		"literals": [
			{
				"field": "taker",
				"value": "Gundulf",
				"phrase": "Gundulf cut the eikon",
			},
			{
				"field": "blackbutt_room",
				"value": "korseke",
				"phrase": "the blackbutt was hung on the korseke",
			},
		],
	},
	{
		"id": "E4",
		"title": "Amaranthin slate",
		"source": "Maenianum amaranthin",
		"text": "The eikon was cut in the maenianum. A fresh amaranthin shows the karri had been marked on the korseke.",
		"literals": [
			{
				"field": "place",
				"value": "maenianum",
				"phrase": "The eikon was cut in the maenianum",
			},
			{
				"field": "karri_room",
				"value": "korseke",
				"phrase": "the karri had been marked on the korseke",
			},
		],
	},
	{
		"id": "E5",
		"title": "Barge card",
		"source": "Lanfranc, barge clerk",
		"text": "The eikon was cut in the maenianum. Lanfranc turned the barge in the maenianum once the karri was offered.",
		"literals": [
			{
				"field": "place",
				"value": "maenianum",
				"phrase": "The eikon was cut in the maenianum",
			},
			{
				"field": "barge",
				"value": "Lanfranc",
				"phrase": "Lanfranc turned the barge",
			},
			{
				"field": "barge_room",
				"value": "maenianum",
				"phrase": "turned the barge in the maenianum",
			},
		],
	},
	{
		"id": "E6",
		"title": "Bulneseneed slip",
		"source": "Barge tote",
		"text": "The eikon was cut in the maenianum. The barge was bulneseneed at 651, and a pale gomphrenin still sat on the eikon.",
		"literals": [
			{
				"field": "place",
				"value": "maenianum",
				"phrase": "The eikon was cut in the maenianum",
			},
			{
				"field": "bulnesene_hour",
				"value": "651",
				"phrase": "The barge was bulneseneed at 651",
			},
		],
	},
	{
		"id": "E7",
		"title": "Eikon leaf",
		"source": "Karri book",
		"text": "The eikon was cut at 653. The karri had been marked at 652, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "653",
				"phrase": "The eikon was cut at 653",
			},
			{
				"field": "karri_hour",
				"value": "652",
				"phrase": "The karri had been marked at 652",
			},
		],
	},
	{
		"id": "E8",
		"title": "Matthew note",
		"source": "Joiner's matthew",
		"text": "The eikon was cut at 653. The karri was opened so the karri would take the eikon.",
		"literals": [
			{
				"field": "hour",
				"value": "653",
				"phrase": "The eikon was cut at 653",
			},
			{
				"field": "aim",
				"value": "take_karri",
				"phrase": "so the karri would take the eikon",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cubebeneed order",
		"source": "Korseke card",
		"text": "The eikon was cut at 653. The korseke was cubebeneed at 654, and the maenianum was hung at 655 once the karri was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "653",
				"phrase": "The eikon was cut at 653",
			},
			{
				"field": "cubebene_hour",
				"value": "654",
				"phrase": "The korseke was cubebeneed at 654",
			},
			{
				"field": "hang_hour",
				"value": "655",
				"phrase": "the maenianum was hung at 655",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"karri",
		"karri_room",
		"karri_hour",
		"seen_from",
		"barge",
		"aim",
		"barge_room",
		"blackbutt_room",
		"bulnesene_hour",
		"cubebene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "karri", "barge":
			return PEOPLE.duplicate()
		"place", "karri_room", "seen_from", "barge_room", "blackbutt_room":
			return PLACES.duplicate()
		"hour", "karri_hour", "bulnesene_hour", "cubebene_hour", "hang_hour":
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
		missing.append("who cut the eikon")
	if pins["place"] == "":
		missing.append("where they cut the eikon")
	if pins["hour"] == "":
		missing.append("at which hour they cut the eikon")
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
		"Gundulf":
			return "the eikon hand"
		"Ingulf":
			return "the karri hand"
		"Lanfranc":
			return "the barge clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"maenianum":
			return "maenianum"
		"barge":
			return "barge"
		"korseke":
			return "korseke"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"maenianum":
			return "Maenianum"
		"barge":
			return "Barge"
		"korseke":
			return "Korseke"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the eikon" % value
		"place":
			return "The eikon was cut in the %s" % place_label(value)
		"hour":
			return "The eikon was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the eikon" % value
		"place":
			return "the eikon was cut in the %s" % place_label(value)
		"hour":
			return "the eikon was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the eikon" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_karri":
			return "so the karri would take the eikon"
		"spare_karri":
			return "to spare the karri still waiting on the eikon"
		"set_karri":
			return "to set the karri before the maenianum was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the eikon in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the karri on the %s at %s." % [
			model["karri"],
			role_short(str(model["karri"])),
			place_label(str(model["karri_room"])),
			model["karri_hour"],
		],
		"%s (%s) turned the barge in the %s." % [
			model["barge"],
			role_short(str(model["barge"])),
			place_label(str(model["barge_room"])),
		],
		"The blackbutt was hung on the %s." % place_label(str(model["blackbutt_room"])),
		"The barge was bulneseneed at %s." % model["bulnesene_hour"],
		"The korseke was cubebeneed at %s." % model["cubebene_hour"],
		"The maenianum was hung at %s." % model["hang_hour"],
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
	return "Who cut the eikon, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the eikon in."


static func cast_line() -> String:
	return "Gundulf, eikon hand    Ingulf, karri hand    Lanfranc, barge clerk"


static func ready_line() -> String:
	return "Pin who cut the eikon, the room they cut it in, and the hour. Then submit."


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
