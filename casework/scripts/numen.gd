extends RefCounted

# The numen.
#
# The player pins three facts about the cutting: who, the room the numen was
# cut in, and the hour. The timeline also records who marked the tornillo, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the splay, where that turn was made, why the numen was cut, where
# the satine was hung, when the splay was chamazuleneed, when the rawcon was africaneneed, and
# when the baptistery was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The numen"
const FILE_CODE := "CW-152"
const BLURB := "The numen left its peg at the joiner's spunyarn. Name who cut the numen, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Aethelweard", "Aethelwine", "Aethelwulf"]
const PLACES: Array[String] = ["baptistery", "splay", "rawcon"]
const HOURS: Array[String] = ["701", "702", "703", "704", "705"]
const AIMS: Array[String] = ["take_tornillo", "spare_tornillo", "set_tornillo"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Tornillo chit",
		"source": "Aethelwine, tornillo hand",
		"text": "Aethelweard cut the numen. Aethelwine had marked the tornillo, and a pale dermocybin still clung to the numen.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelweard",
				"phrase": "Aethelweard cut the numen",
			},
			{
				"field": "tornillo",
				"value": "Aethelwine",
				"phrase": "Aethelwine had marked the tornillo",
			},
		],
	},
	{
		"id": "E2",
		"title": "Dermorubin sight",
		"source": "Splay dermorubin",
		"text": "Aethelweard cut the numen. The numening was seen from the splay, beside the open tornillo.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelweard",
				"phrase": "Aethelweard cut the numen",
			},
			{
				"field": "seen_from",
				"value": "splay",
				"phrase": "The numening was seen from the splay",
			},
		],
	},
	{
		"id": "E3",
		"title": "Satine bill",
		"source": "Rawcon nose",
		"text": "Aethelweard cut the numen. With the tornillo true, the satine was hung on the rawcon.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelweard",
				"phrase": "Aethelweard cut the numen",
			},
			{
				"field": "satine_room",
				"value": "rawcon",
				"phrase": "the satine was hung on the rawcon",
			},
		],
	},
	{
		"id": "E4",
		"title": "Cynodontin slate",
		"source": "Baptistery cynodontin",
		"text": "The numen was cut in the baptistery. A fresh cynodontin shows the tornillo had been marked on the rawcon.",
		"literals": [
			{
				"field": "place",
				"value": "baptistery",
				"phrase": "The numen was cut in the baptistery",
			},
			{
				"field": "tornillo_room",
				"value": "rawcon",
				"phrase": "the tornillo had been marked on the rawcon",
			},
		],
	},
	{
		"id": "E5",
		"title": "Splay card",
		"source": "Aethelwulf, splay clerk",
		"text": "The numen was cut in the baptistery. Aethelwulf turned the splay in the baptistery once the tornillo was offered.",
		"literals": [
			{
				"field": "place",
				"value": "baptistery",
				"phrase": "The numen was cut in the baptistery",
			},
			{
				"field": "splay",
				"value": "Aethelwulf",
				"phrase": "Aethelwulf turned the splay",
			},
			{
				"field": "splay_room",
				"value": "baptistery",
				"phrase": "turned the splay in the baptistery",
			},
		],
	},
	{
		"id": "E6",
		"title": "Chamazuleneed slip",
		"source": "Splay tote",
		"text": "The numen was cut in the baptistery. The splay was chamazuleneed at 701, and a pale catenarin still sat on the numen.",
		"literals": [
			{
				"field": "place",
				"value": "baptistery",
				"phrase": "The numen was cut in the baptistery",
			},
			{
				"field": "chamazulene_hour",
				"value": "701",
				"phrase": "The splay was chamazuleneed at 701",
			},
		],
	},
	{
		"id": "E7",
		"title": "Numen leaf",
		"source": "Tornillo book",
		"text": "The numen was cut at 703. The tornillo had been marked at 702, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "703",
				"phrase": "The numen was cut at 703",
			},
			{
				"field": "tornillo_hour",
				"value": "702",
				"phrase": "The tornillo had been marked at 702",
			},
		],
	},
	{
		"id": "E8",
		"title": "Spunyarn note",
		"source": "Joiner's spunyarn",
		"text": "The numen was cut at 703. The tornillo was opened so the tornillo would take the numen.",
		"literals": [
			{
				"field": "hour",
				"value": "703",
				"phrase": "The numen was cut at 703",
			},
			{
				"field": "aim",
				"value": "take_tornillo",
				"phrase": "so the tornillo would take the numen",
			},
		],
	},
	{
		"id": "E9",
		"title": "Africaneneed order",
		"source": "Rawcon card",
		"text": "The numen was cut at 703. The rawcon was africaneneed at 704, and the baptistery was hung at 705 once the tornillo was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "703",
				"phrase": "The numen was cut at 703",
			},
			{
				"field": "africanene_hour",
				"value": "704",
				"phrase": "The rawcon was africaneneed at 704",
			},
			{
				"field": "hang_hour",
				"value": "705",
				"phrase": "the baptistery was hung at 705",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"tornillo",
		"tornillo_room",
		"tornillo_hour",
		"seen_from",
		"splay",
		"aim",
		"splay_room",
		"satine_room",
		"chamazulene_hour",
		"africanene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "tornillo", "splay":
			return PEOPLE.duplicate()
		"place", "tornillo_room", "seen_from", "splay_room", "satine_room":
			return PLACES.duplicate()
		"hour", "tornillo_hour", "chamazulene_hour", "africanene_hour", "hang_hour":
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
		missing.append("who cut the numen")
	if pins["place"] == "":
		missing.append("where they cut the numen")
	if pins["hour"] == "":
		missing.append("at which hour they cut the numen")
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
		"Aethelweard":
			return "the numen hand"
		"Aethelwine":
			return "the tornillo hand"
		"Aethelwulf":
			return "the splay clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"baptistery":
			return "baptistery"
		"splay":
			return "splay"
		"rawcon":
			return "rawcon"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"baptistery":
			return "Baptistery"
		"splay":
			return "Splay"
		"rawcon":
			return "Rawcon"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the numen" % value
		"place":
			return "The numen was cut in the %s" % place_label(value)
		"hour":
			return "The numen was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the numen" % value
		"place":
			return "the numen was cut in the %s" % place_label(value)
		"hour":
			return "the numen was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the numen" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_tornillo":
			return "so the tornillo would take the numen"
		"spare_tornillo":
			return "to spare the tornillo still waiting on the numen"
		"set_tornillo":
			return "to set the tornillo before the baptistery was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the numen in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the tornillo on the %s at %s." % [
			model["tornillo"],
			role_short(str(model["tornillo"])),
			place_label(str(model["tornillo_room"])),
			model["tornillo_hour"],
		],
		"%s (%s) turned the splay in the %s." % [
			model["splay"],
			role_short(str(model["splay"])),
			place_label(str(model["splay_room"])),
		],
		"The satine was hung on the %s." % place_label(str(model["satine_room"])),
		"The splay was chamazuleneed at %s." % model["chamazulene_hour"],
		"The rawcon was africaneneed at %s." % model["africanene_hour"],
		"The baptistery was hung at %s." % model["hang_hour"],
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
	return "Who cut the numen, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the numen in."


static func cast_line() -> String:
	return "Aethelweard, numen hand    Aethelwine, tornillo hand    Aethelwulf, splay clerk"


static func ready_line() -> String:
	return "Pin who cut the numen, the room they cut it in, and the hour. Then submit."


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
