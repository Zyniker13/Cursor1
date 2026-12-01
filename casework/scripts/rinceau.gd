extends RefCounted

# The rinceau.
#
# The player pins three facts about the cutting: who, the room the rinceau was
# cut in, and the hour. The timeline also records who marked the makore, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the chapter, where that turn was made, why the rinceau was cut, where
# the tulipwood was hung, when the chapter was animeed, when the kanna was karayaed, and
# when the parlour was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The rinceau"
const FILE_CODE := "CW-76"
const BLURB := "The rinceau left its peg at the joiner's spigot. Name who cut the rinceau, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Nicholas", "Constance", "Peter"]
const PLACES: Array[String] = ["parlour", "chapter", "kanna"]
const HOURS: Array[String] = ["321", "322", "323", "324", "325"]
const AIMS: Array[String] = ["take_makore", "spare_makore", "set_makore"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Makore chit",
		"source": "Constance, makore hand",
		"text": "Nicholas cut the rinceau. Constance had marked the makore, and a pale iridin still clung to the rinceau.",
		"literals": [
			{
				"field": "taker",
				"value": "Nicholas",
				"phrase": "Nicholas cut the rinceau",
			},
			{
				"field": "makore",
				"value": "Constance",
				"phrase": "Constance had marked the makore",
			},
		],
	},
	{
		"id": "E2",
		"title": "Cajanin sight",
		"source": "Chapter cajanin",
		"text": "Nicholas cut the rinceau. The rinceauing was seen from the chapter, beside the open makore.",
		"literals": [
			{
				"field": "taker",
				"value": "Nicholas",
				"phrase": "Nicholas cut the rinceau",
			},
			{
				"field": "seen_from",
				"value": "chapter",
				"phrase": "The rinceauing was seen from the chapter",
			},
		],
	},
	{
		"id": "E3",
		"title": "Tulipwood bill",
		"source": "Kanna nose",
		"text": "Nicholas cut the rinceau. With the makore true, the tulipwood was hung on the kanna.",
		"literals": [
			{
				"field": "taker",
				"value": "Nicholas",
				"phrase": "Nicholas cut the rinceau",
			},
			{
				"field": "tulipwood_room",
				"value": "kanna",
				"phrase": "the tulipwood was hung on the kanna",
			},
		],
	},
	{
		"id": "E4",
		"title": "Irilone slate",
		"source": "Parlour irilone",
		"text": "The rinceau was cut in the parlour. A fresh irilone shows the makore had been marked on the kanna.",
		"literals": [
			{
				"field": "place",
				"value": "parlour",
				"phrase": "The rinceau was cut in the parlour",
			},
			{
				"field": "makore_room",
				"value": "kanna",
				"phrase": "the makore had been marked on the kanna",
			},
		],
	},
	{
		"id": "E5",
		"title": "Chapter card",
		"source": "Peter, chapter clerk",
		"text": "The rinceau was cut in the parlour. Peter turned the chapter in the parlour once the makore was offered.",
		"literals": [
			{
				"field": "place",
				"value": "parlour",
				"phrase": "The rinceau was cut in the parlour",
			},
			{
				"field": "chapter",
				"value": "Peter",
				"phrase": "Peter turned the chapter",
			},
			{
				"field": "chapter_room",
				"value": "parlour",
				"phrase": "turned the chapter in the parlour",
			},
		],
	},
	{
		"id": "E6",
		"title": "Animeed slip",
		"source": "Chapter tote",
		"text": "The rinceau was cut in the parlour. The chapter was animeed at 321, and a pale daidzin still sat on the rinceau.",
		"literals": [
			{
				"field": "place",
				"value": "parlour",
				"phrase": "The rinceau was cut in the parlour",
			},
			{
				"field": "anime_hour",
				"value": "321",
				"phrase": "The chapter was animeed at 321",
			},
		],
	},
	{
		"id": "E7",
		"title": "Rinceau leaf",
		"source": "Makore book",
		"text": "The rinceau was cut at 323. The makore had been marked at 322, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "323",
				"phrase": "The rinceau was cut at 323",
			},
			{
				"field": "makore_hour",
				"value": "322",
				"phrase": "The makore had been marked at 322",
			},
		],
	},
	{
		"id": "E8",
		"title": "Spigot note",
		"source": "Joiner's spigot",
		"text": "The rinceau was cut at 323. The makore was opened so the makore would take the rinceau.",
		"literals": [
			{
				"field": "hour",
				"value": "323",
				"phrase": "The rinceau was cut at 323",
			},
			{
				"field": "aim",
				"value": "take_makore",
				"phrase": "so the makore would take the rinceau",
			},
		],
	},
	{
		"id": "E9",
		"title": "Karayaed order",
		"source": "Kanna card",
		"text": "The rinceau was cut at 323. The kanna was karayaed at 324, and the parlour was hung at 325 once the makore was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "323",
				"phrase": "The rinceau was cut at 323",
			},
			{
				"field": "karaya_hour",
				"value": "324",
				"phrase": "The kanna was karayaed at 324",
			},
			{
				"field": "hang_hour",
				"value": "325",
				"phrase": "the parlour was hung at 325",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"makore",
		"makore_room",
		"makore_hour",
		"seen_from",
		"chapter",
		"aim",
		"chapter_room",
		"tulipwood_room",
		"anime_hour",
		"karaya_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "makore", "chapter":
			return PEOPLE.duplicate()
		"place", "makore_room", "seen_from", "chapter_room", "tulipwood_room":
			return PLACES.duplicate()
		"hour", "makore_hour", "anime_hour", "karaya_hour", "hang_hour":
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
		missing.append("who cut the rinceau")
	if pins["place"] == "":
		missing.append("where they cut the rinceau")
	if pins["hour"] == "":
		missing.append("at which hour they cut the rinceau")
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
		"Nicholas":
			return "the rinceau hand"
		"Constance":
			return "the makore hand"
		"Peter":
			return "the chapter clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"parlour":
			return "parlour"
		"chapter":
			return "chapter"
		"kanna":
			return "kanna"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"parlour":
			return "Parlour"
		"chapter":
			return "Chapter"
		"kanna":
			return "Kanna"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the rinceau" % value
		"place":
			return "The rinceau was cut in the %s" % place_label(value)
		"hour":
			return "The rinceau was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the rinceau" % value
		"place":
			return "the rinceau was cut in the %s" % place_label(value)
		"hour":
			return "the rinceau was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the rinceau" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_makore":
			return "so the makore would take the rinceau"
		"spare_makore":
			return "to spare the makore still waiting on the rinceau"
		"set_makore":
			return "to set the makore before the parlour was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the rinceau in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the makore on the %s at %s." % [
			model["makore"],
			role_short(str(model["makore"])),
			place_label(str(model["makore_room"])),
			model["makore_hour"],
		],
		"%s (%s) turned the chapter in the %s." % [
			model["chapter"],
			role_short(str(model["chapter"])),
			place_label(str(model["chapter_room"])),
		],
		"The tulipwood was hung on the %s." % place_label(str(model["tulipwood_room"])),
		"The chapter was animeed at %s." % model["anime_hour"],
		"The kanna was karayaed at %s." % model["karaya_hour"],
		"The parlour was hung at %s." % model["hang_hour"],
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
	return "Who cut the rinceau, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the rinceau in."


static func cast_line() -> String:
	return "Nicholas, rinceau hand    Constance, makore hand    Peter, chapter clerk"


static func ready_line() -> String:
	return "Pin who cut the rinceau, the room they cut it in, and the hour. Then submit."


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
