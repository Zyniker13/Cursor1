extends RefCounted

# The rosette.
#
# The player pins three facts about the cutting: who, the room the rosette was
# cut in, and the hour. The timeline also records who marked the mansonia, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the parclose, where that turn was made, why the rosette was cut, where
# the goncalo was hung, when the parclose was propolised, when the sokomaru was safroleed, and
# when the garderobe was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The rosette"
const FILE_CODE := "CW-79"
const BLURB := "The rosette left its peg at the joiner's stopple. Name who cut the rosette, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Gervase", "Rohese", "Miles"]
const PLACES: Array[String] = ["garderobe", "parclose", "sokomaru"]
const HOURS: Array[String] = ["336", "337", "338", "339", "340"]
const AIMS: Array[String] = ["take_mansonia", "spare_mansonia", "set_mansonia"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Mansonia chit",
		"source": "Rohese, mansonia hand",
		"text": "Gervase cut the rosette. Rohese had marked the mansonia, and a pale sophoricoside still clung to the rosette.",
		"literals": [
			{
				"field": "taker",
				"value": "Gervase",
				"phrase": "Gervase cut the rosette",
			},
			{
				"field": "mansonia",
				"value": "Rohese",
				"phrase": "Rohese had marked the mansonia",
			},
		],
	},
	{
		"id": "E2",
		"title": "Mirificin sight",
		"source": "Parclose mirificin",
		"text": "Gervase cut the rosette. The rosetting was seen from the parclose, beside the open mansonia.",
		"literals": [
			{
				"field": "taker",
				"value": "Gervase",
				"phrase": "Gervase cut the rosette",
			},
			{
				"field": "seen_from",
				"value": "parclose",
				"phrase": "The rosetting was seen from the parclose",
			},
		],
	},
	{
		"id": "E3",
		"title": "Goncalo bill",
		"source": "Sokomaru nose",
		"text": "Gervase cut the rosette. With the mansonia true, the goncalo was hung on the sokomaru.",
		"literals": [
			{
				"field": "taker",
				"value": "Gervase",
				"phrase": "Gervase cut the rosette",
			},
			{
				"field": "goncalo_room",
				"value": "sokomaru",
				"phrase": "the goncalo was hung on the sokomaru",
			},
		],
	},
	{
		"id": "E4",
		"title": "Kievitone slate",
		"source": "Garderobe kievitone",
		"text": "The rosette was cut in the garderobe. A fresh kievitone shows the mansonia had been marked on the sokomaru.",
		"literals": [
			{
				"field": "place",
				"value": "garderobe",
				"phrase": "The rosette was cut in the garderobe",
			},
			{
				"field": "mansonia_room",
				"value": "sokomaru",
				"phrase": "the mansonia had been marked on the sokomaru",
			},
		],
	},
	{
		"id": "E5",
		"title": "Parclose card",
		"source": "Miles, parclose clerk",
		"text": "The rosette was cut in the garderobe. Miles turned the parclose in the garderobe once the mansonia was offered.",
		"literals": [
			{
				"field": "place",
				"value": "garderobe",
				"phrase": "The rosette was cut in the garderobe",
			},
			{
				"field": "parclose",
				"value": "Miles",
				"phrase": "Miles turned the parclose",
			},
			{
				"field": "parclose_room",
				"value": "garderobe",
				"phrase": "turned the parclose in the garderobe",
			},
		],
	},
	{
		"id": "E6",
		"title": "Propolised slip",
		"source": "Parclose tote",
		"text": "The rosette was cut in the garderobe. The parclose was propolised at 336, and a pale kwakhurin still sat on the rosette.",
		"literals": [
			{
				"field": "place",
				"value": "garderobe",
				"phrase": "The rosette was cut in the garderobe",
			},
			{
				"field": "propolis_hour",
				"value": "336",
				"phrase": "The parclose was propolised at 336",
			},
		],
	},
	{
		"id": "E7",
		"title": "Rosette leaf",
		"source": "Mansonia book",
		"text": "The rosette was cut at 338. The mansonia had been marked at 337, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "338",
				"phrase": "The rosette was cut at 338",
			},
			{
				"field": "mansonia_hour",
				"value": "337",
				"phrase": "The mansonia had been marked at 337",
			},
		],
	},
	{
		"id": "E8",
		"title": "Stopple note",
		"source": "Joiner's stopple",
		"text": "The rosette was cut at 338. The mansonia was opened so the mansonia would take the rosette.",
		"literals": [
			{
				"field": "hour",
				"value": "338",
				"phrase": "The rosette was cut at 338",
			},
			{
				"field": "aim",
				"value": "take_mansonia",
				"phrase": "so the mansonia would take the rosette",
			},
		],
	},
	{
		"id": "E9",
		"title": "Safroleed order",
		"source": "Sokomaru card",
		"text": "The rosette was cut at 338. The sokomaru was safroleed at 339, and the garderobe was hung at 340 once the mansonia was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "338",
				"phrase": "The rosette was cut at 338",
			},
			{
				"field": "safrole_hour",
				"value": "339",
				"phrase": "The sokomaru was safroleed at 339",
			},
			{
				"field": "hang_hour",
				"value": "340",
				"phrase": "the garderobe was hung at 340",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"mansonia",
		"mansonia_room",
		"mansonia_hour",
		"seen_from",
		"parclose",
		"aim",
		"parclose_room",
		"goncalo_room",
		"propolis_hour",
		"safrole_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "mansonia", "parclose":
			return PEOPLE.duplicate()
		"place", "mansonia_room", "seen_from", "parclose_room", "goncalo_room":
			return PLACES.duplicate()
		"hour", "mansonia_hour", "propolis_hour", "safrole_hour", "hang_hour":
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
		missing.append("who cut the rosette")
	if pins["place"] == "":
		missing.append("where they cut the rosette")
	if pins["hour"] == "":
		missing.append("at which hour they cut the rosette")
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
		"Gervase":
			return "the rosette hand"
		"Rohese":
			return "the mansonia hand"
		"Miles":
			return "the parclose clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"garderobe":
			return "garderobe"
		"parclose":
			return "parclose"
		"sokomaru":
			return "sokomaru"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"garderobe":
			return "Garderobe"
		"parclose":
			return "Parclose"
		"sokomaru":
			return "Sokomaru"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the rosette" % value
		"place":
			return "The rosette was cut in the %s" % place_label(value)
		"hour":
			return "The rosette was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the rosette" % value
		"place":
			return "the rosette was cut in the %s" % place_label(value)
		"hour":
			return "the rosette was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the rosette" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_mansonia":
			return "so the mansonia would take the rosette"
		"spare_mansonia":
			return "to spare the mansonia still waiting on the rosette"
		"set_mansonia":
			return "to set the mansonia before the garderobe was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the rosette in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the mansonia on the %s at %s." % [
			model["mansonia"],
			role_short(str(model["mansonia"])),
			place_label(str(model["mansonia_room"])),
			model["mansonia_hour"],
		],
		"%s (%s) turned the parclose in the %s." % [
			model["parclose"],
			role_short(str(model["parclose"])),
			place_label(str(model["parclose_room"])),
		],
		"The goncalo was hung on the %s." % place_label(str(model["goncalo_room"])),
		"The parclose was propolised at %s." % model["propolis_hour"],
		"The sokomaru was safroleed at %s." % model["safrole_hour"],
		"The garderobe was hung at %s." % model["hang_hour"],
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
	return "Who cut the rosette, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the rosette in."


static func cast_line() -> String:
	return "Gervase, rosette hand    Rohese, mansonia hand    Miles, parclose clerk"


static func ready_line() -> String:
	return "Pin who cut the rosette, the room they cut it in, and the hour. Then submit."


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
