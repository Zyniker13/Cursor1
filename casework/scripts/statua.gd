extends RefCounted

# The statua.
#
# The player pins three facts about the cutting: who, the room the statua was
# cut in, and the hour. The timeline also records who marked the merawan, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the splay, where that turn was made, why the statua was cut, where
# the merpauh was hung, when the splay was piperitoneed, when the kontos was eucalyptoled, and
# when the katholikon was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The statua"
const FILE_CODE := "CW-149"
const BLURB := "The statua left its peg at the joiner's dogshank. Name who cut the statua, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Unspac", "Anscher", "Ansketel"]
const PLACES: Array[String] = ["katholikon", "splay", "kontos"]
const HOURS: Array[String] = ["686", "687", "688", "689", "690"]
const AIMS: Array[String] = ["take_merawan", "spare_merawan", "set_merawan"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Merawan chit",
		"source": "Anscher, merawan hand",
		"text": "Unspac cut the statua. Anscher had marked the merawan, and a pale eugenylacetate still clung to the statua.",
		"literals": [
			{
				"field": "taker",
				"value": "Unspac",
				"phrase": "Unspac cut the statua",
			},
			{
				"field": "merawan",
				"value": "Anscher",
				"phrase": "Anscher had marked the merawan",
			},
		],
	},
	{
		"id": "E2",
		"title": "Ferulic sight",
		"source": "Splay ferulic",
		"text": "Unspac cut the statua. The statuaing was seen from the splay, beside the open merawan.",
		"literals": [
			{
				"field": "taker",
				"value": "Unspac",
				"phrase": "Unspac cut the statua",
			},
			{
				"field": "seen_from",
				"value": "splay",
				"phrase": "The statuaing was seen from the splay",
			},
		],
	},
	{
		"id": "E3",
		"title": "Merpauh bill",
		"source": "Kontos nose",
		"text": "Unspac cut the statua. With the merawan true, the merpauh was hung on the kontos.",
		"literals": [
			{
				"field": "taker",
				"value": "Unspac",
				"phrase": "Unspac cut the statua",
			},
			{
				"field": "merpauh_room",
				"value": "kontos",
				"phrase": "the merpauh was hung on the kontos",
			},
		],
	},
	{
		"id": "E4",
		"title": "Sinapic slate",
		"source": "Katholikon sinapic",
		"text": "The statua was cut in the katholikon. A fresh sinapic shows the merawan had been marked on the kontos.",
		"literals": [
			{
				"field": "place",
				"value": "katholikon",
				"phrase": "The statua was cut in the katholikon",
			},
			{
				"field": "merawan_room",
				"value": "kontos",
				"phrase": "the merawan had been marked on the kontos",
			},
		],
	},
	{
		"id": "E5",
		"title": "Splay card",
		"source": "Ansketel, splay clerk",
		"text": "The statua was cut in the katholikon. Ansketel turned the splay in the katholikon once the merawan was offered.",
		"literals": [
			{
				"field": "place",
				"value": "katholikon",
				"phrase": "The statua was cut in the katholikon",
			},
			{
				"field": "splay",
				"value": "Ansketel",
				"phrase": "Ansketel turned the splay",
			},
			{
				"field": "splay_room",
				"value": "katholikon",
				"phrase": "turned the splay in the katholikon",
			},
		],
	},
	{
		"id": "E6",
		"title": "Piperitoneed slip",
		"source": "Splay tote",
		"text": "The statua was cut in the katholikon. The splay was piperitoneed at 686, and a pale caffeic still sat on the statua.",
		"literals": [
			{
				"field": "place",
				"value": "katholikon",
				"phrase": "The statua was cut in the katholikon",
			},
			{
				"field": "piperitone_hour",
				"value": "686",
				"phrase": "The splay was piperitoneed at 686",
			},
		],
	},
	{
		"id": "E7",
		"title": "Statua leaf",
		"source": "Merawan book",
		"text": "The statua was cut at 688. The merawan had been marked at 687, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "688",
				"phrase": "The statua was cut at 688",
			},
			{
				"field": "merawan_hour",
				"value": "687",
				"phrase": "The merawan had been marked at 687",
			},
		],
	},
	{
		"id": "E8",
		"title": "Dogshank note",
		"source": "Joiner's dogshank",
		"text": "The statua was cut at 688. The merawan was opened so the merawan would take the statua.",
		"literals": [
			{
				"field": "hour",
				"value": "688",
				"phrase": "The statua was cut at 688",
			},
			{
				"field": "aim",
				"value": "take_merawan",
				"phrase": "so the merawan would take the statua",
			},
		],
	},
	{
		"id": "E9",
		"title": "Eucalyptoled order",
		"source": "Kontos card",
		"text": "The statua was cut at 688. The kontos was eucalyptoled at 689, and the katholikon was hung at 690 once the merawan was dry.",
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
		"merawan",
		"merawan_room",
		"merawan_hour",
		"seen_from",
		"splay",
		"aim",
		"splay_room",
		"merpauh_room",
		"piperitone_hour",
		"eucalyptol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "merawan", "splay":
			return PEOPLE.duplicate()
		"place", "merawan_room", "seen_from", "splay_room", "merpauh_room":
			return PLACES.duplicate()
		"hour", "merawan_hour", "piperitone_hour", "eucalyptol_hour", "hang_hour":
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
		"Anscher":
			return "the merawan hand"
		"Ansketel":
			return "the splay clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"katholikon":
			return "katholikon"
		"splay":
			return "splay"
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
		"splay":
			return "Splay"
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
		"take_merawan":
			return "so the merawan would take the statua"
		"spare_merawan":
			return "to spare the merawan still waiting on the statua"
		"set_merawan":
			return "to set the merawan before the katholikon was hung"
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
		"%s (%s) marked the merawan on the %s at %s." % [
			model["merawan"],
			role_short(str(model["merawan"])),
			place_label(str(model["merawan_room"])),
			model["merawan_hour"],
		],
		"%s (%s) turned the splay in the %s." % [
			model["splay"],
			role_short(str(model["splay"])),
			place_label(str(model["splay_room"])),
		],
		"The merpauh was hung on the %s." % place_label(str(model["merpauh_room"])),
		"The splay was piperitoneed at %s." % model["piperitone_hour"],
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
	return "Unspac, statua hand    Anscher, merawan hand    Ansketel, splay clerk"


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
