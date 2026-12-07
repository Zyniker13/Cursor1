extends RefCounted

# The nailhead.
#
# The player pins three facts about the cutting: who, the room the nailhead was
# cut in, and the hour. The timeline also records who marked the niangon, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the campanile, where that turn was made, why the nailhead was cut, where
# the marupa was hung, when the campanile was lanceoled, when the tachi was germacroled, and
# when the fratry was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The nailhead"
const FILE_CODE := "CW-105"
const BLURB := "The nailhead left its peg at the joiner's fairlead. Name who cut the nailhead, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Arnulf", "Berenger", "Conan"]
const PLACES: Array[String] = ["fratry", "campanile", "tachi"]
const HOURS: Array[String] = ["466", "467", "468", "469", "470"]
const AIMS: Array[String] = ["take_niangon", "spare_niangon", "set_niangon"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Niangon chit",
		"source": "Berenger, niangon hand",
		"text": "Arnulf cut the nailhead. Berenger had marked the niangon, and a pale bergamotin still clung to the nailhead.",
		"literals": [
			{
				"field": "taker",
				"value": "Arnulf",
				"phrase": "Arnulf cut the nailhead",
			},
			{
				"field": "niangon",
				"value": "Berenger",
				"phrase": "Berenger had marked the niangon",
			},
		],
	},
	{
		"id": "E2",
		"title": "Siderin sight",
		"source": "Campanile siderin",
		"text": "Arnulf cut the nailhead. The nailheading was seen from the campanile, beside the open niangon.",
		"literals": [
			{
				"field": "taker",
				"value": "Arnulf",
				"phrase": "Arnulf cut the nailhead",
			},
			{
				"field": "seen_from",
				"value": "campanile",
				"phrase": "The nailheading was seen from the campanile",
			},
		],
	},
	{
		"id": "E3",
		"title": "Marupa bill",
		"source": "Tachi nose",
		"text": "Arnulf cut the nailhead. With the niangon true, the marupa was hung on the tachi.",
		"literals": [
			{
				"field": "taker",
				"value": "Arnulf",
				"phrase": "Arnulf cut the nailhead",
			},
			{
				"field": "marupa_room",
				"value": "tachi",
				"phrase": "the marupa was hung on the tachi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Diosmetin slate",
		"source": "Fratry diosmetin",
		"text": "The nailhead was cut in the fratry. A fresh diosmetin shows the niangon had been marked on the tachi.",
		"literals": [
			{
				"field": "place",
				"value": "fratry",
				"phrase": "The nailhead was cut in the fratry",
			},
			{
				"field": "niangon_room",
				"value": "tachi",
				"phrase": "the niangon had been marked on the tachi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Campanile card",
		"source": "Conan, campanile clerk",
		"text": "The nailhead was cut in the fratry. Conan turned the campanile in the fratry once the niangon was offered.",
		"literals": [
			{
				"field": "place",
				"value": "fratry",
				"phrase": "The nailhead was cut in the fratry",
			},
			{
				"field": "campanile",
				"value": "Conan",
				"phrase": "Conan turned the campanile",
			},
			{
				"field": "campanile_room",
				"value": "fratry",
				"phrase": "turned the campanile in the fratry",
			},
		],
	},
	{
		"id": "E6",
		"title": "Lanceoled slip",
		"source": "Campanile tote",
		"text": "The nailhead was cut in the fratry. The campanile was lanceoled at 466, and a pale athamantin still sat on the nailhead.",
		"literals": [
			{
				"field": "place",
				"value": "fratry",
				"phrase": "The nailhead was cut in the fratry",
			},
			{
				"field": "lanceol_hour",
				"value": "466",
				"phrase": "The campanile was lanceoled at 466",
			},
		],
	},
	{
		"id": "E7",
		"title": "Nailhead leaf",
		"source": "Niangon book",
		"text": "The nailhead was cut at 468. The niangon had been marked at 467, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "468",
				"phrase": "The nailhead was cut at 468",
			},
			{
				"field": "niangon_hour",
				"value": "467",
				"phrase": "The niangon had been marked at 467",
			},
		],
	},
	{
		"id": "E8",
		"title": "Fairlead note",
		"source": "Joiner's fairlead",
		"text": "The nailhead was cut at 468. The niangon was opened so the niangon would take the nailhead.",
		"literals": [
			{
				"field": "hour",
				"value": "468",
				"phrase": "The nailhead was cut at 468",
			},
			{
				"field": "aim",
				"value": "take_niangon",
				"phrase": "so the niangon would take the nailhead",
			},
		],
	},
	{
		"id": "E9",
		"title": "Germacroled order",
		"source": "Tachi card",
		"text": "The nailhead was cut at 468. The tachi was germacroled at 469, and the fratry was hung at 470 once the niangon was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "468",
				"phrase": "The nailhead was cut at 468",
			},
			{
				"field": "germacrol_hour",
				"value": "469",
				"phrase": "The tachi was germacroled at 469",
			},
			{
				"field": "hang_hour",
				"value": "470",
				"phrase": "the fratry was hung at 470",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"niangon",
		"niangon_room",
		"niangon_hour",
		"seen_from",
		"campanile",
		"aim",
		"campanile_room",
		"marupa_room",
		"lanceol_hour",
		"germacrol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "niangon", "campanile":
			return PEOPLE.duplicate()
		"place", "niangon_room", "seen_from", "campanile_room", "marupa_room":
			return PLACES.duplicate()
		"hour", "niangon_hour", "lanceol_hour", "germacrol_hour", "hang_hour":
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
		missing.append("who cut the nailhead")
	if pins["place"] == "":
		missing.append("where they cut the nailhead")
	if pins["hour"] == "":
		missing.append("at which hour they cut the nailhead")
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
		"Arnulf":
			return "the nailhead hand"
		"Berenger":
			return "the niangon hand"
		"Conan":
			return "the campanile clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"fratry":
			return "fratry"
		"campanile":
			return "campanile"
		"tachi":
			return "tachi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"fratry":
			return "Fratry"
		"campanile":
			return "Campanile"
		"tachi":
			return "Tachi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the nailhead" % value
		"place":
			return "The nailhead was cut in the %s" % place_label(value)
		"hour":
			return "The nailhead was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the nailhead" % value
		"place":
			return "the nailhead was cut in the %s" % place_label(value)
		"hour":
			return "the nailhead was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the nailhead" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_niangon":
			return "so the niangon would take the nailhead"
		"spare_niangon":
			return "to spare the niangon still waiting on the nailhead"
		"set_niangon":
			return "to set the niangon before the fratry was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the nailhead in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the niangon on the %s at %s." % [
			model["niangon"],
			role_short(str(model["niangon"])),
			place_label(str(model["niangon_room"])),
			model["niangon_hour"],
		],
		"%s (%s) turned the campanile in the %s." % [
			model["campanile"],
			role_short(str(model["campanile"])),
			place_label(str(model["campanile_room"])),
		],
		"The marupa was hung on the %s." % place_label(str(model["marupa_room"])),
		"The campanile was lanceoled at %s." % model["lanceol_hour"],
		"The tachi was germacroled at %s." % model["germacrol_hour"],
		"The fratry was hung at %s." % model["hang_hour"],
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
	return "Who cut the nailhead, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the nailhead in."


static func cast_line() -> String:
	return "Arnulf, nailhead hand    Berenger, niangon hand    Conan, campanile clerk"


static func ready_line() -> String:
	return "Pin who cut the nailhead, the room they cut it in, and the hour. Then submit."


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
