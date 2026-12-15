extends RefCounted

# The effigies.
#
# The player pins three facts about the cutting: who, the room the effigies was
# cut in, and the hour. The timeline also records who marked the intsia, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the embrasure, where that turn was made, why the effigies was cut, where
# the mengkulang was hung, when the embrasure was mentheneed, when the sarissa was menthoneed, and
# when the trapeza was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The effigies"
const FILE_CODE := "CW-148"
const BLURB := "The effigies left its peg at the joiner's sheepshank. Name who cut the effigies, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Stanhard", "Tihel", "Turchetill"]
const PLACES: Array[String] = ["trapeza", "embrasure", "sarissa"]
const HOURS: Array[String] = ["681", "682", "683", "684", "685"]
const AIMS: Array[String] = ["take_intsia", "spare_intsia", "set_intsia"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Intsia chit",
		"source": "Tihel, intsia hand",
		"text": "Stanhard cut the effigies. Tihel had marked the intsia, and a pale loganin still clung to the effigies.",
		"literals": [
			{
				"field": "taker",
				"value": "Stanhard",
				"phrase": "Stanhard cut the effigies",
			},
			{
				"field": "intsia",
				"value": "Tihel",
				"phrase": "Tihel had marked the intsia",
			},
		],
	},
	{
		"id": "E2",
		"title": "Piperine sight",
		"source": "Embrasure piperine",
		"text": "Stanhard cut the effigies. The effigiesing was seen from the embrasure, beside the open intsia.",
		"literals": [
			{
				"field": "taker",
				"value": "Stanhard",
				"phrase": "Stanhard cut the effigies",
			},
			{
				"field": "seen_from",
				"value": "embrasure",
				"phrase": "The effigiesing was seen from the embrasure",
			},
		],
	},
	{
		"id": "E3",
		"title": "Mengkulang bill",
		"source": "Sarissa nose",
		"text": "Stanhard cut the effigies. With the intsia true, the mengkulang was hung on the sarissa.",
		"literals": [
			{
				"field": "taker",
				"value": "Stanhard",
				"phrase": "Stanhard cut the effigies",
			},
			{
				"field": "mengkulang_room",
				"value": "sarissa",
				"phrase": "the mengkulang was hung on the sarissa",
			},
		],
	},
	{
		"id": "E4",
		"title": "Chavicol slate",
		"source": "Trapeza chavicol",
		"text": "The effigies was cut in the trapeza. A fresh chavicol shows the intsia had been marked on the sarissa.",
		"literals": [
			{
				"field": "place",
				"value": "trapeza",
				"phrase": "The effigies was cut in the trapeza",
			},
			{
				"field": "intsia_room",
				"value": "sarissa",
				"phrase": "the intsia had been marked on the sarissa",
			},
		],
	},
	{
		"id": "E5",
		"title": "Embrasure card",
		"source": "Turchetill, embrasure clerk",
		"text": "The effigies was cut in the trapeza. Turchetill turned the embrasure in the trapeza once the intsia was offered.",
		"literals": [
			{
				"field": "place",
				"value": "trapeza",
				"phrase": "The effigies was cut in the trapeza",
			},
			{
				"field": "embrasure",
				"value": "Turchetill",
				"phrase": "Turchetill turned the embrasure",
			},
			{
				"field": "embrasure_room",
				"value": "trapeza",
				"phrase": "turned the embrasure in the trapeza",
			},
		],
	},
	{
		"id": "E6",
		"title": "Mentheneed slip",
		"source": "Embrasure tote",
		"text": "The effigies was cut in the trapeza. The embrasure was mentheneed at 681, and a pale chavicine still sat on the effigies.",
		"literals": [
			{
				"field": "place",
				"value": "trapeza",
				"phrase": "The effigies was cut in the trapeza",
			},
			{
				"field": "menthene_hour",
				"value": "681",
				"phrase": "The embrasure was mentheneed at 681",
			},
		],
	},
	{
		"id": "E7",
		"title": "Effigies leaf",
		"source": "Intsia book",
		"text": "The effigies was cut at 683. The intsia had been marked at 682, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "683",
				"phrase": "The effigies was cut at 683",
			},
			{
				"field": "intsia_hour",
				"value": "682",
				"phrase": "The intsia had been marked at 682",
			},
		],
	},
	{
		"id": "E8",
		"title": "Sheepshank note",
		"source": "Joiner's sheepshank",
		"text": "The effigies was cut at 683. The intsia was opened so the intsia would take the effigies.",
		"literals": [
			{
				"field": "hour",
				"value": "683",
				"phrase": "The effigies was cut at 683",
			},
			{
				"field": "aim",
				"value": "take_intsia",
				"phrase": "so the intsia would take the effigies",
			},
		],
	},
	{
		"id": "E9",
		"title": "Menthoneed order",
		"source": "Sarissa card",
		"text": "The effigies was cut at 683. The sarissa was menthoneed at 684, and the trapeza was hung at 685 once the intsia was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "683",
				"phrase": "The effigies was cut at 683",
			},
			{
				"field": "menthone_hour",
				"value": "684",
				"phrase": "The sarissa was menthoneed at 684",
			},
			{
				"field": "hang_hour",
				"value": "685",
				"phrase": "the trapeza was hung at 685",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"intsia",
		"intsia_room",
		"intsia_hour",
		"seen_from",
		"embrasure",
		"aim",
		"embrasure_room",
		"mengkulang_room",
		"menthene_hour",
		"menthone_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "intsia", "embrasure":
			return PEOPLE.duplicate()
		"place", "intsia_room", "seen_from", "embrasure_room", "mengkulang_room":
			return PLACES.duplicate()
		"hour", "intsia_hour", "menthene_hour", "menthone_hour", "hang_hour":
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
		missing.append("who cut the effigies")
	if pins["place"] == "":
		missing.append("where they cut the effigies")
	if pins["hour"] == "":
		missing.append("at which hour they cut the effigies")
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
		"Stanhard":
			return "the effigies hand"
		"Tihel":
			return "the intsia hand"
		"Turchetill":
			return "the embrasure clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"trapeza":
			return "trapeza"
		"embrasure":
			return "embrasure"
		"sarissa":
			return "sarissa"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"trapeza":
			return "Trapeza"
		"embrasure":
			return "Embrasure"
		"sarissa":
			return "Sarissa"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the effigies" % value
		"place":
			return "The effigies was cut in the %s" % place_label(value)
		"hour":
			return "The effigies was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the effigies" % value
		"place":
			return "the effigies was cut in the %s" % place_label(value)
		"hour":
			return "the effigies was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the effigies" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_intsia":
			return "so the intsia would take the effigies"
		"spare_intsia":
			return "to spare the intsia still waiting on the effigies"
		"set_intsia":
			return "to set the intsia before the trapeza was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the effigies in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the intsia on the %s at %s." % [
			model["intsia"],
			role_short(str(model["intsia"])),
			place_label(str(model["intsia_room"])),
			model["intsia_hour"],
		],
		"%s (%s) turned the embrasure in the %s." % [
			model["embrasure"],
			role_short(str(model["embrasure"])),
			place_label(str(model["embrasure_room"])),
		],
		"The mengkulang was hung on the %s." % place_label(str(model["mengkulang_room"])),
		"The embrasure was mentheneed at %s." % model["menthene_hour"],
		"The sarissa was menthoneed at %s." % model["menthone_hour"],
		"The trapeza was hung at %s." % model["hang_hour"],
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
	return "Who cut the effigies, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the effigies in."


static func cast_line() -> String:
	return "Stanhard, effigies hand    Tihel, intsia hand    Turchetill, embrasure clerk"


static func ready_line() -> String:
	return "Pin who cut the effigies, the room they cut it in, and the hour. Then submit."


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
