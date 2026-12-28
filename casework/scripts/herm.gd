extends RefCounted

# The herm.
#
# The player pins three facts about the cutting: who, the room the herm was
# cut in, and the hour. The timeline also records who marked the pachyloba, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the tempietto, where that turn was made, why the herm was cut, where
# the ofram was hung, when the tempietto was caryophylleneed, when the shillelagh was curcumeneed, and
# when the apodyterium was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The herm"
const FILE_CODE := "CW-121"
const BLURB := "The herm left its peg at the joiner's marline. Name who cut the herm, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Hasculf", "Hervey", "Lancelin"]
const PLACES: Array[String] = ["apodyterium", "tempietto", "shillelagh"]
const HOURS: Array[String] = ["546", "547", "548", "549", "550"]
const AIMS: Array[String] = ["take_pachyloba", "spare_pachyloba", "set_pachyloba"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Pachyloba chit",
		"source": "Hervey, pachyloba hand",
		"text": "Hasculf cut the herm. Hervey had marked the pachyloba, and a pale pulchellidin still clung to the herm.",
		"literals": [
			{
				"field": "taker",
				"value": "Hasculf",
				"phrase": "Hasculf cut the herm",
			},
			{
				"field": "pachyloba",
				"value": "Hervey",
				"phrase": "Hervey had marked the pachyloba",
			},
		],
	},
	{
		"id": "E2",
		"title": "Petunidin sight",
		"source": "Tempietto petunidin",
		"text": "Hasculf cut the herm. The herming was seen from the tempietto, beside the open pachyloba.",
		"literals": [
			{
				"field": "taker",
				"value": "Hasculf",
				"phrase": "Hasculf cut the herm",
			},
			{
				"field": "seen_from",
				"value": "tempietto",
				"phrase": "The herming was seen from the tempietto",
			},
		],
	},
	{
		"id": "E3",
		"title": "Ofram bill",
		"source": "Shillelagh nose",
		"text": "Hasculf cut the herm. With the pachyloba true, the ofram was hung on the shillelagh.",
		"literals": [
			{
				"field": "taker",
				"value": "Hasculf",
				"phrase": "Hasculf cut the herm",
			},
			{
				"field": "ofram_room",
				"value": "shillelagh",
				"phrase": "the ofram was hung on the shillelagh",
			},
		],
	},
	{
		"id": "E4",
		"title": "Hirsutidin slate",
		"source": "Apodyterium hirsutidin",
		"text": "The herm was cut in the apodyterium. A fresh hirsutidin shows the pachyloba had been marked on the shillelagh.",
		"literals": [
			{
				"field": "place",
				"value": "apodyterium",
				"phrase": "The herm was cut in the apodyterium",
			},
			{
				"field": "pachyloba_room",
				"value": "shillelagh",
				"phrase": "the pachyloba had been marked on the shillelagh",
			},
		],
	},
	{
		"id": "E5",
		"title": "Tempietto card",
		"source": "Lancelin, tempietto clerk",
		"text": "The herm was cut in the apodyterium. Lancelin turned the tempietto in the apodyterium once the pachyloba was offered.",
		"literals": [
			{
				"field": "place",
				"value": "apodyterium",
				"phrase": "The herm was cut in the apodyterium",
			},
			{
				"field": "tempietto",
				"value": "Lancelin",
				"phrase": "Lancelin turned the tempietto",
			},
			{
				"field": "tempietto_room",
				"value": "apodyterium",
				"phrase": "turned the tempietto in the apodyterium",
			},
		],
	},
	{
		"id": "E6",
		"title": "Caryophylleneed slip",
		"source": "Tempietto tote",
		"text": "The herm was cut in the apodyterium. The tempietto was caryophylleneed at 546, and a pale malvidin still sat on the herm.",
		"literals": [
			{
				"field": "place",
				"value": "apodyterium",
				"phrase": "The herm was cut in the apodyterium",
			},
			{
				"field": "caryophyllene_hour",
				"value": "546",
				"phrase": "The tempietto was caryophylleneed at 546",
			},
		],
	},
	{
		"id": "E7",
		"title": "Herm leaf",
		"source": "Pachyloba book",
		"text": "The herm was cut at 548. The pachyloba had been marked at 547, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "548",
				"phrase": "The herm was cut at 548",
			},
			{
				"field": "pachyloba_hour",
				"value": "547",
				"phrase": "The pachyloba had been marked at 547",
			},
		],
	},
	{
		"id": "E8",
		"title": "Marline note",
		"source": "Joiner's marline",
		"text": "The herm was cut at 548. The pachyloba was opened so the pachyloba would take the herm.",
		"literals": [
			{
				"field": "hour",
				"value": "548",
				"phrase": "The herm was cut at 548",
			},
			{
				"field": "aim",
				"value": "take_pachyloba",
				"phrase": "so the pachyloba would take the herm",
			},
		],
	},
	{
		"id": "E9",
		"title": "Curcumeneed order",
		"source": "Shillelagh card",
		"text": "The herm was cut at 548. The shillelagh was curcumeneed at 549, and the apodyterium was hung at 550 once the pachyloba was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "548",
				"phrase": "The herm was cut at 548",
			},
			{
				"field": "curcumene_hour",
				"value": "549",
				"phrase": "The shillelagh was curcumeneed at 549",
			},
			{
				"field": "hang_hour",
				"value": "550",
				"phrase": "the apodyterium was hung at 550",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"pachyloba",
		"pachyloba_room",
		"pachyloba_hour",
		"seen_from",
		"tempietto",
		"aim",
		"tempietto_room",
		"ofram_room",
		"caryophyllene_hour",
		"curcumene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "pachyloba", "tempietto":
			return PEOPLE.duplicate()
		"place", "pachyloba_room", "seen_from", "tempietto_room", "ofram_room":
			return PLACES.duplicate()
		"hour", "pachyloba_hour", "caryophyllene_hour", "curcumene_hour", "hang_hour":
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
		missing.append("who cut the herm")
	if pins["place"] == "":
		missing.append("where they cut the herm")
	if pins["hour"] == "":
		missing.append("at which hour they cut the herm")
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
		"Hasculf":
			return "the herm hand"
		"Hervey":
			return "the pachyloba hand"
		"Lancelin":
			return "the tempietto clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"apodyterium":
			return "apodyterium"
		"tempietto":
			return "tempietto"
		"shillelagh":
			return "shillelagh"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"apodyterium":
			return "Apodyterium"
		"tempietto":
			return "Tempietto"
		"shillelagh":
			return "Shillelagh"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the herm" % value
		"place":
			return "The herm was cut in the %s" % place_label(value)
		"hour":
			return "The herm was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the herm" % value
		"place":
			return "the herm was cut in the %s" % place_label(value)
		"hour":
			return "the herm was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the herm" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_pachyloba":
			return "so the pachyloba would take the herm"
		"spare_pachyloba":
			return "to spare the pachyloba still waiting on the herm"
		"set_pachyloba":
			return "to set the pachyloba before the apodyterium was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the herm in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the pachyloba on the %s at %s." % [
			model["pachyloba"],
			role_short(str(model["pachyloba"])),
			place_label(str(model["pachyloba_room"])),
			model["pachyloba_hour"],
		],
		"%s (%s) turned the tempietto in the %s." % [
			model["tempietto"],
			role_short(str(model["tempietto"])),
			place_label(str(model["tempietto_room"])),
		],
		"The ofram was hung on the %s." % place_label(str(model["ofram_room"])),
		"The tempietto was caryophylleneed at %s." % model["caryophyllene_hour"],
		"The shillelagh was curcumeneed at %s." % model["curcumene_hour"],
		"The apodyterium was hung at %s." % model["hang_hour"],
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
	return "Who cut the herm, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the herm in."


static func cast_line() -> String:
	return "Hasculf, herm hand    Hervey, pachyloba hand    Lancelin, tempietto clerk"


static func ready_line() -> String:
	return "Pin who cut the herm, the room they cut it in, and the hour. Then submit."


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
