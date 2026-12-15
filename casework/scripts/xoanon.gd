extends RefCounted

# The xoanon.
#
# The player pins three facts about the cutting: who, the room the xoanon was
# cut in, and the hour. The timeline also records who marked the faveira, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the lookout, where that turn was made, why the xoanon was cut, where
# the imbuya was hung, when the lookout was widdreneed, when the halberd was santaleneed, and
# when the dovecote was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The xoanon"
const FILE_CODE := "CW-127"
const BLURB := "The xoanon left its peg at the joiner's earing. Name who cut the xoanon, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Thorkell", "Ulric", "Wimarc"]
const PLACES: Array[String] = ["dovecote", "lookout", "halberd"]
const HOURS: Array[String] = ["576", "577", "578", "579", "580"]
const AIMS: Array[String] = ["take_faveira", "spare_faveira", "set_faveira"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Faveira chit",
		"source": "Ulric, faveira hand",
		"text": "Thorkell cut the xoanon. Ulric had marked the faveira, and a pale jatrorrhizine still clung to the xoanon.",
		"literals": [
			{
				"field": "taker",
				"value": "Thorkell",
				"phrase": "Thorkell cut the xoanon",
			},
			{
				"field": "faveira",
				"value": "Ulric",
				"phrase": "Ulric had marked the faveira",
			},
		],
	},
	{
		"id": "E2",
		"title": "Columbamine sight",
		"source": "Lookout columbamine",
		"text": "Thorkell cut the xoanon. The xoanoning was seen from the lookout, beside the open faveira.",
		"literals": [
			{
				"field": "taker",
				"value": "Thorkell",
				"phrase": "Thorkell cut the xoanon",
			},
			{
				"field": "seen_from",
				"value": "lookout",
				"phrase": "The xoanoning was seen from the lookout",
			},
		],
	},
	{
		"id": "E3",
		"title": "Imbuya bill",
		"source": "Halberd nose",
		"text": "Thorkell cut the xoanon. With the faveira true, the imbuya was hung on the halberd.",
		"literals": [
			{
				"field": "taker",
				"value": "Thorkell",
				"phrase": "Thorkell cut the xoanon",
			},
			{
				"field": "imbuya_room",
				"value": "halberd",
				"phrase": "the imbuya was hung on the halberd",
			},
		],
	},
	{
		"id": "E4",
		"title": "Chelerythrine slate",
		"source": "Dovecote chelerythrine",
		"text": "The xoanon was cut in the dovecote. A fresh chelerythrine shows the faveira had been marked on the halberd.",
		"literals": [
			{
				"field": "place",
				"value": "dovecote",
				"phrase": "The xoanon was cut in the dovecote",
			},
			{
				"field": "faveira_room",
				"value": "halberd",
				"phrase": "the faveira had been marked on the halberd",
			},
		],
	},
	{
		"id": "E5",
		"title": "Lookout card",
		"source": "Wimarc, lookout clerk",
		"text": "The xoanon was cut in the dovecote. Wimarc turned the lookout in the dovecote once the faveira was offered.",
		"literals": [
			{
				"field": "place",
				"value": "dovecote",
				"phrase": "The xoanon was cut in the dovecote",
			},
			{
				"field": "lookout",
				"value": "Wimarc",
				"phrase": "Wimarc turned the lookout",
			},
			{
				"field": "lookout_room",
				"value": "dovecote",
				"phrase": "turned the lookout in the dovecote",
			},
		],
	},
	{
		"id": "E6",
		"title": "Widdreneed slip",
		"source": "Lookout tote",
		"text": "The xoanon was cut in the dovecote. The lookout was widdreneed at 576, and a pale sanguinarine still sat on the xoanon.",
		"literals": [
			{
				"field": "place",
				"value": "dovecote",
				"phrase": "The xoanon was cut in the dovecote",
			},
			{
				"field": "widdrene_hour",
				"value": "576",
				"phrase": "The lookout was widdreneed at 576",
			},
		],
	},
	{
		"id": "E7",
		"title": "Xoanon leaf",
		"source": "Faveira book",
		"text": "The xoanon was cut at 578. The faveira had been marked at 577, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "578",
				"phrase": "The xoanon was cut at 578",
			},
			{
				"field": "faveira_hour",
				"value": "577",
				"phrase": "The faveira had been marked at 577",
			},
		],
	},
	{
		"id": "E8",
		"title": "Earing note",
		"source": "Joiner's earing",
		"text": "The xoanon was cut at 578. The faveira was opened so the faveira would take the xoanon.",
		"literals": [
			{
				"field": "hour",
				"value": "578",
				"phrase": "The xoanon was cut at 578",
			},
			{
				"field": "aim",
				"value": "take_faveira",
				"phrase": "so the faveira would take the xoanon",
			},
		],
	},
	{
		"id": "E9",
		"title": "Santaleneed order",
		"source": "Halberd card",
		"text": "The xoanon was cut at 578. The halberd was santaleneed at 579, and the dovecote was hung at 580 once the faveira was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "578",
				"phrase": "The xoanon was cut at 578",
			},
			{
				"field": "santalene_hour",
				"value": "579",
				"phrase": "The halberd was santaleneed at 579",
			},
			{
				"field": "hang_hour",
				"value": "580",
				"phrase": "the dovecote was hung at 580",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"faveira",
		"faveira_room",
		"faveira_hour",
		"seen_from",
		"lookout",
		"aim",
		"lookout_room",
		"imbuya_room",
		"widdrene_hour",
		"santalene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "faveira", "lookout":
			return PEOPLE.duplicate()
		"place", "faveira_room", "seen_from", "lookout_room", "imbuya_room":
			return PLACES.duplicate()
		"hour", "faveira_hour", "widdrene_hour", "santalene_hour", "hang_hour":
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
		missing.append("who cut the xoanon")
	if pins["place"] == "":
		missing.append("where they cut the xoanon")
	if pins["hour"] == "":
		missing.append("at which hour they cut the xoanon")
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
		"Thorkell":
			return "the xoanon hand"
		"Ulric":
			return "the faveira hand"
		"Wimarc":
			return "the lookout clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"dovecote":
			return "dovecote"
		"lookout":
			return "lookout"
		"halberd":
			return "halberd"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"dovecote":
			return "Dovecote"
		"lookout":
			return "Lookout"
		"halberd":
			return "Halberd"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the xoanon" % value
		"place":
			return "The xoanon was cut in the %s" % place_label(value)
		"hour":
			return "The xoanon was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the xoanon" % value
		"place":
			return "the xoanon was cut in the %s" % place_label(value)
		"hour":
			return "the xoanon was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the xoanon" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_faveira":
			return "so the faveira would take the xoanon"
		"spare_faveira":
			return "to spare the faveira still waiting on the xoanon"
		"set_faveira":
			return "to set the faveira before the dovecote was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the xoanon in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the faveira on the %s at %s." % [
			model["faveira"],
			role_short(str(model["faveira"])),
			place_label(str(model["faveira_room"])),
			model["faveira_hour"],
		],
		"%s (%s) turned the lookout in the %s." % [
			model["lookout"],
			role_short(str(model["lookout"])),
			place_label(str(model["lookout_room"])),
		],
		"The imbuya was hung on the %s." % place_label(str(model["imbuya_room"])),
		"The lookout was widdreneed at %s." % model["widdrene_hour"],
		"The halberd was santaleneed at %s." % model["santalene_hour"],
		"The dovecote was hung at %s." % model["hang_hour"],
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
	return "Who cut the xoanon, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the xoanon in."


static func cast_line() -> String:
	return "Thorkell, xoanon hand    Ulric, faveira hand    Wimarc, lookout clerk"


static func ready_line() -> String:
	return "Pin who cut the xoanon, the room they cut it in, and the hour. Then submit."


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
