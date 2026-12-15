extends RefCounted

# The sphyrelaton.
#
# The player pins three facts about the cutting: who, the room the sphyrelaton was
# cut in, and the hour. The timeline also records who marked the parota, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the matroneum, where that turn was made, why the sphyrelaton was cut, where
# the jarrah was hung, when the matroneum was aromadendreneed, when the goedendag was gurjuneneed, and
# when the diaeta was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The sphyrelaton"
const FILE_CODE := "CW-138"
const BLURB := "The sphyrelaton left its peg at the joiner's whip. Name who cut the sphyrelaton, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Ingram", "Laurence", "Oliver"]
const PLACES: Array[String] = ["diaeta", "matroneum", "goedendag"]
const HOURS: Array[String] = ["631", "632", "633", "634", "635"]
const AIMS: Array[String] = ["take_parota", "spare_parota", "set_parota"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Parota chit",
		"source": "Laurence, parota hand",
		"text": "Ingram cut the sphyrelaton. Laurence had marked the parota, and a pale heteroxanthin still clung to the sphyrelaton.",
		"literals": [
			{
				"field": "taker",
				"value": "Ingram",
				"phrase": "Ingram cut the sphyrelaton",
			},
			{
				"field": "parota",
				"value": "Laurence",
				"phrase": "Laurence had marked the parota",
			},
		],
	},
	{
		"id": "E2",
		"title": "Monadoxanthin sight",
		"source": "Matroneum monadoxanthin",
		"text": "Ingram cut the sphyrelaton. The sphyrelatoning was seen from the matroneum, beside the open parota.",
		"literals": [
			{
				"field": "taker",
				"value": "Ingram",
				"phrase": "Ingram cut the sphyrelaton",
			},
			{
				"field": "seen_from",
				"value": "matroneum",
				"phrase": "The sphyrelatoning was seen from the matroneum",
			},
		],
	},
	{
		"id": "E3",
		"title": "Jarrah bill",
		"source": "Goedendag nose",
		"text": "Ingram cut the sphyrelaton. With the parota true, the jarrah was hung on the goedendag.",
		"literals": [
			{
				"field": "taker",
				"value": "Ingram",
				"phrase": "Ingram cut the sphyrelaton",
			},
			{
				"field": "jarrah_room",
				"value": "goedendag",
				"phrase": "the jarrah was hung on the goedendag",
			},
		],
	},
	{
		"id": "E4",
		"title": "Peridinin slate",
		"source": "Diaeta peridinin",
		"text": "The sphyrelaton was cut in the diaeta. A fresh peridinin shows the parota had been marked on the goedendag.",
		"literals": [
			{
				"field": "place",
				"value": "diaeta",
				"phrase": "The sphyrelaton was cut in the diaeta",
			},
			{
				"field": "parota_room",
				"value": "goedendag",
				"phrase": "the parota had been marked on the goedendag",
			},
		],
	},
	{
		"id": "E5",
		"title": "Matroneum card",
		"source": "Oliver, matroneum clerk",
		"text": "The sphyrelaton was cut in the diaeta. Oliver turned the matroneum in the diaeta once the parota was offered.",
		"literals": [
			{
				"field": "place",
				"value": "diaeta",
				"phrase": "The sphyrelaton was cut in the diaeta",
			},
			{
				"field": "matroneum",
				"value": "Oliver",
				"phrase": "Oliver turned the matroneum",
			},
			{
				"field": "matroneum_room",
				"value": "diaeta",
				"phrase": "turned the matroneum in the diaeta",
			},
		],
	},
	{
		"id": "E6",
		"title": "Aromadendreneed slip",
		"source": "Matroneum tote",
		"text": "The sphyrelaton was cut in the diaeta. The matroneum was aromadendreneed at 631, and a pale crocoxanthin still sat on the sphyrelaton.",
		"literals": [
			{
				"field": "place",
				"value": "diaeta",
				"phrase": "The sphyrelaton was cut in the diaeta",
			},
			{
				"field": "aromadendrene_hour",
				"value": "631",
				"phrase": "The matroneum was aromadendreneed at 631",
			},
		],
	},
	{
		"id": "E7",
		"title": "Sphyrelaton leaf",
		"source": "Parota book",
		"text": "The sphyrelaton was cut at 633. The parota had been marked at 632, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "633",
				"phrase": "The sphyrelaton was cut at 633",
			},
			{
				"field": "parota_hour",
				"value": "632",
				"phrase": "The parota had been marked at 632",
			},
		],
	},
	{
		"id": "E8",
		"title": "Whip note",
		"source": "Joiner's whip",
		"text": "The sphyrelaton was cut at 633. The parota was opened so the parota would take the sphyrelaton.",
		"literals": [
			{
				"field": "hour",
				"value": "633",
				"phrase": "The sphyrelaton was cut at 633",
			},
			{
				"field": "aim",
				"value": "take_parota",
				"phrase": "so the parota would take the sphyrelaton",
			},
		],
	},
	{
		"id": "E9",
		"title": "Gurjuneneed order",
		"source": "Goedendag card",
		"text": "The sphyrelaton was cut at 633. The goedendag was gurjuneneed at 634, and the diaeta was hung at 635 once the parota was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "633",
				"phrase": "The sphyrelaton was cut at 633",
			},
			{
				"field": "gurjunene_hour",
				"value": "634",
				"phrase": "The goedendag was gurjuneneed at 634",
			},
			{
				"field": "hang_hour",
				"value": "635",
				"phrase": "the diaeta was hung at 635",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"parota",
		"parota_room",
		"parota_hour",
		"seen_from",
		"matroneum",
		"aim",
		"matroneum_room",
		"jarrah_room",
		"aromadendrene_hour",
		"gurjunene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "parota", "matroneum":
			return PEOPLE.duplicate()
		"place", "parota_room", "seen_from", "matroneum_room", "jarrah_room":
			return PLACES.duplicate()
		"hour", "parota_hour", "aromadendrene_hour", "gurjunene_hour", "hang_hour":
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
		missing.append("who cut the sphyrelaton")
	if pins["place"] == "":
		missing.append("where they cut the sphyrelaton")
	if pins["hour"] == "":
		missing.append("at which hour they cut the sphyrelaton")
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
		"Ingram":
			return "the sphyrelaton hand"
		"Laurence":
			return "the parota hand"
		"Oliver":
			return "the matroneum clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"diaeta":
			return "diaeta"
		"matroneum":
			return "matroneum"
		"goedendag":
			return "goedendag"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"diaeta":
			return "Diaeta"
		"matroneum":
			return "Matroneum"
		"goedendag":
			return "Goedendag"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sphyrelaton" % value
		"place":
			return "The sphyrelaton was cut in the %s" % place_label(value)
		"hour":
			return "The sphyrelaton was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the sphyrelaton" % value
		"place":
			return "the sphyrelaton was cut in the %s" % place_label(value)
		"hour":
			return "the sphyrelaton was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the sphyrelaton" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_parota":
			return "so the parota would take the sphyrelaton"
		"spare_parota":
			return "to spare the parota still waiting on the sphyrelaton"
		"set_parota":
			return "to set the parota before the diaeta was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the sphyrelaton in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the parota on the %s at %s." % [
			model["parota"],
			role_short(str(model["parota"])),
			place_label(str(model["parota_room"])),
			model["parota_hour"],
		],
		"%s (%s) turned the matroneum in the %s." % [
			model["matroneum"],
			role_short(str(model["matroneum"])),
			place_label(str(model["matroneum_room"])),
		],
		"The jarrah was hung on the %s." % place_label(str(model["jarrah_room"])),
		"The matroneum was aromadendreneed at %s." % model["aromadendrene_hour"],
		"The goedendag was gurjuneneed at %s." % model["gurjunene_hour"],
		"The diaeta was hung at %s." % model["hang_hour"],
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
	return "Who cut the sphyrelaton, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the sphyrelaton in."


static func cast_line() -> String:
	return "Ingram, sphyrelaton hand    Laurence, parota hand    Oliver, matroneum clerk"


static func ready_line() -> String:
	return "Pin who cut the sphyrelaton, the room they cut it in, and the hour. Then submit."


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
