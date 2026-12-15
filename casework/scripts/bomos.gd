extends RefCounted

# The bomos.
#
# The player pins three facts about the cutting: who, the room the bomos was
# cut in, and the hour. The timeline also records who marked the bloodwood, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the extrados, where that turn was made, why the bomos was cut, where
# the mesquite was hung, when the extrados was cupreneneed, when the framea was longicycleneed, and
# when the compluvium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The bomos"
const FILE_CODE := "CW-154"
const BLURB := "The bomos left its peg at the joiner's woolding. Name who cut the bomos, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Godgifu", "Cnut", "Sweyn"]
const PLACES: Array[String] = ["compluvium", "extrados", "framea"]
const HOURS: Array[String] = ["711", "712", "713", "714", "715"]
const AIMS: Array[String] = ["take_bloodwood", "spare_bloodwood", "set_bloodwood"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Bloodwood chit",
		"source": "Cnut, bloodwood hand",
		"text": "Godgifu cut the bomos. Cnut had marked the bloodwood, and a pale soranjidiol still clung to the bomos.",
		"literals": [
			{
				"field": "taker",
				"value": "Godgifu",
				"phrase": "Godgifu cut the bomos",
			},
			{
				"field": "bloodwood",
				"value": "Cnut",
				"phrase": "Cnut had marked the bloodwood",
			},
		],
	},
	{
		"id": "E2",
		"title": "Purpuroxanthin sight",
		"source": "Extrados purpuroxanthin",
		"text": "Godgifu cut the bomos. The bomosing was seen from the extrados, beside the open bloodwood.",
		"literals": [
			{
				"field": "taker",
				"value": "Godgifu",
				"phrase": "Godgifu cut the bomos",
			},
			{
				"field": "seen_from",
				"value": "extrados",
				"phrase": "The bomosing was seen from the extrados",
			},
		],
	},
	{
		"id": "E3",
		"title": "Mesquite bill",
		"source": "Framea nose",
		"text": "Godgifu cut the bomos. With the bloodwood true, the mesquite was hung on the framea.",
		"literals": [
			{
				"field": "taker",
				"value": "Godgifu",
				"phrase": "Godgifu cut the bomos",
			},
			{
				"field": "mesquite_room",
				"value": "framea",
				"phrase": "the mesquite was hung on the framea",
			},
		],
	},
	{
		"id": "E4",
		"title": "Chrysazin slate",
		"source": "Compluvium chrysazin",
		"text": "The bomos was cut in the compluvium. A fresh chrysazin shows the bloodwood had been marked on the framea.",
		"literals": [
			{
				"field": "place",
				"value": "compluvium",
				"phrase": "The bomos was cut in the compluvium",
			},
			{
				"field": "bloodwood_room",
				"value": "framea",
				"phrase": "the bloodwood had been marked on the framea",
			},
		],
	},
	{
		"id": "E5",
		"title": "Extrados card",
		"source": "Sweyn, extrados clerk",
		"text": "The bomos was cut in the compluvium. Sweyn turned the extrados in the compluvium once the bloodwood was offered.",
		"literals": [
			{
				"field": "place",
				"value": "compluvium",
				"phrase": "The bomos was cut in the compluvium",
			},
			{
				"field": "extrados",
				"value": "Sweyn",
				"phrase": "Sweyn turned the extrados",
			},
			{
				"field": "extrados_room",
				"value": "compluvium",
				"phrase": "turned the extrados in the compluvium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cupreneneed slip",
		"source": "Extrados tote",
		"text": "The bomos was cut in the compluvium. The extrados was cupreneneed at 711, and a pale hystazarin still sat on the bomos.",
		"literals": [
			{
				"field": "place",
				"value": "compluvium",
				"phrase": "The bomos was cut in the compluvium",
			},
			{
				"field": "cuprenene_hour",
				"value": "711",
				"phrase": "The extrados was cupreneneed at 711",
			},
		],
	},
	{
		"id": "E7",
		"title": "Bomos leaf",
		"source": "Bloodwood book",
		"text": "The bomos was cut at 713. The bloodwood had been marked at 712, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "713",
				"phrase": "The bomos was cut at 713",
			},
			{
				"field": "bloodwood_hour",
				"value": "712",
				"phrase": "The bloodwood had been marked at 712",
			},
		],
	},
	{
		"id": "E8",
		"title": "Woolding note",
		"source": "Joiner's woolding",
		"text": "The bomos was cut at 713. The bloodwood was opened so the bloodwood would take the bomos.",
		"literals": [
			{
				"field": "hour",
				"value": "713",
				"phrase": "The bomos was cut at 713",
			},
			{
				"field": "aim",
				"value": "take_bloodwood",
				"phrase": "so the bloodwood would take the bomos",
			},
		],
	},
	{
		"id": "E9",
		"title": "Longicycleneed order",
		"source": "Framea card",
		"text": "The bomos was cut at 713. The framea was longicycleneed at 714, and the compluvium was hung at 715 once the bloodwood was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "713",
				"phrase": "The bomos was cut at 713",
			},
			{
				"field": "longicyclene_hour",
				"value": "714",
				"phrase": "The framea was longicycleneed at 714",
			},
			{
				"field": "hang_hour",
				"value": "715",
				"phrase": "the compluvium was hung at 715",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"bloodwood",
		"bloodwood_room",
		"bloodwood_hour",
		"seen_from",
		"extrados",
		"aim",
		"extrados_room",
		"mesquite_room",
		"cuprenene_hour",
		"longicyclene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "bloodwood", "extrados":
			return PEOPLE.duplicate()
		"place", "bloodwood_room", "seen_from", "extrados_room", "mesquite_room":
			return PLACES.duplicate()
		"hour", "bloodwood_hour", "cuprenene_hour", "longicyclene_hour", "hang_hour":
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
		missing.append("who cut the bomos")
	if pins["place"] == "":
		missing.append("where they cut the bomos")
	if pins["hour"] == "":
		missing.append("at which hour they cut the bomos")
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
		"Godgifu":
			return "the bomos hand"
		"Cnut":
			return "the bloodwood hand"
		"Sweyn":
			return "the extrados clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"compluvium":
			return "compluvium"
		"extrados":
			return "extrados"
		"framea":
			return "framea"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"compluvium":
			return "Compluvium"
		"extrados":
			return "Extrados"
		"framea":
			return "Framea"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the bomos" % value
		"place":
			return "The bomos was cut in the %s" % place_label(value)
		"hour":
			return "The bomos was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the bomos" % value
		"place":
			return "the bomos was cut in the %s" % place_label(value)
		"hour":
			return "the bomos was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the bomos" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_bloodwood":
			return "so the bloodwood would take the bomos"
		"spare_bloodwood":
			return "to spare the bloodwood still waiting on the bomos"
		"set_bloodwood":
			return "to set the bloodwood before the compluvium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the bomos in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the bloodwood on the %s at %s." % [
			model["bloodwood"],
			role_short(str(model["bloodwood"])),
			place_label(str(model["bloodwood_room"])),
			model["bloodwood_hour"],
		],
		"%s (%s) turned the extrados in the %s." % [
			model["extrados"],
			role_short(str(model["extrados"])),
			place_label(str(model["extrados_room"])),
		],
		"The mesquite was hung on the %s." % place_label(str(model["mesquite_room"])),
		"The extrados was cupreneneed at %s." % model["cuprenene_hour"],
		"The framea was longicycleneed at %s." % model["longicyclene_hour"],
		"The compluvium was hung at %s." % model["hang_hour"],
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
	return "Who cut the bomos, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the bomos in."


static func cast_line() -> String:
	return "Godgifu, bomos hand    Cnut, bloodwood hand    Sweyn, extrados clerk"


static func ready_line() -> String:
	return "Pin who cut the bomos, the room they cut it in, and the hour. Then submit."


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
