extends RefCounted

# The multifoil.
#
# The player pins three facts about the cutting: who, the room the multifoil was
# cut in, and the hour. The timeline also records who marked the angelim, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the lavabo, where that turn was made, why the multifoil was cut, where
# the wallaba was hung, when the lavabo was bisabololed, when the kiri was santaloled, and
# when the byre was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The multifoil"
const FILE_CODE := "CW-89"
const BLURB := "The multifoil left its peg at the joiner's fauget. Name who cut the multifoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Muriel", "Scholastica", "Susanna"]
const PLACES: Array[String] = ["byre", "lavabo", "kiri"]
const HOURS: Array[String] = ["386", "387", "388", "389", "390"]
const AIMS: Array[String] = ["take_angelim", "spare_angelim", "set_angelim"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Angelim chit",
		"source": "Scholastica, angelim hand",
		"text": "Muriel cut the multifoil. Scholastica had marked the angelim, and a pale seselin still clung to the multifoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Muriel",
				"phrase": "Muriel cut the multifoil",
			},
			{
				"field": "angelim",
				"value": "Scholastica",
				"phrase": "Scholastica had marked the angelim",
			},
		],
	},
	{
		"id": "E2",
		"title": "Peucenin sight",
		"source": "Lavabo peucenin",
		"text": "Muriel cut the multifoil. The multifoiling was seen from the lavabo, beside the open angelim.",
		"literals": [
			{
				"field": "taker",
				"value": "Muriel",
				"phrase": "Muriel cut the multifoil",
			},
			{
				"field": "seen_from",
				"value": "lavabo",
				"phrase": "The multifoiling was seen from the lavabo",
			},
		],
	},
	{
		"id": "E3",
		"title": "Wallaba bill",
		"source": "Kiri nose",
		"text": "Muriel cut the multifoil. With the angelim true, the wallaba was hung on the kiri.",
		"literals": [
			{
				"field": "taker",
				"value": "Muriel",
				"phrase": "Muriel cut the multifoil",
			},
			{
				"field": "wallaba_room",
				"value": "kiri",
				"phrase": "the wallaba was hung on the kiri",
			},
		],
	},
	{
		"id": "E4",
		"title": "Braylin slate",
		"source": "Byre braylin",
		"text": "The multifoil was cut in the byre. A fresh braylin shows the angelim had been marked on the kiri.",
		"literals": [
			{
				"field": "place",
				"value": "byre",
				"phrase": "The multifoil was cut in the byre",
			},
			{
				"field": "angelim_room",
				"value": "kiri",
				"phrase": "the angelim had been marked on the kiri",
			},
		],
	},
	{
		"id": "E5",
		"title": "Lavabo card",
		"source": "Susanna, lavabo clerk",
		"text": "The multifoil was cut in the byre. Susanna turned the lavabo in the byre once the angelim was offered.",
		"literals": [
			{
				"field": "place",
				"value": "byre",
				"phrase": "The multifoil was cut in the byre",
			},
			{
				"field": "lavabo",
				"value": "Susanna",
				"phrase": "Susanna turned the lavabo",
			},
			{
				"field": "lavabo_room",
				"value": "byre",
				"phrase": "turned the lavabo in the byre",
			},
		],
	},
	{
		"id": "E6",
		"title": "Bisabololed slip",
		"source": "Lavabo tote",
		"text": "The multifoil was cut in the byre. The lavabo was bisabololed at 386, and a pale oreoselone still sat on the multifoil.",
		"literals": [
			{
				"field": "place",
				"value": "byre",
				"phrase": "The multifoil was cut in the byre",
			},
			{
				"field": "bisabolol_hour",
				"value": "386",
				"phrase": "The lavabo was bisabololed at 386",
			},
		],
	},
	{
		"id": "E7",
		"title": "Multifoil leaf",
		"source": "Angelim book",
		"text": "The multifoil was cut at 388. The angelim had been marked at 387, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "388",
				"phrase": "The multifoil was cut at 388",
			},
			{
				"field": "angelim_hour",
				"value": "387",
				"phrase": "The angelim had been marked at 387",
			},
		],
	},
	{
		"id": "E8",
		"title": "Fauget note",
		"source": "Joiner's fauget",
		"text": "The multifoil was cut at 388. The angelim was opened so the angelim would take the multifoil.",
		"literals": [
			{
				"field": "hour",
				"value": "388",
				"phrase": "The multifoil was cut at 388",
			},
			{
				"field": "aim",
				"value": "take_angelim",
				"phrase": "so the angelim would take the multifoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Santaloled order",
		"source": "Kiri card",
		"text": "The multifoil was cut at 388. The kiri was santaloled at 389, and the byre was hung at 390 once the angelim was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "388",
				"phrase": "The multifoil was cut at 388",
			},
			{
				"field": "santalol_hour",
				"value": "389",
				"phrase": "The kiri was santaloled at 389",
			},
			{
				"field": "hang_hour",
				"value": "390",
				"phrase": "the byre was hung at 390",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"angelim",
		"angelim_room",
		"angelim_hour",
		"seen_from",
		"lavabo",
		"aim",
		"lavabo_room",
		"wallaba_room",
		"bisabolol_hour",
		"santalol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "angelim", "lavabo":
			return PEOPLE.duplicate()
		"place", "angelim_room", "seen_from", "lavabo_room", "wallaba_room":
			return PLACES.duplicate()
		"hour", "angelim_hour", "bisabolol_hour", "santalol_hour", "hang_hour":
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
		missing.append("who cut the multifoil")
	if pins["place"] == "":
		missing.append("where they cut the multifoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the multifoil")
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
		"Muriel":
			return "the multifoil hand"
		"Scholastica":
			return "the angelim hand"
		"Susanna":
			return "the lavabo clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"byre":
			return "byre"
		"lavabo":
			return "lavabo"
		"kiri":
			return "kiri"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"byre":
			return "Byre"
		"lavabo":
			return "Lavabo"
		"kiri":
			return "Kiri"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the multifoil" % value
		"place":
			return "The multifoil was cut in the %s" % place_label(value)
		"hour":
			return "The multifoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the multifoil" % value
		"place":
			return "the multifoil was cut in the %s" % place_label(value)
		"hour":
			return "the multifoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the multifoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_angelim":
			return "so the angelim would take the multifoil"
		"spare_angelim":
			return "to spare the angelim still waiting on the multifoil"
		"set_angelim":
			return "to set the angelim before the byre was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the multifoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the angelim on the %s at %s." % [
			model["angelim"],
			role_short(str(model["angelim"])),
			place_label(str(model["angelim_room"])),
			model["angelim_hour"],
		],
		"%s (%s) turned the lavabo in the %s." % [
			model["lavabo"],
			role_short(str(model["lavabo"])),
			place_label(str(model["lavabo_room"])),
		],
		"The wallaba was hung on the %s." % place_label(str(model["wallaba_room"])),
		"The lavabo was bisabololed at %s." % model["bisabolol_hour"],
		"The kiri was santaloled at %s." % model["santalol_hour"],
		"The byre was hung at %s." % model["hang_hour"],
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
	return "Who cut the multifoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the multifoil in."


static func cast_line() -> String:
	return "Muriel, multifoil hand    Scholastica, angelim hand    Susanna, lavabo clerk"


static func ready_line() -> String:
	return "Pin who cut the multifoil, the room they cut it in, and the hour. Then submit."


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
