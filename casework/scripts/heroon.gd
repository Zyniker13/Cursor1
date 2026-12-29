extends RefCounted

# The heroon.
#
# The player pins three facts about the cutting: who, the room the heroon was
# cut in, and the hour. The timeline also records who marked the katsura, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the bastion, where that turn was made, why the heroon was cut, where
# the cadaga was hung, when the bastion was psilostachyined, when the bokken was xanthatined, and
# when the cenotaph was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The heroon"
const FILE_CODE := "CW-170"
const BLURB := "The heroon left its peg at the joiner's braiding. Name who cut the heroon, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Egred", "Egric", "Egwine"]
const PLACES: Array[String] = ["cenotaph", "bastion", "bokken"]
const HOURS: Array[String] = ["791", "792", "793", "794", "795"]
const AIMS: Array[String] = ["take_katsura", "spare_katsura", "set_katsura"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Katsura chit",
		"source": "Egric, katsura hand",
		"text": "Egred cut the heroon. Egric had marked the katsura, and a pale cochliodinol still clung to the heroon.",
		"literals": [
			{
				"field": "taker",
				"value": "Egred",
				"phrase": "Egred cut the heroon",
			},
			{
				"field": "katsura",
				"value": "Egric",
				"phrase": "Egric had marked the katsura",
			},
		],
	},
	{
		"id": "E2",
		"title": "Epicocconone sight",
		"source": "Bastion epicocconone",
		"text": "Egred cut the heroon. The herooning was seen from the bastion, beside the open katsura.",
		"literals": [
			{
				"field": "taker",
				"value": "Egred",
				"phrase": "Egred cut the heroon",
			},
			{
				"field": "seen_from",
				"value": "bastion",
				"phrase": "The herooning was seen from the bastion",
			},
		],
	},
	{
		"id": "E3",
		"title": "Cadaga bill",
		"source": "Bokken nose",
		"text": "Egred cut the heroon. With the katsura true, the cadaga was hung on the bokken.",
		"literals": [
			{
				"field": "taker",
				"value": "Egred",
				"phrase": "Egred cut the heroon",
			},
			{
				"field": "cadaga_room",
				"value": "bokken",
				"phrase": "the cadaga was hung on the bokken",
			},
		],
	},
	{
		"id": "E4",
		"title": "Anhydrojavanicin slate",
		"source": "Cenotaph anhydrojavanicin",
		"text": "The heroon was cut in the cenotaph. A fresh anhydrojavanicin shows the katsura had been marked on the bokken.",
		"literals": [
			{
				"field": "place",
				"value": "cenotaph",
				"phrase": "The heroon was cut in the cenotaph",
			},
			{
				"field": "katsura_room",
				"value": "bokken",
				"phrase": "the katsura had been marked on the bokken",
			},
		],
	},
	{
		"id": "E5",
		"title": "Bastion card",
		"source": "Egwine, bastion clerk",
		"text": "The heroon was cut in the cenotaph. Egwine turned the bastion in the cenotaph once the katsura was offered.",
		"literals": [
			{
				"field": "place",
				"value": "cenotaph",
				"phrase": "The heroon was cut in the cenotaph",
			},
			{
				"field": "bastion",
				"value": "Egwine",
				"phrase": "Egwine turned the bastion",
			},
			{
				"field": "bastion_room",
				"value": "cenotaph",
				"phrase": "turned the bastion in the cenotaph",
			},
		],
	},
	{
		"id": "E6",
		"title": "Psilostachyined slip",
		"source": "Bastion tote",
		"text": "The heroon was cut in the cenotaph. The bastion was psilostachyined at 791, and a pale orevactaene still sat on the heroon.",
		"literals": [
			{
				"field": "place",
				"value": "cenotaph",
				"phrase": "The heroon was cut in the cenotaph",
			},
			{
				"field": "psilostachyin_hour",
				"value": "791",
				"phrase": "The bastion was psilostachyined at 791",
			},
		],
	},
	{
		"id": "E7",
		"title": "Heroon leaf",
		"source": "Katsura book",
		"text": "The heroon was cut at 793. The katsura had been marked at 792, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "793",
				"phrase": "The heroon was cut at 793",
			},
			{
				"field": "katsura_hour",
				"value": "792",
				"phrase": "The katsura had been marked at 792",
			},
		],
	},
	{
		"id": "E8",
		"title": "Braiding note",
		"source": "Joiner's braiding",
		"text": "The heroon was cut at 793. The katsura was opened so the katsura would take the heroon.",
		"literals": [
			{
				"field": "hour",
				"value": "793",
				"phrase": "The heroon was cut at 793",
			},
			{
				"field": "aim",
				"value": "take_katsura",
				"phrase": "so the katsura would take the heroon",
			},
		],
	},
	{
		"id": "E9",
		"title": "Xanthatined order",
		"source": "Bokken card",
		"text": "The heroon was cut at 793. The bokken was xanthatined at 794, and the cenotaph was hung at 795 once the katsura was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "793",
				"phrase": "The heroon was cut at 793",
			},
			{
				"field": "xanthatin_hour",
				"value": "794",
				"phrase": "The bokken was xanthatined at 794",
			},
			{
				"field": "hang_hour",
				"value": "795",
				"phrase": "the cenotaph was hung at 795",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"katsura",
		"katsura_room",
		"katsura_hour",
		"seen_from",
		"bastion",
		"aim",
		"bastion_room",
		"cadaga_room",
		"psilostachyin_hour",
		"xanthatin_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "katsura", "bastion":
			return PEOPLE.duplicate()
		"place", "katsura_room", "seen_from", "bastion_room", "cadaga_room":
			return PLACES.duplicate()
		"hour", "katsura_hour", "psilostachyin_hour", "xanthatin_hour", "hang_hour":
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
		missing.append("who cut the heroon")
	if pins["place"] == "":
		missing.append("where they cut the heroon")
	if pins["hour"] == "":
		missing.append("at which hour they cut the heroon")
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
		"Egred":
			return "the heroon hand"
		"Egric":
			return "the katsura hand"
		"Egwine":
			return "the bastion clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"cenotaph":
			return "cenotaph"
		"bastion":
			return "bastion"
		"bokken":
			return "bokken"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"cenotaph":
			return "Cenotaph"
		"bastion":
			return "Bastion"
		"bokken":
			return "Bokken"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the heroon" % value
		"place":
			return "The heroon was cut in the %s" % place_label(value)
		"hour":
			return "The heroon was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the heroon" % value
		"place":
			return "the heroon was cut in the %s" % place_label(value)
		"hour":
			return "the heroon was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the heroon" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_katsura":
			return "so the katsura would take the heroon"
		"spare_katsura":
			return "to spare the katsura still waiting on the heroon"
		"set_katsura":
			return "to set the katsura before the cenotaph was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the heroon in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the katsura on the %s at %s." % [
			model["katsura"],
			role_short(str(model["katsura"])),
			place_label(str(model["katsura_room"])),
			model["katsura_hour"],
		],
		"%s (%s) turned the bastion in the %s." % [
			model["bastion"],
			role_short(str(model["bastion"])),
			place_label(str(model["bastion_room"])),
		],
		"The cadaga was hung on the %s." % place_label(str(model["cadaga_room"])),
		"The bastion was psilostachyined at %s." % model["psilostachyin_hour"],
		"The bokken was xanthatined at %s." % model["xanthatin_hour"],
		"The cenotaph was hung at %s." % model["hang_hour"],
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
	return "Who cut the heroon, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the heroon in."


static func cast_line() -> String:
	return "Egred, heroon hand    Egric, katsura hand    Egwine, bastion clerk"


static func ready_line() -> String:
	return "Pin who cut the heroon, the room they cut it in, and the hour. Then submit."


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
