extends RefCounted

# The hieron.
#
# The player pins three facts about the cutting: who, the room the hieron was
# cut in, and the hour. The timeline also records who marked the bulletwood, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the intrados, where that turn was made, why the hieron was cut, where
# the mora was hung, when the intrados was bazzaneneed, when the kusarigama was trichodieneed, and
# when the camera was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The hieron"
const FILE_CODE := "CW-153"
const BLURB := "The hieron left its peg at the joiner's baggywrinkle. Name who cut the hieron, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Aelfgifu", "Aelfhun", "Aelfheah"]
const PLACES: Array[String] = ["camera", "intrados", "kusarigama"]
const HOURS: Array[String] = ["706", "707", "708", "709", "710"]
const AIMS: Array[String] = ["take_bulletwood", "spare_bulletwood", "set_bulletwood"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Bulletwood chit",
		"source": "Aelfhun, bulletwood hand",
		"text": "Aelfgifu cut the hieron. Aelfhun had marked the bulletwood, and a pale averythrin still clung to the hieron.",
		"literals": [
			{
				"field": "taker",
				"value": "Aelfgifu",
				"phrase": "Aelfgifu cut the hieron",
			},
			{
				"field": "bulletwood",
				"value": "Aelfhun",
				"phrase": "Aelfhun had marked the bulletwood",
			},
		],
	},
	{
		"id": "E2",
		"title": "Asperthecin sight",
		"source": "Intrados asperthecin",
		"text": "Aelfgifu cut the hieron. The hieroning was seen from the intrados, beside the open bulletwood.",
		"literals": [
			{
				"field": "taker",
				"value": "Aelfgifu",
				"phrase": "Aelfgifu cut the hieron",
			},
			{
				"field": "seen_from",
				"value": "intrados",
				"phrase": "The hieroning was seen from the intrados",
			},
		],
	},
	{
		"id": "E3",
		"title": "Mora bill",
		"source": "Kusarigama nose",
		"text": "Aelfgifu cut the hieron. With the bulletwood true, the mora was hung on the kusarigama.",
		"literals": [
			{
				"field": "taker",
				"value": "Aelfgifu",
				"phrase": "Aelfgifu cut the hieron",
			},
			{
				"field": "mora_room",
				"value": "kusarigama",
				"phrase": "the mora was hung on the kusarigama",
			},
		],
	},
	{
		"id": "E4",
		"title": "Flavoglaucin slate",
		"source": "Camera flavoglaucin",
		"text": "The hieron was cut in the camera. A fresh flavoglaucin shows the bulletwood had been marked on the kusarigama.",
		"literals": [
			{
				"field": "place",
				"value": "camera",
				"phrase": "The hieron was cut in the camera",
			},
			{
				"field": "bulletwood_room",
				"value": "kusarigama",
				"phrase": "the bulletwood had been marked on the kusarigama",
			},
		],
	},
	{
		"id": "E5",
		"title": "Intrados card",
		"source": "Aelfheah, intrados clerk",
		"text": "The hieron was cut in the camera. Aelfheah turned the intrados in the camera once the bulletwood was offered.",
		"literals": [
			{
				"field": "place",
				"value": "camera",
				"phrase": "The hieron was cut in the camera",
			},
			{
				"field": "intrados",
				"value": "Aelfheah",
				"phrase": "Aelfheah turned the intrados",
			},
			{
				"field": "intrados_room",
				"value": "camera",
				"phrase": "turned the intrados in the camera",
			},
		],
	},
	{
		"id": "E6",
		"title": "Bazzaneneed slip",
		"source": "Intrados tote",
		"text": "The hieron was cut in the camera. The intrados was bazzaneneed at 706, and a pale auroglaucin still sat on the hieron.",
		"literals": [
			{
				"field": "place",
				"value": "camera",
				"phrase": "The hieron was cut in the camera",
			},
			{
				"field": "bazzanene_hour",
				"value": "706",
				"phrase": "The intrados was bazzaneneed at 706",
			},
		],
	},
	{
		"id": "E7",
		"title": "Hieron leaf",
		"source": "Bulletwood book",
		"text": "The hieron was cut at 708. The bulletwood had been marked at 707, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "708",
				"phrase": "The hieron was cut at 708",
			},
			{
				"field": "bulletwood_hour",
				"value": "707",
				"phrase": "The bulletwood had been marked at 707",
			},
		],
	},
	{
		"id": "E8",
		"title": "Baggywrinkle note",
		"source": "Joiner's baggywrinkle",
		"text": "The hieron was cut at 708. The bulletwood was opened so the bulletwood would take the hieron.",
		"literals": [
			{
				"field": "hour",
				"value": "708",
				"phrase": "The hieron was cut at 708",
			},
			{
				"field": "aim",
				"value": "take_bulletwood",
				"phrase": "so the bulletwood would take the hieron",
			},
		],
	},
	{
		"id": "E9",
		"title": "Trichodieneed order",
		"source": "Kusarigama card",
		"text": "The hieron was cut at 708. The kusarigama was trichodieneed at 709, and the camera was hung at 710 once the bulletwood was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "708",
				"phrase": "The hieron was cut at 708",
			},
			{
				"field": "trichodiene_hour",
				"value": "709",
				"phrase": "The kusarigama was trichodieneed at 709",
			},
			{
				"field": "hang_hour",
				"value": "710",
				"phrase": "the camera was hung at 710",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"bulletwood",
		"bulletwood_room",
		"bulletwood_hour",
		"seen_from",
		"intrados",
		"aim",
		"intrados_room",
		"mora_room",
		"bazzanene_hour",
		"trichodiene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "bulletwood", "intrados":
			return PEOPLE.duplicate()
		"place", "bulletwood_room", "seen_from", "intrados_room", "mora_room":
			return PLACES.duplicate()
		"hour", "bulletwood_hour", "bazzanene_hour", "trichodiene_hour", "hang_hour":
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
		missing.append("who cut the hieron")
	if pins["place"] == "":
		missing.append("where they cut the hieron")
	if pins["hour"] == "":
		missing.append("at which hour they cut the hieron")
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
		"Aelfgifu":
			return "the hieron hand"
		"Aelfhun":
			return "the bulletwood hand"
		"Aelfheah":
			return "the intrados clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"camera":
			return "camera"
		"intrados":
			return "intrados"
		"kusarigama":
			return "kusarigama"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"camera":
			return "Camera"
		"intrados":
			return "Intrados"
		"kusarigama":
			return "Kusarigama"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the hieron" % value
		"place":
			return "The hieron was cut in the %s" % place_label(value)
		"hour":
			return "The hieron was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the hieron" % value
		"place":
			return "the hieron was cut in the %s" % place_label(value)
		"hour":
			return "the hieron was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the hieron" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_bulletwood":
			return "so the bulletwood would take the hieron"
		"spare_bulletwood":
			return "to spare the bulletwood still waiting on the hieron"
		"set_bulletwood":
			return "to set the bulletwood before the camera was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the hieron in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the bulletwood on the %s at %s." % [
			model["bulletwood"],
			role_short(str(model["bulletwood"])),
			place_label(str(model["bulletwood_room"])),
			model["bulletwood_hour"],
		],
		"%s (%s) turned the intrados in the %s." % [
			model["intrados"],
			role_short(str(model["intrados"])),
			place_label(str(model["intrados_room"])),
		],
		"The mora was hung on the %s." % place_label(str(model["mora_room"])),
		"The intrados was bazzaneneed at %s." % model["bazzanene_hour"],
		"The kusarigama was trichodieneed at %s." % model["trichodiene_hour"],
		"The camera was hung at %s." % model["hang_hour"],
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
	return "Who cut the hieron, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the hieron in."


static func cast_line() -> String:
	return "Aelfgifu, hieron hand    Aelfhun, bulletwood hand    Aelfheah, intrados clerk"


static func ready_line() -> String:
	return "Pin who cut the hieron, the room they cut it in, and the hour. Then submit."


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
