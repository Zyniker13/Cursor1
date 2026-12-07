extends RefCounted

# The gargoyle.
#
# The player pins three facts about the cutting: who, the room the gargoyle was
# cut in, and the hour. The timeline also records who marked the dabema, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the louvre, where that turn was made, why the gargoyle was cut, where
# the douka was hung, when the louvre was rosifolioled, when the tonfa was pogostoled, and
# when the auditory was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The gargoyle"
const FILE_CODE := "CW-113"
const BLURB := "The gargoyle left its peg at the joiner's bowline. Name who cut the gargoyle, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Amaury", "Ernald", "Rainald"]
const PLACES: Array[String] = ["auditory", "louvre", "tonfa"]
const HOURS: Array[String] = ["506", "507", "508", "509", "510"]
const AIMS: Array[String] = ["take_dabema", "spare_dabema", "set_dabema"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Dabema chit",
		"source": "Ernald, dabema hand",
		"text": "Amaury cut the gargoyle. Ernald had marked the dabema, and a pale casticin still clung to the gargoyle.",
		"literals": [
			{
				"field": "taker",
				"value": "Amaury",
				"phrase": "Amaury cut the gargoyle",
			},
			{
				"field": "dabema",
				"value": "Ernald",
				"phrase": "Ernald had marked the dabema",
			},
		],
	},
	{
		"id": "E2",
		"title": "Cirsilineol sight",
		"source": "Louvre cirsilineol",
		"text": "Amaury cut the gargoyle. The gargoyleing was seen from the louvre, beside the open dabema.",
		"literals": [
			{
				"field": "taker",
				"value": "Amaury",
				"phrase": "Amaury cut the gargoyle",
			},
			{
				"field": "seen_from",
				"value": "louvre",
				"phrase": "The gargoyleing was seen from the louvre",
			},
		],
	},
	{
		"id": "E3",
		"title": "Douka bill",
		"source": "Tonfa nose",
		"text": "Amaury cut the gargoyle. With the dabema true, the douka was hung on the tonfa.",
		"literals": [
			{
				"field": "taker",
				"value": "Amaury",
				"phrase": "Amaury cut the gargoyle",
			},
			{
				"field": "douka_room",
				"value": "tonfa",
				"phrase": "the douka was hung on the tonfa",
			},
		],
	},
	{
		"id": "E4",
		"title": "Jaceosidin slate",
		"source": "Auditory jaceosidin",
		"text": "The gargoyle was cut in the auditory. A fresh jaceosidin shows the dabema had been marked on the tonfa.",
		"literals": [
			{
				"field": "place",
				"value": "auditory",
				"phrase": "The gargoyle was cut in the auditory",
			},
			{
				"field": "dabema_room",
				"value": "tonfa",
				"phrase": "the dabema had been marked on the tonfa",
			},
		],
	},
	{
		"id": "E5",
		"title": "Louvre card",
		"source": "Rainald, louvre clerk",
		"text": "The gargoyle was cut in the auditory. Rainald turned the louvre in the auditory once the dabema was offered.",
		"literals": [
			{
				"field": "place",
				"value": "auditory",
				"phrase": "The gargoyle was cut in the auditory",
			},
			{
				"field": "louvre",
				"value": "Rainald",
				"phrase": "Rainald turned the louvre",
			},
			{
				"field": "louvre_room",
				"value": "auditory",
				"phrase": "turned the louvre in the auditory",
			},
		],
	},
	{
		"id": "E6",
		"title": "Rosifolioled slip",
		"source": "Louvre tote",
		"text": "The gargoyle was cut in the auditory. The louvre was rosifolioled at 506, and a pale eupatorin still sat on the gargoyle.",
		"literals": [
			{
				"field": "place",
				"value": "auditory",
				"phrase": "The gargoyle was cut in the auditory",
			},
			{
				"field": "rosifoliol_hour",
				"value": "506",
				"phrase": "The louvre was rosifolioled at 506",
			},
		],
	},
	{
		"id": "E7",
		"title": "Gargoyle leaf",
		"source": "Dabema book",
		"text": "The gargoyle was cut at 508. The dabema had been marked at 507, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "508",
				"phrase": "The gargoyle was cut at 508",
			},
			{
				"field": "dabema_hour",
				"value": "507",
				"phrase": "The dabema had been marked at 507",
			},
		],
	},
	{
		"id": "E8",
		"title": "Bowline note",
		"source": "Joiner's bowline",
		"text": "The gargoyle was cut at 508. The dabema was opened so the dabema would take the gargoyle.",
		"literals": [
			{
				"field": "hour",
				"value": "508",
				"phrase": "The gargoyle was cut at 508",
			},
			{
				"field": "aim",
				"value": "take_dabema",
				"phrase": "so the dabema would take the gargoyle",
			},
		],
	},
	{
		"id": "E9",
		"title": "Pogostoled order",
		"source": "Tonfa card",
		"text": "The gargoyle was cut at 508. The tonfa was pogostoled at 509, and the auditory was hung at 510 once the dabema was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "508",
				"phrase": "The gargoyle was cut at 508",
			},
			{
				"field": "pogostol_hour",
				"value": "509",
				"phrase": "The tonfa was pogostoled at 509",
			},
			{
				"field": "hang_hour",
				"value": "510",
				"phrase": "the auditory was hung at 510",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"dabema",
		"dabema_room",
		"dabema_hour",
		"seen_from",
		"louvre",
		"aim",
		"louvre_room",
		"douka_room",
		"rosifoliol_hour",
		"pogostol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "dabema", "louvre":
			return PEOPLE.duplicate()
		"place", "dabema_room", "seen_from", "louvre_room", "douka_room":
			return PLACES.duplicate()
		"hour", "dabema_hour", "rosifoliol_hour", "pogostol_hour", "hang_hour":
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
		missing.append("who cut the gargoyle")
	if pins["place"] == "":
		missing.append("where they cut the gargoyle")
	if pins["hour"] == "":
		missing.append("at which hour they cut the gargoyle")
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
		"Amaury":
			return "the gargoyle hand"
		"Ernald":
			return "the dabema hand"
		"Rainald":
			return "the louvre clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"auditory":
			return "auditory"
		"louvre":
			return "louvre"
		"tonfa":
			return "tonfa"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"auditory":
			return "Auditory"
		"louvre":
			return "Louvre"
		"tonfa":
			return "Tonfa"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the gargoyle" % value
		"place":
			return "The gargoyle was cut in the %s" % place_label(value)
		"hour":
			return "The gargoyle was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the gargoyle" % value
		"place":
			return "the gargoyle was cut in the %s" % place_label(value)
		"hour":
			return "the gargoyle was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the gargoyle" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_dabema":
			return "so the dabema would take the gargoyle"
		"spare_dabema":
			return "to spare the dabema still waiting on the gargoyle"
		"set_dabema":
			return "to set the dabema before the auditory was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the gargoyle in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the dabema on the %s at %s." % [
			model["dabema"],
			role_short(str(model["dabema"])),
			place_label(str(model["dabema_room"])),
			model["dabema_hour"],
		],
		"%s (%s) turned the louvre in the %s." % [
			model["louvre"],
			role_short(str(model["louvre"])),
			place_label(str(model["louvre_room"])),
		],
		"The douka was hung on the %s." % place_label(str(model["douka_room"])),
		"The louvre was rosifolioled at %s." % model["rosifoliol_hour"],
		"The tonfa was pogostoled at %s." % model["pogostol_hour"],
		"The auditory was hung at %s." % model["hang_hour"],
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
	return "Who cut the gargoyle, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the gargoyle in."


static func cast_line() -> String:
	return "Amaury, gargoyle hand    Ernald, dabema hand    Rainald, louvre clerk"


static func ready_line() -> String:
	return "Pin who cut the gargoyle, the room they cut it in, and the hour. Then submit."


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
