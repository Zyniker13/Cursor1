extends RefCounted

# The finial.
#
# The player pins three facts about the cutting: who, the room the finial was
# cut in, and the hour. The timeline also records who marked the tola, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the steeple, where that turn was made, why the finial was cut, where
# the moabi was hung, when the steeple was oplopanoneed, when the sai was junenoled, and
# when the collatio was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The finial"
const FILE_CODE := "CW-112"
const BLURB := "The finial left its peg at the joiner's clewline. Name who cut the finial, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Swein", "Bondi", "Alberic"]
const PLACES: Array[String] = ["collatio", "steeple", "sai"]
const HOURS: Array[String] = ["501", "502", "503", "504", "505"]
const AIMS: Array[String] = ["take_tola", "spare_tola", "set_tola"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Tola chit",
		"source": "Bondi, tola hand",
		"text": "Swein cut the finial. Bondi had marked the tola, and a pale genkwanin still clung to the finial.",
		"literals": [
			{
				"field": "taker",
				"value": "Swein",
				"phrase": "Swein cut the finial",
			},
			{
				"field": "tola",
				"value": "Bondi",
				"phrase": "Bondi had marked the tola",
			},
		],
	},
	{
		"id": "E2",
		"title": "Sakuranetin sight",
		"source": "Steeple sakuranetin",
		"text": "Swein cut the finial. The finialing was seen from the steeple, beside the open tola.",
		"literals": [
			{
				"field": "taker",
				"value": "Swein",
				"phrase": "Swein cut the finial",
			},
			{
				"field": "seen_from",
				"value": "steeple",
				"phrase": "The finialing was seen from the steeple",
			},
		],
	},
	{
		"id": "E3",
		"title": "Moabi bill",
		"source": "Sai nose",
		"text": "Swein cut the finial. With the tola true, the moabi was hung on the sai.",
		"literals": [
			{
				"field": "taker",
				"value": "Swein",
				"phrase": "Swein cut the finial",
			},
			{
				"field": "moabi_room",
				"value": "sai",
				"phrase": "the moabi was hung on the sai",
			},
		],
	},
	{
		"id": "E4",
		"title": "Pilloin slate",
		"source": "Collatio pilloin",
		"text": "The finial was cut in the collatio. A fresh pilloin shows the tola had been marked on the sai.",
		"literals": [
			{
				"field": "place",
				"value": "collatio",
				"phrase": "The finial was cut in the collatio",
			},
			{
				"field": "tola_room",
				"value": "sai",
				"phrase": "the tola had been marked on the sai",
			},
		],
	},
	{
		"id": "E5",
		"title": "Steeple card",
		"source": "Alberic, steeple clerk",
		"text": "The finial was cut in the collatio. Alberic turned the steeple in the collatio once the tola was offered.",
		"literals": [
			{
				"field": "place",
				"value": "collatio",
				"phrase": "The finial was cut in the collatio",
			},
			{
				"field": "steeple",
				"value": "Alberic",
				"phrase": "Alberic turned the steeple",
			},
			{
				"field": "steeple_room",
				"value": "collatio",
				"phrase": "turned the steeple in the collatio",
			},
		],
	},
	{
		"id": "E6",
		"title": "Oplopanoneed slip",
		"source": "Steeple tote",
		"text": "The finial was cut in the collatio. The steeple was oplopanoneed at 501, and a pale acacetin still sat on the finial.",
		"literals": [
			{
				"field": "place",
				"value": "collatio",
				"phrase": "The finial was cut in the collatio",
			},
			{
				"field": "oplopanone_hour",
				"value": "501",
				"phrase": "The steeple was oplopanoneed at 501",
			},
		],
	},
	{
		"id": "E7",
		"title": "Finial leaf",
		"source": "Tola book",
		"text": "The finial was cut at 503. The tola had been marked at 502, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "503",
				"phrase": "The finial was cut at 503",
			},
			{
				"field": "tola_hour",
				"value": "502",
				"phrase": "The tola had been marked at 502",
			},
		],
	},
	{
		"id": "E8",
		"title": "Clewline note",
		"source": "Joiner's clewline",
		"text": "The finial was cut at 503. The tola was opened so the tola would take the finial.",
		"literals": [
			{
				"field": "hour",
				"value": "503",
				"phrase": "The finial was cut at 503",
			},
			{
				"field": "aim",
				"value": "take_tola",
				"phrase": "so the tola would take the finial",
			},
		],
	},
	{
		"id": "E9",
		"title": "Junenoled order",
		"source": "Sai card",
		"text": "The finial was cut at 503. The sai was junenoled at 504, and the collatio was hung at 505 once the tola was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "503",
				"phrase": "The finial was cut at 503",
			},
			{
				"field": "junenol_hour",
				"value": "504",
				"phrase": "The sai was junenoled at 504",
			},
			{
				"field": "hang_hour",
				"value": "505",
				"phrase": "the collatio was hung at 505",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"tola",
		"tola_room",
		"tola_hour",
		"seen_from",
		"steeple",
		"aim",
		"steeple_room",
		"moabi_room",
		"oplopanone_hour",
		"junenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "tola", "steeple":
			return PEOPLE.duplicate()
		"place", "tola_room", "seen_from", "steeple_room", "moabi_room":
			return PLACES.duplicate()
		"hour", "tola_hour", "oplopanone_hour", "junenol_hour", "hang_hour":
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
		missing.append("who cut the finial")
	if pins["place"] == "":
		missing.append("where they cut the finial")
	if pins["hour"] == "":
		missing.append("at which hour they cut the finial")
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
		"Swein":
			return "the finial hand"
		"Bondi":
			return "the tola hand"
		"Alberic":
			return "the steeple clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"collatio":
			return "collatio"
		"steeple":
			return "steeple"
		"sai":
			return "sai"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"collatio":
			return "Collatio"
		"steeple":
			return "Steeple"
		"sai":
			return "Sai"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the finial" % value
		"place":
			return "The finial was cut in the %s" % place_label(value)
		"hour":
			return "The finial was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the finial" % value
		"place":
			return "the finial was cut in the %s" % place_label(value)
		"hour":
			return "the finial was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the finial" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_tola":
			return "so the tola would take the finial"
		"spare_tola":
			return "to spare the tola still waiting on the finial"
		"set_tola":
			return "to set the tola before the collatio was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the finial in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the tola on the %s at %s." % [
			model["tola"],
			role_short(str(model["tola"])),
			place_label(str(model["tola_room"])),
			model["tola_hour"],
		],
		"%s (%s) turned the steeple in the %s." % [
			model["steeple"],
			role_short(str(model["steeple"])),
			place_label(str(model["steeple_room"])),
		],
		"The moabi was hung on the %s." % place_label(str(model["moabi_room"])),
		"The steeple was oplopanoneed at %s." % model["oplopanone_hour"],
		"The sai was junenoled at %s." % model["junenol_hour"],
		"The collatio was hung at %s." % model["hang_hour"],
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
	return "Who cut the finial, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the finial in."


static func cast_line() -> String:
	return "Swein, finial hand    Bondi, tola hand    Alberic, steeple clerk"


static func ready_line() -> String:
	return "Pin who cut the finial, the room they cut it in, and the hour. Then submit."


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
