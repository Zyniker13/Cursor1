extends RefCounted

# The aegicrane.
#
# The player pins three facts about the cutting: who, the room the aegicrane was
# cut in, and the hour. The timeline also records who marked the cabreuva, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the tabernacle, where that turn was made, why the aegicrane was cut, where
# the gedu was hung, when the tabernacle was xanthorrhizoled, when the tanbo was myristicined, and
# when the dortoir was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The aegicrane"
const FILE_CODE := "CW-117"
const BLURB := "The aegicrane left its peg at the joiner's racking. Name who cut the aegicrane, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Wymond", "Anschetil", "Engelram"]
const PLACES: Array[String] = ["dortoir", "tabernacle", "tanbo"]
const HOURS: Array[String] = ["526", "527", "528", "529", "530"]
const AIMS: Array[String] = ["take_cabreuva", "spare_cabreuva", "set_cabreuva"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Cabreuva chit",
		"source": "Anschetil, cabreuva hand",
		"text": "Wymond cut the aegicrane. Anschetil had marked the cabreuva, and a pale laricitrin still clung to the aegicrane.",
		"literals": [
			{
				"field": "taker",
				"value": "Wymond",
				"phrase": "Wymond cut the aegicrane",
			},
			{
				"field": "cabreuva",
				"value": "Anschetil",
				"phrase": "Anschetil had marked the cabreuva",
			},
		],
	},
	{
		"id": "E2",
		"title": "Tricin sight",
		"source": "Tabernacle tricin",
		"text": "Wymond cut the aegicrane. The aegicraneing was seen from the tabernacle, beside the open cabreuva.",
		"literals": [
			{
				"field": "taker",
				"value": "Wymond",
				"phrase": "Wymond cut the aegicrane",
			},
			{
				"field": "seen_from",
				"value": "tabernacle",
				"phrase": "The aegicraneing was seen from the tabernacle",
			},
		],
	},
	{
		"id": "E3",
		"title": "Gedu bill",
		"source": "Tanbo nose",
		"text": "Wymond cut the aegicrane. With the cabreuva true, the gedu was hung on the tanbo.",
		"literals": [
			{
				"field": "taker",
				"value": "Wymond",
				"phrase": "Wymond cut the aegicrane",
			},
			{
				"field": "gedu_room",
				"value": "tanbo",
				"phrase": "the gedu was hung on the tanbo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Rhamnocitrin slate",
		"source": "Dortoir rhamnocitrin",
		"text": "The aegicrane was cut in the dortoir. A fresh rhamnocitrin shows the cabreuva had been marked on the tanbo.",
		"literals": [
			{
				"field": "place",
				"value": "dortoir",
				"phrase": "The aegicrane was cut in the dortoir",
			},
			{
				"field": "cabreuva_room",
				"value": "tanbo",
				"phrase": "the cabreuva had been marked on the tanbo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Tabernacle card",
		"source": "Engelram, tabernacle clerk",
		"text": "The aegicrane was cut in the dortoir. Engelram turned the tabernacle in the dortoir once the cabreuva was offered.",
		"literals": [
			{
				"field": "place",
				"value": "dortoir",
				"phrase": "The aegicrane was cut in the dortoir",
			},
			{
				"field": "tabernacle",
				"value": "Engelram",
				"phrase": "Engelram turned the tabernacle",
			},
			{
				"field": "tabernacle_room",
				"value": "dortoir",
				"phrase": "turned the tabernacle in the dortoir",
			},
		],
	},
	{
		"id": "E6",
		"title": "Xanthorrhizoled slip",
		"source": "Tabernacle tote",
		"text": "The aegicrane was cut in the dortoir. The tabernacle was xanthorrhizoled at 526, and a pale syringetin still sat on the aegicrane.",
		"literals": [
			{
				"field": "place",
				"value": "dortoir",
				"phrase": "The aegicrane was cut in the dortoir",
			},
			{
				"field": "xanthorrhizol_hour",
				"value": "526",
				"phrase": "The tabernacle was xanthorrhizoled at 526",
			},
		],
	},
	{
		"id": "E7",
		"title": "Aegicrane leaf",
		"source": "Cabreuva book",
		"text": "The aegicrane was cut at 528. The cabreuva had been marked at 527, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "528",
				"phrase": "The aegicrane was cut at 528",
			},
			{
				"field": "cabreuva_hour",
				"value": "527",
				"phrase": "The cabreuva had been marked at 527",
			},
		],
	},
	{
		"id": "E8",
		"title": "Racking note",
		"source": "Joiner's racking",
		"text": "The aegicrane was cut at 528. The cabreuva was opened so the cabreuva would take the aegicrane.",
		"literals": [
			{
				"field": "hour",
				"value": "528",
				"phrase": "The aegicrane was cut at 528",
			},
			{
				"field": "aim",
				"value": "take_cabreuva",
				"phrase": "so the cabreuva would take the aegicrane",
			},
		],
	},
	{
		"id": "E9",
		"title": "Myristicined order",
		"source": "Tanbo card",
		"text": "The aegicrane was cut at 528. The tanbo was myristicined at 529, and the dortoir was hung at 530 once the cabreuva was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "528",
				"phrase": "The aegicrane was cut at 528",
			},
			{
				"field": "myristicin_hour",
				"value": "529",
				"phrase": "The tanbo was myristicined at 529",
			},
			{
				"field": "hang_hour",
				"value": "530",
				"phrase": "the dortoir was hung at 530",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"cabreuva",
		"cabreuva_room",
		"cabreuva_hour",
		"seen_from",
		"tabernacle",
		"aim",
		"tabernacle_room",
		"gedu_room",
		"xanthorrhizol_hour",
		"myristicin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "cabreuva", "tabernacle":
			return PEOPLE.duplicate()
		"place", "cabreuva_room", "seen_from", "tabernacle_room", "gedu_room":
			return PLACES.duplicate()
		"hour", "cabreuva_hour", "xanthorrhizol_hour", "myristicin_hour", "hang_hour":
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
		missing.append("who cut the aegicrane")
	if pins["place"] == "":
		missing.append("where they cut the aegicrane")
	if pins["hour"] == "":
		missing.append("at which hour they cut the aegicrane")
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
		"Wymond":
			return "the aegicrane hand"
		"Anschetil":
			return "the cabreuva hand"
		"Engelram":
			return "the tabernacle clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"dortoir":
			return "dortoir"
		"tabernacle":
			return "tabernacle"
		"tanbo":
			return "tanbo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"dortoir":
			return "Dortoir"
		"tabernacle":
			return "Tabernacle"
		"tanbo":
			return "Tanbo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the aegicrane" % value
		"place":
			return "The aegicrane was cut in the %s" % place_label(value)
		"hour":
			return "The aegicrane was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the aegicrane" % value
		"place":
			return "the aegicrane was cut in the %s" % place_label(value)
		"hour":
			return "the aegicrane was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the aegicrane" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_cabreuva":
			return "so the cabreuva would take the aegicrane"
		"spare_cabreuva":
			return "to spare the cabreuva still waiting on the aegicrane"
		"set_cabreuva":
			return "to set the cabreuva before the dortoir was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the aegicrane in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the cabreuva on the %s at %s." % [
			model["cabreuva"],
			role_short(str(model["cabreuva"])),
			place_label(str(model["cabreuva_room"])),
			model["cabreuva_hour"],
		],
		"%s (%s) turned the tabernacle in the %s." % [
			model["tabernacle"],
			role_short(str(model["tabernacle"])),
			place_label(str(model["tabernacle_room"])),
		],
		"The gedu was hung on the %s." % place_label(str(model["gedu_room"])),
		"The tabernacle was xanthorrhizoled at %s." % model["xanthorrhizol_hour"],
		"The tanbo was myristicined at %s." % model["myristicin_hour"],
		"The dortoir was hung at %s." % model["hang_hour"],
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
	return "Who cut the aegicrane, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the aegicrane in."


static func cast_line() -> String:
	return "Wymond, aegicrane hand    Anschetil, cabreuva hand    Engelram, tabernacle clerk"


static func ready_line() -> String:
	return "Pin who cut the aegicrane, the room they cut it in, and the hour. Then submit."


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
