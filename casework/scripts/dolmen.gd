extends RefCounted

# The dolmen.
#
# The player pins three facts about the cutting: who, the room the dolmen was
# cut in, and the hour. The timeline also records who marked the monkeypod, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the hoarding, where that turn was made, why the dolmen was cut, where
# the beefwood was hung, when the hoarding was capsidioled, when the kyoketsu was rishitined, and
# when the charnel was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The dolmen"
const FILE_CODE := "CW-165"
const BLURB := "The dolmen left its peg at the joiner's plaiting. Name who cut the dolmen, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Sigeberht", "Saebert", "Saeward"]
const PLACES: Array[String] = ["charnel", "hoarding", "kyoketsu"]
const HOURS: Array[String] = ["766", "767", "768", "769", "770"]
const AIMS: Array[String] = ["take_monkeypod", "spare_monkeypod", "set_monkeypod"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Monkeypod chit",
		"source": "Saebert, monkeypod hand",
		"text": "Sigeberht cut the dolmen. Saebert had marked the monkeypod, and a pale nectriafurone still clung to the dolmen.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigeberht",
				"phrase": "Sigeberht cut the dolmen",
			},
			{
				"field": "monkeypod",
				"value": "Saebert",
				"phrase": "Saebert had marked the monkeypod",
			},
		],
	},
	{
		"id": "E2",
		"title": "Norjavanicin sight",
		"source": "Hoarding norjavanicin",
		"text": "Sigeberht cut the dolmen. The dolmening was seen from the hoarding, beside the open monkeypod.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigeberht",
				"phrase": "Sigeberht cut the dolmen",
			},
			{
				"field": "seen_from",
				"value": "hoarding",
				"phrase": "The dolmening was seen from the hoarding",
			},
		],
	},
	{
		"id": "E3",
		"title": "Beefwood bill",
		"source": "Kyoketsu nose",
		"text": "Sigeberht cut the dolmen. With the monkeypod true, the beefwood was hung on the kyoketsu.",
		"literals": [
			{
				"field": "taker",
				"value": "Sigeberht",
				"phrase": "Sigeberht cut the dolmen",
			},
			{
				"field": "beefwood_room",
				"value": "kyoketsu",
				"phrase": "the beefwood was hung on the kyoketsu",
			},
		],
	},
	{
		"id": "E4",
		"title": "Fusarubin slate",
		"source": "Charnel fusarubin",
		"text": "The dolmen was cut in the charnel. A fresh fusarubin shows the monkeypod had been marked on the kyoketsu.",
		"literals": [
			{
				"field": "place",
				"value": "charnel",
				"phrase": "The dolmen was cut in the charnel",
			},
			{
				"field": "monkeypod_room",
				"value": "kyoketsu",
				"phrase": "the monkeypod had been marked on the kyoketsu",
			},
		],
	},
	{
		"id": "E5",
		"title": "Hoarding card",
		"source": "Saeward, hoarding clerk",
		"text": "The dolmen was cut in the charnel. Saeward turned the hoarding in the charnel once the monkeypod was offered.",
		"literals": [
			{
				"field": "place",
				"value": "charnel",
				"phrase": "The dolmen was cut in the charnel",
			},
			{
				"field": "hoarding",
				"value": "Saeward",
				"phrase": "Saeward turned the hoarding",
			},
			{
				"field": "hoarding_room",
				"value": "charnel",
				"phrase": "turned the hoarding in the charnel",
			},
		],
	},
	{
		"id": "E6",
		"title": "Capsidioled slip",
		"source": "Hoarding tote",
		"text": "The dolmen was cut in the charnel. The hoarding was capsidioled at 766, and a pale solaniol still sat on the dolmen.",
		"literals": [
			{
				"field": "place",
				"value": "charnel",
				"phrase": "The dolmen was cut in the charnel",
			},
			{
				"field": "capsidiol_hour",
				"value": "766",
				"phrase": "The hoarding was capsidioled at 766",
			},
		],
	},
	{
		"id": "E7",
		"title": "Dolmen leaf",
		"source": "Monkeypod book",
		"text": "The dolmen was cut at 768. The monkeypod had been marked at 767, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "768",
				"phrase": "The dolmen was cut at 768",
			},
			{
				"field": "monkeypod_hour",
				"value": "767",
				"phrase": "The monkeypod had been marked at 767",
			},
		],
	},
	{
		"id": "E8",
		"title": "Plaiting note",
		"source": "Joiner's plaiting",
		"text": "The dolmen was cut at 768. The monkeypod was opened so the monkeypod would take the dolmen.",
		"literals": [
			{
				"field": "hour",
				"value": "768",
				"phrase": "The dolmen was cut at 768",
			},
			{
				"field": "aim",
				"value": "take_monkeypod",
				"phrase": "so the monkeypod would take the dolmen",
			},
		],
	},
	{
		"id": "E9",
		"title": "Rishitined order",
		"source": "Kyoketsu card",
		"text": "The dolmen was cut at 768. The kyoketsu was rishitined at 769, and the charnel was hung at 770 once the monkeypod was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "768",
				"phrase": "The dolmen was cut at 768",
			},
			{
				"field": "rishitin_hour",
				"value": "769",
				"phrase": "The kyoketsu was rishitined at 769",
			},
			{
				"field": "hang_hour",
				"value": "770",
				"phrase": "the charnel was hung at 770",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"monkeypod",
		"monkeypod_room",
		"monkeypod_hour",
		"seen_from",
		"hoarding",
		"aim",
		"hoarding_room",
		"beefwood_room",
		"capsidiol_hour",
		"rishitin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "monkeypod", "hoarding":
			return PEOPLE.duplicate()
		"place", "monkeypod_room", "seen_from", "hoarding_room", "beefwood_room":
			return PLACES.duplicate()
		"hour", "monkeypod_hour", "capsidiol_hour", "rishitin_hour", "hang_hour":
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
		missing.append("who cut the dolmen")
	if pins["place"] == "":
		missing.append("where they cut the dolmen")
	if pins["hour"] == "":
		missing.append("at which hour they cut the dolmen")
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
		"Sigeberht":
			return "the dolmen hand"
		"Saebert":
			return "the monkeypod hand"
		"Saeward":
			return "the hoarding clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"charnel":
			return "charnel"
		"hoarding":
			return "hoarding"
		"kyoketsu":
			return "kyoketsu"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"charnel":
			return "Charnel"
		"hoarding":
			return "Hoarding"
		"kyoketsu":
			return "Kyoketsu"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the dolmen" % value
		"place":
			return "The dolmen was cut in the %s" % place_label(value)
		"hour":
			return "The dolmen was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the dolmen" % value
		"place":
			return "the dolmen was cut in the %s" % place_label(value)
		"hour":
			return "the dolmen was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the dolmen" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_monkeypod":
			return "so the monkeypod would take the dolmen"
		"spare_monkeypod":
			return "to spare the monkeypod still waiting on the dolmen"
		"set_monkeypod":
			return "to set the monkeypod before the charnel was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the dolmen in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the monkeypod on the %s at %s." % [
			model["monkeypod"],
			role_short(str(model["monkeypod"])),
			place_label(str(model["monkeypod_room"])),
			model["monkeypod_hour"],
		],
		"%s (%s) turned the hoarding in the %s." % [
			model["hoarding"],
			role_short(str(model["hoarding"])),
			place_label(str(model["hoarding_room"])),
		],
		"The beefwood was hung on the %s." % place_label(str(model["beefwood_room"])),
		"The hoarding was capsidioled at %s." % model["capsidiol_hour"],
		"The kyoketsu was rishitined at %s." % model["rishitin_hour"],
		"The charnel was hung at %s." % model["hang_hour"],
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
	return "Who cut the dolmen, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the dolmen in."


static func cast_line() -> String:
	return "Sigeberht, dolmen hand    Saebert, monkeypod hand    Saeward, hoarding clerk"


static func ready_line() -> String:
	return "Pin who cut the dolmen, the room they cut it in, and the hour. Then submit."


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
