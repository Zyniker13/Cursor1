extends RefCounted

# The sphinx.
#
# The player pins three facts about the cutting: who, the room the sphinx was
# cut in, and the hour. The timeline also records who marked the piquia, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the crowstep, where that turn was made, why the sphinx was cut, where
# the sapucaia was hung, when the crowstep was thujeneed, when the ranseur was bourboneneed, and
# when the spital was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The sphinx"
const FILE_CODE := "CW-131"
const BLURB := "The sphinx left its peg at the joiner's snubber. Name who cut the sphinx, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Roul", "Wido", "Wiger"]
const PLACES: Array[String] = ["spital", "crowstep", "ranseur"]
const HOURS: Array[String] = ["596", "597", "598", "599", "600"]
const AIMS: Array[String] = ["take_piquia", "spare_piquia", "set_piquia"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Piquia chit",
		"source": "Wido, piquia hand",
		"text": "Roul cut the sphinx. Wido had marked the piquia, and a pale hibiscetin still clung to the sphinx.",
		"literals": [
			{
				"field": "taker",
				"value": "Roul",
				"phrase": "Roul cut the sphinx",
			},
			{
				"field": "piquia",
				"value": "Wido",
				"phrase": "Wido had marked the piquia",
			},
		],
	},
	{
		"id": "E2",
		"title": "Tricetin sight",
		"source": "Crowstep tricetin",
		"text": "Roul cut the sphinx. The sphinxing was seen from the crowstep, beside the open piquia.",
		"literals": [
			{
				"field": "taker",
				"value": "Roul",
				"phrase": "Roul cut the sphinx",
			},
			{
				"field": "seen_from",
				"value": "crowstep",
				"phrase": "The sphinxing was seen from the crowstep",
			},
		],
	},
	{
		"id": "E3",
		"title": "Sapucaia bill",
		"source": "Ranseur nose",
		"text": "Roul cut the sphinx. With the piquia true, the sapucaia was hung on the ranseur.",
		"literals": [
			{
				"field": "taker",
				"value": "Roul",
				"phrase": "Roul cut the sphinx",
			},
			{
				"field": "sapucaia_room",
				"value": "ranseur",
				"phrase": "the sapucaia was hung on the ranseur",
			},
		],
	},
	{
		"id": "E4",
		"title": "Avicularin slate",
		"source": "Spital avicularin",
		"text": "The sphinx was cut in the spital. A fresh avicularin shows the piquia had been marked on the ranseur.",
		"literals": [
			{
				"field": "place",
				"value": "spital",
				"phrase": "The sphinx was cut in the spital",
			},
			{
				"field": "piquia_room",
				"value": "ranseur",
				"phrase": "the piquia had been marked on the ranseur",
			},
		],
	},
	{
		"id": "E5",
		"title": "Crowstep card",
		"source": "Wiger, crowstep clerk",
		"text": "The sphinx was cut in the spital. Wiger turned the crowstep in the spital once the piquia was offered.",
		"literals": [
			{
				"field": "place",
				"value": "spital",
				"phrase": "The sphinx was cut in the spital",
			},
			{
				"field": "crowstep",
				"value": "Wiger",
				"phrase": "Wiger turned the crowstep",
			},
			{
				"field": "crowstep_room",
				"value": "spital",
				"phrase": "turned the crowstep in the spital",
			},
		],
	},
	{
		"id": "E6",
		"title": "Thujeneed slip",
		"source": "Crowstep tote",
		"text": "The sphinx was cut in the spital. The crowstep was thujeneed at 596, and a pale hyperoside still sat on the sphinx.",
		"literals": [
			{
				"field": "place",
				"value": "spital",
				"phrase": "The sphinx was cut in the spital",
			},
			{
				"field": "thujene_hour",
				"value": "596",
				"phrase": "The crowstep was thujeneed at 596",
			},
		],
	},
	{
		"id": "E7",
		"title": "Sphinx leaf",
		"source": "Piquia book",
		"text": "The sphinx was cut at 598. The piquia had been marked at 597, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "598",
				"phrase": "The sphinx was cut at 598",
			},
			{
				"field": "piquia_hour",
				"value": "597",
				"phrase": "The piquia had been marked at 597",
			},
		],
	},
	{
		"id": "E8",
		"title": "Snubber note",
		"source": "Joiner's snubber",
		"text": "The sphinx was cut at 598. The piquia was opened so the piquia would take the sphinx.",
		"literals": [
			{
				"field": "hour",
				"value": "598",
				"phrase": "The sphinx was cut at 598",
			},
			{
				"field": "aim",
				"value": "take_piquia",
				"phrase": "so the piquia would take the sphinx",
			},
		],
	},
	{
		"id": "E9",
		"title": "Bourboneneed order",
		"source": "Ranseur card",
		"text": "The sphinx was cut at 598. The ranseur was bourboneneed at 599, and the spital was hung at 600 once the piquia was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "598",
				"phrase": "The sphinx was cut at 598",
			},
			{
				"field": "bourbonene_hour",
				"value": "599",
				"phrase": "The ranseur was bourboneneed at 599",
			},
			{
				"field": "hang_hour",
				"value": "600",
				"phrase": "the spital was hung at 600",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"piquia",
		"piquia_room",
		"piquia_hour",
		"seen_from",
		"crowstep",
		"aim",
		"crowstep_room",
		"sapucaia_room",
		"thujene_hour",
		"bourbonene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "piquia", "crowstep":
			return PEOPLE.duplicate()
		"place", "piquia_room", "seen_from", "crowstep_room", "sapucaia_room":
			return PLACES.duplicate()
		"hour", "piquia_hour", "thujene_hour", "bourbonene_hour", "hang_hour":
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
		missing.append("who cut the sphinx")
	if pins["place"] == "":
		missing.append("where they cut the sphinx")
	if pins["hour"] == "":
		missing.append("at which hour they cut the sphinx")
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
		"Roul":
			return "the sphinx hand"
		"Wido":
			return "the piquia hand"
		"Wiger":
			return "the crowstep clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"spital":
			return "spital"
		"crowstep":
			return "crowstep"
		"ranseur":
			return "ranseur"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"spital":
			return "Spital"
		"crowstep":
			return "Crowstep"
		"ranseur":
			return "Ranseur"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sphinx" % value
		"place":
			return "The sphinx was cut in the %s" % place_label(value)
		"hour":
			return "The sphinx was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the sphinx" % value
		"place":
			return "the sphinx was cut in the %s" % place_label(value)
		"hour":
			return "the sphinx was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sphinx" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_piquia":
			return "so the piquia would take the sphinx"
		"spare_piquia":
			return "to spare the piquia still waiting on the sphinx"
		"set_piquia":
			return "to set the piquia before the spital was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the sphinx in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the piquia on the %s at %s." % [
			model["piquia"],
			role_short(str(model["piquia"])),
			place_label(str(model["piquia_room"])),
			model["piquia_hour"],
		],
		"%s (%s) turned the crowstep in the %s." % [
			model["crowstep"],
			role_short(str(model["crowstep"])),
			place_label(str(model["crowstep_room"])),
		],
		"The sapucaia was hung on the %s." % place_label(str(model["sapucaia_room"])),
		"The crowstep was thujeneed at %s." % model["thujene_hour"],
		"The ranseur was bourboneneed at %s." % model["bourbonene_hour"],
		"The spital was hung at %s." % model["hang_hour"],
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
	return "Who cut the sphinx, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the sphinx in."


static func cast_line() -> String:
	return "Roul, sphinx hand    Wido, piquia hand    Wiger, crowstep clerk"


static func ready_line() -> String:
	return "Pin who cut the sphinx, the room they cut it in, and the hour. Then submit."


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
