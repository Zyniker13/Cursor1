extends RefCounted

# The acroterium.
#
# The player pins three facts about the cutting: who, the room the acroterium was
# cut in, and the hour. The timeline also records who marked the odum, where
# it was marked, when that marking was done, where the cutting was seen from,
# who turned the gazebo, where that turn was made, why the acroterium was cut, where
# the samba was hung, when the gazebo was cupareneed, when the guisarme was chamigreneed, and
# when the palaestra was hung. Who, the room, and the hour are each shared by
# three exhibits. Five hours are on the board, and the cutting is the middle
# one. Two exhibits each state two hidden facts. Each exhibit states one of
# the three pins (a value at least one other exhibit also states) and at least
# one fact no other exhibit states. Exactly one full timeline fits every
# exhibit. Drop any exhibit and another timeline fits. Any other pin triple
# disagrees with at least two exhibits.

const TITLE := "The acroterium"
const FILE_CODE := "CW-126"
const BLURB := "The acroterium left its peg at the joiner's tyer. Name who cut the acroterium, the room they cut it in, and the hour."

const PEOPLE: Array[String] = ["Helgot", "Odard", "Radulf"]
const PLACES: Array[String] = ["palaestra", "gazebo", "guisarme"]
const HOURS: Array[String] = ["571", "572", "573", "574", "575"]
const AIMS: Array[String] = ["take_odum", "spare_odum", "set_odum"]

const PLAYER_FIELDS: Array[String] = ["taker", "place", "hour"]
const FIELD_ORDER: Array[String] = ["taker", "place", "hour"]

const EXHIBITS: Array = [
	{
		"id": "E1",
		"title": "Odum chit",
		"source": "Odard, odum hand",
		"text": "Helgot cut the acroterium. Odard had marked the odum, and a pale noricaritin still clung to the acroterium.",
		"literals": [
			{
				"field": "taker",
				"value": "Helgot",
				"phrase": "Helgot cut the acroterium",
			},
			{
				"field": "odum",
				"value": "Odard",
				"phrase": "Odard had marked the odum",
			},
		],
	},
	{
		"id": "E2",
		"title": "Thymonin sight",
		"source": "Gazebo thymonin",
		"text": "Helgot cut the acroterium. The acroteriuming was seen from the gazebo, beside the open odum.",
		"literals": [
			{
				"field": "taker",
				"value": "Helgot",
				"phrase": "Helgot cut the acroterium",
			},
			{
				"field": "seen_from",
				"value": "gazebo",
				"phrase": "The acroteriuming was seen from the gazebo",
			},
		],
	},
	{
		"id": "E3",
		"title": "Samba bill",
		"source": "Guisarme nose",
		"text": "Helgot cut the acroterium. With the odum true, the samba was hung on the guisarme.",
		"literals": [
			{
				"field": "taker",
				"value": "Helgot",
				"phrase": "Helgot cut the acroterium",
			},
			{
				"field": "samba_room",
				"value": "guisarme",
				"phrase": "the samba was hung on the guisarme",
			},
		],
	},
	{
		"id": "E4",
		"title": "Sideroxylin slate",
		"source": "Palaestra sideroxylin",
		"text": "The acroterium was cut in the palaestra. A fresh sideroxylin shows the odum had been marked on the guisarme.",
		"literals": [
			{
				"field": "place",
				"value": "palaestra",
				"phrase": "The acroterium was cut in the palaestra",
			},
			{
				"field": "odum_room",
				"value": "guisarme",
				"phrase": "the odum had been marked on the guisarme",
			},
		],
	},
	{
		"id": "E5",
		"title": "Gazebo card",
		"source": "Radulf, gazebo clerk",
		"text": "The acroterium was cut in the palaestra. Radulf turned the gazebo in the palaestra once the odum was offered.",
		"literals": [
			{
				"field": "place",
				"value": "palaestra",
				"phrase": "The acroterium was cut in the palaestra",
			},
			{
				"field": "gazebo",
				"value": "Radulf",
				"phrase": "Radulf turned the gazebo",
			},
			{
				"field": "gazebo_room",
				"value": "palaestra",
				"phrase": "turned the gazebo in the palaestra",
			},
		],
	},
	{
		"id": "E6",
		"title": "Cupareneed slip",
		"source": "Gazebo tote",
		"text": "The acroterium was cut in the palaestra. The gazebo was cupareneed at 571, and a pale rhamnazin still sat on the acroterium.",
		"literals": [
			{
				"field": "place",
				"value": "palaestra",
				"phrase": "The acroterium was cut in the palaestra",
			},
			{
				"field": "cuparene_hour",
				"value": "571",
				"phrase": "The gazebo was cupareneed at 571",
			},
		],
	},
	{
		"id": "E7",
		"title": "Acroterium leaf",
		"source": "Odum book",
		"text": "The acroterium was cut at 573. The odum had been marked at 572, and the mark still held that hour.",
		"literals": [
			{
				"field": "hour",
				"value": "573",
				"phrase": "The acroterium was cut at 573",
			},
			{
				"field": "odum_hour",
				"value": "572",
				"phrase": "The odum had been marked at 572",
			},
		],
	},
	{
		"id": "E8",
		"title": "Tyer note",
		"source": "Joiner's tyer",
		"text": "The acroterium was cut at 573. The odum was opened so the odum would take the acroterium.",
		"literals": [
			{
				"field": "hour",
				"value": "573",
				"phrase": "The acroterium was cut at 573",
			},
			{
				"field": "aim",
				"value": "take_odum",
				"phrase": "so the odum would take the acroterium",
			},
		],
	},
	{
		"id": "E9",
		"title": "Chamigreneed order",
		"source": "Guisarme card",
		"text": "The acroterium was cut at 573. The guisarme was chamigreneed at 574, and the palaestra was hung at 575 once the odum was dry.",
		"literals": [
			{
				"field": "hour",
				"value": "573",
				"phrase": "The acroterium was cut at 573",
			},
			{
				"field": "chamigrene_hour",
				"value": "574",
				"phrase": "The guisarme was chamigreneed at 574",
			},
			{
				"field": "hang_hour",
				"value": "575",
				"phrase": "the palaestra was hung at 575",
			},
		],
	},
]


