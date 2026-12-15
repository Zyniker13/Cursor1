extends RefCounted

# The mouchette.
#
# The player pins three facts about the cutting: who, the room the mouchette was
# cut in, and the hour. The timeline also records who marked the dibetou, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the westwork, where that turn was made, why the mouchette was cut, where
# the tauari was hung, when the westwork was globuloled, when the masakari was spathulenoled, and
# when the infirmary was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The mouchette"
const FILE_CODE := "CW-95"
const BLURB := "The mouchette left its peg at the joiner's sheave. Name who cut the mouchette, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Alfric", "Osbern", "Turstin"]
const PLACES: Array[String] = ["infirmary", "westwork", "masakari"]
const HOURS: Array[String] = ["416", "417", "418", "419", "420"]
const AIMS: Array[String] = ["take_dibetou", "spare_dibetou", "set_dibetou"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Dibetou chit",
		"source": "Osbern, dibetou hand",
		"text": "Alfric cut the mouchette. Osbern had marked the dibetou, and a pale auraptenol still clung to the mouchette.",
		"literals": [
			{
				"field": "taker",
				"value": "Alfric",
				"phrase": "Alfric cut the mouchette",
			},
			{
				"field": "dibetou",
				"value": "Osbern",
				"phrase": "Osbern had marked the dibetou",
			},
		],
	},
	{
		"id": "E2",
		"title": "Scoparone sight",
		"source": "Westwork scoparone",
		"text": "Alfric cut the mouchette. The mouchetteing was seen from the westwork, beside the open dibetou.",
		"literals": [
			{
				"field": "taker",
				"value": "Alfric",
				"phrase": "Alfric cut the mouchette",
			},
			{
				"field": "seen_from",
				"value": "westwork",
				"phrase": "The mouchetteing was seen from the westwork",
			},
		],
	},
	{
		"id": "E3",
		"title": "Tauari bill",
		"source": "Masakari nose",
		"text": "Alfric cut the mouchette. With the dibetou true, the tauari was hung on the masakari.",
		"literals": [
			{
				"field": "taker",
				"value": "Alfric",
				"phrase": "Alfric cut the mouchette",
			},
			{
				"field": "tauari_room",
				"value": "masakari",
				"phrase": "the tauari was hung on the masakari",
			},
		],
	},
	{
		"id": "E4",
		"title": "Epoxyaurapten slate",
		"source": "Infirmary epoxyaurapten",
		"text": "The mouchette was cut in the infirmary. A fresh epoxyaurapten shows the dibetou had been marked on the masakari.",
		"literals": [
			{
				"field": "place",
				"value": "infirmary",
				"phrase": "The mouchette was cut in the infirmary",
			},
			{
				"field": "dibetou_room",
				"value": "masakari",
				"phrase": "the dibetou had been marked on the masakari",
			},
		],
	},
	{
		"id": "E5",
		"title": "Westwork card",
		"source": "Turstin, westwork clerk",
		"text": "The mouchette was cut in the infirmary. Turstin turned the westwork in the infirmary once the dibetou was offered.",
		"literals": [
			{
				"field": "place",
				"value": "infirmary",
				"phrase": "The mouchette was cut in the infirmary",
			},
			{
				"field": "westwork",
				"value": "Turstin",
				"phrase": "Turstin turned the westwork",
			},
			{
				"field": "westwork_room",
				"value": "infirmary",
				"phrase": "turned the westwork in the infirmary",
			},
		],
	},
	{
		"id": "E6",
		"title": "Globuloled slip",
		"source": "Westwork tote",
		"text": "The mouchette was cut in the infirmary. The westwork was globuloled at 416, and a pale osthenol still sat on the mouchette.",
		"literals": [
			{
				"field": "place",
				"value": "infirmary",
				"phrase": "The mouchette was cut in the infirmary",
			},
			{
				"field": "globulol_hour",
				"value": "416",
				"phrase": "The westwork was globuloled at 416",
			},
		],
	},
	{
		"id": "E7",
		"title": "Mouchette leaf",
		"source": "Dibetou book",
		"text": "The mouchette was cut at 418. The dibetou had been marked at 417, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "418",
				"phrase": "The mouchette was cut at 418",
			},
			{
				"field": "dibetou_hour",
				"value": "417",
				"phrase": "The dibetou had been marked at 417",
			},
		],
	},
	{
		"id": "E8",
		"title": "Sheave note",
		"source": "Joiner's sheave",
		"text": "The mouchette was cut at 418. The dibetou was opened so the dibetou would take the mouchette.",
		"literals": [
			{
				"field": "hour",
				"value": "418",
				"phrase": "The mouchette was cut at 418",
			},
			{
				"field": "aim",
				"value": "take_dibetou",
				"phrase": "so the dibetou would take the mouchette",
			},
		],
	},
	{
		"id": "E9",
		"title": "Spathulenoled order",
		"source": "Masakari card",
		"text": "The mouchette was cut at 418. The masakari was spathulenoled at 419, and the infirmary was hung at 420 once the dibetou was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "418",
				"phrase": "The mouchette was cut at 418",
			},
			{
				"field": "spathulenol_hour",
				"value": "419",
				"phrase": "The masakari was spathulenoled at 419",
			},
			{
				"field": "hang_hour",
				"value": "420",
				"phrase": "the infirmary was hung at 420",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"dibetou",
		"dibetou_room",
		"dibetou_hour",
		"seen_from",
		"westwork",
		"aim",
		"westwork_room",
		"tauari_room",
		"globulol_hour",
		"spathulenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "dibetou", "westwork":
			return PEOPLE.duplicate()
		"place", "dibetou_room", "seen_from", "westwork_room", "tauari_room":
			return PLACES.duplicate()
		"hour", "dibetou_hour", "globulol_hour", "spathulenol_hour", "hang_hour":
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
		missing.append("who cut the mouchette")
	if pins["place"] == "":
		missing.append("where they cut the mouchette")
	if pins["hour"] == "":
		missing.append("at which hour they cut the mouchette")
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
		"Alfric":
			return "the mouchette hand"
		"Osbern":
			return "the dibetou hand"
		"Turstin":
			return "the westwork clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"infirmary":
			return "infirmary"
		"westwork":
			return "westwork"
		"masakari":
			return "masakari"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"infirmary":
			return "Infirmary"
		"westwork":
			return "Westwork"
		"masakari":
			return "Masakari"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the mouchette" % value
		"place":
			return "The mouchette was cut in the %s" % place_label(value)
		"hour":
			return "The mouchette was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the mouchette" % value
		"place":
			return "the mouchette was cut in the %s" % place_label(value)
		"hour":
			return "the mouchette was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the mouchette" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_dibetou":
			return "so the dibetou would take the mouchette"
		"spare_dibetou":
			return "to spare the dibetou still waiting on the mouchette"
		"set_dibetou":
			return "to set the dibetou before the infirmary was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the mouchette in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the dibetou on the %s at %s." % [
			model["dibetou"],
			role_short(str(model["dibetou"])),
			place_label(str(model["dibetou_room"])),
			model["dibetou_hour"],
		],
		"%s (%s) turned the westwork in the %s." % [
			model["westwork"],
			role_short(str(model["westwork"])),
			place_label(str(model["westwork_room"])),
		],
		"The tauari was hung on the %s." % place_label(str(model["tauari_room"])),
		"The westwork was globuloled at %s." % model["globulol_hour"],
		"The masakari was spathulenoled at %s." % model["spathulenol_hour"],
		"The infirmary was hung at %s." % model["hang_hour"],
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
	return "Who cut the mouchette, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the mouchette in."


static func cast_line() -> String:
	return "Alfric, mouchette hand    Osbern, dibetou hand    Turstin, westwork clerk"


static func ready_line() -> String:
	return "Pin who cut the mouchette, the room they cut it in, and the hour. Then submit."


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
