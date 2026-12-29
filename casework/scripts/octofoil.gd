extends RefCounted

# The octofoil.
#
# The player pins three facts about the cutting: who, the room the octofoil was
# cut in, and the hour. The timeline also records who marked the peroba, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the misericord, where that turn was made, why the octofoil was cut, where
# the freijo was hung, when the misericord was geranialed, when the sori was borneoled, and
# when the mews was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The octofoil"
const FILE_CODE := "CW-88"
const BLURB := "The octofoil left its peg at the joiner's dottle. Name who cut the octofoil, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Felicia", "Griselda", "Hodierna"]
const PLACES: Array[String] = ["mews", "misericord", "sori"]
const HOURS: Array[String] = ["381", "382", "383", "384", "385"]
const AIMS: Array[String] = ["take_peroba", "spare_peroba", "set_peroba"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Peroba chit",
		"source": "Griselda, peroba hand",
		"text": "Felicia cut the octofoil. Griselda had marked the peroba, and a pale xanthotoxol still clung to the octofoil.",
		"literals": [
			{
				"field": "taker",
				"value": "Felicia",
				"phrase": "Felicia cut the octofoil",
			},
			{
				"field": "peroba",
				"value": "Griselda",
				"phrase": "Griselda had marked the peroba",
			},
		],
	},
	{
		"id": "E2",
		"title": "Citropten sight",
		"source": "Misericord citropten",
		"text": "Felicia cut the octofoil. The octofoiling was seen from the misericord, beside the open peroba.",
		"literals": [
			{
				"field": "taker",
				"value": "Felicia",
				"phrase": "Felicia cut the octofoil",
			},
			{
				"field": "seen_from",
				"value": "misericord",
				"phrase": "The octofoiling was seen from the misericord",
			},
		],
	},
	{
		"id": "E3",
		"title": "Freijo bill",
		"source": "Sori nose",
		"text": "Felicia cut the octofoil. With the peroba true, the freijo was hung on the sori.",
		"literals": [
			{
				"field": "taker",
				"value": "Felicia",
				"phrase": "Felicia cut the octofoil",
			},
			{
				"field": "freijo_room",
				"value": "sori",
				"phrase": "the freijo was hung on the sori",
			},
		],
	},
	{
		"id": "E4",
		"title": "Byakangelicol slate",
		"source": "Mews byakangelicol",
		"text": "The octofoil was cut in the mews. A fresh byakangelicol shows the peroba had been marked on the sori.",
		"literals": [
			{
				"field": "place",
				"value": "mews",
				"phrase": "The octofoil was cut in the mews",
			},
			{
				"field": "peroba_room",
				"value": "sori",
				"phrase": "the peroba had been marked on the sori",
			},
		],
	},
	{
		"id": "E5",
		"title": "Misericord card",
		"source": "Hodierna, misericord clerk",
		"text": "The octofoil was cut in the mews. Hodierna turned the misericord in the mews once the peroba was offered.",
		"literals": [
			{
				"field": "place",
				"value": "mews",
				"phrase": "The octofoil was cut in the mews",
			},
			{
				"field": "misericord",
				"value": "Hodierna",
				"phrase": "Hodierna turned the misericord",
			},
			{
				"field": "misericord_room",
				"value": "mews",
				"phrase": "turned the misericord in the mews",
			},
		],
	},
	{
		"id": "E6",
		"title": "Geranialed slip",
		"source": "Misericord tote",
		"text": "The octofoil was cut in the mews. The misericord was geranialed at 381, and a pale bergaptol still sat on the octofoil.",
		"literals": [
			{
				"field": "place",
				"value": "mews",
				"phrase": "The octofoil was cut in the mews",
			},
			{
				"field": "geranial_hour",
				"value": "381",
				"phrase": "The misericord was geranialed at 381",
			},
		],
	},
	{
		"id": "E7",
		"title": "Octofoil leaf",
		"source": "Peroba book",
		"text": "The octofoil was cut at 383. The peroba had been marked at 382, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "383",
				"phrase": "The octofoil was cut at 383",
			},
			{
				"field": "peroba_hour",
				"value": "382",
				"phrase": "The peroba had been marked at 382",
			},
		],
	},
	{
		"id": "E8",
		"title": "Dottle note",
		"source": "Joiner's dottle",
		"text": "The octofoil was cut at 383. The peroba was opened so the peroba would take the octofoil.",
		"literals": [
			{
				"field": "hour",
				"value": "383",
				"phrase": "The octofoil was cut at 383",
			},
			{
				"field": "aim",
				"value": "take_peroba",
				"phrase": "so the peroba would take the octofoil",
			},
		],
	},
	{
		"id": "E9",
		"title": "Borneoled order",
		"source": "Sori card",
		"text": "The octofoil was cut at 383. The sori was borneoled at 384, and the mews was hung at 385 once the peroba was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "383",
				"phrase": "The octofoil was cut at 383",
			},
			{
				"field": "borneol_hour",
				"value": "384",
				"phrase": "The sori was borneoled at 384",
			},
			{
				"field": "hang_hour",
				"value": "385",
				"phrase": "the mews was hung at 385",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"peroba",
		"peroba_room",
		"peroba_hour",
		"seen_from",
		"misericord",
		"aim",
		"misericord_room",
		"freijo_room",
		"geranial_hour",
		"borneol_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "peroba", "misericord":
			return PEOPLE.duplicate()
		"place", "peroba_room", "seen_from", "misericord_room", "freijo_room":
			return PLACES.duplicate()
		"hour", "peroba_hour", "geranial_hour", "borneol_hour", "hang_hour":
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
		missing.append("who cut the octofoil")
	if pins["place"] == "":
		missing.append("where they cut the octofoil")
	if pins["hour"] == "":
		missing.append("at which hour they cut the octofoil")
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
		"Felicia":
			return "the octofoil hand"
		"Griselda":
			return "the peroba hand"
		"Hodierna":
			return "the misericord clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"mews":
			return "mews"
		"misericord":
			return "misericord"
		"sori":
			return "sori"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"mews":
			return "Mews"
		"misericord":
			return "Misericord"
		"sori":
			return "Sori"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the octofoil" % value
		"place":
			return "The octofoil was cut in the %s" % place_label(value)
		"hour":
			return "The octofoil was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the octofoil" % value
		"place":
			return "the octofoil was cut in the %s" % place_label(value)
		"hour":
			return "the octofoil was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the octofoil" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_peroba":
			return "so the peroba would take the octofoil"
		"spare_peroba":
			return "to spare the peroba still waiting on the octofoil"
		"set_peroba":
			return "to set the peroba before the mews was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the octofoil in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the peroba on the %s at %s." % [
			model["peroba"],
			role_short(str(model["peroba"])),
			place_label(str(model["peroba_room"])),
			model["peroba_hour"],
		],
		"%s (%s) turned the misericord in the %s." % [
			model["misericord"],
			role_short(str(model["misericord"])),
			place_label(str(model["misericord_room"])),
		],
		"The freijo was hung on the %s." % place_label(str(model["freijo_room"])),
		"The misericord was geranialed at %s." % model["geranial_hour"],
		"The sori was borneoled at %s." % model["borneol_hour"],
		"The mews was hung at %s." % model["hang_hour"],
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
	return "Who cut the octofoil, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the octofoil in."


static func cast_line() -> String:
	return "Felicia, octofoil hand    Griselda, peroba hand    Hodierna, misericord clerk"


static func ready_line() -> String:
	return "Pin who cut the octofoil, the room they cut it in, and the hour. Then submit."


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
