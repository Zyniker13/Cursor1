extends RefCounted

# The idolum.
#
# The player pins three facts about the cutting: who, the room the idolum was
# cut in, and the hour. The timeline also records who marked the kokko, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the reveal, where that turn was made, why the idolum was cut, where
# the jobillo was hung, when the reveal was menthofuraned, when the spetum was roseoxideed, and
# when the skeuophylakion was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The idolum"
const FILE_CODE := "CW-151"
const BLURB := "The idolum left its peg at the joiner's monkeyfist. Name who cut the idolum, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Aethelnoth", "Aethelric", "Fulcher"]
const PLACES: Array[String] = ["skeuophylakion", "reveal", "spetum"]
const HOURS: Array[String] = ["696", "697", "698", "699", "700"]
const AIMS: Array[String] = ["take_kokko", "spare_kokko", "set_kokko"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Kokko chit",
		"source": "Aethelric, kokko hand",
		"text": "Aethelnoth cut the idolum. Aethelric had marked the kokko, and a pale parietin still clung to the idolum.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelnoth",
				"phrase": "Aethelnoth cut the idolum",
			},
			{
				"field": "kokko",
				"value": "Aethelric",
				"phrase": "Aethelric had marked the kokko",
			},
		],
	},
	{
		"id": "E2",
		"title": "Teloschistin sight",
		"source": "Reveal teloschistin",
		"text": "Aethelnoth cut the idolum. The idoluming was seen from the reveal, beside the open kokko.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelnoth",
				"phrase": "Aethelnoth cut the idolum",
			},
			{
				"field": "seen_from",
				"value": "reveal",
				"phrase": "The idoluming was seen from the reveal",
			},
		],
	},
	{
		"id": "E3",
		"title": "Jobillo bill",
		"source": "Spetum nose",
		"text": "Aethelnoth cut the idolum. With the kokko true, the jobillo was hung on the spetum.",
		"literals": [
			{
				"field": "taker",
				"value": "Aethelnoth",
				"phrase": "Aethelnoth cut the idolum",
			},
			{
				"field": "jobillo_room",
				"value": "spetum",
				"phrase": "the jobillo was hung on the spetum",
			},
		],
	},
	{
		"id": "E4",
		"title": "Xanthorin slate",
		"source": "Skeuophylakion xanthorin",
		"text": "The idolum was cut in the skeuophylakion. A fresh xanthorin shows the kokko had been marked on the spetum.",
		"literals": [
			{
				"field": "place",
				"value": "skeuophylakion",
				"phrase": "The idolum was cut in the skeuophylakion",
			},
			{
				"field": "kokko_room",
				"value": "spetum",
				"phrase": "the kokko had been marked on the spetum",
			},
		],
	},
	{
		"id": "E5",
		"title": "Reveal card",
		"source": "Fulcher, reveal clerk",
		"text": "The idolum was cut in the skeuophylakion. Fulcher turned the reveal in the skeuophylakion once the kokko was offered.",
		"literals": [
			{
				"field": "place",
				"value": "skeuophylakion",
				"phrase": "The idolum was cut in the skeuophylakion",
			},
			{
				"field": "reveal",
				"value": "Fulcher",
				"phrase": "Fulcher turned the reveal",
			},
			{
				"field": "reveal_room",
				"value": "skeuophylakion",
				"phrase": "turned the reveal in the skeuophylakion",
			},
		],
	},
	{
		"id": "E6",
		"title": "Menthofuraned slip",
		"source": "Reveal tote",
		"text": "The idolum was cut in the skeuophylakion. The reveal was menthofuraned at 696, and a pale erythroglaucin still sat on the idolum.",
		"literals": [
			{
				"field": "place",
				"value": "skeuophylakion",
				"phrase": "The idolum was cut in the skeuophylakion",
			},
			{
				"field": "menthofuran_hour",
				"value": "696",
				"phrase": "The reveal was menthofuraned at 696",
			},
		],
	},
	{
		"id": "E7",
		"title": "Idolum leaf",
		"source": "Kokko book",
		"text": "The idolum was cut at 698. The kokko had been marked at 697, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "698",
				"phrase": "The idolum was cut at 698",
			},
			{
				"field": "kokko_hour",
				"value": "697",
				"phrase": "The kokko had been marked at 697",
			},
		],
	},
	{
		"id": "E8",
		"title": "Monkeyfist note",
		"source": "Joiner's monkeyfist",
		"text": "The idolum was cut at 698. The kokko was opened so the kokko would take the idolum.",
		"literals": [
			{
				"field": "hour",
				"value": "698",
				"phrase": "The idolum was cut at 698",
			},
			{
				"field": "aim",
				"value": "take_kokko",
				"phrase": "so the kokko would take the idolum",
			},
		],
	},
	{
		"id": "E9",
		"title": "Roseoxideed order",
		"source": "Spetum card",
		"text": "The idolum was cut at 698. The spetum was roseoxideed at 699, and the skeuophylakion was hung at 700 once the kokko was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "698",
				"phrase": "The idolum was cut at 698",
			},
			{
				"field": "roseoxide_hour",
				"value": "699",
				"phrase": "The spetum was roseoxideed at 699",
			},
			{
				"field": "hang_hour",
				"value": "700",
				"phrase": "the skeuophylakion was hung at 700",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"kokko",
		"kokko_room",
		"kokko_hour",
		"seen_from",
		"reveal",
		"aim",
		"reveal_room",
		"jobillo_room",
		"menthofuran_hour",
		"roseoxide_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "kokko", "reveal":
			return PEOPLE.duplicate()
		"place", "kokko_room", "seen_from", "reveal_room", "jobillo_room":
			return PLACES.duplicate()
		"hour", "kokko_hour", "menthofuran_hour", "roseoxide_hour", "hang_hour":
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
		missing.append("who cut the idolum")
	if pins["place"] == "":
		missing.append("where they cut the idolum")
	if pins["hour"] == "":
		missing.append("at which hour they cut the idolum")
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
		"Aethelnoth":
			return "the idolum hand"
		"Aethelric":
			return "the kokko hand"
		"Fulcher":
			return "the reveal clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"skeuophylakion":
			return "skeuophylakion"
		"reveal":
			return "reveal"
		"spetum":
			return "spetum"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"skeuophylakion":
			return "Skeuophylakion"
		"reveal":
			return "Reveal"
		"spetum":
			return "Spetum"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the idolum" % value
		"place":
			return "The idolum was cut in the %s" % place_label(value)
		"hour":
			return "The idolum was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the idolum" % value
		"place":
			return "the idolum was cut in the %s" % place_label(value)
		"hour":
			return "the idolum was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the idolum" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_kokko":
			return "so the kokko would take the idolum"
		"spare_kokko":
			return "to spare the kokko still waiting on the idolum"
		"set_kokko":
			return "to set the kokko before the skeuophylakion was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the idolum in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the kokko on the %s at %s." % [
			model["kokko"],
			role_short(str(model["kokko"])),
			place_label(str(model["kokko_room"])),
			model["kokko_hour"],
		],
		"%s (%s) turned the reveal in the %s." % [
			model["reveal"],
			role_short(str(model["reveal"])),
			place_label(str(model["reveal_room"])),
		],
		"The jobillo was hung on the %s." % place_label(str(model["jobillo_room"])),
		"The reveal was menthofuraned at %s." % model["menthofuran_hour"],
		"The spetum was roseoxideed at %s." % model["roseoxide_hour"],
		"The skeuophylakion was hung at %s." % model["hang_hour"],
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
	return "Who cut the idolum, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the idolum in."


static func cast_line() -> String:
	return "Aethelnoth, idolum hand    Aethelric, kokko hand    Fulcher, reveal clerk"


static func ready_line() -> String:
	return "Pin who cut the idolum, the room they cut it in, and the hour. Then submit."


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
