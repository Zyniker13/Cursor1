extends RefCounted

# The signum.
#
# The player pins three facts about the cutting: who, the room the signum was
# cut in, and the hour. The timeline also records who marked the yakal, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the hagioscope, where that turn was made, why the signum was cut, where
# the pulai was hung, when the hagioscope was santeneed, when the pilum was borneneed, and
# when the synthronon was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The signum"
const FILE_CODE := "CW-146"
const BLURB := "The signum left its peg at the joiner's grafting. Name who cut the signum, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Gerbert", "Girald", "Gunfrid"]
const PLACES: Array[String] = ["synthronon", "hagioscope", "pilum"]
const HOURS: Array[String] = ["671", "672", "673", "674", "675"]
const AIMS: Array[String] = ["take_yakal", "spare_yakal", "set_yakal"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Yakal chit",
		"source": "Girald, yakal hand",
		"text": "Gerbert cut the signum. Girald had marked the yakal, and a pale shikonin still clung to the signum.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerbert",
				"phrase": "Gerbert cut the signum",
			},
			{
				"field": "yakal",
				"value": "Girald",
				"phrase": "Girald had marked the yakal",
			},
		],
	},
	{
		"id": "E2",
		"title": "Indirubin sight",
		"source": "Hagioscope indirubin",
		"text": "Gerbert cut the signum. The signuming was seen from the hagioscope, beside the open yakal.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerbert",
				"phrase": "Gerbert cut the signum",
			},
			{
				"field": "seen_from",
				"value": "hagioscope",
				"phrase": "The signuming was seen from the hagioscope",
			},
		],
	},
	{
		"id": "E3",
		"title": "Pulai bill",
		"source": "Pilum nose",
		"text": "Gerbert cut the signum. With the yakal true, the pulai was hung on the pilum.",
		"literals": [
			{
				"field": "taker",
				"value": "Gerbert",
				"phrase": "Gerbert cut the signum",
			},
			{
				"field": "pulai_room",
				"value": "pilum",
				"phrase": "the pulai was hung on the pilum",
			},
		],
	},
	{
		"id": "E4",
		"title": "Pterostilbene slate",
		"source": "Synthronon pterostilbene",
		"text": "The signum was cut in the synthronon. A fresh pterostilbene shows the yakal had been marked on the pilum.",
		"literals": [
			{
				"field": "place",
				"value": "synthronon",
				"phrase": "The signum was cut in the synthronon",
			},
			{
				"field": "yakal_room",
				"value": "pilum",
				"phrase": "the yakal had been marked on the pilum",
			},
		],
	},
	{
		"id": "E5",
		"title": "Hagioscope card",
		"source": "Gunfrid, hagioscope clerk",
		"text": "The signum was cut in the synthronon. Gunfrid turned the hagioscope in the synthronon once the yakal was offered.",
		"literals": [
			{
				"field": "place",
				"value": "synthronon",
				"phrase": "The signum was cut in the synthronon",
			},
			{
				"field": "hagioscope",
				"value": "Gunfrid",
				"phrase": "Gunfrid turned the hagioscope",
			},
			{
				"field": "hagioscope_room",
				"value": "synthronon",
				"phrase": "turned the hagioscope in the synthronon",
			},
		],
	},
	{
		"id": "E6",
		"title": "Santeneed slip",
		"source": "Hagioscope tote",
		"text": "The signum was cut in the synthronon. The hagioscope was santeneed at 671, and a pale mangostin still sat on the signum.",
		"literals": [
			{
				"field": "place",
				"value": "synthronon",
				"phrase": "The signum was cut in the synthronon",
			},
			{
				"field": "santene_hour",
				"value": "671",
				"phrase": "The hagioscope was santeneed at 671",
			},
		],
	},
	{
		"id": "E7",
		"title": "Signum leaf",
		"source": "Yakal book",
		"text": "The signum was cut at 673. The yakal had been marked at 672, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "673",
				"phrase": "The signum was cut at 673",
			},
			{
				"field": "yakal_hour",
				"value": "672",
				"phrase": "The yakal had been marked at 672",
			},
		],
	},
	{
		"id": "E8",
		"title": "Grafting note",
		"source": "Joiner's grafting",
		"text": "The signum was cut at 673. The yakal was opened so the yakal would take the signum.",
		"literals": [
			{
				"field": "hour",
				"value": "673",
				"phrase": "The signum was cut at 673",
			},
			{
				"field": "aim",
				"value": "take_yakal",
				"phrase": "so the yakal would take the signum",
			},
		],
	},
	{
		"id": "E9",
		"title": "Borneneed order",
		"source": "Pilum card",
		"text": "The signum was cut at 673. The pilum was borneneed at 674, and the synthronon was hung at 675 once the yakal was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "673",
				"phrase": "The signum was cut at 673",
			},
			{
				"field": "bornene_hour",
				"value": "674",
				"phrase": "The pilum was borneneed at 674",
			},
			{
				"field": "hang_hour",
				"value": "675",
				"phrase": "the synthronon was hung at 675",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"yakal",
		"yakal_room",
		"yakal_hour",
		"seen_from",
		"hagioscope",
		"aim",
		"hagioscope_room",
		"pulai_room",
		"santene_hour",
		"bornene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "yakal", "hagioscope":
			return PEOPLE.duplicate()
		"place", "yakal_room", "seen_from", "hagioscope_room", "pulai_room":
			return PLACES.duplicate()
		"hour", "yakal_hour", "santene_hour", "bornene_hour", "hang_hour":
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
		missing.append("who cut the signum")
	if pins["place"] == "":
		missing.append("where they cut the signum")
	if pins["hour"] == "":
		missing.append("at which hour they cut the signum")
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
		"Gerbert":
			return "the signum hand"
		"Girald":
			return "the yakal hand"
		"Gunfrid":
			return "the hagioscope clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"synthronon":
			return "synthronon"
		"hagioscope":
			return "hagioscope"
		"pilum":
			return "pilum"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"synthronon":
			return "Synthronon"
		"hagioscope":
			return "Hagioscope"
		"pilum":
			return "Pilum"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the signum" % value
		"place":
			return "The signum was cut in the %s" % place_label(value)
		"hour":
			return "The signum was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the signum" % value
		"place":
			return "the signum was cut in the %s" % place_label(value)
		"hour":
			return "the signum was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the signum" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_yakal":
			return "so the yakal would take the signum"
		"spare_yakal":
			return "to spare the yakal still waiting on the signum"
		"set_yakal":
			return "to set the yakal before the synthronon was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the signum in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the yakal on the %s at %s." % [
			model["yakal"],
			role_short(str(model["yakal"])),
			place_label(str(model["yakal_room"])),
			model["yakal_hour"],
		],
		"%s (%s) turned the hagioscope in the %s." % [
			model["hagioscope"],
			role_short(str(model["hagioscope"])),
			place_label(str(model["hagioscope_room"])),
		],
		"The pulai was hung on the %s." % place_label(str(model["pulai_room"])),
		"The hagioscope was santeneed at %s." % model["santene_hour"],
		"The pilum was borneneed at %s." % model["bornene_hour"],
		"The synthronon was hung at %s." % model["hang_hour"],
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
	return "Who cut the signum, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the signum in."


static func cast_line() -> String:
	return "Gerbert, signum hand    Girald, yakal hand    Gunfrid, hagioscope clerk"


static func ready_line() -> String:
	return "Pin who cut the signum, the room they cut it in, and the hour. Then submit."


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
