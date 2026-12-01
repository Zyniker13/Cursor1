extends RefCounted

# The polyfoil.
#
# The player pins three facts about the cutting: who, the room the polyfoil was
# cut in, and the hour. The timeline also records who marked the garapa, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the retable, where that turn was made, why the polyfoil was cut, where
# the katalox was hung, when the retable was patchouloled, when the sumitsubo was cedroled, and
# when the stable was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The polyfoil"
const FILE_CODE := "CW-90"
const BLURB := "The polyfoil left its peg at the joiner's quoin. Name who cut the polyfoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Theobald", "Jocelin", "Reginald"]
const PLACES: Array[String] = ["stable", "retable", "sumitsubo"]
const HOURS: Array[String] = ["391", "392", "393", "394", "395"]
const AIMS: Array[String] = ["take_garapa", "spare_garapa", "set_garapa"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Garapa chit",
		"source": "Jocelin, garapa hand",
		"text": "Theobald cut the polyfoil. Jocelin had marked the garapa, and a pale nodakenetin still clung to the polyfoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Theobald",
				"phrase": "Theobald cut the polyfoil",
			},
			{
				"field": "garapa",
				"value": "Jocelin",
				"phrase": "Jocelin had marked the garapa",
			},
		],
	},
	{
		"id": "E2",
		"title": "Marmelosin sight",
		"source": "Retable marmelosin",
		"text": "Theobald cut the polyfoil. The polyfoiling was seen from the retable, beside the open garapa.",
		"literals": [
			{
				"field": "taker",
				"value": "Theobald",
				"phrase": "Theobald cut the polyfoil",
			},
			{
				"field": "seen_from",
				"value": "retable",
				"phrase": "The polyfoiling was seen from the retable",
			},
		],
	},
	{
		"id": "E3",
		"title": "Katalox bill",
		"source": "Sumitsubo nose",
		"text": "Theobald cut the polyfoil. With the garapa true, the katalox was hung on the sumitsubo.",
		"literals": [
			{
				"field": "taker",
				"value": "Theobald",
				"phrase": "Theobald cut the polyfoil",
			},
			{
				"field": "katalox_room",
				"value": "sumitsubo",
				"phrase": "the katalox was hung on the sumitsubo",
			},
		],
	},
	{
		"id": "E4",
		"title": "Columbianadin slate",
		"source": "Stable columbianadin",
		"text": "The polyfoil was cut in the stable. A fresh columbianadin shows the garapa had been marked on the sumitsubo.",
		"literals": [
			{
				"field": "place",
				"value": "stable",
				"phrase": "The polyfoil was cut in the stable",
			},
			{
				"field": "garapa_room",
				"value": "sumitsubo",
				"phrase": "the garapa had been marked on the sumitsubo",
			},
		],
	},
	{
		"id": "E5",
		"title": "Retable card",
		"source": "Reginald, retable clerk",
		"text": "The polyfoil was cut in the stable. Reginald turned the retable in the stable once the garapa was offered.",
		"literals": [
			{
				"field": "place",
				"value": "stable",
				"phrase": "The polyfoil was cut in the stable",
			},
			{
				"field": "retable",
				"value": "Reginald",
				"phrase": "Reginald turned the retable",
			},
			{
				"field": "retable_room",
				"value": "stable",
				"phrase": "turned the retable in the stable",
			},
		],
	},
	{
		"id": "E6",
		"title": "Patchouloled slip",
		"source": "Retable tote",
		"text": "The polyfoil was cut in the stable. The retable was patchouloled at 391, and a pale herniarin still sat on the polyfoil.",
		"literals": [
			{
				"field": "place",
				"value": "stable",
				"phrase": "The polyfoil was cut in the stable",
			},
			{
				"field": "patchoulol_hour",
				"value": "391",
				"phrase": "The retable was patchouloled at 391",
			},
		],
	},
	{
		"id": "E7",
		"title": "Polyfoil leaf",
		"source": "Garapa book",
		"text": "The polyfoil was cut at 393. The garapa had been marked at 392, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "393",
				"phrase": "The polyfoil was cut at 393",
			},
			{
				"field": "garapa_hour",
				"value": "392",
				"phrase": "The garapa had been marked at 392",
			},
		],
	},
	{
		"id": "E8",
		"title": "Quoin note",
		"source": "Joiner's quoin",
		"text": "The polyfoil was cut at 393. The garapa was opened so the garapa would take the polyfoil.",
		"literals": [
			{
				"field": "hour",
				"value": "393",
				"phrase": "The polyfoil was cut at 393",
			},
			{
				"field": "aim",
				"value": "take_garapa",
				"phrase": "so the garapa would take the polyfoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cedroled order",
		"source": "Sumitsubo card",
		"text": "The polyfoil was cut at 393. The sumitsubo was cedroled at 394, and the stable was hung at 395 once the garapa was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "393",
				"phrase": "The polyfoil was cut at 393",
			},
			{
				"field": "cedrol_hour",
				"value": "394",
				"phrase": "The sumitsubo was cedroled at 394",
			},
			{
				"field": "hang_hour",
				"value": "395",
				"phrase": "the stable was hung at 395",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"garapa",
		"garapa_room",
		"garapa_hour",
		"seen_from",
		"retable",
		"aim",
		"retable_room",
		"katalox_room",
		"patchoulol_hour",
		"cedrol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "garapa", "retable":
			return PEOPLE.duplicate()
		"place", "garapa_room", "seen_from", "retable_room", "katalox_room":
			return PLACES.duplicate()
		"hour", "garapa_hour", "patchoulol_hour", "cedrol_hour", "hang_hour":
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
		missing.append("who cut the polyfoil")
	if pins["place"] == "":
		missing.append("where they cut the polyfoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the polyfoil")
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
		"Theobald":
			return "the polyfoil hand"
		"Jocelin":
			return "the garapa hand"
		"Reginald":
			return "the retable clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"stable":
			return "stable"
		"retable":
			return "retable"
		"sumitsubo":
			return "sumitsubo"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"stable":
			return "Stable"
		"retable":
			return "Retable"
		"sumitsubo":
			return "Sumitsubo"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the polyfoil" % value
		"place":
			return "The polyfoil was cut in the %s" % place_label(value)
		"hour":
			return "The polyfoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the polyfoil" % value
		"place":
			return "the polyfoil was cut in the %s" % place_label(value)
		"hour":
			return "the polyfoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the polyfoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_garapa":
			return "so the garapa would take the polyfoil"
		"spare_garapa":
			return "to spare the garapa still waiting on the polyfoil"
		"set_garapa":
			return "to set the garapa before the stable was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the polyfoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the garapa on the %s at %s." % [
			model["garapa"],
			role_short(str(model["garapa"])),
			place_label(str(model["garapa_room"])),
			model["garapa_hour"],
		],
		"%s (%s) turned the retable in the %s." % [
			model["retable"],
			role_short(str(model["retable"])),
			place_label(str(model["retable_room"])),
		],
		"The katalox was hung on the %s." % place_label(str(model["katalox_room"])),
		"The retable was patchouloled at %s." % model["patchoulol_hour"],
		"The sumitsubo was cedroled at %s." % model["cedrol_hour"],
		"The stable was hung at %s." % model["hang_hour"],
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
	return "Who cut the polyfoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the polyfoil in."


static func cast_line() -> String:
	return "Theobald, polyfoil hand    Jocelin, garapa hand    Reginald, retable clerk"


static func ready_line() -> String:
	return "Pin who cut the polyfoil, the room they cut it in, and the hour. Then submit."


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
