extends RefCounted

# The nonfoil.
#
# The player pins three facts about the cutting: who, the room the nonfoil was
# cut in, and the hour. The timeline also records who marked the afromosia, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the pyx, where that turn was made, why the nonfoil was cut, where
# the granadillo was hung, when the pyx was pulegoneed, when the sashigane was carvoneed, and
# when the privy was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The nonfoil"
const FILE_CODE := "CW-91"
const BLURB := "The nonfoil left its peg at the joiner's howel. Name who cut the nonfoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Waltheof", "Gospatric", "Dunstan"]
const PLACES: Array[String] = ["privy", "pyx", "sashigane"]
const HOURS: Array[String] = ["396", "397", "398", "399", "400"]
const AIMS: Array[String] = ["take_afromosia", "spare_afromosia", "set_afromosia"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Afromosia chit",
		"source": "Gospatric, afromosia hand",
		"text": "Waltheof cut the nonfoil. Gospatric had marked the afromosia, and a pale jatamansin still clung to the nonfoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Waltheof",
				"phrase": "Waltheof cut the nonfoil",
			},
			{
				"field": "afromosia",
				"value": "Gospatric",
				"phrase": "Gospatric had marked the afromosia",
			},
		],
	},
	{
		"id": "E2",
		"title": "Graveolone sight",
		"source": "Pyx graveolone",
		"text": "Waltheof cut the nonfoil. The nonfoiling was seen from the pyx, beside the open afromosia.",
		"literals": [
			{
				"field": "taker",
				"value": "Waltheof",
				"phrase": "Waltheof cut the nonfoil",
			},
			{
				"field": "seen_from",
				"value": "pyx",
				"phrase": "The nonfoiling was seen from the pyx",
			},
		],
	},
	{
		"id": "E3",
		"title": "Granadillo bill",
		"source": "Sashigane nose",
		"text": "Waltheof cut the nonfoil. With the afromosia true, the granadillo was hung on the sashigane.",
		"literals": [
			{
				"field": "taker",
				"value": "Waltheof",
				"phrase": "Waltheof cut the nonfoil",
			},
			{
				"field": "granadillo_room",
				"value": "sashigane",
				"phrase": "the granadillo was hung on the sashigane",
			},
		],
	},
	{
		"id": "E4",
		"title": "Toddalolactone slate",
		"source": "Privy toddalolactone",
		"text": "The nonfoil was cut in the privy. A fresh toddalolactone shows the afromosia had been marked on the sashigane.",
		"literals": [
			{
				"field": "place",
				"value": "privy",
				"phrase": "The nonfoil was cut in the privy",
			},
			{
				"field": "afromosia_room",
				"value": "sashigane",
				"phrase": "the afromosia had been marked on the sashigane",
			},
		],
	},
	{
		"id": "E5",
		"title": "Pyx card",
		"source": "Dunstan, pyx clerk",
		"text": "The nonfoil was cut in the privy. Dunstan turned the pyx in the privy once the afromosia was offered.",
		"literals": [
			{
				"field": "place",
				"value": "privy",
				"phrase": "The nonfoil was cut in the privy",
			},
			{
				"field": "pyx",
				"value": "Dunstan",
				"phrase": "Dunstan turned the pyx",
			},
			{
				"field": "pyx_room",
				"value": "privy",
				"phrase": "turned the pyx in the privy",
			},
		],
	},
	{
		"id": "E6",
		"title": "Pulegoneed slip",
		"source": "Pyx tote",
		"text": "The nonfoil was cut in the privy. The pyx was pulegoneed at 396, and a pale selinidin still sat on the nonfoil.",
		"literals": [
			{
				"field": "place",
				"value": "privy",
				"phrase": "The nonfoil was cut in the privy",
			},
			{
				"field": "pulegone_hour",
				"value": "396",
				"phrase": "The pyx was pulegoneed at 396",
			},
		],
	},
	{
		"id": "E7",
		"title": "Nonfoil leaf",
		"source": "Afromosia book",
		"text": "The nonfoil was cut at 398. The afromosia had been marked at 397, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "398",
				"phrase": "The nonfoil was cut at 398",
			},
			{
				"field": "afromosia_hour",
				"value": "397",
				"phrase": "The afromosia had been marked at 397",
			},
		],
	},
	{
		"id": "E8",
		"title": "Howel note",
		"source": "Joiner's howel",
		"text": "The nonfoil was cut at 398. The afromosia was opened so the afromosia would take the nonfoil.",
		"literals": [
			{
				"field": "hour",
				"value": "398",
				"phrase": "The nonfoil was cut at 398",
			},
			{
				"field": "aim",
				"value": "take_afromosia",
				"phrase": "so the afromosia would take the nonfoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Carvoneed order",
		"source": "Sashigane card",
		"text": "The nonfoil was cut at 398. The sashigane was carvoneed at 399, and the privy was hung at 400 once the afromosia was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "398",
				"phrase": "The nonfoil was cut at 398",
			},
			{
				"field": "carvone_hour",
				"value": "399",
				"phrase": "The sashigane was carvoneed at 399",
			},
			{
				"field": "hang_hour",
				"value": "400",
				"phrase": "the privy was hung at 400",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"afromosia",
		"afromosia_room",
		"afromosia_hour",
		"seen_from",
		"pyx",
		"aim",
		"pyx_room",
		"granadillo_room",
		"pulegone_hour",
		"carvone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "afromosia", "pyx":
			return PEOPLE.duplicate()
		"place", "afromosia_room", "seen_from", "pyx_room", "granadillo_room":
			return PLACES.duplicate()
		"hour", "afromosia_hour", "pulegone_hour", "carvone_hour", "hang_hour":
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
		missing.append("who cut the nonfoil")
	if pins["place"] == "":
		missing.append("where they cut the nonfoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the nonfoil")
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
		"Waltheof":
			return "the nonfoil hand"
		"Gospatric":
			return "the afromosia hand"
		"Dunstan":
			return "the pyx clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"privy":
			return "privy"
		"pyx":
			return "pyx"
		"sashigane":
			return "sashigane"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"privy":
			return "Privy"
		"pyx":
			return "Pyx"
		"sashigane":
			return "Sashigane"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the nonfoil" % value
		"place":
			return "The nonfoil was cut in the %s" % place_label(value)
		"hour":
			return "The nonfoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the nonfoil" % value
		"place":
			return "the nonfoil was cut in the %s" % place_label(value)
		"hour":
			return "the nonfoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the nonfoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_afromosia":
			return "so the afromosia would take the nonfoil"
		"spare_afromosia":
			return "to spare the afromosia still waiting on the nonfoil"
		"set_afromosia":
			return "to set the afromosia before the privy was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the nonfoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the afromosia on the %s at %s." % [
			model["afromosia"],
			role_short(str(model["afromosia"])),
			place_label(str(model["afromosia_room"])),
			model["afromosia_hour"],
		],
		"%s (%s) turned the pyx in the %s." % [
			model["pyx"],
			role_short(str(model["pyx"])),
			place_label(str(model["pyx_room"])),
		],
		"The granadillo was hung on the %s." % place_label(str(model["granadillo_room"])),
		"The pyx was pulegoneed at %s." % model["pulegone_hour"],
		"The sashigane was carvoneed at %s." % model["carvone_hour"],
		"The privy was hung at %s." % model["hang_hour"],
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
	return "Who cut the nonfoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the nonfoil in."


static func cast_line() -> String:
	return "Waltheof, nonfoil hand    Gospatric, afromosia hand    Dunstan, pyx clerk"


static func ready_line() -> String:
	return "Pin who cut the nonfoil, the room they cut it in, and the hour. Then submit."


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
