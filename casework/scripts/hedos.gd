extends RefCounted

# The hedos.
#
# The player pins three facts about the cutting: who, the room the hedos was
# cut in, and the hour. The timeline also records who marked the puriri, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the ridge, where that turn was made, why the hedos was cut, where
# the kohekohe was hung, when the ridge was viridifloreneed, when the sparth was guaieneed, and
# when the coenaculum was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The hedos"
const FILE_CODE := "CW-141"
const BLURB := "The hedos left its peg at the joiner's crownknot. Name who cut the hedos, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Gerold", "Giffard", "Goisfrid"]
const PLACES: Array[String] = ["coenaculum", "ridge", "sparth"]
const HOURS: Array[String] = ["646", "647", "648", "649", "650"]
const AIMS: Array[String] = ["take_puriri", "spare_puriri", "set_puriri"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Puriri chit",
		"source": "Giffard, puriri hand",
		"text": "Gerold cut the hedos. Giffard had marked the puriri, and a pale torularhodin still clung to the hedos.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerold",
				"phrase": "Gerold cut the hedos",
			},
			{
				"field": "puriri",
				"value": "Giffard",
				"phrase": "Giffard had marked the puriri",
			},
		],
	},
	{
		"id": "E2",
		"title": "Neurosporene sight",
		"source": "Ridge neurosporene",
		"text": "Gerold cut the hedos. The hedosing was seen from the ridge, beside the open puriri.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerold",
				"phrase": "Gerold cut the hedos",
			},
			{
				"field": "seen_from",
				"value": "ridge",
				"phrase": "The hedosing was seen from the ridge",
			},
		],
	},
	{
		"id": "E3",
		"title": "Kohekohe bill",
		"source": "Sparth nose",
		"text": "Gerold cut the hedos. With the puriri true, the kohekohe was hung on the sparth.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerold",
				"phrase": "Gerold cut the hedos",
			},
			{
				"field": "kohekohe_room",
				"value": "sparth",
				"phrase": "the kohekohe was hung on the sparth",
			},
		],
	},
	{
		"id": "E4",
		"title": "Betanidin slate",
		"source": "Coenaculum betanidin",
		"text": "The hedos was cut in the coenaculum. A fresh betanidin shows the puriri had been marked on the sparth.",
		"literals": [
			{
				"field": "place",
				"value": "coenaculum",
				"phrase": "The hedos was cut in the coenaculum",
			},
			{
				"field": "puriri_room",
				"value": "sparth",
				"phrase": "the puriri had been marked on the sparth",
			},
		],
	},
	{
		"id": "E5",
		"title": "Ridge card",
		"source": "Goisfrid, ridge clerk",
		"text": "The hedos was cut in the coenaculum. Goisfrid turned the ridge in the coenaculum once the puriri was offered.",
		"literals": [
			{
				"field": "place",
				"value": "coenaculum",
				"phrase": "The hedos was cut in the coenaculum",
			},
			{
				"field": "ridge",
				"value": "Goisfrid",
				"phrase": "Goisfrid turned the ridge",
			},
			{
				"field": "ridge_room",
				"value": "coenaculum",
				"phrase": "turned the ridge in the coenaculum",
			},
		],
	},
	{
		"id": "E6",
		"title": "Viridifloreneed slip",
		"source": "Ridge tote",
		"text": "The hedos was cut in the coenaculum. The ridge was viridifloreneed at 646, and a pale phytofluene still sat on the hedos.",
		"literals": [
			{
				"field": "place",
				"value": "coenaculum",
				"phrase": "The hedos was cut in the coenaculum",
			},
			{
				"field": "viridiflorene_hour",
				"value": "646",
				"phrase": "The ridge was viridifloreneed at 646",
			},
		],
	},
	{
		"id": "E7",
		"title": "Hedos leaf",
		"source": "Puriri book",
		"text": "The hedos was cut at 648. The puriri had been marked at 647, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "648",
				"phrase": "The hedos was cut at 648",
			},
			{
				"field": "puriri_hour",
				"value": "647",
				"phrase": "The puriri had been marked at 647",
			},
		],
	},
	{
		"id": "E8",
		"title": "Crownknot note",
		"source": "Joiner's crownknot",
		"text": "The hedos was cut at 648. The puriri was opened so the puriri would take the hedos.",
		"literals": [
			{
				"field": "hour",
				"value": "648",
				"phrase": "The hedos was cut at 648",
			},
			{
				"field": "aim",
				"value": "take_puriri",
				"phrase": "so the puriri would take the hedos",
			},
		],
	},
	{
		"id": "E9",
		"title": "Guaieneed order",
		"source": "Sparth card",
		"text": "The hedos was cut at 648. The sparth was guaieneed at 649, and the coenaculum was hung at 650 once the puriri was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "648",
				"phrase": "The hedos was cut at 648",
			},
			{
				"field": "guaiene_hour",
				"value": "649",
				"phrase": "The sparth was guaieneed at 649",
			},
			{
				"field": "hang_hour",
				"value": "650",
				"phrase": "the coenaculum was hung at 650",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"puriri",
		"puriri_room",
		"puriri_hour",
		"seen_from",
		"ridge",
		"aim",
		"ridge_room",
		"kohekohe_room",
		"viridiflorene_hour",
		"guaiene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "puriri", "ridge":
			return PEOPLE.duplicate()
		"place", "puriri_room", "seen_from", "ridge_room", "kohekohe_room":
			return PLACES.duplicate()
		"hour", "puriri_hour", "viridiflorene_hour", "guaiene_hour", "hang_hour":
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
		missing.append("who cut the hedos")
	if pins["place"] == "":
		missing.append("where they cut the hedos")
	if pins["hour"] == "":
		missing.append("at which hour they cut the hedos")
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
		"Gerold":
			return "the hedos hand"
		"Giffard":
			return "the puriri hand"
		"Goisfrid":
			return "the ridge clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"coenaculum":
			return "coenaculum"
		"ridge":
			return "ridge"
		"sparth":
			return "sparth"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"coenaculum":
			return "Coenaculum"
		"ridge":
			return "Ridge"
		"sparth":
			return "Sparth"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the hedos" % value
		"place":
			return "The hedos was cut in the %s" % place_label(value)
		"hour":
			return "The hedos was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the hedos" % value
		"place":
			return "the hedos was cut in the %s" % place_label(value)
		"hour":
			return "the hedos was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the hedos" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_puriri":
			return "so the puriri would take the hedos"
		"spare_puriri":
			return "to spare the puriri still waiting on the hedos"
		"set_puriri":
			return "to set the puriri before the coenaculum was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the hedos in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the puriri on the %s at %s." % [
			model["puriri"],
			role_short(str(model["puriri"])),
			place_label(str(model["puriri_room"])),
			model["puriri_hour"],
		],
		"%s (%s) turned the ridge in the %s." % [
			model["ridge"],
			role_short(str(model["ridge"])),
			place_label(str(model["ridge_room"])),
		],
		"The kohekohe was hung on the %s." % place_label(str(model["kohekohe_room"])),
		"The ridge was viridifloreneed at %s." % model["viridiflorene_hour"],
		"The sparth was guaieneed at %s." % model["guaiene_hour"],
		"The coenaculum was hung at %s." % model["hang_hour"],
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
	return "Who cut the hedos, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the hedos in."


static func cast_line() -> String:
	return "Gerold, hedos hand    Giffard, puriri hand    Goisfrid, ridge clerk"


static func ready_line() -> String:
	return "Pin who cut the hedos, the room they cut it in, and the hour. Then submit."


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
