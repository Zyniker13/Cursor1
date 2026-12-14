extends RefCounted

# The acrolith.
#
# The player pins three facts about the cutting: who, the room the acrolith was
# cut in, and the hour. The timeline also records who marked the kapur, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the pediment, where that turn was made, why the acrolith was cut, where
# the tzalam was hung, when the pediment was isocomeneed, when the gisarme was guaiazuleneed, and
# when the gynaeceum was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The acrolith"
const FILE_CODE := "CW-137"
const BLURB := "The acrolith left its peg at the joiner's foxes. Name who cut the acrolith, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["David", "Francis", "Godfrey"]
const PLACES: Array[String] = ["gynaeceum", "pediment", "gisarme"]
const HOURS: Array[String] = ["626", "627", "628", "629", "630"]
const AIMS: Array[String] = ["take_kapur", "spare_kapur", "set_kapur"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Kapur chit",
		"source": "Francis, kapur hand",
		"text": "David cut the acrolith. Francis had marked the kapur, and a pale siphonaxanthin still clung to the acrolith.",
		"literals": [
			{
				"field": "taker",
				"value": "David",
				"phrase": "David cut the acrolith",
			},
			{
				"field": "kapur",
				"value": "Francis",
				"phrase": "Francis had marked the kapur",
			},
		],
	},
	{
		"id": "E2",
		"title": "Loroxanthin sight",
		"source": "Pediment loroxanthin",
		"text": "David cut the acrolith. The acrolithing was seen from the pediment, beside the open kapur.",
		"literals": [
			{
				"field": "taker",
				"value": "David",
				"phrase": "David cut the acrolith",
			},
			{
				"field": "seen_from",
				"value": "pediment",
				"phrase": "The acrolithing was seen from the pediment",
			},
		],
	},
	{
		"id": "E3",
		"title": "Tzalam bill",
		"source": "Gisarme nose",
		"text": "David cut the acrolith. With the kapur true, the tzalam was hung on the gisarme.",
		"literals": [
			{
				"field": "taker",
				"value": "David",
				"phrase": "David cut the acrolith",
			},
			{
				"field": "tzalam_room",
				"value": "gisarme",
				"phrase": "the tzalam was hung on the gisarme",
			},
		],
	},
	{
		"id": "E4",
		"title": "Vaucheriaxanthin slate",
		"source": "Gynaeceum vaucheriaxanthin",
		"text": "The acrolith was cut in the gynaeceum. A fresh vaucheriaxanthin shows the kapur had been marked on the gisarme.",
		"literals": [
			{
				"field": "place",
				"value": "gynaeceum",
				"phrase": "The acrolith was cut in the gynaeceum",
			},
			{
				"field": "kapur_room",
				"value": "gisarme",
				"phrase": "the kapur had been marked on the gisarme",
			},
		],
	},
	{
		"id": "E5",
		"title": "Pediment card",
		"source": "Godfrey, pediment clerk",
		"text": "The acrolith was cut in the gynaeceum. Godfrey turned the pediment in the gynaeceum once the kapur was offered.",
		"literals": [
			{
				"field": "place",
				"value": "gynaeceum",
				"phrase": "The acrolith was cut in the gynaeceum",
			},
			{
				"field": "pediment",
				"value": "Godfrey",
				"phrase": "Godfrey turned the pediment",
			},
			{
				"field": "pediment_room",
				"value": "gynaeceum",
				"phrase": "turned the pediment in the gynaeceum",
			},
		],
	},
	{
		"id": "E6",
		"title": "Isocomeneed slip",
		"source": "Pediment tote",
		"text": "The acrolith was cut in the gynaeceum. The pediment was isocomeneed at 626, and a pale prasinoxanthin still sat on the acrolith.",
		"literals": [
			{
				"field": "place",
				"value": "gynaeceum",
				"phrase": "The acrolith was cut in the gynaeceum",
			},
			{
				"field": "isocomene_hour",
				"value": "626",
				"phrase": "The pediment was isocomeneed at 626",
			},
		],
	},
	{
		"id": "E7",
		"title": "Acrolith leaf",
		"source": "Kapur book",
		"text": "The acrolith was cut at 628. The kapur had been marked at 627, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "628",
				"phrase": "The acrolith was cut at 628",
			},
			{
				"field": "kapur_hour",
				"value": "627",
				"phrase": "The kapur had been marked at 627",
			},
		],
	},
	{
		"id": "E8",
		"title": "Foxes note",
		"source": "Joiner's foxes",
		"text": "The acrolith was cut at 628. The kapur was opened so the kapur would take the acrolith.",
		"literals": [
			{
				"field": "hour",
				"value": "628",
				"phrase": "The acrolith was cut at 628",
			},
			{
				"field": "aim",
				"value": "take_kapur",
				"phrase": "so the kapur would take the acrolith",
			},
		],
	},
	{
		"id": "E9",
		"title": "Guaiazuleneed order",
		"source": "Gisarme card",
		"text": "The acrolith was cut at 628. The gisarme was guaiazuleneed at 629, and the gynaeceum was hung at 630 once the kapur was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "628",
				"phrase": "The acrolith was cut at 628",
			},
			{
				"field": "guaiazulene_hour",
				"value": "629",
				"phrase": "The gisarme was guaiazuleneed at 629",
			},
			{
				"field": "hang_hour",
				"value": "630",
				"phrase": "the gynaeceum was hung at 630",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"kapur",
		"kapur_room",
		"kapur_hour",
		"seen_from",
		"pediment",
		"aim",
		"pediment_room",
		"tzalam_room",
		"isocomene_hour",
		"guaiazulene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "kapur", "pediment":
			return PEOPLE.duplicate()
		"place", "kapur_room", "seen_from", "pediment_room", "tzalam_room":
			return PLACES.duplicate()
		"hour", "kapur_hour", "isocomene_hour", "guaiazulene_hour", "hang_hour":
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
		missing.append("who cut the acrolith")
	if pins["place"] == "":
		missing.append("where they cut the acrolith")
	if pins["hour"] == "":
		missing.append("at which hour they cut the acrolith")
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
		"David":
			return "the acrolith hand"
		"Francis":
			return "the kapur hand"
		"Godfrey":
			return "the pediment clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"gynaeceum":
			return "gynaeceum"
		"pediment":
			return "pediment"
		"gisarme":
			return "gisarme"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"gynaeceum":
			return "Gynaeceum"
		"pediment":
			return "Pediment"
		"gisarme":
			return "Gisarme"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the acrolith" % value
		"place":
			return "The acrolith was cut in the %s" % place_label(value)
		"hour":
			return "The acrolith was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the acrolith" % value
		"place":
			return "the acrolith was cut in the %s" % place_label(value)
		"hour":
			return "the acrolith was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the acrolith" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_kapur":
			return "so the kapur would take the acrolith"
		"spare_kapur":
			return "to spare the kapur still waiting on the acrolith"
		"set_kapur":
			return "to set the kapur before the gynaeceum was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the acrolith in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the kapur on the %s at %s." % [
			model["kapur"],
			role_short(str(model["kapur"])),
			place_label(str(model["kapur_room"])),
			model["kapur_hour"],
		],
		"%s (%s) turned the pediment in the %s." % [
			model["pediment"],
			role_short(str(model["pediment"])),
			place_label(str(model["pediment_room"])),
		],
		"The tzalam was hung on the %s." % place_label(str(model["tzalam_room"])),
		"The pediment was isocomeneed at %s." % model["isocomene_hour"],
		"The gisarme was guaiazuleneed at %s." % model["guaiazulene_hour"],
		"The gynaeceum was hung at %s." % model["hang_hour"],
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
	return "Who cut the acrolith, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the acrolith in."


static func cast_line() -> String:
	return "David, acrolith hand    Francis, kapur hand    Godfrey, pediment clerk"


static func ready_line() -> String:
	return "Pin who cut the acrolith, the room they cut it in, and the hour. Then submit."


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
