extends RefCounted

# The atlas.
#
# The player pins three facts about the cutting: who, the room the atlas was
# cut in, and the hour. The timeline also records who marked the emeri, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the monopteros, where that turn was made, why the atlas was cut, where
# the gmelina was hung, when the monopteros was atlantoneed, when the falx was nootkatoneed, and
# when the sudatorium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The atlas"
const FILE_CODE := "CW-122"
const BLURB := "The atlas left its peg at the joiner's robands. Name who cut the atlas, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Manasser", "Milo", "Rotrou"]
const PLACES: Array[String] = ["sudatorium", "monopteros", "falx"]
const HOURS: Array[String] = ["551", "552", "553", "554", "555"]
const AIMS: Array[String] = ["take_emeri", "spare_emeri", "set_emeri"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Emeri chit",
		"source": "Milo, emeri hand",
		"text": "Manasser cut the atlas. Milo had marked the emeri, and a pale brickellin still clung to the atlas.",
		"literals": [
			{
				"field": "taker",
				"value": "Manasser",
				"phrase": "Manasser cut the atlas",
			},
			{
				"field": "emeri",
				"value": "Milo",
				"phrase": "Milo had marked the emeri",
			},
		],
	},
	{
		"id": "E2",
		"title": "Capensinidin sight",
		"source": "Monopteros capensinidin",
		"text": "Manasser cut the atlas. The atlasing was seen from the monopteros, beside the open emeri.",
		"literals": [
			{
				"field": "taker",
				"value": "Manasser",
				"phrase": "Manasser cut the atlas",
			},
			{
				"field": "seen_from",
				"value": "monopteros",
				"phrase": "The atlasing was seen from the monopteros",
			},
		],
	},
	{
		"id": "E3",
		"title": "Gmelina bill",
		"source": "Falx nose",
		"text": "Manasser cut the atlas. With the emeri true, the gmelina was hung on the falx.",
		"literals": [
			{
				"field": "taker",
				"value": "Manasser",
				"phrase": "Manasser cut the atlas",
			},
			{
				"field": "gmelina_room",
				"value": "falx",
				"phrase": "the gmelina was hung on the falx",
			},
		],
	},
	{
		"id": "E4",
		"title": "Santin slate",
		"source": "Sudatorium santin",
		"text": "The atlas was cut in the sudatorium. A fresh santin shows the emeri had been marked on the falx.",
		"literals": [
			{
				"field": "place",
				"value": "sudatorium",
				"phrase": "The atlas was cut in the sudatorium",
			},
			{
				"field": "emeri_room",
				"value": "falx",
				"phrase": "the emeri had been marked on the falx",
			},
		],
	},
	{
		"id": "E5",
		"title": "Monopteros card",
		"source": "Rotrou, monopteros clerk",
		"text": "The atlas was cut in the sudatorium. Rotrou turned the monopteros in the sudatorium once the emeri was offered.",
		"literals": [
			{
				"field": "place",
				"value": "sudatorium",
				"phrase": "The atlas was cut in the sudatorium",
			},
			{
				"field": "monopteros",
				"value": "Rotrou",
				"phrase": "Rotrou turned the monopteros",
			},
			{
				"field": "monopteros_room",
				"value": "sudatorium",
				"phrase": "turned the monopteros in the sudatorium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Atlantoneed slip",
		"source": "Monopteros tote",
		"text": "The atlas was cut in the sudatorium. The monopteros was atlantoneed at 551, and a pale chrysosplenetin still sat on the atlas.",
		"literals": [
			{
				"field": "place",
				"value": "sudatorium",
				"phrase": "The atlas was cut in the sudatorium",
			},
			{
				"field": "atlantone_hour",
				"value": "551",
				"phrase": "The monopteros was atlantoneed at 551",
			},
		],
	},
	{
		"id": "E7",
		"title": "Atlas leaf",
		"source": "Emeri book",
		"text": "The atlas was cut at 553. The emeri had been marked at 552, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "553",
				"phrase": "The atlas was cut at 553",
			},
			{
				"field": "emeri_hour",
				"value": "552",
				"phrase": "The emeri had been marked at 552",
			},
		],
	},
	{
		"id": "E8",
		"title": "Robands note",
		"source": "Joiner's robands",
		"text": "The atlas was cut at 553. The emeri was opened so the emeri would take the atlas.",
		"literals": [
			{
				"field": "hour",
				"value": "553",
				"phrase": "The atlas was cut at 553",
			},
			{
				"field": "aim",
				"value": "take_emeri",
				"phrase": "so the emeri would take the atlas",
			},
		],
	},
	{
		"id": "E9",
		"title": "Nootkatoneed order",
		"source": "Falx card",
		"text": "The atlas was cut at 553. The falx was nootkatoneed at 554, and the sudatorium was hung at 555 once the emeri was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "553",
				"phrase": "The atlas was cut at 553",
			},
			{
				"field": "nootkatone_hour",
				"value": "554",
				"phrase": "The falx was nootkatoneed at 554",
			},
			{
				"field": "hang_hour",
				"value": "555",
				"phrase": "the sudatorium was hung at 555",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"emeri",
		"emeri_room",
		"emeri_hour",
		"seen_from",
		"monopteros",
		"aim",
		"monopteros_room",
		"gmelina_room",
		"atlantone_hour",
		"nootkatone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "emeri", "monopteros":
			return PEOPLE.duplicate()
		"place", "emeri_room", "seen_from", "monopteros_room", "gmelina_room":
			return PLACES.duplicate()
		"hour", "emeri_hour", "atlantone_hour", "nootkatone_hour", "hang_hour":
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
		missing.append("who cut the atlas")
	if pins["place"] == "":
		missing.append("where they cut the atlas")
	if pins["hour"] == "":
		missing.append("at which hour they cut the atlas")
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
		"Manasser":
			return "the atlas hand"
		"Milo":
			return "the emeri hand"
		"Rotrou":
			return "the monopteros clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"sudatorium":
			return "sudatorium"
		"monopteros":
			return "monopteros"
		"falx":
			return "falx"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"sudatorium":
			return "Sudatorium"
		"monopteros":
			return "Monopteros"
		"falx":
			return "Falx"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the atlas" % value
		"place":
			return "The atlas was cut in the %s" % place_label(value)
		"hour":
			return "The atlas was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the atlas" % value
		"place":
			return "the atlas was cut in the %s" % place_label(value)
		"hour":
			return "the atlas was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the atlas" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_emeri":
			return "so the emeri would take the atlas"
		"spare_emeri":
			return "to spare the emeri still waiting on the atlas"
		"set_emeri":
			return "to set the emeri before the sudatorium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the atlas in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the emeri on the %s at %s." % [
			model["emeri"],
			role_short(str(model["emeri"])),
			place_label(str(model["emeri_room"])),
			model["emeri_hour"],
		],
		"%s (%s) turned the monopteros in the %s." % [
			model["monopteros"],
			role_short(str(model["monopteros"])),
			place_label(str(model["monopteros_room"])),
		],
		"The gmelina was hung on the %s." % place_label(str(model["gmelina_room"])),
		"The monopteros was atlantoneed at %s." % model["atlantone_hour"],
		"The falx was nootkatoneed at %s." % model["nootkatone_hour"],
		"The sudatorium was hung at %s." % model["hang_hour"],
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
	return "Who cut the atlas, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the atlas in."


static func cast_line() -> String:
	return "Manasser, atlas hand    Milo, emeri hand    Rotrou, monopteros clerk"


static func ready_line() -> String:
	return "Pin who cut the atlas, the room they cut it in, and the hour. Then submit."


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
