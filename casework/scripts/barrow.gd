extends RefCounted

# The barrow.
#
# The player pins three facts about the cutting: who, the room the barrow was
# cut in, and the hour. The timeline also records who marked the lignumvitae, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the berm, where that turn was made, why the barrow was cut, where
# the amboyna was hung, when the berm was parthenolideed, when the jo was costunolideed, and
# when the catacomb was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The barrow"
const FILE_CODE := "CW-168"
const BLURB := "The barrow left its peg at the joiner's rounding. Name who cut the barrow, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Egbryht", "Egelbert", "Egelwin"]
const PLACES: Array[String] = ["catacomb", "berm", "jo"]
const HOURS: Array[String] = ["781", "782", "783", "784", "785"]
const AIMS: Array[String] = ["take_lignumvitae", "spare_lignumvitae", "set_lignumvitae"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Lignumvitae chit",
		"source": "Egelbert, lignumvitae hand",
		"text": "Egbryht cut the barrow. Egelbert had marked the lignumvitae, and a pale sclerotiorin still clung to the barrow.",
		"literals": [
			{
				"field": "taker",
				"value": "Egbryht",
				"phrase": "Egbryht cut the barrow",
			},
			{
				"field": "lignumvitae",
				"value": "Egelbert",
				"phrase": "Egelbert had marked the lignumvitae",
			},
		],
	},
	{
		"id": "E2",
		"title": "Citrinin sight",
		"source": "Berm citrinin",
		"text": "Egbryht cut the barrow. The barrowing was seen from the berm, beside the open lignumvitae.",
		"literals": [
			{
				"field": "taker",
				"value": "Egbryht",
				"phrase": "Egbryht cut the barrow",
			},
			{
				"field": "seen_from",
				"value": "berm",
				"phrase": "The barrowing was seen from the berm",
			},
		],
	},
	{
		"id": "E3",
		"title": "Amboyna bill",
		"source": "Jo nose",
		"text": "Egbryht cut the barrow. With the lignumvitae true, the amboyna was hung on the jo.",
		"literals": [
			{
				"field": "taker",
				"value": "Egbryht",
				"phrase": "Egbryht cut the barrow",
			},
			{
				"field": "amboyna_room",
				"value": "jo",
				"phrase": "the amboyna was hung on the jo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Ankaflavin slate",
		"source": "Catacomb ankaflavin",
		"text": "The barrow was cut in the catacomb. A fresh ankaflavin shows the lignumvitae had been marked on the jo.",
		"literals": [
			{
				"field": "place",
				"value": "catacomb",
				"phrase": "The barrow was cut in the catacomb",
			},
			{
				"field": "lignumvitae_room",
				"value": "jo",
				"phrase": "the lignumvitae had been marked on the jo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Berm card",
		"source": "Egelwin, berm clerk",
		"text": "The barrow was cut in the catacomb. Egelwin turned the berm in the catacomb once the lignumvitae was offered.",
		"literals": [
			{
				"field": "place",
				"value": "catacomb",
				"phrase": "The barrow was cut in the catacomb",
			},
			{
				"field": "berm",
				"value": "Egelwin",
				"phrase": "Egelwin turned the berm",
			},
			{
				"field": "berm_room",
				"value": "catacomb",
				"phrase": "turned the berm in the catacomb",
			},
		],
	},
	{
		"id": "E6",
		"title": "Parthenolideed slip",
		"source": "Berm tote",
		"text": "The barrow was cut in the catacomb. The berm was parthenolideed at 781, and a pale rubropunctatin still sat on the barrow.",
		"literals": [
			{
				"field": "place",
				"value": "catacomb",
				"phrase": "The barrow was cut in the catacomb",
			},
			{
				"field": "parthenolide_hour",
				"value": "781",
				"phrase": "The berm was parthenolideed at 781",
			},
		],
	},
	{
		"id": "E7",
		"title": "Barrow leaf",
		"source": "Lignumvitae book",
		"text": "The barrow was cut at 783. The lignumvitae had been marked at 782, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "783",
				"phrase": "The barrow was cut at 783",
			},
			{
				"field": "lignumvitae_hour",
				"value": "782",
				"phrase": "The lignumvitae had been marked at 782",
			},
		],
	},
	{
		"id": "E8",
		"title": "Rounding note",
		"source": "Joiner's rounding",
		"text": "The barrow was cut at 783. The lignumvitae was opened so the lignumvitae would take the barrow.",
		"literals": [
			{
				"field": "hour",
				"value": "783",
				"phrase": "The barrow was cut at 783",
			},
			{
				"field": "aim",
				"value": "take_lignumvitae",
				"phrase": "so the lignumvitae would take the barrow",
			},
		],
	},
	{
		"id": "E9",
		"title": "Costunolideed order",
		"source": "Jo card",
		"text": "The barrow was cut at 783. The jo was costunolideed at 784, and the catacomb was hung at 785 once the lignumvitae was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "783",
				"phrase": "The barrow was cut at 783",
			},
			{
				"field": "costunolide_hour",
				"value": "784",
				"phrase": "The jo was costunolideed at 784",
			},
			{
				"field": "hang_hour",
				"value": "785",
				"phrase": "the catacomb was hung at 785",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"lignumvitae",
		"lignumvitae_room",
		"lignumvitae_hour",
		"seen_from",
		"berm",
		"aim",
		"berm_room",
		"amboyna_room",
		"parthenolide_hour",
		"costunolide_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "lignumvitae", "berm":
			return PEOPLE.duplicate()
		"place", "lignumvitae_room", "seen_from", "berm_room", "amboyna_room":
			return PLACES.duplicate()
		"hour", "lignumvitae_hour", "parthenolide_hour", "costunolide_hour", "hang_hour":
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
		missing.append("who cut the barrow")
	if pins["place"] == "":
		missing.append("where they cut the barrow")
	if pins["hour"] == "":
		missing.append("at which hour they cut the barrow")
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
		"Egbryht":
			return "the barrow hand"
		"Egelbert":
			return "the lignumvitae hand"
		"Egelwin":
			return "the berm clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"catacomb":
			return "catacomb"
		"berm":
			return "berm"
		"jo":
			return "jo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"catacomb":
			return "Catacomb"
		"berm":
			return "Berm"
		"jo":
			return "Jo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the barrow" % value
		"place":
			return "The barrow was cut in the %s" % place_label(value)
		"hour":
			return "The barrow was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the barrow" % value
		"place":
			return "the barrow was cut in the %s" % place_label(value)
		"hour":
			return "the barrow was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the barrow" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_lignumvitae":
			return "so the lignumvitae would take the barrow"
		"spare_lignumvitae":
			return "to spare the lignumvitae still waiting on the barrow"
		"set_lignumvitae":
			return "to set the lignumvitae before the catacomb was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the barrow in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the lignumvitae on the %s at %s." % [
			model["lignumvitae"],
			role_short(str(model["lignumvitae"])),
			place_label(str(model["lignumvitae_room"])),
			model["lignumvitae_hour"],
		],
		"%s (%s) turned the berm in the %s." % [
			model["berm"],
			role_short(str(model["berm"])),
			place_label(str(model["berm_room"])),
		],
		"The amboyna was hung on the %s." % place_label(str(model["amboyna_room"])),
		"The berm was parthenolideed at %s." % model["parthenolide_hour"],
		"The jo was costunolideed at %s." % model["costunolide_hour"],
		"The catacomb was hung at %s." % model["hang_hour"],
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
	return "Who cut the barrow, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the barrow in."


static func cast_line() -> String:
	return "Egbryht, barrow hand    Egelbert, lignumvitae hand    Egelwin, berm clerk"


static func ready_line() -> String:
	return "Pin who cut the barrow, the room they cut it in, and the hour. Then submit."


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
