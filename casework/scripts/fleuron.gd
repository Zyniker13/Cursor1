extends RefCounted

# The fleuron.
#
# The player pins three facts about the cutting: who, the room the fleuron was
# cut in, and the hour. The timeline also records who marked the frake, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the gablet, where that turn was made, why the fleuron was cut, where
# the vinhatico was hung, when the gablet was khusinoled, when the uchigatana was curcumoled, and
# when the daystair was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The fleuron"
const FILE_CODE := "CW-110"
const BLURB := "The fleuron left its peg at the joiner's pendant. Name who cut the fleuron, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Nigel", "Warner", "Fulbert"]
const PLACES: Array[String] = ["daystair", "gablet", "uchigatana"]
const HOURS: Array[String] = ["491", "492", "493", "494", "495"]
const AIMS: Array[String] = ["take_frake", "spare_frake", "set_frake"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Frake chit",
		"source": "Warner, frake hand",
		"text": "Nigel cut the fleuron. Warner had marked the frake, and a pale penduletin still clung to the fleuron.",
		"literals": [
			{
				"field": "taker",
				"value": "Nigel",
				"phrase": "Nigel cut the fleuron",
			},
			{
				"field": "frake",
				"value": "Warner",
				"phrase": "Warner had marked the frake",
			},
		],
	},
	{
		"id": "E2",
		"title": "Auranetin sight",
		"source": "Gablet auranetin",
		"text": "Nigel cut the fleuron. The fleuroning was seen from the gablet, beside the open frake.",
		"literals": [
			{
				"field": "taker",
				"value": "Nigel",
				"phrase": "Nigel cut the fleuron",
			},
			{
				"field": "seen_from",
				"value": "gablet",
				"phrase": "The fleuroning was seen from the gablet",
			},
		],
	},
	{
		"id": "E3",
		"title": "Vinhatico bill",
		"source": "Uchigatana nose",
		"text": "Nigel cut the fleuron. With the frake true, the vinhatico was hung on the uchigatana.",
		"literals": [
			{
				"field": "taker",
				"value": "Nigel",
				"phrase": "Nigel cut the fleuron",
			},
			{
				"field": "vinhatico_room",
				"value": "uchigatana",
				"phrase": "the vinhatico was hung on the uchigatana",
			},
		],
	},
	{
		"id": "E4",
		"title": "Chrysoeriol slate",
		"source": "Daystair chrysoeriol",
		"text": "The fleuron was cut in the daystair. A fresh chrysoeriol shows the frake had been marked on the uchigatana.",
		"literals": [
			{
				"field": "place",
				"value": "daystair",
				"phrase": "The fleuron was cut in the daystair",
			},
			{
				"field": "frake_room",
				"value": "uchigatana",
				"phrase": "the frake had been marked on the uchigatana",
			},
		],
	},
	{
		"id": "E5",
		"title": "Gablet card",
		"source": "Fulbert, gablet clerk",
		"text": "The fleuron was cut in the daystair. Fulbert turned the gablet in the daystair once the frake was offered.",
		"literals": [
			{
				"field": "place",
				"value": "daystair",
				"phrase": "The fleuron was cut in the daystair",
			},
			{
				"field": "gablet",
				"value": "Fulbert",
				"phrase": "Fulbert turned the gablet",
			},
			{
				"field": "gablet_room",
				"value": "daystair",
				"phrase": "turned the gablet in the daystair",
			},
		],
	},
	{
		"id": "E6",
		"title": "Khusinoled slip",
		"source": "Gablet tote",
		"text": "The fleuron was cut in the daystair. The gablet was khusinoled at 491, and a pale artemetin still sat on the fleuron.",
		"literals": [
			{
				"field": "place",
				"value": "daystair",
				"phrase": "The fleuron was cut in the daystair",
			},
			{
				"field": "khusinol_hour",
				"value": "491",
				"phrase": "The gablet was khusinoled at 491",
			},
		],
	},
	{
		"id": "E7",
		"title": "Fleuron leaf",
		"source": "Frake book",
		"text": "The fleuron was cut at 493. The frake had been marked at 492, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "493",
				"phrase": "The fleuron was cut at 493",
			},
			{
				"field": "frake_hour",
				"value": "492",
				"phrase": "The frake had been marked at 492",
			},
		],
	},
	{
		"id": "E8",
		"title": "Pendant note",
		"source": "Joiner's pendant",
		"text": "The fleuron was cut at 493. The frake was opened so the frake would take the fleuron.",
		"literals": [
			{
				"field": "hour",
				"value": "493",
				"phrase": "The fleuron was cut at 493",
			},
			{
				"field": "aim",
				"value": "take_frake",
				"phrase": "so the frake would take the fleuron",
			},
		],
	},
	{
		"id": "E9",
		"title": "Curcumoled order",
		"source": "Uchigatana card",
		"text": "The fleuron was cut at 493. The uchigatana was curcumoled at 494, and the daystair was hung at 495 once the frake was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "493",
				"phrase": "The fleuron was cut at 493",
			},
			{
				"field": "curcumol_hour",
				"value": "494",
				"phrase": "The uchigatana was curcumoled at 494",
			},
			{
				"field": "hang_hour",
				"value": "495",
				"phrase": "the daystair was hung at 495",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"frake",
		"frake_room",
		"frake_hour",
		"seen_from",
		"gablet",
		"aim",
		"gablet_room",
		"vinhatico_room",
		"khusinol_hour",
		"curcumol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "frake", "gablet":
			return PEOPLE.duplicate()
		"place", "frake_room", "seen_from", "gablet_room", "vinhatico_room":
			return PLACES.duplicate()
		"hour", "frake_hour", "khusinol_hour", "curcumol_hour", "hang_hour":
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
		missing.append("who cut the fleuron")
	if pins["place"] == "":
		missing.append("where they cut the fleuron")
	if pins["hour"] == "":
		missing.append("at which hour they cut the fleuron")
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
		"Nigel":
			return "the fleuron hand"
		"Warner":
			return "the frake hand"
		"Fulbert":
			return "the gablet clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"daystair":
			return "daystair"
		"gablet":
			return "gablet"
		"uchigatana":
			return "uchigatana"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"daystair":
			return "Daystair"
		"gablet":
			return "Gablet"
		"uchigatana":
			return "Uchigatana"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the fleuron" % value
		"place":
			return "The fleuron was cut in the %s" % place_label(value)
		"hour":
			return "The fleuron was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the fleuron" % value
		"place":
			return "the fleuron was cut in the %s" % place_label(value)
		"hour":
			return "the fleuron was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the fleuron" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_frake":
			return "so the frake would take the fleuron"
		"spare_frake":
			return "to spare the frake still waiting on the fleuron"
		"set_frake":
			return "to set the frake before the daystair was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the fleuron in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the frake on the %s at %s." % [
			model["frake"],
			role_short(str(model["frake"])),
			place_label(str(model["frake_room"])),
			model["frake_hour"],
		],
		"%s (%s) turned the gablet in the %s." % [
			model["gablet"],
			role_short(str(model["gablet"])),
			place_label(str(model["gablet_room"])),
		],
		"The vinhatico was hung on the %s." % place_label(str(model["vinhatico_room"])),
		"The gablet was khusinoled at %s." % model["khusinol_hour"],
		"The uchigatana was curcumoled at %s." % model["curcumol_hour"],
		"The daystair was hung at %s." % model["hang_hour"],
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
	return "Who cut the fleuron, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the fleuron in."


static func cast_line() -> String:
	return "Nigel, fleuron hand    Warner, frake hand    Fulbert, gablet clerk"


static func ready_line() -> String:
	return "Pin who cut the fleuron, the room they cut it in, and the hour. Then submit."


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
