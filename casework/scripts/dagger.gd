extends RefCounted

# The dagger.
#
# The player pins three facts about the cutting: who, the room the dagger was
# cut in, and the hour. The timeline also records who marked the tiama, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the ciborium, where that turn was made, why the dagger was cut, where
# the cedrinho was hung, when the ciborium was muurololed, when the kigoroshi was cubenoled, and
# when the atrium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The dagger"
const FILE_CODE := "CW-97"
const BLURB := "The dagger left its peg at the joiner's belay. Name who cut the dagger, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Thurstan", "Lefric", "Bernard"]
const PLACES: Array[String] = ["atrium", "ciborium", "kigoroshi"]
const HOURS: Array[String] = ["426", "427", "428", "429", "430"]
const AIMS: Array[String] = ["take_tiama", "spare_tiama", "set_tiama"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Tiama chit",
		"source": "Lefric, tiama hand",
		"text": "Thurstan cut the dagger. Lefric had marked the tiama, and a pale cnidicin still clung to the dagger.",
		"literals": [
			{
				"field": "taker",
				"value": "Thurstan",
				"phrase": "Thurstan cut the dagger",
			},
			{
				"field": "tiama",
				"value": "Lefric",
				"phrase": "Lefric had marked the tiama",
			},
		],
	},
	{
		"id": "E2",
		"title": "Luvangetin sight",
		"source": "Ciborium luvangetin",
		"text": "Thurstan cut the dagger. The daggering was seen from the ciborium, beside the open tiama.",
		"literals": [
			{
				"field": "taker",
				"value": "Thurstan",
				"phrase": "Thurstan cut the dagger",
			},
			{
				"field": "seen_from",
				"value": "ciborium",
				"phrase": "The daggering was seen from the ciborium",
			},
		],
	},
	{
		"id": "E3",
		"title": "Cedrinho bill",
		"source": "Kigoroshi nose",
		"text": "Thurstan cut the dagger. With the tiama true, the cedrinho was hung on the kigoroshi.",
		"literals": [
			{
				"field": "taker",
				"value": "Thurstan",
				"phrase": "Thurstan cut the dagger",
			},
			{
				"field": "cedrinho_room",
				"value": "kigoroshi",
				"phrase": "the cedrinho was hung on the kigoroshi",
			},
		],
	},
	{
		"id": "E4",
		"title": "Ammijin slate",
		"source": "Atrium ammijin",
		"text": "The dagger was cut in the atrium. A fresh ammijin shows the tiama had been marked on the kigoroshi.",
		"literals": [
			{
				"field": "place",
				"value": "atrium",
				"phrase": "The dagger was cut in the atrium",
			},
			{
				"field": "tiama_room",
				"value": "kigoroshi",
				"phrase": "the tiama had been marked on the kigoroshi",
			},
		],
	},
	{
		"id": "E5",
		"title": "Ciborium card",
		"source": "Bernard, ciborium clerk",
		"text": "The dagger was cut in the atrium. Bernard turned the ciborium in the atrium once the tiama was offered.",
		"literals": [
			{
				"field": "place",
				"value": "atrium",
				"phrase": "The dagger was cut in the atrium",
			},
			{
				"field": "ciborium",
				"value": "Bernard",
				"phrase": "Bernard turned the ciborium",
			},
			{
				"field": "ciborium_room",
				"value": "atrium",
				"phrase": "turned the ciborium in the atrium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Muurololed slip",
		"source": "Ciborium tote",
		"text": "The dagger was cut in the atrium. The ciborium was muurololed at 426, and a pale xanthoxyletin still sat on the dagger.",
		"literals": [
			{
				"field": "place",
				"value": "atrium",
				"phrase": "The dagger was cut in the atrium",
			},
			{
				"field": "muurolol_hour",
				"value": "426",
				"phrase": "The ciborium was muurololed at 426",
			},
		],
	},
	{
		"id": "E7",
		"title": "Dagger leaf",
		"source": "Tiama book",
		"text": "The dagger was cut at 428. The tiama had been marked at 427, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "428",
				"phrase": "The dagger was cut at 428",
			},
			{
				"field": "tiama_hour",
				"value": "427",
				"phrase": "The tiama had been marked at 427",
			},
		],
	},
	{
		"id": "E8",
		"title": "Belay note",
		"source": "Joiner's belay",
		"text": "The dagger was cut at 428. The tiama was opened so the tiama would take the dagger.",
		"literals": [
			{
				"field": "hour",
				"value": "428",
				"phrase": "The dagger was cut at 428",
			},
			{
				"field": "aim",
				"value": "take_tiama",
				"phrase": "so the tiama would take the dagger",
			},
		],
	},
	{
		"id": "E9",
		"title": "Cubenoled order",
		"source": "Kigoroshi card",
		"text": "The dagger was cut at 428. The kigoroshi was cubenoled at 429, and the atrium was hung at 430 once the tiama was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "428",
				"phrase": "The dagger was cut at 428",
			},
			{
				"field": "cubenol_hour",
				"value": "429",
				"phrase": "The kigoroshi was cubenoled at 429",
			},
			{
				"field": "hang_hour",
				"value": "430",
				"phrase": "the atrium was hung at 430",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"tiama",
		"tiama_room",
		"tiama_hour",
		"seen_from",
		"ciborium",
		"aim",
		"ciborium_room",
		"cedrinho_room",
		"muurolol_hour",
		"cubenol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "tiama", "ciborium":
			return PEOPLE.duplicate()
		"place", "tiama_room", "seen_from", "ciborium_room", "cedrinho_room":
			return PLACES.duplicate()
		"hour", "tiama_hour", "muurolol_hour", "cubenol_hour", "hang_hour":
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
		missing.append("who cut the dagger")
	if pins["place"] == "":
		missing.append("where they cut the dagger")
	if pins["hour"] == "":
		missing.append("at which hour they cut the dagger")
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
		"Thurstan":
			return "the dagger hand"
		"Lefric":
			return "the tiama hand"
		"Bernard":
			return "the ciborium clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"atrium":
			return "atrium"
		"ciborium":
			return "ciborium"
		"kigoroshi":
			return "kigoroshi"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"atrium":
			return "Atrium"
		"ciborium":
			return "Ciborium"
		"kigoroshi":
			return "Kigoroshi"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the dagger" % value
		"place":
			return "The dagger was cut in the %s" % place_label(value)
		"hour":
			return "The dagger was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the dagger" % value
		"place":
			return "the dagger was cut in the %s" % place_label(value)
		"hour":
			return "the dagger was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the dagger" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_tiama":
			return "so the tiama would take the dagger"
		"spare_tiama":
			return "to spare the tiama still waiting on the dagger"
		"set_tiama":
			return "to set the tiama before the atrium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the dagger in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the tiama on the %s at %s." % [
			model["tiama"],
			role_short(str(model["tiama"])),
			place_label(str(model["tiama_room"])),
			model["tiama_hour"],
		],
		"%s (%s) turned the ciborium in the %s." % [
			model["ciborium"],
			role_short(str(model["ciborium"])),
			place_label(str(model["ciborium_room"])),
		],
		"The cedrinho was hung on the %s." % place_label(str(model["cedrinho_room"])),
		"The ciborium was muurololed at %s." % model["muurolol_hour"],
		"The kigoroshi was cubenoled at %s." % model["cubenol_hour"],
		"The atrium was hung at %s." % model["hang_hour"],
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
	return "Who cut the dagger, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the dagger in."


static func cast_line() -> String:
	return "Thurstan, dagger hand    Lefric, tiama hand    Bernard, ciborium clerk"


static func ready_line() -> String:
	return "Pin who cut the dagger, the room they cut it in, and the hour. Then submit."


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
