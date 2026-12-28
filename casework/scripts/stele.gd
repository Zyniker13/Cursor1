extends RefCounted

# The stele.
#
# The player pins three facts about the cutting: who, the room the stele was
# cut in, and the hour. The timeline also records who marked the virola, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the baldacchino, where that turn was made, why the stele was cut, where
# the roxinho was hung, when the baldacchino was cadineneed, when the spontoon was muuroleneed, and
# when the latrine was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The stele"
const FILE_CODE := "CW-129"
const BLURB := "The stele left its peg at the joiner's robend. Name who cut the stele, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Reinald", "Rabel", "Ralf"]
const PLACES: Array[String] = ["latrine", "baldacchino", "spontoon"]
const HOURS: Array[String] = ["586", "587", "588", "589", "590"]
const AIMS: Array[String] = ["take_virola", "spare_virola", "set_virola"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Virola chit",
		"source": "Rabel, virola hand",
		"text": "Reinald cut the stele. Rabel had marked the virola, and a pale alizarin still clung to the stele.",
		"literals": [
			{
				"field": "taker",
				"value": "Reinald",
				"phrase": "Reinald cut the stele",
			},
			{
				"field": "virola",
				"value": "Rabel",
				"phrase": "Rabel had marked the virola",
			},
		],
	},
	{
		"id": "E2",
		"title": "Munjistin sight",
		"source": "Baldacchino munjistin",
		"text": "Reinald cut the stele. The steleing was seen from the baldacchino, beside the open virola.",
		"literals": [
			{
				"field": "taker",
				"value": "Reinald",
				"phrase": "Reinald cut the stele",
			},
			{
				"field": "seen_from",
				"value": "baldacchino",
				"phrase": "The steleing was seen from the baldacchino",
			},
		],
	},
	{
		"id": "E3",
		"title": "Roxinho bill",
		"source": "Spontoon nose",
		"text": "Reinald cut the stele. With the virola true, the roxinho was hung on the spontoon.",
		"literals": [
			{
				"field": "taker",
				"value": "Reinald",
				"phrase": "Reinald cut the stele",
			},
			{
				"field": "roxinho_room",
				"value": "spontoon",
				"phrase": "the roxinho was hung on the spontoon",
			},
		],
	},
	{
		"id": "E4",
		"title": "Lucidin slate",
		"source": "Latrine lucidin",
		"text": "The stele was cut in the latrine. A fresh lucidin shows the virola had been marked on the spontoon.",
		"literals": [
			{
				"field": "place",
				"value": "latrine",
				"phrase": "The stele was cut in the latrine",
			},
			{
				"field": "virola_room",
				"value": "spontoon",
				"phrase": "the virola had been marked on the spontoon",
			},
		],
	},
	{
		"id": "E5",
		"title": "Baldacchino card",
		"source": "Ralf, baldacchino clerk",
		"text": "The stele was cut in the latrine. Ralf turned the baldacchino in the latrine once the virola was offered.",
		"literals": [
			{
				"field": "place",
				"value": "latrine",
				"phrase": "The stele was cut in the latrine",
			},
			{
				"field": "baldacchino",
				"value": "Ralf",
				"phrase": "Ralf turned the baldacchino",
			},
			{
				"field": "baldacchino_room",
				"value": "latrine",
				"phrase": "turned the baldacchino in the latrine",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cadineneed slip",
		"source": "Baldacchino tote",
		"text": "The stele was cut in the latrine. The baldacchino was cadineneed at 586, and a pale rubiadin still sat on the stele.",
		"literals": [
			{
				"field": "place",
				"value": "latrine",
				"phrase": "The stele was cut in the latrine",
			},
			{
				"field": "cadinene_hour",
				"value": "586",
				"phrase": "The baldacchino was cadineneed at 586",
			},
		],
	},
	{
		"id": "E7",
		"title": "Stele leaf",
		"source": "Virola book",
		"text": "The stele was cut at 588. The virola had been marked at 587, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "588",
				"phrase": "The stele was cut at 588",
			},
			{
				"field": "virola_hour",
				"value": "587",
				"phrase": "The virola had been marked at 587",
			},
		],
	},
	{
		"id": "E8",
		"title": "Robend note",
		"source": "Joiner's robend",
		"text": "The stele was cut at 588. The virola was opened so the virola would take the stele.",
		"literals": [
			{
				"field": "hour",
				"value": "588",
				"phrase": "The stele was cut at 588",
			},
			{
				"field": "aim",
				"value": "take_virola",
				"phrase": "so the virola would take the stele",
			},
		],
	},
	{
		"id": "E9",
		"title": "Muuroleneed order",
		"source": "Spontoon card",
		"text": "The stele was cut at 588. The spontoon was muuroleneed at 589, and the latrine was hung at 590 once the virola was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "588",
				"phrase": "The stele was cut at 588",
			},
			{
				"field": "muurolene_hour",
				"value": "589",
				"phrase": "The spontoon was muuroleneed at 589",
			},
			{
				"field": "hang_hour",
				"value": "590",
				"phrase": "the latrine was hung at 590",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"virola",
		"virola_room",
		"virola_hour",
		"seen_from",
		"baldacchino",
		"aim",
		"baldacchino_room",
		"roxinho_room",
		"cadinene_hour",
		"muurolene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "virola", "baldacchino":
			return PEOPLE.duplicate()
		"place", "virola_room", "seen_from", "baldacchino_room", "roxinho_room":
			return PLACES.duplicate()
		"hour", "virola_hour", "cadinene_hour", "muurolene_hour", "hang_hour":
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
		missing.append("who cut the stele")
	if pins["place"] == "":
		missing.append("where they cut the stele")
	if pins["hour"] == "":
		missing.append("at which hour they cut the stele")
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
		"Reinald":
			return "the stele hand"
		"Rabel":
			return "the virola hand"
		"Ralf":
			return "the baldacchino clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"latrine":
			return "latrine"
		"baldacchino":
			return "baldacchino"
		"spontoon":
			return "spontoon"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"latrine":
			return "Latrine"
		"baldacchino":
			return "Baldacchino"
		"spontoon":
			return "Spontoon"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the stele" % value
		"place":
			return "The stele was cut in the %s" % place_label(value)
		"hour":
			return "The stele was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the stele" % value
		"place":
			return "the stele was cut in the %s" % place_label(value)
		"hour":
			return "the stele was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the stele" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_virola":
			return "so the virola would take the stele"
		"spare_virola":
			return "to spare the virola still waiting on the stele"
		"set_virola":
			return "to set the virola before the latrine was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the stele in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the virola on the %s at %s." % [
			model["virola"],
			role_short(str(model["virola"])),
			place_label(str(model["virola_room"])),
			model["virola_hour"],
		],
		"%s (%s) turned the baldacchino in the %s." % [
			model["baldacchino"],
			role_short(str(model["baldacchino"])),
			place_label(str(model["baldacchino_room"])),
		],
		"The roxinho was hung on the %s." % place_label(str(model["roxinho_room"])),
		"The baldacchino was cadineneed at %s." % model["cadinene_hour"],
		"The spontoon was muuroleneed at %s." % model["muurolene_hour"],
		"The latrine was hung at %s." % model["hang_hour"],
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
	return "Who cut the stele, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the stele in."


static func cast_line() -> String:
	return "Reinald, stele hand    Rabel, virola hand    Ralf, baldacchino clerk"


static func ready_line() -> String:
	return "Pin who cut the stele, the room they cut it in, and the hour. Then submit."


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