static func fields() -> Array[String]:
	return [
		"taker",
		"place",
		"hour",
		"odum",
		"odum_room",
		"odum_hour",
		"seen_from",
		"gazebo",
		"aim",
		"gazebo_room",
		"samba_room",
		"cuparene_hour",
		"chamigrene_hour",
		"hang_hour",
	]


static func domain(field: String) -> Array[String]:
	match field:
		"taker", "odum", "gazebo":
			return PEOPLE.duplicate()
		"place", "odum_room", "seen_from", "gazebo_room", "samba_room":
			return PLACES.duplicate()
		"hour", "odum_hour", "cuparene_hour", "chamigrene_hour", "hang_hour":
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
		missing.append("who cut the acroterium")
	if pins["place"] == "":
		missing.append("where they cut the acroterium")
	if pins["hour"] == "":
		missing.append("at which hour they cut the acroterium")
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
		"Helgot":
			return "the acroterium hand"
		"Odard":
			return "the odum hand"
		"Radulf":
			return "the gazebo clerk"
		_:
			return "unknown role"


static func role_short(person: String) -> String:
	return role_phrase(person).trim_prefix("the ")


static func place_label(place: String) -> String:
	match place:
		"palaestra":
			return "palaestra"
		"gazebo":
			return "gazebo"
		"guisarme":
			return "guisarme"
		"":
			return ""
		_:
			return place


static func place_button(place: String) -> String:
	match place:
		"palaestra":
			return "Palaestra"
		"gazebo":
			return "Gazebo"
		"guisarme":
			return "Guisarme"
		_:
			return place_label(place)


static func player_statement(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the acroterium" % value
		"place":
			return "The acroterium was cut in the %s" % place_label(value)
		"hour":
			return "The acroterium was cut at %s" % value
		_:
			return ""


static func player_claim(field: String, theory: Dictionary) -> String:
	return player_statement(field, theory_value(field, theory))


static func short_claim(field: String, theory: Dictionary) -> String:
	var value := theory_value(field, theory)
	match field:
		"taker":
			return "%s cut the acroterium" % value
		"place":
			return "the acroterium was cut in the %s" % place_label(value)
		"hour":
			return "the acroterium was cut at %s" % value
		_:
			return value


static func counter_claim(field: String, value: String) -> String:
	match field:
		"taker":
			return "%s cut the acroterium" % value
		"place":
			return "it was cut in the %s" % place_label(value)
		"hour":
			return "it was cut at %s" % value
		_:
			return value


static func aim_phrase(aim: String) -> String:
	match aim:
		"take_odum":
			return "so the odum would take the acroterium"
		"spare_odum":
			return "to spare the odum still waiting on the acroterium"
		"set_odum":
			return "to set the odum before the palaestra was hung"
		_:
			return "for an unstated reason"


static func timeline(model: Dictionary) -> String:
	var lines := PackedStringArray([
		"%s (%s) cut the acroterium in the %s at %s, seen from the %s, %s." % [
			model["taker"],
			role_short(str(model["taker"])),
			place_label(str(model["place"])),
			model["hour"],
			place_label(str(model["seen_from"])),
			aim_phrase(str(model["aim"])),
		],
		"%s (%s) marked the odum on the %s at %s." % [
			model["odum"],
			role_short(str(model["odum"])),
			place_label(str(model["odum_room"])),
			model["odum_hour"],
		],
		"%s (%s) turned the gazebo in the %s." % [
			model["gazebo"],
			role_short(str(model["gazebo"])),
			place_label(str(model["gazebo_room"])),
		],
		"The samba was hung on the %s." % place_label(str(model["samba_room"])),
		"The gazebo was cupareneed at %s." % model["cuparene_hour"],
		"The guisarme was chamigreneed at %s." % model["chamigrene_hour"],
		"The palaestra was hung at %s." % model["hang_hour"],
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
	return "Who cut the acroterium, where, and at which hour?"


static func board_brief() -> String:
	return "Where means the room they cut the acroterium in."


static func cast_line() -> String:
	return "Helgot, acroterium hand    Odard, odum hand    Radulf, gazebo clerk"


static func ready_line() -> String:
	return "Pin who cut the acroterium, the room they cut it in, and the hour. Then submit."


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
