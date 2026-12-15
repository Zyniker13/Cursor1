extends RefCounted

# The statua.
#
# The player pins three facts about the cutting: who, the room the statua was
# cut in, and the hour. The timeline also records who marked the rengas, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the merlon, where that turn was made, why the statua was cut, where
# the keranji was hung, when the merlon was piperitoneed, when the kontos was eucalyptoled, and
# when the katholikon was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The statua"
const FILE_CODE := "CW-149"
const BLURB := "The statua left its peg at the joiner's carrick. Name who cut the statua, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Unspac", "Aelfgar", "Aelfnoth"]
const PLACES: Array[String] = ["katholikon", "merlon", "kontos"]
const HOURS: Array[String] = ["686", "687", "688", "689", "690"]
const AIMS: Array[String] = ["take_rengas", "spare_rengas", "set_rengas"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Rengas chit",
		"source": "Aelfgar, rengas hand",
		"text": "Unspac cut the statua. Aelfgar had marked the rengas, and a pale cascaroside still clung to the statua.",
		"literals": [
			{
				"field": "taker",
				"value": "Unspac",
				"phrase": "Unspac cut the statua",
			},
			{
				"field": "rengas",
				"value": "Aelfgar",
				"phrase": "Aelfgar had marked the rengas",
			},
		],
	},
	{
		"id": "E2",
		"title": "Aloesin sight",
		"source": "Merlon aloesin",
		"text": "Unspac cut the statua. The statuaing was seen from the merlon, beside the open rengas.",
		"literals": [
			{
				"field": "taker",
				"value": "Unspac",
				"phrase": "Unspac cut the statua",
			},
			{
				"field": "seen_from",
				"value": "merlon",
				"phrase": "The statuaing was seen from the merlon",
			},
		],
	},
	{
		"id": "E3",
		"title": "Keranji bill",
		"source": "Kontos nose",
		"text": "Unspac cut the statua. With the rengas true, the keranji was hung on the kontos.",
		"literals": [
			{
				"field": "taker",
				"value": "Unspac",
				"phrase": "Unspac cut the statua",
			},
			{
				"field": "keranji_room",
				"value": "kontos",
				"phrase": "the keranji was hung on the kontos",
			},
		],
	},
	{
		"id": "E4",
		"title": "Chrysarobin slate",
		"source": "Katholikon chrysarobin",
		"text": "The statua was cut in the katholikon. A fresh chrysarobin shows the rengas had been marked on the kontos.",
		"literals": [
			{
				"field": "place",
				"value": "katholikon",
				"phrase": "The statua was cut in the katholikon",
			},
			{
				"field": "rengas_room",
				"value": "kontos",
				"phrase": "the rengas had been marked on the kontos",
			},
		],
	},
	{
		"id": "E5",
		"title": "Merlon card",
		"source": "Aelfnoth, merlon clerk",
		"text": "The statua was cut in the katholikon. Aelfnoth turned the merlon in the katholikon once the rengas was offered.",
		"literals": [
			{
				"field": "place",
				"value": "katholikon",
				"phrase": "The statua was cut in the katholikon",
			},
			{
				"field": "merlon",
				"value": "Aelfnoth",
				"phrase": "Aelfnoth turned the merlon",
			},
			{
				"field": "merlon_room",
				"value": "katholikon",
				"phrase": "turned the merlon in the katholikon",
			},
		],
	},
	{
		"id": "E6",
		"title": "Piperitoneed slip",
		"source": "Merlon tote",
		"text": "The statua was cut in the katholikon. The merlon was piperitoneed at 686, and a pale aloenin still sat on the statua.",
		"literals": [
			{
				"field": "place",
				"value": "katholikon",
				"phrase": "The statua was cut in the katholikon",
			},
			{
				"field": "piperitone_hour",
				"value": "686",
				"phrase": "The merlon was piperitoneed at 686",
			},
		],
	},
	{
		"id": "E7",
		"title": "Statua leaf",
		"source": "Rengas book",
		"text": "The statua was cut at 688. The rengas had been marked at 687, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "688",
				"phrase": "The statua was cut at 688",
			},
			{
				"field": "rengas_hour",
				"value": "687",
				"phrase": "The rengas had been marked at 687",
			},
		],
	},
	{
		"id": "E8",
		"title": "Carrick note",
		"source": "Joiner's carrick",
		"text": "The statua was cut at 688. The rengas was opened so the rengas would take the statua.",
		"literals": [
			{
				"field": "hour",
				"value": "688",
				"phrase": "The statua was cut at 688",
			},
			{
				"field": "aim",
				"value": "take_rengas",
				"phrase": "so the rengas would take the statua",
			},
		],
	},
	{
		"id": "E9",
		"title": "Eucalyptoled order",
		"source": "Kontos card",
		"text": "The statua was cut at 688. The kontos was eucalyptoled at 689, and the katholikon was hung at 690 once the rengas was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "688",
				"phrase": "The statua was cut at 688",
			},
			{
				"field": "eucalyptol_hour",
				"value": "689",
				"phrase": "The kontos was eucalyptoled at 689",
			},
			{
				"field": "hang_hour",
				"value": "690",
				"phrase": "the katholikon was hung at 690",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"rengas",
		"rengas_room",
		"rengas_hour",
		"seen_from",
		"merlon",
		"aim",
		"merlon_room",
		"keranji_room",
		"piperitone_hour",
		"eucalyptol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "rengas", "merlon":
			return PEOPLE.duplicate()
		"place", "rengas_room", "seen_from", "merlon_room", "keranji_room":
			return PLACES.duplicate()
		"hour", "rengas_hour", "piperitone_hour", "eucalyptol_hour", "hang_hour":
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
		missing.append("who cut the statua")
	if pins["place"] == "":
		missing.append("where they cut the statua")
	if pins["hour"] == "":
		missing.append("at which hour they cut the statua")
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
		"Unspac":
			return "the statua hand"
		"Aelfgar":
			return "the rengas hand"
		"Aelfnoth":
			return "the merlon clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"katholikon":
			return "katholikon"
		"merlon":
			return "merlon"
		"kontos":
			return "kontos"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"katholikon":
			return "Katholikon"
		"merlon":
			return "Merlon"
		"kontos":
			return "Kontos"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the statua" % value
		"place":
			return "The statua was cut in the %s" % place_label(value)
		"hour":
			return "The statua was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the statua" % value
		"place":
			return "the statua was cut in the %s" % place_label(value)
		"hour":
			return "the statua was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the statua" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_rengas":
			return "so the rengas would take the statua"
		"spare_rengas":
			return "to spare the rengas still waiting on the statua"
		"set_rengas":
			return "to set the rengas before the katholikon was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the statua in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the rengas on the %s at %s." % [
			model["rengas"],
			role_short(str(model["rengas"])),
			place_label(str(model["rengas_room"])),
			model["rengas_hour"],
		],
		"%s (%s) turned the merlon in the %s." % [
			model["merlon"],
			role_short(str(model["merlon"])),
			place_label(str(model["merlon_room"])),
		],
		"The keranji was hung on the %s." % place_label(str(model["keranji_room"])),
		"The merlon was piperitoneed at %s." % model["piperitone_hour"],
		"The kontos was eucalyptoled at %s." % model["eucalyptol_hour"],
		"The katholikon was hung at %s." % model["hang_hour"],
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
	return "Who cut the statua, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the statua in."


static func cast_line() -> String:
	return "Unspac, statua hand    Aelfgar, rengas hand    Aelfnoth, merlon clerk"


static func ready_line() -> String:
	return "Pin who cut the statua, the room they cut it in, and the hour. Then submit."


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
