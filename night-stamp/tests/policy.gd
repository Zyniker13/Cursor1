# Search policy for the headless act clear.
# Every placement goes through Night Stamp's can_play / place_stamp, and every
# score is a real resolve_turn on a clone. Nothing writes progress or patience.
extends RefCounted

const Rules = preload("res://rules/rules.gd")

const WIDTH := 5
const DEPTH := 4

static var _facta_plan: Array = []
static var _facta_planned := false
static var _facta_orders_1: Array = []
static var _facta_orders_2: Array = []
static var _facta_orders_3: Array = []
static var _mundi_plan: Array = []
static var _mundi_planned := false
static var _peccata_plan: Array = []
static var _peccata_planned := false
static var _visibilium_plan: Array = []
static var _visibilium_planned := false
static var _sepultus_plan: Array = []
static var _crucifixus_plan: Array = []
static var _venturus_plan: Array = []
static var _mortuos_plan: Array = []
static var _amen_plan: Array = []
static var _saeculi_plan: Array = []
static var _venturi_plan: Array = []
static var _vitam_plan: Array = []
static var _mortuorum_plan: Array = []
static var _resurrectionem_plan: Array = []
static var _expecto_plan: Array = []
static var _peccatorum_plan: Array = []
static var _remissionem_plan: Array = []
static var _in_plan: Array = []
static var _baptisma_plan: Array = []
static var _unum_plan: Array = []
static var _confiteor_plan: Array = []
static var _ecclesiam_plan: Array = []
static var _apostolicam_plan: Array = []
static var _catholicam_plan: Array = []
static var _unam_plan: Array = []
static var _prophetas_plan: Array = []
static var _locutus_plan: Array = []
static var _conglorificatur_plan: Array = []
static var _adoratur_plan: Array = []
static var _simul_plan: Array = []
static var _procedit_plan: Array = []
static var _filioque_plan: Array = []
static var _ex_plan: Array = []
static var _qui_plan: Array = []
static var _vivificentem_plan: Array = []
static var _sanctum_plan: Array = []
static var _spiritum_plan: Array = []
static var _regni_plan: Array = []
static var _cuius_plan: Array = []
static var _vis_nodes := 0
static var _vis_best := 0


static func _width(state) -> int:
	if state.shift == Rules.SHIFT_OMNIA and String(Rules.traveler(state)["rule"]) == "double_sima_fill":
		return 8
	if state.shift == Rules.SHIFT_FACTA and String(Rules.traveler(state)["rule"]) == "double_apophyge_fill":
		return 8
	if state.shift == Rules.SHIFT_MUNDI and String(Rules.traveler(state)["rule"]) == "double_cable_fill":
		return 8
	if state.shift == Rules.SHIFT_PECCATA and String(Rules.traveler(state)["rule"]) == "double_bolection_fill":
		return 8
	if state.shift == Rules.SHIFT_VISIBILIUM and String(Rules.traveler(state)["rule"]) == "double_fluting_fill":
		return 8
	if state.shift == Rules.SHIFT_SEPULTUS:
		return 8
	if state.shift == Rules.SHIFT_CRUCIFIXUS:
		return 8
	if state.shift == Rules.SHIFT_VENTURUS:
		return 8
	if state.shift == Rules.SHIFT_MORTUOS:
		return 8
	if state.shift == Rules.SHIFT_SPIRITUM:
		return 8
	if state.shift == Rules.SHIFT_REGNI:
		return 8
	if state.shift == Rules.SHIFT_CUIUS:
		return 8
	return WIDTH

const CARD_POWER := {
	"wax_seal": 90,
	"heavy_chop": 84,
	"final_notice": 82,
	"visa_dot": 74,
	"duty": 72,
	"surcharge": 70,
	"ledger_line": 64,
	"column_tally": 62,
	"cross_check": 60,
	"pair_stamp": 58,
	"corner_notch": 56,
	"queue_push": 52,
	"waiver": 50,
	"entry_mark": 44,
	"ripple": 36,
	"night_fee": 34,
	"exemption": 30,
	"hold": 28,
	"echo": 12,
	"reply": 12,
}


static func choose(state) -> Dictionary:
	if state.phase == "draft":
		return {"type": "draft", "index": _best_draft(state)}
	if state.phase == "relic":
		return {"type": "relic", "id": Rules.RELIC_DEEP_WELL}
	if state.phase != "play":
		return {"type": "end"}
	if state.shift == Rules.SHIFT_AMEN and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var amen_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if amen_fresh:
			_amen_plan = _amen_toll_script()
		if not _amen_plan.is_empty():
			var amen_step = _amen_plan[0]
			if String(amen_step[0]) == "end":
				_amen_plan.pop_front()
				return {"type": "end"}
			var amen_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(amen_step[0]):
					amen_index = index
					break
			if amen_index >= 0:
				_amen_plan.pop_front()
				return {
					"type": "play",
					"hand_index": amen_index,
					"row": int(amen_step[1]),
					"col": int(amen_step[2]),
				}
	if state.shift == Rules.SHIFT_AMEN and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var amen_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if amen_fill_fresh:
			_amen_plan = _amen_fill_script()
		if not _amen_plan.is_empty():
			var amen_fill_step = _amen_plan[0]
			if String(amen_fill_step[0]) == "end":
				_amen_plan.pop_front()
				return {"type": "end"}
			var amen_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(amen_fill_step[0]):
					amen_fill_index = index
					break
			if amen_fill_index >= 0:
				_amen_plan.pop_front()
				return {
					"type": "play",
					"hand_index": amen_fill_index,
					"row": int(amen_fill_step[1]),
					"col": int(amen_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_AMEN and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var amen_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if amen_pay_fresh:
			_amen_plan = _amen_pay_script()
		if not _amen_plan.is_empty():
			var amen_pay_step = _amen_plan[0]
			if String(amen_pay_step[0]) == "end":
				_amen_plan.pop_front()
				return {"type": "end"}
			var amen_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(amen_pay_step[0]):
					amen_pay_index = index
					break
			if amen_pay_index >= 0:
				_amen_plan.pop_front()
				return {
					"type": "play",
					"hand_index": amen_pay_index,
					"row": int(amen_pay_step[1]),
					"col": int(amen_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_AMEN and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var amen_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if amen_blank_fresh:
			_amen_plan = _amen_blank_script()
		if not _amen_plan.is_empty():
			var amen_gap_step = _amen_plan[0]
			if String(amen_gap_step[0]) == "end":
				_amen_plan.pop_front()
				return {"type": "end"}
			var amen_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(amen_gap_step[0]):
					amen_gap_index = index
					break
			if amen_gap_index >= 0:
				_amen_plan.pop_front()
				return {
					"type": "play",
					"hand_index": amen_gap_index,
					"row": int(amen_gap_step[1]),
					"col": int(amen_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_SAECULI and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var saeculi_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if saeculi_fresh:
			_saeculi_plan = _saeculi_toll_script()
		if not _saeculi_plan.is_empty():
			var saeculi_step = _saeculi_plan[0]
			if String(saeculi_step[0]) == "end":
				_saeculi_plan.pop_front()
				return {"type": "end"}
			var saeculi_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(saeculi_step[0]):
					saeculi_index = index
					break
			if saeculi_index >= 0:
				_saeculi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": saeculi_index,
					"row": int(saeculi_step[1]),
					"col": int(saeculi_step[2]),
				}
	if state.shift == Rules.SHIFT_SAECULI and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var saeculi_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if saeculi_fill_fresh:
			_saeculi_plan = _saeculi_fill_script()
		if not _saeculi_plan.is_empty():
			var saeculi_fill_step = _saeculi_plan[0]
			if String(saeculi_fill_step[0]) == "end":
				_saeculi_plan.pop_front()
				return {"type": "end"}
			var saeculi_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(saeculi_fill_step[0]):
					saeculi_fill_index = index
					break
			if saeculi_fill_index >= 0:
				_saeculi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": saeculi_fill_index,
					"row": int(saeculi_fill_step[1]),
					"col": int(saeculi_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_SAECULI and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var saeculi_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if saeculi_pay_fresh:
			_saeculi_plan = _saeculi_pay_script()
		if not _saeculi_plan.is_empty():
			var saeculi_pay_step = _saeculi_plan[0]
			if String(saeculi_pay_step[0]) == "end":
				_saeculi_plan.pop_front()
				return {"type": "end"}
			var saeculi_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(saeculi_pay_step[0]):
					saeculi_pay_index = index
					break
			if saeculi_pay_index >= 0:
				_saeculi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": saeculi_pay_index,
					"row": int(saeculi_pay_step[1]),
					"col": int(saeculi_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_SAECULI and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var saeculi_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if saeculi_blank_fresh:
			_saeculi_plan = _saeculi_blank_script()
		if not _saeculi_plan.is_empty():
			var saeculi_gap_step = _saeculi_plan[0]
			if String(saeculi_gap_step[0]) == "end":
				_saeculi_plan.pop_front()
				return {"type": "end"}
			var saeculi_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(saeculi_gap_step[0]):
					saeculi_gap_index = index
					break
			if saeculi_gap_index >= 0:
				_saeculi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": saeculi_gap_index,
					"row": int(saeculi_gap_step[1]),
					"col": int(saeculi_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURI and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var venturi_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturi_fresh:
			_venturi_plan = _venturi_toll_script()
		if not _venturi_plan.is_empty():
			var venturi_step = _venturi_plan[0]
			if String(venturi_step[0]) == "end":
				_venturi_plan.pop_front()
				return {"type": "end"}
			var venturi_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(venturi_step[0]):
					venturi_index = index
					break
			if venturi_index >= 0:
				_venturi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": venturi_index,
					"row": int(venturi_step[1]),
					"col": int(venturi_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURI and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var venturi_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturi_fill_fresh:
			_venturi_plan = _venturi_fill_script()
		if not _venturi_plan.is_empty():
			var venturi_fill_step = _venturi_plan[0]
			if String(venturi_fill_step[0]) == "end":
				_venturi_plan.pop_front()
				return {"type": "end"}
			var venturi_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(venturi_fill_step[0]):
					venturi_fill_index = index
					break
			if venturi_fill_index >= 0:
				_venturi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": venturi_fill_index,
					"row": int(venturi_fill_step[1]),
					"col": int(venturi_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURI and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var venturi_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturi_pay_fresh:
			_venturi_plan = _venturi_pay_script()
		if not _venturi_plan.is_empty():
			var venturi_pay_step = _venturi_plan[0]
			if String(venturi_pay_step[0]) == "end":
				_venturi_plan.pop_front()
				return {"type": "end"}
			var venturi_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(venturi_pay_step[0]):
					venturi_pay_index = index
					break
			if venturi_pay_index >= 0:
				_venturi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": venturi_pay_index,
					"row": int(venturi_pay_step[1]),
					"col": int(venturi_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURI and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var venturi_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturi_blank_fresh:
			_venturi_plan = _venturi_blank_script()
		if not _venturi_plan.is_empty():
			var venturi_gap_step = _venturi_plan[0]
			if String(venturi_gap_step[0]) == "end":
				_venturi_plan.pop_front()
				return {"type": "end"}
			var venturi_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(venturi_gap_step[0]):
					venturi_gap_index = index
					break
			if venturi_gap_index >= 0:
				_venturi_plan.pop_front()
				return {
					"type": "play",
					"hand_index": venturi_gap_index,
					"row": int(venturi_gap_step[1]),
					"col": int(venturi_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_VITAM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var vitam_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if vitam_fresh:
			_vitam_plan = _vitam_toll_script()
		if not _vitam_plan.is_empty():
			var vitam_step = _vitam_plan[0]
			if String(vitam_step[0]) == "end":
				_vitam_plan.pop_front()
				return {"type": "end"}
			var vitam_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(vitam_step[0]):
					vitam_index = index
					break
			if vitam_index >= 0:
				_vitam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": vitam_index,
					"row": int(vitam_step[1]),
					"col": int(vitam_step[2]),
				}
	if state.shift == Rules.SHIFT_VITAM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var vitam_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if vitam_fill_fresh:
			_vitam_plan = _vitam_fill_script()
		if not _vitam_plan.is_empty():
			var vitam_fill_step = _vitam_plan[0]
			if String(vitam_fill_step[0]) == "end":
				_vitam_plan.pop_front()
				return {"type": "end"}
			var vitam_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(vitam_fill_step[0]):
					vitam_fill_index = index
					break
			if vitam_fill_index >= 0:
				_vitam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": vitam_fill_index,
					"row": int(vitam_fill_step[1]),
					"col": int(vitam_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_VITAM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var vitam_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if vitam_pay_fresh:
			_vitam_plan = _vitam_pay_script()
		if not _vitam_plan.is_empty():
			var vitam_pay_step = _vitam_plan[0]
			if String(vitam_pay_step[0]) == "end":
				_vitam_plan.pop_front()
				return {"type": "end"}
			var vitam_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(vitam_pay_step[0]):
					vitam_pay_index = index
					break
			if vitam_pay_index >= 0:
				_vitam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": vitam_pay_index,
					"row": int(vitam_pay_step[1]),
					"col": int(vitam_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_VITAM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var vitam_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if vitam_blank_fresh:
			_vitam_plan = _vitam_blank_script()
		if not _vitam_plan.is_empty():
			var vitam_gap_step = _vitam_plan[0]
			if String(vitam_gap_step[0]) == "end":
				_vitam_plan.pop_front()
				return {"type": "end"}
			var vitam_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(vitam_gap_step[0]):
					vitam_gap_index = index
					break
			if vitam_gap_index >= 0:
				_vitam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": vitam_gap_index,
					"row": int(vitam_gap_step[1]),
					"col": int(vitam_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUORUM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var mortuorum_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuorum_fresh:
			_mortuorum_plan = _mortuorum_toll_script()
		if not _mortuorum_plan.is_empty():
			var mortuorum_step = _mortuorum_plan[0]
			if String(mortuorum_step[0]) == "end":
				_mortuorum_plan.pop_front()
				return {"type": "end"}
			var mortuorum_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(mortuorum_step[0]):
					mortuorum_index = index
					break
			if mortuorum_index >= 0:
				_mortuorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": mortuorum_index,
					"row": int(mortuorum_step[1]),
					"col": int(mortuorum_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUORUM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var mortuorum_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuorum_fill_fresh:
			_mortuorum_plan = _mortuorum_fill_script()
		if not _mortuorum_plan.is_empty():
			var mortuorum_fill_step = _mortuorum_plan[0]
			if String(mortuorum_fill_step[0]) == "end":
				_mortuorum_plan.pop_front()
				return {"type": "end"}
			var mortuorum_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(mortuorum_fill_step[0]):
					mortuorum_fill_index = index
					break
			if mortuorum_fill_index >= 0:
				_mortuorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": mortuorum_fill_index,
					"row": int(mortuorum_fill_step[1]),
					"col": int(mortuorum_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUORUM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var mortuorum_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuorum_pay_fresh:
			_mortuorum_plan = _mortuorum_pay_script()
		if not _mortuorum_plan.is_empty():
			var mortuorum_pay_step = _mortuorum_plan[0]
			if String(mortuorum_pay_step[0]) == "end":
				_mortuorum_plan.pop_front()
				return {"type": "end"}
			var mortuorum_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(mortuorum_pay_step[0]):
					mortuorum_pay_index = index
					break
			if mortuorum_pay_index >= 0:
				_mortuorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": mortuorum_pay_index,
					"row": int(mortuorum_pay_step[1]),
					"col": int(mortuorum_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUORUM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var mortuorum_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuorum_blank_fresh:
			_mortuorum_plan = _mortuorum_blank_script()
		if not _mortuorum_plan.is_empty():
			var mortuorum_gap_step = _mortuorum_plan[0]
			if String(mortuorum_gap_step[0]) == "end":
				_mortuorum_plan.pop_front()
				return {"type": "end"}
			var mortuorum_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(mortuorum_gap_step[0]):
					mortuorum_gap_index = index
					break
			if mortuorum_gap_index >= 0:
				_mortuorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": mortuorum_gap_index,
					"row": int(mortuorum_gap_step[1]),
					"col": int(mortuorum_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_RESURRECTIONEM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var resurrectionem_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if resurrectionem_fresh:
			_resurrectionem_plan = _resurrectionem_toll_script()
		if not _resurrectionem_plan.is_empty():
			var resurrectionem_step = _resurrectionem_plan[0]
			if String(resurrectionem_step[0]) == "end":
				_resurrectionem_plan.pop_front()
				return {"type": "end"}
			var resurrectionem_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(resurrectionem_step[0]):
					resurrectionem_index = index
					break
			if resurrectionem_index >= 0:
				_resurrectionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": resurrectionem_index,
					"row": int(resurrectionem_step[1]),
					"col": int(resurrectionem_step[2]),
				}
	if state.shift == Rules.SHIFT_RESURRECTIONEM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var resurrectionem_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if resurrectionem_fill_fresh:
			_resurrectionem_plan = _resurrectionem_fill_script()
		if not _resurrectionem_plan.is_empty():
			var resurrectionem_fill_step = _resurrectionem_plan[0]
			if String(resurrectionem_fill_step[0]) == "end":
				_resurrectionem_plan.pop_front()
				return {"type": "end"}
			var resurrectionem_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(resurrectionem_fill_step[0]):
					resurrectionem_fill_index = index
					break
			if resurrectionem_fill_index >= 0:
				_resurrectionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": resurrectionem_fill_index,
					"row": int(resurrectionem_fill_step[1]),
					"col": int(resurrectionem_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_RESURRECTIONEM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var resurrectionem_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if resurrectionem_pay_fresh:
			_resurrectionem_plan = _resurrectionem_pay_script()
		if not _resurrectionem_plan.is_empty():
			var resurrectionem_pay_step = _resurrectionem_plan[0]
			if String(resurrectionem_pay_step[0]) == "end":
				_resurrectionem_plan.pop_front()
				return {"type": "end"}
			var resurrectionem_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(resurrectionem_pay_step[0]):
					resurrectionem_pay_index = index
					break
			if resurrectionem_pay_index >= 0:
				_resurrectionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": resurrectionem_pay_index,
					"row": int(resurrectionem_pay_step[1]),
					"col": int(resurrectionem_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_RESURRECTIONEM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var resurrectionem_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if resurrectionem_blank_fresh:
			_resurrectionem_plan = _resurrectionem_blank_script()
		if not _resurrectionem_plan.is_empty():
			var resurrectionem_gap_step = _resurrectionem_plan[0]
			if String(resurrectionem_gap_step[0]) == "end":
				_resurrectionem_plan.pop_front()
				return {"type": "end"}
			var resurrectionem_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(resurrectionem_gap_step[0]):
					resurrectionem_gap_index = index
					break
			if resurrectionem_gap_index >= 0:
				_resurrectionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": resurrectionem_gap_index,
					"row": int(resurrectionem_gap_step[1]),
					"col": int(resurrectionem_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_EXPECTO and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var ex_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_fresh:
			_expecto_plan = _expecto_toll_script()
		if not _expecto_plan.is_empty():
			var ex_step = _expecto_plan[0]
			if String(ex_step[0]) == "end":
				_expecto_plan.pop_front()
				return {"type": "end"}
			var ex_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_step[0]):
					ex_index = index
					break
			if ex_index >= 0:
				_expecto_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_index,
					"row": int(ex_step[1]),
					"col": int(ex_step[2]),
				}
	if state.shift == Rules.SHIFT_EXPECTO and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var ex_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_fill_fresh:
			_expecto_plan = _expecto_fill_script()
		if not _expecto_plan.is_empty():
			var ex_fill_step = _expecto_plan[0]
			if String(ex_fill_step[0]) == "end":
				_expecto_plan.pop_front()
				return {"type": "end"}
			var ex_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_fill_step[0]):
					ex_fill_index = index
					break
			if ex_fill_index >= 0:
				_expecto_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_fill_index,
					"row": int(ex_fill_step[1]),
					"col": int(ex_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_EXPECTO and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var ex_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_pay_fresh:
			_expecto_plan = _expecto_pay_script()
		if not _expecto_plan.is_empty():
			var ex_pay_step = _expecto_plan[0]
			if String(ex_pay_step[0]) == "end":
				_expecto_plan.pop_front()
				return {"type": "end"}
			var ex_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_pay_step[0]):
					ex_pay_index = index
					break
			if ex_pay_index >= 0:
				_expecto_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_pay_index,
					"row": int(ex_pay_step[1]),
					"col": int(ex_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_EXPECTO and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var ex_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_blank_fresh:
			_expecto_plan = _expecto_blank_script()
		if not _expecto_plan.is_empty():
			var ex_gap_step = _expecto_plan[0]
			if String(ex_gap_step[0]) == "end":
				_expecto_plan.pop_front()
				return {"type": "end"}
			var ex_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_gap_step[0]):
					ex_gap_index = index
					break
			if ex_gap_index >= 0:
				_expecto_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_gap_index,
					"row": int(ex_gap_step[1]),
					"col": int(ex_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_PECCATORUM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var peccatorum_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if peccatorum_fresh:
			_peccatorum_plan = _peccatorum_toll_script()
		if not _peccatorum_plan.is_empty():
			var peccatorum_step = _peccatorum_plan[0]
			if String(peccatorum_step[0]) == "end":
				_peccatorum_plan.pop_front()
				return {"type": "end"}
			var peccatorum_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(peccatorum_step[0]):
					peccatorum_index = index
					break
			if peccatorum_index >= 0:
				_peccatorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": peccatorum_index,
					"row": int(peccatorum_step[1]),
					"col": int(peccatorum_step[2]),
				}
	if state.shift == Rules.SHIFT_PECCATORUM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var peccatorum_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if peccatorum_fill_fresh:
			_peccatorum_plan = _peccatorum_fill_script()
		if not _peccatorum_plan.is_empty():
			var peccatorum_fill_step = _peccatorum_plan[0]
			if String(peccatorum_fill_step[0]) == "end":
				_peccatorum_plan.pop_front()
				return {"type": "end"}
			var peccatorum_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(peccatorum_fill_step[0]):
					peccatorum_fill_index = index
					break
			if peccatorum_fill_index >= 0:
				_peccatorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": peccatorum_fill_index,
					"row": int(peccatorum_fill_step[1]),
					"col": int(peccatorum_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_PECCATORUM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var peccatorum_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if peccatorum_pay_fresh:
			_peccatorum_plan = _peccatorum_pay_script()
		if not _peccatorum_plan.is_empty():
			var peccatorum_pay_step = _peccatorum_plan[0]
			if String(peccatorum_pay_step[0]) == "end":
				_peccatorum_plan.pop_front()
				return {"type": "end"}
			var peccatorum_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(peccatorum_pay_step[0]):
					peccatorum_pay_index = index
					break
			if peccatorum_pay_index >= 0:
				_peccatorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": peccatorum_pay_index,
					"row": int(peccatorum_pay_step[1]),
					"col": int(peccatorum_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_PECCATORUM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var peccatorum_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if peccatorum_blank_fresh:
			_peccatorum_plan = _peccatorum_blank_script()
		if not _peccatorum_plan.is_empty():
			var peccatorum_gap_step = _peccatorum_plan[0]
			if String(peccatorum_gap_step[0]) == "end":
				_peccatorum_plan.pop_front()
				return {"type": "end"}
			var peccatorum_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(peccatorum_gap_step[0]):
					peccatorum_gap_index = index
					break
			if peccatorum_gap_index >= 0:
				_peccatorum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": peccatorum_gap_index,
					"row": int(peccatorum_gap_step[1]),
					"col": int(peccatorum_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_REMISSIONEM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var remissionem_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if remissionem_fresh:
			_remissionem_plan = _remissionem_toll_script()
		if not _remissionem_plan.is_empty():
			var remissionem_step = _remissionem_plan[0]
			if String(remissionem_step[0]) == "end":
				_remissionem_plan.pop_front()
				return {"type": "end"}
			var remissionem_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(remissionem_step[0]):
					remissionem_index = index
					break
			if remissionem_index >= 0:
				_remissionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": remissionem_index,
					"row": int(remissionem_step[1]),
					"col": int(remissionem_step[2]),
				}
	if state.shift == Rules.SHIFT_REMISSIONEM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var remissionem_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if remissionem_fill_fresh:
			_remissionem_plan = _remissionem_fill_script()
		if not _remissionem_plan.is_empty():
			var remissionem_fill_step = _remissionem_plan[0]
			if String(remissionem_fill_step[0]) == "end":
				_remissionem_plan.pop_front()
				return {"type": "end"}
			var remissionem_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(remissionem_fill_step[0]):
					remissionem_fill_index = index
					break
			if remissionem_fill_index >= 0:
				_remissionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": remissionem_fill_index,
					"row": int(remissionem_fill_step[1]),
					"col": int(remissionem_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_REMISSIONEM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var remissionem_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if remissionem_pay_fresh:
			_remissionem_plan = _remissionem_pay_script()
		if not _remissionem_plan.is_empty():
			var remissionem_pay_step = _remissionem_plan[0]
			if String(remissionem_pay_step[0]) == "end":
				_remissionem_plan.pop_front()
				return {"type": "end"}
			var remissionem_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(remissionem_pay_step[0]):
					remissionem_pay_index = index
					break
			if remissionem_pay_index >= 0:
				_remissionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": remissionem_pay_index,
					"row": int(remissionem_pay_step[1]),
					"col": int(remissionem_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_REMISSIONEM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var remissionem_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if remissionem_blank_fresh:
			_remissionem_plan = _remissionem_blank_script()
		if not _remissionem_plan.is_empty():
			var remissionem_gap_step = _remissionem_plan[0]
			if String(remissionem_gap_step[0]) == "end":
				_remissionem_plan.pop_front()
				return {"type": "end"}
			var remissionem_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(remissionem_gap_step[0]):
					remissionem_gap_index = index
					break
			if remissionem_gap_index >= 0:
				_remissionem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": remissionem_gap_index,
					"row": int(remissionem_gap_step[1]),
					"col": int(remissionem_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_IN and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var in_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if in_fresh:
			_in_plan = _in_toll_script()
		if not _in_plan.is_empty():
			var in_step = _in_plan[0]
			if String(in_step[0]) == "end":
				_in_plan.pop_front()
				return {"type": "end"}
			var in_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(in_step[0]):
					in_index = index
					break
			if in_index >= 0:
				_in_plan.pop_front()
				return {
					"type": "play",
					"hand_index": in_index,
					"row": int(in_step[1]),
					"col": int(in_step[2]),
				}
	if state.shift == Rules.SHIFT_IN and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var in_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if in_fill_fresh:
			_in_plan = _in_fill_script()
		if not _in_plan.is_empty():
			var in_fill_step = _in_plan[0]
			if String(in_fill_step[0]) == "end":
				_in_plan.pop_front()
				return {"type": "end"}
			var in_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(in_fill_step[0]):
					in_fill_index = index
					break
			if in_fill_index >= 0:
				_in_plan.pop_front()
				return {
					"type": "play",
					"hand_index": in_fill_index,
					"row": int(in_fill_step[1]),
					"col": int(in_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_IN and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var in_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if in_pay_fresh:
			_in_plan = _in_pay_script()
		if not _in_plan.is_empty():
			var in_pay_step = _in_plan[0]
			if String(in_pay_step[0]) == "end":
				_in_plan.pop_front()
				return {"type": "end"}
			var in_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(in_pay_step[0]):
					in_pay_index = index
					break
			if in_pay_index >= 0:
				_in_plan.pop_front()
				return {
					"type": "play",
					"hand_index": in_pay_index,
					"row": int(in_pay_step[1]),
					"col": int(in_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_IN and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var in_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if in_blank_fresh:
			_in_plan = _in_blank_script()
		if not _in_plan.is_empty():
			var in_gap_step = _in_plan[0]
			if String(in_gap_step[0]) == "end":
				_in_plan.pop_front()
				return {"type": "end"}
			var in_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(in_gap_step[0]):
					in_gap_index = index
					break
			if in_gap_index >= 0:
				_in_plan.pop_front()
				return {
					"type": "play",
					"hand_index": in_gap_index,
					"row": int(in_gap_step[1]),
					"col": int(in_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_BAPTISMA and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var baptisma_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if baptisma_fresh:
			_baptisma_plan = _baptisma_toll_script()
		if not _baptisma_plan.is_empty():
			var baptisma_step = _baptisma_plan[0]
			if String(baptisma_step[0]) == "end":
				_baptisma_plan.pop_front()
				return {"type": "end"}
			var baptisma_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(baptisma_step[0]):
					baptisma_index = index
					break
			if baptisma_index >= 0:
				_baptisma_plan.pop_front()
				return {
					"type": "play",
					"hand_index": baptisma_index,
					"row": int(baptisma_step[1]),
					"col": int(baptisma_step[2]),
				}
	if state.shift == Rules.SHIFT_BAPTISMA and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var baptisma_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if baptisma_fill_fresh:
			_baptisma_plan = _baptisma_fill_script()
		if not _baptisma_plan.is_empty():
			var baptisma_fill_step = _baptisma_plan[0]
			if String(baptisma_fill_step[0]) == "end":
				_baptisma_plan.pop_front()
				return {"type": "end"}
			var baptisma_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(baptisma_fill_step[0]):
					baptisma_fill_index = index
					break
			if baptisma_fill_index >= 0:
				_baptisma_plan.pop_front()
				return {
					"type": "play",
					"hand_index": baptisma_fill_index,
					"row": int(baptisma_fill_step[1]),
					"col": int(baptisma_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_BAPTISMA and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var baptisma_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if baptisma_pay_fresh:
			_baptisma_plan = _baptisma_pay_script()
		if not _baptisma_plan.is_empty():
			var baptisma_pay_step = _baptisma_plan[0]
			if String(baptisma_pay_step[0]) == "end":
				_baptisma_plan.pop_front()
				return {"type": "end"}
			var baptisma_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(baptisma_pay_step[0]):
					baptisma_pay_index = index
					break
			if baptisma_pay_index >= 0:
				_baptisma_plan.pop_front()
				return {
					"type": "play",
					"hand_index": baptisma_pay_index,
					"row": int(baptisma_pay_step[1]),
					"col": int(baptisma_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_BAPTISMA and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var baptisma_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if baptisma_blank_fresh:
			_baptisma_plan = _baptisma_blank_script()
		if not _baptisma_plan.is_empty():
			var baptisma_gap_step = _baptisma_plan[0]
			if String(baptisma_gap_step[0]) == "end":
				_baptisma_plan.pop_front()
				return {"type": "end"}
			var baptisma_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(baptisma_gap_step[0]):
					baptisma_gap_index = index
					break
			if baptisma_gap_index >= 0:
				_baptisma_plan.pop_front()
				return {
					"type": "play",
					"hand_index": baptisma_gap_index,
					"row": int(baptisma_gap_step[1]),
					"col": int(baptisma_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_UNUM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var unum_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unum_fresh:
			_unum_plan = _unum_toll_script()
		if not _unum_plan.is_empty():
			var unum_step = _unum_plan[0]
			if String(unum_step[0]) == "end":
				_unum_plan.pop_front()
				return {"type": "end"}
			var unum_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unum_step[0]):
					unum_index = index
					break
			if unum_index >= 0:
				_unum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unum_index,
					"row": int(unum_step[1]),
					"col": int(unum_step[2]),
				}
	if state.shift == Rules.SHIFT_UNUM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var unum_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unum_fill_fresh:
			_unum_plan = _unum_fill_script()
		if not _unum_plan.is_empty():
			var unum_fill_step = _unum_plan[0]
			if String(unum_fill_step[0]) == "end":
				_unum_plan.pop_front()
				return {"type": "end"}
			var unum_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unum_fill_step[0]):
					unum_fill_index = index
					break
			if unum_fill_index >= 0:
				_unum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unum_fill_index,
					"row": int(unum_fill_step[1]),
					"col": int(unum_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_UNUM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var unum_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unum_pay_fresh:
			_unum_plan = _unum_pay_script()
		if not _unum_plan.is_empty():
			var unum_pay_step = _unum_plan[0]
			if String(unum_pay_step[0]) == "end":
				_unum_plan.pop_front()
				return {"type": "end"}
			var unum_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unum_pay_step[0]):
					unum_pay_index = index
					break
			if unum_pay_index >= 0:
				_unum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unum_pay_index,
					"row": int(unum_pay_step[1]),
					"col": int(unum_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_UNUM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var unum_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unum_blank_fresh:
			_unum_plan = _unum_blank_script()
		if not _unum_plan.is_empty():
			var unum_gap_step = _unum_plan[0]
			if String(unum_gap_step[0]) == "end":
				_unum_plan.pop_front()
				return {"type": "end"}
			var unum_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unum_gap_step[0]):
					unum_gap_index = index
					break
			if unum_gap_index >= 0:
				_unum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unum_gap_index,
					"row": int(unum_gap_step[1]),
					"col": int(unum_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_CONFITEOR and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var confiteor_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if confiteor_fresh:
			_confiteor_plan = _confiteor_toll_script()
		if not _confiteor_plan.is_empty():
			var confiteor_step = _confiteor_plan[0]
			if String(confiteor_step[0]) == "end":
				_confiteor_plan.pop_front()
				return {"type": "end"}
			var confiteor_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(confiteor_step[0]):
					confiteor_index = index
					break
			if confiteor_index >= 0:
				_confiteor_plan.pop_front()
				return {
					"type": "play",
					"hand_index": confiteor_index,
					"row": int(confiteor_step[1]),
					"col": int(confiteor_step[2]),
				}
	if state.shift == Rules.SHIFT_CONFITEOR and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var confiteor_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if confiteor_fill_fresh:
			_confiteor_plan = _confiteor_fill_script()
		if not _confiteor_plan.is_empty():
			var confiteor_fill_step = _confiteor_plan[0]
			if String(confiteor_fill_step[0]) == "end":
				_confiteor_plan.pop_front()
				return {"type": "end"}
			var confiteor_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(confiteor_fill_step[0]):
					confiteor_fill_index = index
					break
			if confiteor_fill_index >= 0:
				_confiteor_plan.pop_front()
				return {
					"type": "play",
					"hand_index": confiteor_fill_index,
					"row": int(confiteor_fill_step[1]),
					"col": int(confiteor_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_CONFITEOR and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var confiteor_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if confiteor_pay_fresh:
			_confiteor_plan = _confiteor_pay_script()
		if not _confiteor_plan.is_empty():
			var confiteor_pay_step = _confiteor_plan[0]
			if String(confiteor_pay_step[0]) == "end":
				_confiteor_plan.pop_front()
				return {"type": "end"}
			var confiteor_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(confiteor_pay_step[0]):
					confiteor_pay_index = index
					break
			if confiteor_pay_index >= 0:
				_confiteor_plan.pop_front()
				return {
					"type": "play",
					"hand_index": confiteor_pay_index,
					"row": int(confiteor_pay_step[1]),
					"col": int(confiteor_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_CONFITEOR and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var confiteor_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if confiteor_blank_fresh:
			_confiteor_plan = _confiteor_blank_script()
		if not _confiteor_plan.is_empty():
			var confiteor_gap_step = _confiteor_plan[0]
			if String(confiteor_gap_step[0]) == "end":
				_confiteor_plan.pop_front()
				return {"type": "end"}
			var confiteor_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(confiteor_gap_step[0]):
					confiteor_gap_index = index
					break
			if confiteor_gap_index >= 0:
				_confiteor_plan.pop_front()
				return {
					"type": "play",
					"hand_index": confiteor_gap_index,
					"row": int(confiteor_gap_step[1]),
					"col": int(confiteor_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_ECCLESIAM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var ecclesiam_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ecclesiam_fresh:
			_ecclesiam_plan = _ecclesiam_toll_script()
		if not _ecclesiam_plan.is_empty():
			var ecclesiam_step = _ecclesiam_plan[0]
			if String(ecclesiam_step[0]) == "end":
				_ecclesiam_plan.pop_front()
				return {"type": "end"}
			var ecclesiam_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ecclesiam_step[0]):
					ecclesiam_index = index
					break
			if ecclesiam_index >= 0:
				_ecclesiam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ecclesiam_index,
					"row": int(ecclesiam_step[1]),
					"col": int(ecclesiam_step[2]),
				}
	if state.shift == Rules.SHIFT_ECCLESIAM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var ecclesiam_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ecclesiam_fill_fresh:
			_ecclesiam_plan = _ecclesiam_fill_script()
		if not _ecclesiam_plan.is_empty():
			var ecclesiam_fill_step = _ecclesiam_plan[0]
			if String(ecclesiam_fill_step[0]) == "end":
				_ecclesiam_plan.pop_front()
				return {"type": "end"}
			var ecclesiam_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ecclesiam_fill_step[0]):
					ecclesiam_fill_index = index
					break
			if ecclesiam_fill_index >= 0:
				_ecclesiam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ecclesiam_fill_index,
					"row": int(ecclesiam_fill_step[1]),
					"col": int(ecclesiam_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_ECCLESIAM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var ecclesiam_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ecclesiam_pay_fresh:
			_ecclesiam_plan = _ecclesiam_pay_script()
		if not _ecclesiam_plan.is_empty():
			var ecclesiam_pay_step = _ecclesiam_plan[0]
			if String(ecclesiam_pay_step[0]) == "end":
				_ecclesiam_plan.pop_front()
				return {"type": "end"}
			var ecclesiam_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ecclesiam_pay_step[0]):
					ecclesiam_pay_index = index
					break
			if ecclesiam_pay_index >= 0:
				_ecclesiam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ecclesiam_pay_index,
					"row": int(ecclesiam_pay_step[1]),
					"col": int(ecclesiam_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_ECCLESIAM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var ecclesiam_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ecclesiam_blank_fresh:
			_ecclesiam_plan = _ecclesiam_blank_script()
		if not _ecclesiam_plan.is_empty():
			var ecclesiam_gap_step = _ecclesiam_plan[0]
			if String(ecclesiam_gap_step[0]) == "end":
				_ecclesiam_plan.pop_front()
				return {"type": "end"}
			var ecclesiam_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ecclesiam_gap_step[0]):
					ecclesiam_gap_index = index
					break
			if ecclesiam_gap_index >= 0:
				_ecclesiam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ecclesiam_gap_index,
					"row": int(ecclesiam_gap_step[1]),
					"col": int(ecclesiam_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_APOSTOLICAM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var apostolicam_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if apostolicam_fresh:
			_apostolicam_plan = _apostolicam_toll_script()
		if not _apostolicam_plan.is_empty():
			var apostolicam_step = _apostolicam_plan[0]
			if String(apostolicam_step[0]) == "end":
				_apostolicam_plan.pop_front()
				return {"type": "end"}
			var apostolicam_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(apostolicam_step[0]):
					apostolicam_index = index
					break
			if apostolicam_index >= 0:
				_apostolicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": apostolicam_index,
					"row": int(apostolicam_step[1]),
					"col": int(apostolicam_step[2]),
				}
	if state.shift == Rules.SHIFT_APOSTOLICAM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var apostolicam_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if apostolicam_fill_fresh:
			_apostolicam_plan = _apostolicam_fill_script()
		if not _apostolicam_plan.is_empty():
			var apostolicam_fill_step = _apostolicam_plan[0]
			if String(apostolicam_fill_step[0]) == "end":
				_apostolicam_plan.pop_front()
				return {"type": "end"}
			var apostolicam_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(apostolicam_fill_step[0]):
					apostolicam_fill_index = index
					break
			if apostolicam_fill_index >= 0:
				_apostolicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": apostolicam_fill_index,
					"row": int(apostolicam_fill_step[1]),
					"col": int(apostolicam_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_APOSTOLICAM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var apostolicam_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if apostolicam_pay_fresh:
			_apostolicam_plan = _apostolicam_pay_script()
		if not _apostolicam_plan.is_empty():
			var apostolicam_pay_step = _apostolicam_plan[0]
			if String(apostolicam_pay_step[0]) == "end":
				_apostolicam_plan.pop_front()
				return {"type": "end"}
			var apostolicam_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(apostolicam_pay_step[0]):
					apostolicam_pay_index = index
					break
			if apostolicam_pay_index >= 0:
				_apostolicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": apostolicam_pay_index,
					"row": int(apostolicam_pay_step[1]),
					"col": int(apostolicam_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_APOSTOLICAM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var apostolicam_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if apostolicam_blank_fresh:
			_apostolicam_plan = _apostolicam_blank_script()
		if not _apostolicam_plan.is_empty():
			var apostolicam_gap_step = _apostolicam_plan[0]
			if String(apostolicam_gap_step[0]) == "end":
				_apostolicam_plan.pop_front()
				return {"type": "end"}
			var apostolicam_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(apostolicam_gap_step[0]):
					apostolicam_gap_index = index
					break
			if apostolicam_gap_index >= 0:
				_apostolicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": apostolicam_gap_index,
					"row": int(apostolicam_gap_step[1]),
					"col": int(apostolicam_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_CATHOLICAM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var catholicam_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if catholicam_fresh:
			_catholicam_plan = _catholicam_toll_script()
		if not _catholicam_plan.is_empty():
			var catholicam_step = _catholicam_plan[0]
			if String(catholicam_step[0]) == "end":
				_catholicam_plan.pop_front()
				return {"type": "end"}
			var catholicam_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(catholicam_step[0]):
					catholicam_index = index
					break
			if catholicam_index >= 0:
				_catholicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": catholicam_index,
					"row": int(catholicam_step[1]),
					"col": int(catholicam_step[2]),
				}
	if state.shift == Rules.SHIFT_CATHOLICAM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var catholicam_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if catholicam_fill_fresh:
			_catholicam_plan = _catholicam_fill_script()
		if not _catholicam_plan.is_empty():
			var catholicam_fill_step = _catholicam_plan[0]
			if String(catholicam_fill_step[0]) == "end":
				_catholicam_plan.pop_front()
				return {"type": "end"}
			var catholicam_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(catholicam_fill_step[0]):
					catholicam_fill_index = index
					break
			if catholicam_fill_index >= 0:
				_catholicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": catholicam_fill_index,
					"row": int(catholicam_fill_step[1]),
					"col": int(catholicam_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_CATHOLICAM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var catholicam_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if catholicam_pay_fresh:
			_catholicam_plan = _catholicam_pay_script()
		if not _catholicam_plan.is_empty():
			var catholicam_pay_step = _catholicam_plan[0]
			if String(catholicam_pay_step[0]) == "end":
				_catholicam_plan.pop_front()
				return {"type": "end"}
			var catholicam_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(catholicam_pay_step[0]):
					catholicam_pay_index = index
					break
			if catholicam_pay_index >= 0:
				_catholicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": catholicam_pay_index,
					"row": int(catholicam_pay_step[1]),
					"col": int(catholicam_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_CATHOLICAM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var catholicam_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if catholicam_blank_fresh:
			_catholicam_plan = _catholicam_blank_script()
		if not _catholicam_plan.is_empty():
			var catholicam_gap_step = _catholicam_plan[0]
			if String(catholicam_gap_step[0]) == "end":
				_catholicam_plan.pop_front()
				return {"type": "end"}
			var catholicam_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(catholicam_gap_step[0]):
					catholicam_gap_index = index
					break
			if catholicam_gap_index >= 0:
				_catholicam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": catholicam_gap_index,
					"row": int(catholicam_gap_step[1]),
					"col": int(catholicam_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_UNAM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var unam_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unam_fresh:
			_unam_plan = _unam_toll_script()
		if not _unam_plan.is_empty():
			var unam_step = _unam_plan[0]
			if String(unam_step[0]) == "end":
				_unam_plan.pop_front()
				return {"type": "end"}
			var unam_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unam_step[0]):
					unam_index = index
					break
			if unam_index >= 0:
				_unam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unam_index,
					"row": int(unam_step[1]),
					"col": int(unam_step[2]),
				}
	if state.shift == Rules.SHIFT_UNAM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var unam_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unam_fill_fresh:
			_unam_plan = _unam_fill_script()
		if not _unam_plan.is_empty():
			var unam_fill_step = _unam_plan[0]
			if String(unam_fill_step[0]) == "end":
				_unam_plan.pop_front()
				return {"type": "end"}
			var unam_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unam_fill_step[0]):
					unam_fill_index = index
					break
			if unam_fill_index >= 0:
				_unam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unam_fill_index,
					"row": int(unam_fill_step[1]),
					"col": int(unam_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_UNAM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var unam_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unam_pay_fresh:
			_unam_plan = _unam_pay_script()
		if not _unam_plan.is_empty():
			var unam_pay_step = _unam_plan[0]
			if String(unam_pay_step[0]) == "end":
				_unam_plan.pop_front()
				return {"type": "end"}
			var unam_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unam_pay_step[0]):
					unam_pay_index = index
					break
			if unam_pay_index >= 0:
				_unam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unam_pay_index,
					"row": int(unam_pay_step[1]),
					"col": int(unam_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_UNAM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var unam_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if unam_blank_fresh:
			_unam_plan = _unam_blank_script()
		if not _unam_plan.is_empty():
			var unam_gap_step = _unam_plan[0]
			if String(unam_gap_step[0]) == "end":
				_unam_plan.pop_front()
				return {"type": "end"}
			var unam_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(unam_gap_step[0]):
					unam_gap_index = index
					break
			if unam_gap_index >= 0:
				_unam_plan.pop_front()
				return {
					"type": "play",
					"hand_index": unam_gap_index,
					"row": int(unam_gap_step[1]),
					"col": int(unam_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_PROPHETAS and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var prophetas_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if prophetas_fresh:
			_prophetas_plan = _prophetas_toll_script()
		if not _prophetas_plan.is_empty():
			var prophetas_step = _prophetas_plan[0]
			if String(prophetas_step[0]) == "end":
				_prophetas_plan.pop_front()
				return {"type": "end"}
			var prophetas_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(prophetas_step[0]):
					prophetas_index = index
					break
			if prophetas_index >= 0:
				_prophetas_plan.pop_front()
				return {
					"type": "play",
					"hand_index": prophetas_index,
					"row": int(prophetas_step[1]),
					"col": int(prophetas_step[2]),
				}
	if state.shift == Rules.SHIFT_PROPHETAS and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var prophetas_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if prophetas_fill_fresh:
			_prophetas_plan = _prophetas_fill_script()
		if not _prophetas_plan.is_empty():
			var prophetas_fill_step = _prophetas_plan[0]
			if String(prophetas_fill_step[0]) == "end":
				_prophetas_plan.pop_front()
				return {"type": "end"}
			var prophetas_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(prophetas_fill_step[0]):
					prophetas_fill_index = index
					break
			if prophetas_fill_index >= 0:
				_prophetas_plan.pop_front()
				return {
					"type": "play",
					"hand_index": prophetas_fill_index,
					"row": int(prophetas_fill_step[1]),
					"col": int(prophetas_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_PROPHETAS and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var prophetas_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if prophetas_pay_fresh:
			_prophetas_plan = _prophetas_pay_script()
		if not _prophetas_plan.is_empty():
			var prophetas_pay_step = _prophetas_plan[0]
			if String(prophetas_pay_step[0]) == "end":
				_prophetas_plan.pop_front()
				return {"type": "end"}
			var prophetas_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(prophetas_pay_step[0]):
					prophetas_pay_index = index
					break
			if prophetas_pay_index >= 0:
				_prophetas_plan.pop_front()
				return {
					"type": "play",
					"hand_index": prophetas_pay_index,
					"row": int(prophetas_pay_step[1]),
					"col": int(prophetas_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_PROPHETAS and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var prophetas_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if prophetas_blank_fresh:
			_prophetas_plan = _prophetas_blank_script()
		if not _prophetas_plan.is_empty():
			var prophetas_gap_step = _prophetas_plan[0]
			if String(prophetas_gap_step[0]) == "end":
				_prophetas_plan.pop_front()
				return {"type": "end"}
			var prophetas_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(prophetas_gap_step[0]):
					prophetas_gap_index = index
					break
			if prophetas_gap_index >= 0:
				_prophetas_plan.pop_front()
				return {
					"type": "play",
					"hand_index": prophetas_gap_index,
					"row": int(prophetas_gap_step[1]),
					"col": int(prophetas_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_LOCUTUS and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var locutus_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if locutus_fresh:
			_locutus_plan = _locutus_toll_script()
		if not _locutus_plan.is_empty():
			var locutus_step = _locutus_plan[0]
			if String(locutus_step[0]) == "end":
				_locutus_plan.pop_front()
				return {"type": "end"}
			var locutus_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(locutus_step[0]):
					locutus_index = index
					break
			if locutus_index >= 0:
				_locutus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": locutus_index,
					"row": int(locutus_step[1]),
					"col": int(locutus_step[2]),
				}
	if state.shift == Rules.SHIFT_LOCUTUS and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var locutus_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if locutus_fill_fresh:
			_locutus_plan = _locutus_fill_script()
		if not _locutus_plan.is_empty():
			var locutus_fill_step = _locutus_plan[0]
			if String(locutus_fill_step[0]) == "end":
				_locutus_plan.pop_front()
				return {"type": "end"}
			var locutus_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(locutus_fill_step[0]):
					locutus_fill_index = index
					break
			if locutus_fill_index >= 0:
				_locutus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": locutus_fill_index,
					"row": int(locutus_fill_step[1]),
					"col": int(locutus_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_LOCUTUS and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var locutus_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if locutus_pay_fresh:
			_locutus_plan = _locutus_pay_script()
		if not _locutus_plan.is_empty():
			var locutus_pay_step = _locutus_plan[0]
			if String(locutus_pay_step[0]) == "end":
				_locutus_plan.pop_front()
				return {"type": "end"}
			var locutus_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(locutus_pay_step[0]):
					locutus_pay_index = index
					break
			if locutus_pay_index >= 0:
				_locutus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": locutus_pay_index,
					"row": int(locutus_pay_step[1]),
					"col": int(locutus_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_LOCUTUS and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var locutus_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if locutus_blank_fresh:
			_locutus_plan = _locutus_blank_script()
		if not _locutus_plan.is_empty():
			var locutus_gap_step = _locutus_plan[0]
			if String(locutus_gap_step[0]) == "end":
				_locutus_plan.pop_front()
				return {"type": "end"}
			var locutus_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(locutus_gap_step[0]):
					locutus_gap_index = index
					break
			if locutus_gap_index >= 0:
				_locutus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": locutus_gap_index,
					"row": int(locutus_gap_step[1]),
					"col": int(locutus_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_CONGLORIFICATUR and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var conglorificatur_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if conglorificatur_fresh:
			_conglorificatur_plan = _conglorificatur_toll_script()
		if not _conglorificatur_plan.is_empty():
			var conglorificatur_step = _conglorificatur_plan[0]
			if String(conglorificatur_step[0]) == "end":
				_conglorificatur_plan.pop_front()
				return {"type": "end"}
			var conglorificatur_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(conglorificatur_step[0]):
					conglorificatur_index = index
					break
			if conglorificatur_index >= 0:
				_conglorificatur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": conglorificatur_index,
					"row": int(conglorificatur_step[1]),
					"col": int(conglorificatur_step[2]),
				}
	if state.shift == Rules.SHIFT_CONGLORIFICATUR and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var conglorificatur_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if conglorificatur_fill_fresh:
			_conglorificatur_plan = _conglorificatur_fill_script()
		if not _conglorificatur_plan.is_empty():
			var conglorificatur_fill_step = _conglorificatur_plan[0]
			if String(conglorificatur_fill_step[0]) == "end":
				_conglorificatur_plan.pop_front()
				return {"type": "end"}
			var conglorificatur_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(conglorificatur_fill_step[0]):
					conglorificatur_fill_index = index
					break
			if conglorificatur_fill_index >= 0:
				_conglorificatur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": conglorificatur_fill_index,
					"row": int(conglorificatur_fill_step[1]),
					"col": int(conglorificatur_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_CONGLORIFICATUR and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var conglorificatur_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if conglorificatur_pay_fresh:
			_conglorificatur_plan = _conglorificatur_pay_script()
		if not _conglorificatur_plan.is_empty():
			var conglorificatur_pay_step = _conglorificatur_plan[0]
			if String(conglorificatur_pay_step[0]) == "end":
				_conglorificatur_plan.pop_front()
				return {"type": "end"}
			var conglorificatur_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(conglorificatur_pay_step[0]):
					conglorificatur_pay_index = index
					break
			if conglorificatur_pay_index >= 0:
				_conglorificatur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": conglorificatur_pay_index,
					"row": int(conglorificatur_pay_step[1]),
					"col": int(conglorificatur_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_CONGLORIFICATUR and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var conglorificatur_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if conglorificatur_blank_fresh:
			_conglorificatur_plan = _conglorificatur_blank_script()
		if not _conglorificatur_plan.is_empty():
			var conglorificatur_gap_step = _conglorificatur_plan[0]
			if String(conglorificatur_gap_step[0]) == "end":
				_conglorificatur_plan.pop_front()
				return {"type": "end"}
			var conglorificatur_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(conglorificatur_gap_step[0]):
					conglorificatur_gap_index = index
					break
			if conglorificatur_gap_index >= 0:
				_conglorificatur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": conglorificatur_gap_index,
					"row": int(conglorificatur_gap_step[1]),
					"col": int(conglorificatur_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_ADORATUR and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var adoratur_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if adoratur_fresh:
			_adoratur_plan = _adoratur_toll_script()
		if not _adoratur_plan.is_empty():
			var adoratur_step = _adoratur_plan[0]
			if String(adoratur_step[0]) == "end":
				_adoratur_plan.pop_front()
				return {"type": "end"}
			var adoratur_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(adoratur_step[0]):
					adoratur_index = index
					break
			if adoratur_index >= 0:
				_adoratur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": adoratur_index,
					"row": int(adoratur_step[1]),
					"col": int(adoratur_step[2]),
				}
	if state.shift == Rules.SHIFT_ADORATUR and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var adoratur_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if adoratur_fill_fresh:
			_adoratur_plan = _adoratur_fill_script()
		if not _adoratur_plan.is_empty():
			var adoratur_fill_step = _adoratur_plan[0]
			if String(adoratur_fill_step[0]) == "end":
				_adoratur_plan.pop_front()
				return {"type": "end"}
			var adoratur_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(adoratur_fill_step[0]):
					adoratur_fill_index = index
					break
			if adoratur_fill_index >= 0:
				_adoratur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": adoratur_fill_index,
					"row": int(adoratur_fill_step[1]),
					"col": int(adoratur_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_ADORATUR and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var adoratur_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if adoratur_pay_fresh:
			_adoratur_plan = _adoratur_pay_script()
		if not _adoratur_plan.is_empty():
			var adoratur_pay_step = _adoratur_plan[0]
			if String(adoratur_pay_step[0]) == "end":
				_adoratur_plan.pop_front()
				return {"type": "end"}
			var adoratur_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(adoratur_pay_step[0]):
					adoratur_pay_index = index
					break
			if adoratur_pay_index >= 0:
				_adoratur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": adoratur_pay_index,
					"row": int(adoratur_pay_step[1]),
					"col": int(adoratur_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_ADORATUR and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var adoratur_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if adoratur_blank_fresh:
			_adoratur_plan = _adoratur_blank_script()
		if not _adoratur_plan.is_empty():
			var adoratur_gap_step = _adoratur_plan[0]
			if String(adoratur_gap_step[0]) == "end":
				_adoratur_plan.pop_front()
				return {"type": "end"}
			var adoratur_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(adoratur_gap_step[0]):
					adoratur_gap_index = index
					break
			if adoratur_gap_index >= 0:
				_adoratur_plan.pop_front()
				return {
					"type": "play",
					"hand_index": adoratur_gap_index,
					"row": int(adoratur_gap_step[1]),
					"col": int(adoratur_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_SIMUL and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var simul_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if simul_fresh:
			_simul_plan = _simul_toll_script()
		if not _simul_plan.is_empty():
			var simul_step = _simul_plan[0]
			if String(simul_step[0]) == "end":
				_simul_plan.pop_front()
				return {"type": "end"}
			var simul_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(simul_step[0]):
					simul_index = index
					break
			if simul_index >= 0:
				_simul_plan.pop_front()
				return {
					"type": "play",
					"hand_index": simul_index,
					"row": int(simul_step[1]),
					"col": int(simul_step[2]),
				}
	if state.shift == Rules.SHIFT_SIMUL and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var simul_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if simul_fill_fresh:
			_simul_plan = _simul_fill_script()
		if not _simul_plan.is_empty():
			var simul_fill_step = _simul_plan[0]
			if String(simul_fill_step[0]) == "end":
				_simul_plan.pop_front()
				return {"type": "end"}
			var simul_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(simul_fill_step[0]):
					simul_fill_index = index
					break
			if simul_fill_index >= 0:
				_simul_plan.pop_front()
				return {
					"type": "play",
					"hand_index": simul_fill_index,
					"row": int(simul_fill_step[1]),
					"col": int(simul_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_SIMUL and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var simul_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if simul_pay_fresh:
			_simul_plan = _simul_pay_script()
		if not _simul_plan.is_empty():
			var simul_pay_step = _simul_plan[0]
			if String(simul_pay_step[0]) == "end":
				_simul_plan.pop_front()
				return {"type": "end"}
			var simul_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(simul_pay_step[0]):
					simul_pay_index = index
					break
			if simul_pay_index >= 0:
				_simul_plan.pop_front()
				return {
					"type": "play",
					"hand_index": simul_pay_index,
					"row": int(simul_pay_step[1]),
					"col": int(simul_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_SIMUL and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var simul_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if simul_blank_fresh:
			_simul_plan = _simul_blank_script()
		if not _simul_plan.is_empty():
			var simul_gap_step = _simul_plan[0]
			if String(simul_gap_step[0]) == "end":
				_simul_plan.pop_front()
				return {"type": "end"}
			var simul_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(simul_gap_step[0]):
					simul_gap_index = index
					break
			if simul_gap_index >= 0:
				_simul_plan.pop_front()
				return {
					"type": "play",
					"hand_index": simul_gap_index,
					"row": int(simul_gap_step[1]),
					"col": int(simul_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_PROCEDIT and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var procedit_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if procedit_fresh:
			_procedit_plan = _procedit_toll_script()
		if not _procedit_plan.is_empty():
			var procedit_step = _procedit_plan[0]
			if String(procedit_step[0]) == "end":
				_procedit_plan.pop_front()
				return {"type": "end"}
			var procedit_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(procedit_step[0]):
					procedit_index = index
					break
			if procedit_index >= 0:
				_procedit_plan.pop_front()
				return {
					"type": "play",
					"hand_index": procedit_index,
					"row": int(procedit_step[1]),
					"col": int(procedit_step[2]),
				}
	if state.shift == Rules.SHIFT_PROCEDIT and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var procedit_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if procedit_fill_fresh:
			_procedit_plan = _procedit_fill_script()
		if not _procedit_plan.is_empty():
			var procedit_fill_step = _procedit_plan[0]
			if String(procedit_fill_step[0]) == "end":
				_procedit_plan.pop_front()
				return {"type": "end"}
			var procedit_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(procedit_fill_step[0]):
					procedit_fill_index = index
					break
			if procedit_fill_index >= 0:
				_procedit_plan.pop_front()
				return {
					"type": "play",
					"hand_index": procedit_fill_index,
					"row": int(procedit_fill_step[1]),
					"col": int(procedit_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_PROCEDIT and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var procedit_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if procedit_pay_fresh:
			_procedit_plan = _procedit_pay_script()
		if not _procedit_plan.is_empty():
			var procedit_pay_step = _procedit_plan[0]
			if String(procedit_pay_step[0]) == "end":
				_procedit_plan.pop_front()
				return {"type": "end"}
			var procedit_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(procedit_pay_step[0]):
					procedit_pay_index = index
					break
			if procedit_pay_index >= 0:
				_procedit_plan.pop_front()
				return {
					"type": "play",
					"hand_index": procedit_pay_index,
					"row": int(procedit_pay_step[1]),
					"col": int(procedit_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_PROCEDIT and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var procedit_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if procedit_blank_fresh:
			_procedit_plan = _procedit_blank_script()
		if not _procedit_plan.is_empty():
			var procedit_gap_step = _procedit_plan[0]
			if String(procedit_gap_step[0]) == "end":
				_procedit_plan.pop_front()
				return {"type": "end"}
			var procedit_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(procedit_gap_step[0]):
					procedit_gap_index = index
					break
			if procedit_gap_index >= 0:
				_procedit_plan.pop_front()
				return {
					"type": "play",
					"hand_index": procedit_gap_index,
					"row": int(procedit_gap_step[1]),
					"col": int(procedit_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_FILIOQUE and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var filioque_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if filioque_fresh:
			_filioque_plan = _filioque_toll_script()
		if not _filioque_plan.is_empty():
			var filioque_step = _filioque_plan[0]
			if String(filioque_step[0]) == "end":
				_filioque_plan.pop_front()
				return {"type": "end"}
			var filioque_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(filioque_step[0]):
					filioque_index = index
					break
			if filioque_index >= 0:
				_filioque_plan.pop_front()
				return {
					"type": "play",
					"hand_index": filioque_index,
					"row": int(filioque_step[1]),
					"col": int(filioque_step[2]),
				}
	if state.shift == Rules.SHIFT_FILIOQUE and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var filioque_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if filioque_fill_fresh:
			_filioque_plan = _filioque_fill_script()
		if not _filioque_plan.is_empty():
			var filioque_fill_step = _filioque_plan[0]
			if String(filioque_fill_step[0]) == "end":
				_filioque_plan.pop_front()
				return {"type": "end"}
			var filioque_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(filioque_fill_step[0]):
					filioque_fill_index = index
					break
			if filioque_fill_index >= 0:
				_filioque_plan.pop_front()
				return {
					"type": "play",
					"hand_index": filioque_fill_index,
					"row": int(filioque_fill_step[1]),
					"col": int(filioque_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_FILIOQUE and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var filioque_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if filioque_pay_fresh:
			_filioque_plan = _filioque_pay_script()
		if not _filioque_plan.is_empty():
			var filioque_pay_step = _filioque_plan[0]
			if String(filioque_pay_step[0]) == "end":
				_filioque_plan.pop_front()
				return {"type": "end"}
			var filioque_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(filioque_pay_step[0]):
					filioque_pay_index = index
					break
			if filioque_pay_index >= 0:
				_filioque_plan.pop_front()
				return {
					"type": "play",
					"hand_index": filioque_pay_index,
					"row": int(filioque_pay_step[1]),
					"col": int(filioque_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_FILIOQUE and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var filioque_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if filioque_blank_fresh:
			_filioque_plan = _filioque_blank_script()
		if not _filioque_plan.is_empty():
			var filioque_gap_step = _filioque_plan[0]
			if String(filioque_gap_step[0]) == "end":
				_filioque_plan.pop_front()
				return {"type": "end"}
			var filioque_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(filioque_gap_step[0]):
					filioque_gap_index = index
					break
			if filioque_gap_index >= 0:
				_filioque_plan.pop_front()
				return {
					"type": "play",
					"hand_index": filioque_gap_index,
					"row": int(filioque_gap_step[1]),
					"col": int(filioque_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_EX and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var ex_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_fresh:
			_ex_plan = _ex_toll_script()
		if not _ex_plan.is_empty():
			var ex_step = _ex_plan[0]
			if String(ex_step[0]) == "end":
				_ex_plan.pop_front()
				return {"type": "end"}
			var ex_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_step[0]):
					ex_index = index
					break
			if ex_index >= 0:
				_ex_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_index,
					"row": int(ex_step[1]),
					"col": int(ex_step[2]),
				}
	if state.shift == Rules.SHIFT_EX and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var ex_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_fill_fresh:
			_ex_plan = _ex_fill_script()
		if not _ex_plan.is_empty():
			var ex_fill_step = _ex_plan[0]
			if String(ex_fill_step[0]) == "end":
				_ex_plan.pop_front()
				return {"type": "end"}
			var ex_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_fill_step[0]):
					ex_fill_index = index
					break
			if ex_fill_index >= 0:
				_ex_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_fill_index,
					"row": int(ex_fill_step[1]),
					"col": int(ex_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_EX and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var ex_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_pay_fresh:
			_ex_plan = _ex_pay_script()
		if not _ex_plan.is_empty():
			var ex_pay_step = _ex_plan[0]
			if String(ex_pay_step[0]) == "end":
				_ex_plan.pop_front()
				return {"type": "end"}
			var ex_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_pay_step[0]):
					ex_pay_index = index
					break
			if ex_pay_index >= 0:
				_ex_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_pay_index,
					"row": int(ex_pay_step[1]),
					"col": int(ex_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_EX and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var ex_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if ex_blank_fresh:
			_ex_plan = _ex_blank_script()
		if not _ex_plan.is_empty():
			var ex_gap_step = _ex_plan[0]
			if String(ex_gap_step[0]) == "end":
				_ex_plan.pop_front()
				return {"type": "end"}
			var ex_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(ex_gap_step[0]):
					ex_gap_index = index
					break
			if ex_gap_index >= 0:
				_ex_plan.pop_front()
				return {
					"type": "play",
					"hand_index": ex_gap_index,
					"row": int(ex_gap_step[1]),
					"col": int(ex_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_QUI and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var qui_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if qui_fresh:
			_qui_plan = _qui_toll_script()
		if not _qui_plan.is_empty():
			var qui_step = _qui_plan[0]
			if String(qui_step[0]) == "end":
				_qui_plan.pop_front()
				return {"type": "end"}
			var qui_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(qui_step[0]):
					qui_index = index
					break
			if qui_index >= 0:
				_qui_plan.pop_front()
				return {
					"type": "play",
					"hand_index": qui_index,
					"row": int(qui_step[1]),
					"col": int(qui_step[2]),
				}
	if state.shift == Rules.SHIFT_QUI and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var qui_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if qui_fill_fresh:
			_qui_plan = _qui_fill_script()
		if not _qui_plan.is_empty():
			var qui_fill_step = _qui_plan[0]
			if String(qui_fill_step[0]) == "end":
				_qui_plan.pop_front()
				return {"type": "end"}
			var qui_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(qui_fill_step[0]):
					qui_fill_index = index
					break
			if qui_fill_index >= 0:
				_qui_plan.pop_front()
				return {
					"type": "play",
					"hand_index": qui_fill_index,
					"row": int(qui_fill_step[1]),
					"col": int(qui_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_QUI and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var qui_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if qui_pay_fresh:
			_qui_plan = _qui_pay_script()
		if not _qui_plan.is_empty():
			var qui_pay_step = _qui_plan[0]
			if String(qui_pay_step[0]) == "end":
				_qui_plan.pop_front()
				return {"type": "end"}
			var qui_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(qui_pay_step[0]):
					qui_pay_index = index
					break
			if qui_pay_index >= 0:
				_qui_plan.pop_front()
				return {
					"type": "play",
					"hand_index": qui_pay_index,
					"row": int(qui_pay_step[1]),
					"col": int(qui_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_QUI and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var qui_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if qui_blank_fresh:
			_qui_plan = _qui_blank_script()
		if not _qui_plan.is_empty():
			var qui_gap_step = _qui_plan[0]
			if String(qui_gap_step[0]) == "end":
				_qui_plan.pop_front()
				return {"type": "end"}
			var qui_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(qui_gap_step[0]):
					qui_gap_index = index
					break
			if qui_gap_index >= 0:
				_qui_plan.pop_front()
				return {
					"type": "play",
					"hand_index": qui_gap_index,
					"row": int(qui_gap_step[1]),
					"col": int(qui_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_VIVIFICANTEM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var viv_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if viv_fresh:
			_vivificentem_plan = _vivificentem_toll_script()
		if not _vivificentem_plan.is_empty():
			var viv_step = _vivificentem_plan[0]
			if String(viv_step[0]) == "end":
				_vivificentem_plan.pop_front()
				return {"type": "end"}
			var viv_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(viv_step[0]):
					viv_index = index
					break
			if viv_index >= 0:
				_vivificentem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": viv_index,
					"row": int(viv_step[1]),
					"col": int(viv_step[2]),
				}
	if state.shift == Rules.SHIFT_VIVIFICANTEM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var viv_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if viv_fill_fresh:
			_vivificentem_plan = _vivificentem_fill_script()
		if not _vivificentem_plan.is_empty():
			var viv_fill_step = _vivificentem_plan[0]
			if String(viv_fill_step[0]) == "end":
				_vivificentem_plan.pop_front()
				return {"type": "end"}
			var viv_fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(viv_fill_step[0]):
					viv_fill_index = index
					break
			if viv_fill_index >= 0:
				_vivificentem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": viv_fill_index,
					"row": int(viv_fill_step[1]),
					"col": int(viv_fill_step[2]),
				}
	if state.shift == Rules.SHIFT_VIVIFICANTEM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var viv_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if viv_pay_fresh:
			_vivificentem_plan = _vivificentem_pay_script()
		if not _vivificentem_plan.is_empty():
			var viv_pay_step = _vivificentem_plan[0]
			if String(viv_pay_step[0]) == "end":
				_vivificentem_plan.pop_front()
				return {"type": "end"}
			var viv_pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(viv_pay_step[0]):
					viv_pay_index = index
					break
			if viv_pay_index >= 0:
				_vivificentem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": viv_pay_index,
					"row": int(viv_pay_step[1]),
					"col": int(viv_pay_step[2]),
				}
	if state.shift == Rules.SHIFT_VIVIFICANTEM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var viv_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if viv_blank_fresh:
			_vivificentem_plan = _vivificentem_blank_script()
		if not _vivificentem_plan.is_empty():
			var viv_gap_step = _vivificentem_plan[0]
			if String(viv_gap_step[0]) == "end":
				_vivificentem_plan.pop_front()
				return {"type": "end"}
			var viv_gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(viv_gap_step[0]):
					viv_gap_index = index
					break
			if viv_gap_index >= 0:
				_vivificentem_plan.pop_front()
				return {
					"type": "play",
					"hand_index": viv_gap_index,
					"row": int(viv_gap_step[1]),
					"col": int(viv_gap_step[2]),
				}
	if state.shift == Rules.SHIFT_SANCTUM and String(Rules.traveler(state)["rule"]) == "drop_if_polisher_count":
		var regni_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_fresh:
			_sanctum_plan = _sanctum_toll_script()
		if not _sanctum_plan.is_empty():
			var regni_step = _sanctum_plan[0]
			if String(regni_step[0]) == "end":
				_sanctum_plan.pop_front()
				return {"type": "end"}
			var regni_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(regni_step[0]):
					regni_index = index
					break
			if regni_index >= 0:
				_sanctum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": regni_index,
					"row": int(regni_step[1]),
					"col": int(regni_step[2]),
				}
	if state.shift == Rules.SHIFT_SANCTUM and String(Rules.traveler(state)["rule"]) == "double_gutta_fill":
		var regni_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_fill_fresh:
			_sanctum_plan = _sanctum_fill_script()
		if not _sanctum_plan.is_empty():
			var gutta_step = _sanctum_plan[0]
			if String(gutta_step[0]) == "end":
				_sanctum_plan.pop_front()
				return {"type": "end"}
			var gutta_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(gutta_step[0]):
					gutta_index = index
					break
			if gutta_index >= 0:
				_sanctum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": gutta_index,
					"row": int(gutta_step[1]),
					"col": int(gutta_step[2]),
				}
	if state.shift == Rules.SHIFT_SANCTUM and String(Rules.traveler(state)["rule"]) == "yield_sanctum_vintage_pay":
		var regni_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_pay_fresh:
			_sanctum_plan = _sanctum_pay_script()
		if not _sanctum_plan.is_empty():
			var vintage_step = _sanctum_plan[0]
			if String(vintage_step[0]) == "end":
				_sanctum_plan.pop_front()
				return {"type": "end"}
			var vintage_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(vintage_step[0]):
					vintage_index = index
					break
			if vintage_index >= 0:
				_sanctum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": vintage_index,
					"row": int(vintage_step[1]),
					"col": int(vintage_step[2]),
				}
	if state.shift == Rules.SHIFT_SANCTUM and String(Rules.traveler(state)["rule"]) == "double_gutta_blank":
		var regni_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_blank_fresh:
			_sanctum_plan = _sanctum_blank_script()
		if not _sanctum_plan.is_empty():
			var gap_step = _sanctum_plan[0]
			if String(gap_step[0]) == "end":
				_sanctum_plan.pop_front()
				return {"type": "end"}
			var gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(gap_step[0]):
					gap_index = index
					break
			if gap_index >= 0:
				_sanctum_plan.pop_front()
				return {
					"type": "play",
					"hand_index": gap_index,
					"row": int(gap_step[1]),
					"col": int(gap_step[2]),
				}
	if state.shift == Rules.SHIFT_REGNI and String(Rules.traveler(state)["rule"]) == "drop_if_pounce_count":
		var regni_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_fresh:
			_regni_plan = _regni_toll_script()
		if not _regni_plan.is_empty():
			var regni_step = _regni_plan[0]
			if String(regni_step[0]) == "end":
				_regni_plan.pop_front()
				return {"type": "end"}
			var regni_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(regni_step[0]):
					regni_index = index
					break
			if regni_index >= 0:
				_regni_plan.pop_front()
				return {
					"type": "play",
					"hand_index": regni_index,
					"row": int(regni_step[1]),
					"col": int(regni_step[2]),
				}
	if state.shift == Rules.SHIFT_REGNI and String(Rules.traveler(state)["rule"]) == "double_scotia_fill":
		var regni_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_fill_fresh:
			_regni_plan = _regni_fill_script()
		if not _regni_plan.is_empty():
			var scotia_step = _regni_plan[0]
			if String(scotia_step[0]) == "end":
				_regni_plan.pop_front()
				return {"type": "end"}
			var scotia_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(scotia_step[0]):
					scotia_index = index
					break
			if scotia_index >= 0:
				_regni_plan.pop_front()
				return {
					"type": "play",
					"hand_index": scotia_index,
					"row": int(scotia_step[1]),
					"col": int(scotia_step[2]),
				}
	if state.shift == Rules.SHIFT_REGNI and String(Rules.traveler(state)["rule"]) == "yield_plique_pay":
		var regni_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_pay_fresh:
			_regni_plan = _regni_pay_script()
		if not _regni_plan.is_empty():
			var plique_step = _regni_plan[0]
			if String(plique_step[0]) == "end":
				_regni_plan.pop_front()
				return {"type": "end"}
			var plique_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(plique_step[0]):
					plique_index = index
					break
			if plique_index >= 0:
				_regni_plan.pop_front()
				return {
					"type": "play",
					"hand_index": plique_index,
					"row": int(plique_step[1]),
					"col": int(plique_step[2]),
				}
	if state.shift == Rules.SHIFT_REGNI and String(Rules.traveler(state)["rule"]) == "double_scotia_blank":
		var regni_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if regni_blank_fresh:
			_regni_plan = _regni_blank_script()
		if not _regni_plan.is_empty():
			var gap_step = _regni_plan[0]
			if String(gap_step[0]) == "end":
				_regni_plan.pop_front()
				return {"type": "end"}
			var gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(gap_step[0]):
					gap_index = index
					break
			if gap_index >= 0:
				_regni_plan.pop_front()
				return {
					"type": "play",
					"hand_index": gap_index,
					"row": int(gap_step[1]),
					"col": int(gap_step[2]),
				}
	if state.shift == Rules.SHIFT_CUIUS and String(Rules.traveler(state)["rule"]) == "drop_if_mordant_count":
		var cuius_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if cuius_fresh:
			_cuius_plan = _cuius_toll_script()
		if not _cuius_plan.is_empty():
			var cuius_step = _cuius_plan[0]
			if String(cuius_step[0]) == "end":
				_cuius_plan.pop_front()
				return {"type": "end"}
			var cuius_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(cuius_step[0]):
					cuius_index = index
					break
			if cuius_index >= 0:
				_cuius_plan.pop_front()
				return {
					"type": "play",
					"hand_index": cuius_index,
					"row": int(cuius_step[1]),
					"col": int(cuius_step[2]),
				}
	if state.shift == Rules.SHIFT_CUIUS and String(Rules.traveler(state)["rule"]) == "double_rinceau_fill":
		var cuius_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if cuius_fill_fresh:
			_cuius_plan = _cuius_fill_script()
		if not _cuius_plan.is_empty():
			var rinceau_step = _cuius_plan[0]
			if String(rinceau_step[0]) == "end":
				_cuius_plan.pop_front()
				return {"type": "end"}
			var rinceau_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(rinceau_step[0]):
					rinceau_index = index
					break
			if rinceau_index >= 0:
				_cuius_plan.pop_front()
				return {
					"type": "play",
					"hand_index": rinceau_index,
					"row": int(rinceau_step[1]),
					"col": int(rinceau_step[2]),
				}
	if state.shift == Rules.SHIFT_CUIUS and String(Rules.traveler(state)["rule"]) == "yield_champleve_pay":
		var cuius_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if cuius_pay_fresh:
			_cuius_plan = _cuius_pay_script()
		if not _cuius_plan.is_empty():
			var champleve_step = _cuius_plan[0]
			if String(champleve_step[0]) == "end":
				_cuius_plan.pop_front()
				return {"type": "end"}
			var champleve_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(champleve_step[0]):
					champleve_index = index
					break
			if champleve_index >= 0:
				_cuius_plan.pop_front()
				return {
					"type": "play",
					"hand_index": champleve_index,
					"row": int(champleve_step[1]),
					"col": int(champleve_step[2]),
				}
	if state.shift == Rules.SHIFT_CUIUS and String(Rules.traveler(state)["rule"]) == "double_rinceau_blank":
		var cuius_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if cuius_blank_fresh:
			_cuius_plan = _cuius_blank_script()
		if not _cuius_plan.is_empty():
			var gap_step = _cuius_plan[0]
			if String(gap_step[0]) == "end":
				_cuius_plan.pop_front()
				return {"type": "end"}
			var gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(gap_step[0]):
					gap_index = index
					break
			if gap_index >= 0:
				_cuius_plan.pop_front()
				return {
					"type": "play",
					"hand_index": gap_index,
					"row": int(gap_step[1]),
					"col": int(gap_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUOS and String(Rules.traveler(state)["rule"]) == "drop_if_brayer_count":
		var mortuos_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuos_fresh:
			_mortuos_plan = _mortuos_toll_script()
		if not _mortuos_plan.is_empty():
			var mortuos_step = _mortuos_plan[0]
			if String(mortuos_step[0]) == "end":
				_mortuos_plan.pop_front()
				return {"type": "end"}
			var mortuos_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(mortuos_step[0]):
					mortuos_index = index
					break
			if mortuos_index >= 0:
				_mortuos_plan.pop_front()
				return {
					"type": "play",
					"hand_index": mortuos_index,
					"row": int(mortuos_step[1]),
					"col": int(mortuos_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUOS and String(Rules.traveler(state)["rule"]) == "double_fleuron_fill":
		var mortuos_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuos_fill_fresh:
			_mortuos_plan = _mortuos_fill_script()
		if not _mortuos_plan.is_empty():
			var fleuron_step = _mortuos_plan[0]
			if String(fleuron_step[0]) == "end":
				_mortuos_plan.pop_front()
				return {"type": "end"}
			var fleuron_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(fleuron_step[0]):
					fleuron_index = index
					break
			if fleuron_index >= 0:
				_mortuos_plan.pop_front()
				return {
					"type": "play",
					"hand_index": fleuron_index,
					"row": int(fleuron_step[1]),
					"col": int(fleuron_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUOS and String(Rules.traveler(state)["rule"]) == "yield_cloisonne_pay":
		var mortuos_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuos_pay_fresh:
			_mortuos_plan = _mortuos_pay_script()
		if not _mortuos_plan.is_empty():
			var cloisonne_step = _mortuos_plan[0]
			if String(cloisonne_step[0]) == "end":
				_mortuos_plan.pop_front()
				return {"type": "end"}
			var cloisonne_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(cloisonne_step[0]):
					cloisonne_index = index
					break
			if cloisonne_index >= 0:
				_mortuos_plan.pop_front()
				return {
					"type": "play",
					"hand_index": cloisonne_index,
					"row": int(cloisonne_step[1]),
					"col": int(cloisonne_step[2]),
				}
	if state.shift == Rules.SHIFT_MORTUOS and String(Rules.traveler(state)["rule"]) == "double_fleuron_blank":
		var mortuos_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mortuos_blank_fresh:
			_mortuos_plan = _mortuos_blank_script()
		if not _mortuos_plan.is_empty():
			var gap_step = _mortuos_plan[0]
			if String(gap_step[0]) == "end":
				_mortuos_plan.pop_front()
				return {"type": "end"}
			var gap_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(gap_step[0]):
					gap_index = index
					break
			if gap_index >= 0:
				_mortuos_plan.pop_front()
				return {
					"type": "play",
					"hand_index": gap_index,
					"row": int(gap_step[1]),
					"col": int(gap_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURUS and String(Rules.traveler(state)["rule"]) == "drop_if_dauber_count":
		var venturus_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturus_fresh:
			_venturus_plan = _venturus_toll_script()
		if not _venturus_plan.is_empty():
			var venturus_step = _venturus_plan[0]
			if String(venturus_step[0]) == "end":
				_venturus_plan.pop_front()
				return {"type": "end"}
			var venturus_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(venturus_step[0]):
					venturus_index = index
					break
			if venturus_index >= 0:
				_venturus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": venturus_index,
					"row": int(venturus_step[1]),
					"col": int(venturus_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURUS and String(Rules.traveler(state)["rule"]) == "double_acanthus_fill":
		var venturus_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturus_fill_fresh:
			_venturus_plan = _venturus_fill_script()
		if not _venturus_plan.is_empty():
			var cross_step = _venturus_plan[0]
			if String(cross_step[0]) == "end":
				_venturus_plan.pop_front()
				return {"type": "end"}
			var cross_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(cross_step[0]):
					cross_index = index
					break
			if cross_index >= 0:
				_venturus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": cross_index,
					"row": int(cross_step[1]),
					"col": int(cross_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURUS and String(Rules.traveler(state)["rule"]) == "yield_enamel_pay":
		var venturus_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturus_pay_fresh:
			_venturus_plan = _venturus_pay_script()
		if not _venturus_plan.is_empty():
			var pay_step = _venturus_plan[0]
			if String(pay_step[0]) == "end":
				_venturus_plan.pop_front()
				return {"type": "end"}
			var pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(pay_step[0]):
					pay_index = index
					break
			if pay_index >= 0:
				_venturus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": pay_index,
					"row": int(pay_step[1]),
					"col": int(pay_step[2]),
				}
	if state.shift == Rules.SHIFT_VENTURUS and String(Rules.traveler(state)["rule"]) == "double_acanthus_blank":
		var venturus_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if venturus_blank_fresh:
			_venturus_plan = _venturus_blank_script()
		if not _venturus_plan.is_empty():
			var blank_step = _venturus_plan[0]
			if String(blank_step[0]) == "end":
				_venturus_plan.pop_front()
				return {"type": "end"}
			var blank_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(blank_step[0]):
					blank_index = index
					break
			if blank_index >= 0:
				_venturus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": blank_index,
					"row": int(blank_step[1]),
					"col": int(blank_step[2]),
				}
	if state.shift == Rules.SHIFT_CRUCIFIXUS and String(Rules.traveler(state)["rule"]) == "drop_if_tampon_count":
		var crucifixus_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if crucifixus_fresh:
			_crucifixus_plan = _crucifixus_toll_script()
		if not _crucifixus_plan.is_empty():
			var crucifixus_step = _crucifixus_plan[0]
			if String(crucifixus_step[0]) == "end":
				_crucifixus_plan.pop_front()
				return {"type": "end"}
			var crucifixus_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(crucifixus_step[0]):
					crucifixus_index = index
					break
			if crucifixus_index >= 0:
				_crucifixus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": crucifixus_index,
					"row": int(crucifixus_step[1]),
					"col": int(crucifixus_step[2]),
				}
	if state.shift == Rules.SHIFT_CRUCIFIXUS and String(Rules.traveler(state)["rule"]) == "double_anthemion_fill":
		var crucifixus_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if crucifixus_fill_fresh:
			_crucifixus_plan = _crucifixus_fill_script()
		if not _crucifixus_plan.is_empty():
			var cross_step = _crucifixus_plan[0]
			if String(cross_step[0]) == "end":
				_crucifixus_plan.pop_front()
				return {"type": "end"}
			var cross_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(cross_step[0]):
					cross_index = index
					break
			if cross_index >= 0:
				_crucifixus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": cross_index,
					"row": int(cross_step[1]),
					"col": int(cross_step[2]),
				}
	if state.shift == Rules.SHIFT_CRUCIFIXUS and String(Rules.traveler(state)["rule"]) == "yield_chasing_pay":
		var crucifixus_pay_fresh = state.traveler_index == 2 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if crucifixus_pay_fresh:
			_crucifixus_plan = _crucifixus_pay_script()
		if not _crucifixus_plan.is_empty():
			var pay_step = _crucifixus_plan[0]
			if String(pay_step[0]) == "end":
				_crucifixus_plan.pop_front()
				return {"type": "end"}
			var pay_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(pay_step[0]):
					pay_index = index
					break
			if pay_index >= 0:
				_crucifixus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": pay_index,
					"row": int(pay_step[1]),
					"col": int(pay_step[2]),
				}
	if state.shift == Rules.SHIFT_CRUCIFIXUS and String(Rules.traveler(state)["rule"]) == "double_anthemion_blank":
		var crucifixus_blank_fresh = state.traveler_index == 3 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if crucifixus_blank_fresh:
			_crucifixus_plan = _crucifixus_blank_script()
		if not _crucifixus_plan.is_empty():
			var blank_step = _crucifixus_plan[0]
			if String(blank_step[0]) == "end":
				_crucifixus_plan.pop_front()
				return {"type": "end"}
			var blank_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(blank_step[0]):
					blank_index = index
					break
			if blank_index >= 0:
				_crucifixus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": blank_index,
					"row": int(blank_step[1]),
					"col": int(blank_step[2]),
				}
	if state.shift == Rules.SHIFT_SEPULTUS and String(Rules.traveler(state)["rule"]) == "drop_if_jigger_count":
		var sepultus_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if sepultus_fresh:
			_sepultus_plan = _sepultus_toll_script()
		if not _sepultus_plan.is_empty():
			var sepultus_step = _sepultus_plan[0]
			if String(sepultus_step[0]) == "end":
				_sepultus_plan.pop_front()
				return {"type": "end"}
			var sepultus_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(sepultus_step[0]):
					sepultus_index = index
					break
			if sepultus_index >= 0:
				_sepultus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": sepultus_index,
					"row": int(sepultus_step[1]),
					"col": int(sepultus_step[2]),
				}
	if state.shift == Rules.SHIFT_SEPULTUS and String(Rules.traveler(state)["rule"]) == "double_guilloche_fill":
		var sepultus_fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if sepultus_fill_fresh:
			_sepultus_plan = _sepultus_fill_script()
		if not _sepultus_plan.is_empty():
			var fill_step = _sepultus_plan[0]
			if String(fill_step[0]) == "end":
				_sepultus_plan.pop_front()
				return {"type": "end"}
			var fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(fill_step[0]):
					fill_index = index
					break
			if fill_index >= 0:
				_sepultus_plan.pop_front()
				return {
					"type": "play",
					"hand_index": fill_index,
					"row": int(fill_step[1]),
					"col": int(fill_step[2]),
				}
	if state.shift == Rules.SHIFT_VISIBILIUM and String(Rules.traveler(state)["rule"]) == "drop_if_crible_count":
		var visibilium_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if visibilium_fresh:
			_visibilium_plan = _visibilium_toll_script()
			_visibilium_planned = true
		if not _visibilium_plan.is_empty():
			var step = _visibilium_plan[0]
			if String(step[0]) == "end":
				_visibilium_plan.pop_front()
				return {"type": "end"}
			var hand_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(step[0]):
					hand_index = index
					break
			if hand_index >= 0:
				_visibilium_plan.pop_front()
				return {
					"type": "play",
					"hand_index": hand_index,
					"row": int(step[1]),
					"col": int(step[2]),
				}
	if state.shift == Rules.SHIFT_VISIBILIUM and String(Rules.traveler(state)["rule"]) == "double_fluting_fill":
		var fill_fresh = state.traveler_index == 1 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if fill_fresh:
			_visibilium_plan = _visibilium_fill_script()
		if not _visibilium_plan.is_empty():
			var fill_step = _visibilium_plan[0]
			if String(fill_step[0]) == "end":
				_visibilium_plan.pop_front()
				return {"type": "end"}
			var fill_index = -1
			for index in state.hand.size():
				if Rules.card_id_of(state, int(state.hand[index])) == String(fill_step[0]):
					fill_index = index
					break
			if fill_index >= 0:
				_visibilium_plan.pop_front()
				return {
					"type": "play",
					"hand_index": fill_index,
					"row": int(fill_step[1]),
					"col": int(fill_step[2]),
				}
	if state.shift == Rules.SHIFT_PECCATA and String(Rules.traveler(state)["rule"]) == "drop_if_dabber_count":
		var peccata_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if peccata_fresh:
			_peccata_plan = _plan_facta_toll(state)
			_peccata_planned = true
		if not _peccata_plan.is_empty():
			return _peccata_plan.pop_front()
	if state.shift == Rules.SHIFT_MUNDI and String(Rules.traveler(state)["rule"]) == "drop_if_foulbite_count":
		var mundi_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if mundi_fresh:
			_mundi_plan = _plan_facta_toll(state)
			_mundi_planned = true
		if not _mundi_plan.is_empty():
			return _mundi_plan.pop_front()
	if state.shift == Rules.SHIFT_FACTA and String(Rules.traveler(state)["rule"]) == "drop_if_tarlatan_count":
		var facta_fresh = state.traveler_index == 0 and state.turn_number <= 1 and state.progress == 0 and state.ink == Rules.ink_per_turn(state)
		if facta_fresh:
			_facta_plan = _plan_facta_toll(state)
			_facta_planned = true
		if not _facta_plan.is_empty():
			return _facta_plan.pop_front()
	var best_action = {"type": "end"}
	var best_score = _score(state)
	var plays = _ranked_plays(state)
	var limit = mini(_width(state), plays.size())
	for i in limit:
		var play = plays[i]
		var sim = Rules.clone(state)
		if not Rules.place_stamp(sim, int(play["hand_index"]), int(play["row"]), int(play["col"])):
			continue
		var score = _search(sim, DEPTH - 1)
		if score > best_score:
			best_score = score
			best_action = {
				"type": "play",
				"hand_index": int(play["hand_index"]),
				"row": int(play["row"]),
				"col": int(play["col"]),
			}
			if best_score >= 100000:
				break
	return best_action


static func _search(state, depth: int) -> int:
	var best = _score(state)
	if best >= 100000 or depth <= 0 or state.ink <= 0:
		return best
	var plays = _ranked_plays(state)
	var limit = mini(_width(state), plays.size())
	for i in limit:
		var play = plays[i]
		var sim = Rules.clone(state)
		if not Rules.place_stamp(sim, int(play["hand_index"]), int(play["row"]), int(play["col"])):
			continue
		var score = _search(sim, depth - 1)
		if score > best:
			best = score
			if best >= 100000:
				break
	return best


static func _score(state) -> int:
	var sim = Rules.clone(state)
	var result = Rules.resolve_turn(sim, true)
	var gained = int(result["progress_gained"])
	var score = gained * 100
	if result["won"]:
		return score + 100000
	if result["lost"]:
		return score - 100000
	score -= int(result["patience_loss"]) * 35
	score += int(sim.patience) * 8
	return score


static func _best_draft(state) -> int:
	var best_index = 0
	var best_power = -1
	for i in state.draft_options.size():
		var power = int(CARD_POWER.get(String(state.draft_options[i]), 0))
		if power > best_power:
			best_power = power
			best_index = i
	# The filium bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_FILIUM:
		var hold_index = state.draft_options.find("hold")
		if hold_index >= 0:
			return hold_index
	# The patre bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_PATRE:
		var patre_hold = state.draft_options.find("hold")
		if patre_hold >= 0:
			return patre_hold
	# The saecula bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_SAECULA:
		var saecula_hold = state.draft_options.find("hold")
		if saecula_hold >= 0:
			return saecula_hold
	# The omnia bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_OMNIA:
		var omnia_hold = state.draft_options.find("hold")
		if omnia_hold >= 0:
			return omnia_hold
	# The facta bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_FACTA:
		var facta_hold = state.draft_options.find("hold")
		if facta_hold >= 0:
			return facta_hold
	# The mundi bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_MUNDI:
		var mundi_hold = state.draft_options.find("hold")
		if mundi_hold >= 0:
			return mundi_hold
	# The peccata bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_PECCATA:
		var peccata_hold = state.draft_options.find("hold")
		if peccata_hold >= 0:
			return peccata_hold
	# The regni bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_REGNI:
		var regni_hold = state.draft_options.find("hold")
		if regni_hold >= 0:
			return regni_hold
	# The cuius bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_CUIUS:
		var cuius_hold = state.draft_options.find("hold")
		if cuius_hold >= 0:
			return cuius_hold
	# The mortuos bell clears seed 12345 when an offered hold is drafted.
	# The draft that opens the second traveler takes cross check.
	if state.shift == Rules.SHIFT_MORTUOS:
		var mortuos_hold = state.draft_options.find("hold")
		if mortuos_hold >= 0:
			return mortuos_hold
		if state.traveler_index == 0:
			var mortuos_cross = state.draft_options.find("cross_check")
			if mortuos_cross >= 0:
				return mortuos_cross
	# The venturus bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_VENTURUS:
		var venturus_hold = state.draft_options.find("hold")
		if venturus_hold >= 0:
			return venturus_hold
	# The crucifixus bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_CRUCIFIXUS:
		var crucifixus_hold = state.draft_options.find("hold")
		if crucifixus_hold >= 0:
			return crucifixus_hold
	# The sepultus bell clears seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_SEPULTUS:
		var sepultus_hold = state.draft_options.find("hold")
		if sepultus_hold >= 0:
			return sepultus_hold
	# The visibilium bell clears seed 12345 when the first draft takes pair stamp.
	if state.shift == Rules.SHIFT_VISIBILIUM and state.traveler_index == 0:
		var visibilium_pair = state.draft_options.find("pair_stamp")
		if visibilium_pair >= 0:
			return visibilium_pair
	# Later visibilium drafts clear seed 12345 when an offered hold is drafted.
	if state.shift == Rules.SHIFT_VISIBILIUM:
		var visibilium_hold = state.draft_options.find("hold")
		if visibilium_hold >= 0:
			return visibilium_hold
	return best_index


static func _amen_toll_script() -> Array:
	return _saeculi_toll_script()


static func _amen_fill_script() -> Array:
	return _saeculi_fill_script()


static func _amen_pay_script() -> Array:
	return _saeculi_pay_script()


static func _amen_blank_script() -> Array:
	return _saeculi_blank_script()


static func _saeculi_toll_script() -> Array:
	return _venturi_toll_script()


static func _saeculi_fill_script() -> Array:
	return _venturi_fill_script()


static func _saeculi_pay_script() -> Array:
	return _venturi_pay_script()


static func _saeculi_blank_script() -> Array:
	return _venturi_blank_script()


static func _venturi_toll_script() -> Array:
	return _vitam_toll_script()


static func _venturi_fill_script() -> Array:
	return _vitam_fill_script()


static func _venturi_pay_script() -> Array:
	return _vitam_pay_script()


static func _venturi_blank_script() -> Array:
	return _vitam_blank_script()


static func _vitam_toll_script() -> Array:
	return _mortuorum_toll_script()


static func _vitam_fill_script() -> Array:
	return _mortuorum_fill_script()


static func _vitam_pay_script() -> Array:
	return _mortuorum_pay_script()


static func _vitam_blank_script() -> Array:
	return _mortuorum_blank_script()


static func _mortuorum_toll_script() -> Array:
	return _resurrectionem_toll_script()


static func _mortuorum_fill_script() -> Array:
	return _resurrectionem_fill_script()


static func _mortuorum_pay_script() -> Array:
	return _resurrectionem_pay_script()


static func _mortuorum_blank_script() -> Array:
	return _resurrectionem_blank_script()


static func _resurrectionem_toll_script() -> Array:
	return _expecto_toll_script()


static func _resurrectionem_fill_script() -> Array:
	return _expecto_fill_script()


static func _resurrectionem_pay_script() -> Array:
	return _expecto_pay_script()


static func _resurrectionem_blank_script() -> Array:
	return _expecto_blank_script()


static func _expecto_toll_script() -> Array:
	return _peccatorum_toll_script()


static func _expecto_fill_script() -> Array:
	return _peccatorum_fill_script()


static func _expecto_pay_script() -> Array:
	return _peccatorum_pay_script()


static func _expecto_blank_script() -> Array:
	return _peccatorum_blank_script()


static func _peccatorum_toll_script() -> Array:
	return _remissionem_toll_script()


static func _peccatorum_fill_script() -> Array:
	return _remissionem_fill_script()


static func _peccatorum_pay_script() -> Array:
	return _remissionem_pay_script()


static func _peccatorum_blank_script() -> Array:
	return _remissionem_blank_script()


static func _remissionem_toll_script() -> Array:
	return _in_toll_script()


static func _remissionem_fill_script() -> Array:
	return _in_fill_script()


static func _remissionem_pay_script() -> Array:
	return _in_pay_script()


static func _remissionem_blank_script() -> Array:
	return _in_blank_script()


static func _in_toll_script() -> Array:
	return _baptisma_toll_script()


static func _in_fill_script() -> Array:
	return _baptisma_fill_script()


static func _in_pay_script() -> Array:
	return _baptisma_pay_script()


static func _in_blank_script() -> Array:
	return _baptisma_blank_script()


static func _baptisma_toll_script() -> Array:
	return _unum_toll_script()


static func _baptisma_fill_script() -> Array:
	return _unum_fill_script()


static func _baptisma_pay_script() -> Array:
	return _unum_pay_script()


static func _baptisma_blank_script() -> Array:
	return _unum_blank_script()


static func _unum_toll_script() -> Array:
	return _confiteor_toll_script()


static func _unum_fill_script() -> Array:
	return _confiteor_fill_script()


static func _unum_pay_script() -> Array:
	return _confiteor_pay_script()


static func _unum_blank_script() -> Array:
	return _confiteor_blank_script()


static func _confiteor_toll_script() -> Array:
	return _ecclesiam_toll_script()


static func _confiteor_fill_script() -> Array:
	return _ecclesiam_fill_script()


static func _confiteor_pay_script() -> Array:
	return _ecclesiam_pay_script()


static func _confiteor_blank_script() -> Array:
	return _ecclesiam_blank_script()


static func _ecclesiam_toll_script() -> Array:
	return _apostolicam_toll_script()


static func _ecclesiam_fill_script() -> Array:
	return _apostolicam_fill_script()


static func _ecclesiam_pay_script() -> Array:
	return _apostolicam_pay_script()


static func _ecclesiam_blank_script() -> Array:
	return _apostolicam_blank_script()


static func _apostolicam_toll_script() -> Array:
	return _catholicam_toll_script()


static func _apostolicam_fill_script() -> Array:
	return _catholicam_fill_script()


static func _apostolicam_pay_script() -> Array:
	return _catholicam_pay_script()


static func _apostolicam_blank_script() -> Array:
	return _catholicam_blank_script()


static func _catholicam_toll_script() -> Array:
	return _unam_toll_script()


static func _catholicam_fill_script() -> Array:
	return _unam_fill_script()


static func _catholicam_pay_script() -> Array:
	return _unam_pay_script()


static func _catholicam_blank_script() -> Array:
	return _unam_blank_script()


static func _unam_toll_script() -> Array:
	return _prophetas_toll_script()


static func _unam_fill_script() -> Array:
	return _prophetas_fill_script()


static func _unam_pay_script() -> Array:
	return _prophetas_pay_script()


static func _unam_blank_script() -> Array:
	return _prophetas_blank_script()


static func _prophetas_toll_script() -> Array:
	return _locutus_toll_script()


static func _prophetas_fill_script() -> Array:
	return _locutus_fill_script()


static func _prophetas_pay_script() -> Array:
	return _locutus_pay_script()


static func _prophetas_blank_script() -> Array:
	return _locutus_blank_script()


static func _locutus_toll_script() -> Array:
	return _conglorificatur_toll_script()


static func _locutus_fill_script() -> Array:
	return _conglorificatur_fill_script()


static func _locutus_pay_script() -> Array:
	return _conglorificatur_pay_script()


static func _locutus_blank_script() -> Array:
	return _conglorificatur_blank_script()


static func _conglorificatur_toll_script() -> Array:
	return _adoratur_toll_script()


static func _conglorificatur_fill_script() -> Array:
	return _adoratur_fill_script()


static func _conglorificatur_pay_script() -> Array:
	return _adoratur_pay_script()


static func _conglorificatur_blank_script() -> Array:
	return _adoratur_blank_script()


static func _adoratur_toll_script() -> Array:
	return _simul_toll_script()


static func _adoratur_fill_script() -> Array:
	return _simul_fill_script()


static func _adoratur_pay_script() -> Array:
	return _simul_pay_script()


static func _adoratur_blank_script() -> Array:
	return _simul_blank_script()


static func _simul_toll_script() -> Array:
	return _procedit_toll_script()


static func _simul_fill_script() -> Array:
	return _procedit_fill_script()


static func _simul_pay_script() -> Array:
	return _procedit_pay_script()


static func _simul_blank_script() -> Array:
	return _procedit_blank_script()


static func _procedit_toll_script() -> Array:
	return _filioque_toll_script()


static func _procedit_fill_script() -> Array:
	return _filioque_fill_script()


static func _procedit_pay_script() -> Array:
	return _filioque_pay_script()


static func _procedit_blank_script() -> Array:
	return _filioque_blank_script()


static func _filioque_toll_script() -> Array:
	return _ex_toll_script()


static func _filioque_fill_script() -> Array:
	return _ex_fill_script()


static func _filioque_pay_script() -> Array:
	return _ex_pay_script()


static func _filioque_blank_script() -> Array:
	return _ex_blank_script()


static func _ex_toll_script() -> Array:
	return _qui_toll_script()


static func _ex_fill_script() -> Array:
	return _qui_fill_script()


static func _ex_pay_script() -> Array:
	return _qui_pay_script()


static func _ex_blank_script() -> Array:
	return _qui_blank_script()


static func _qui_toll_script() -> Array:
	return _vivificentem_toll_script()


static func _qui_fill_script() -> Array:
	return _vivificentem_fill_script()


static func _qui_pay_script() -> Array:
	return _vivificentem_pay_script()


static func _qui_blank_script() -> Array:
	return _vivificentem_blank_script()


static func _vivificentem_toll_script() -> Array:
	return _sanctum_toll_script()


static func _vivificentem_fill_script() -> Array:
	return _sanctum_fill_script()


static func _vivificentem_pay_script() -> Array:
	return _sanctum_pay_script()


static func _vivificentem_blank_script() -> Array:
	return _sanctum_blank_script()


static func _sanctum_toll_script() -> Array:
	return _spiritum_toll_script()


static func _sanctum_fill_script() -> Array:
	return _spiritum_fill_script()


static func _sanctum_pay_script() -> Array:
	return _spiritum_pay_script()


static func _sanctum_blank_script() -> Array:
	return _spiritum_blank_script()


static func _spiritum_toll_script() -> Array:
	return _regni_toll_script()


static func _spiritum_fill_script() -> Array:
	return _regni_fill_script()


static func _spiritum_pay_script() -> Array:
	return _regni_pay_script()


static func _spiritum_blank_script() -> Array:
	return _regni_blank_script()


static func _regni_toll_script() -> Array:
	var steps: Array = _venturus_toll_script()
	steps.insert_array(
		steps.size() - 2,
		[
			["duty", 2, 2],
			["surcharge", 1, 2],
			["duty", 2, 1],
			["surcharge", 1, 1],
		]
	)
	return steps


static func _cuius_toll_script() -> Array:
	return [
		["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 1], ["hold", 2, 1],
		["entry_mark", 0, 2], ["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["hold", 0, 1], ["duty", 2, 1],
		["surcharge", 1, 2], ["entry_mark", 0, 2], ["entry_mark", 2, 2], ["duty", 2, 1],
		["surcharge", 1, 2], ["surcharge", 2, 2], ["entry_mark", 0, 2], ["duty", 2, 1],
		["entry_mark", 0, 2], ["hold", 1, 1], ["exemption", 2, 2], ["hold", 2, 1],
		["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 2], ["entry_mark", 0, 2],
		["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 1], ["surcharge", 1, 0],
		["entry_mark", 0, 0], ["entry_mark", 2, 0], ["exemption", 2, 1],
	]


static func _regni_fill_script() -> Array:
	return _cuius_fill_script()


static func _cuius_fill_script() -> Array:
	return [
		["exemption", 1, 0], ["entry_mark", 0, 0], ["duty", 2, 2], ["hold", 2, 2],
		["entry_mark", 0, 0], ["surcharge", 2, 0], ["surcharge", 1, 0], ["hold", 1, 2],
		["entry_mark", 0, 0], ["entry_mark", 0, 2], ["duty", 2, 2], ["surcharge", 1, 1],
		["surcharge", 2, 1], ["entry_mark", 0, 1], ["ledger_line", 0, 2], ["exemption", 2, 0],
		["hold", 1, 2], ["entry_mark", 0, 0], ["duty", 2, 2], ["surcharge", 1, 2],
		["surcharge", 2, 2], ["entry_mark", 0, 2], ["entry_mark", 0, 0], ["ledger_line", 2, 0],
		["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 2], ["hold", 0, 2],
		["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 1], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 1],
	]


static func _regni_pay_script() -> Array:
	return _cuius_pay_script()


static func _cuius_pay_script() -> Array:
	return [
		["duty", 2, 0], ["duty", 2, 1], ["surcharge", 1, 0], ["entry_mark", 0, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["hold", 2, 0], ["exemption", 2, 1],
		["hold", 2, 0], ["ledger_line", 2, 2], ["entry_mark", 1, 2], ["entry_mark", 0, 2],
		["exemption", 0, 1], ["hold", 0, 0], ["surcharge", 2, 0], ["surcharge", 1, 0],
		["duty", 2, 0], ["duty", 2, 1], ["entry_mark", 0, 0], ["hold", 1, 0],
		["hold", 0, 0], ["entry_mark", 0, 2], ["surcharge", 2, 2], ["surcharge", 1, 2],
		["exemption", 2, 0], ["hold", 1, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["hold", 1, 0],
		["hold", 0, 0], ["ledger_line", 0, 2], ["surcharge", 2, 2], ["surcharge", 1, 2],
		["duty", 2, 0], ["duty", 2, 1], ["entry_mark", 0, 0], ["exemption", 1, 0],
	]


static func _regni_blank_script() -> Array:
	return _cuius_blank_script()


static func _cuius_blank_script() -> Array:
	return [
		["duty", 2, 2], ["surcharge", 1, 2], ["ledger_line", 0, 2], ["exemption", 0, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 1, 0], ["hold", 2, 2],
		["hold", 2, 2], ["entry_mark", 0, 1], ["surcharge", 2, 1], ["surcharge", 1, 1],
		["hold", 2, 2], ["entry_mark", 0, 0], ["surcharge", 2, 0], ["surcharge", 1, 0],
		["ledger_line", 2, 2], ["entry_mark", 2, 0], ["entry_mark", 0, 0], ["surcharge", 1, 0],
		["duty", 2, 2], ["duty", 2, 0], ["entry_mark", 0, 2], ["hold", 1, 2],
		["hold", 2, 2], ["ledger_line", 2, 0], ["entry_mark", 0, 0], ["surcharge", 1, 0],
		["hold", 2, 2], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 0],
		["duty", 2, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 1],
		["surcharge", 1, 0], ["ledger_line", 0, 0], ["hold", 2, 0], ["exemption", 2, 1],
	]


static func _mortuos_toll_script() -> Array:
	return [
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 0], ["hold", 1, 0],
		["entry_mark", 0, 1], ["duty", 2, 1], ["duty", 2, 0], ["hold", 2, 0],
		["entry_mark", 0, 1], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 1],
		["duty", 2, 2], ["surcharge", 1, 1], ["entry_mark", 0, 1], ["entry_mark", 0, 1],
		["entry_mark", 1, 1], ["entry_mark", 2, 1], ["hold", 2, 0], ["entry_mark", 0, 2],
		["surcharge", 1, 2], ["duty", 2, 1], ["duty", 2, 2], ["duty", 2, 1],
		["surcharge", 1, 1], ["entry_mark", 0, 1], ["hold", 2, 0], ["entry_mark", 2, 2],
		["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 0], ["duty", 2, 0],
		["entry_mark", 0, 0], ["entry_mark", 1, 0], ["exemption", 2, 1],
	]


static func _mortuos_fill_script() -> Array:
	return [
		["duty", 2, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0], ["duty", 2, 2],
		["surcharge", 1, 2], ["entry_mark", 0, 2], ["hold", 2, 1], ["cross_check", 2, 2],
		["entry_mark", 2, 1], ["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["hold", 2, 1], ["entry_mark", 2, 2],
		["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 1], ["exemption", 2, 2],
		["hold", 1, 1], ["entry_mark", 0, 2], ["duty", 2, 1], ["surcharge", 1, 2],
		["entry_mark", 0, 2], ["entry_mark", 2, 1], ["cross_check", 2, 2], ["hold", 0, 1],
		["surcharge", 1, 1], ["duty", 2, 0], ["duty", 2, 1], ["entry_mark", 0, 0],
		["entry_mark", 1, 0], ["entry_mark", 2, 0], ["exemption", 2, 1],
	]


static func _mortuos_pay_script() -> Array:
	return [
		["cross_check", 2, 1], ["hold", 2, 2], ["entry_mark", 0, 2], ["surcharge", 1, 2],
		["entry_mark", 1, 0], ["entry_mark", 0, 0], ["duty", 2, 0], ["duty", 2, 2],
		["hold", 0, 2], ["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 1],
		["cross_check", 2, 0], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 2],
		["duty", 2, 2], ["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 0],
		["cross_check", 2, 0], ["hold", 2, 2], ["entry_mark", 0, 2], ["surcharge", 1, 2],
		["duty", 2, 2], ["duty", 2, 0], ["entry_mark", 0, 2], ["hold", 1, 2],
		["surcharge", 1, 0], ["surcharge", 2, 0], ["entry_mark", 0, 0], ["exemption", 2, 1],
	]


static func _mortuos_blank_script() -> Array:
	return [
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 0], ["entry_mark", 2, 1],
		["exemption", 0, 2], ["surcharge", 1, 2], ["duty", 2, 2], ["duty", 2, 1],
		["duty", 2, 1], ["entry_mark", 0, 2], ["hold", 1, 1], ["cross_check", 2, 2],
		["duty", 2, 2], ["surcharge", 1, 2], ["entry_mark", 0, 2], ["hold", 2, 1],
		["duty", 2, 1], ["duty", 2, 0], ["surcharge", 1, 1], ["entry_mark", 0, 1],
		["duty", 2, 0], ["entry_mark", 0, 0], ["exemption", 1, 0], ["cross_check", 2, 1],
		["hold", 2, 1], ["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 2],
		["duty", 2, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0], ["cross_check", 2, 1],
	]


static func _venturus_toll_script() -> Array:
	return [
		["entry_mark", 2, 2], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0],
		["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 2], ["hold", 0, 2],
		["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 1], ["entry_mark", 2, 0],
		["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 2], ["entry_mark", 2, 1],
		["entry_mark", 0, 2], ["surcharge", 1, 2], ["duty", 2, 2], ["duty", 2, 2],
		["surcharge", 1, 2], ["hold", 0, 2], ["exemption", 2, 1], ["hold", 0, 2],
		["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 1], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["exemption", 2, 1],
	]


static func _venturus_fill_script() -> Array:
	return [
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 0], ["duty", 2, 0],
		["wax_seal", 0, 0], ["hold", 1, 0], ["exemption", 0, 1], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["wax_seal", 2, 1], ["entry_mark", 0, 2],
		["surcharge", 1, 2], ["duty", 2, 2], ["hold", 2, 0], ["entry_mark", 0, 0],
		["surcharge", 1, 0], ["duty", 2, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0],
		["entry_mark", 2, 1], ["hold", 2, 0], ["entry_mark", 2, 1], ["entry_mark", 0, 1],
		["surcharge", 1, 1], ["hold", 1, 0], ["wax_seal", 0, 0], ["duty", 2, 2],
		["duty", 2, 0], ["entry_mark", 0, 1], ["entry_mark", 1, 1], ["exemption", 2, 1],
	]


static func _venturus_pay_script() -> Array:
	return [
		["wax_seal", 1, 2], ["entry_mark", 0, 2], ["duty", 2, 2], ["duty", 2, 1],
		["wax_seal", 2, 2], ["entry_mark", 1, 2], ["entry_mark", 0, 2], ["hold", 0, 1],
		["surcharge", 2, 1], ["surcharge", 1, 1], ["entry_mark", 0, 0], ["entry_mark", 0, 2],
		["surcharge", 1, 2], ["duty", 2, 2], ["surcharge", 1, 1], ["entry_mark", 0, 1],
		["hold", 2, 1], ["exemption", 2, 2], ["duty", 2, 1], ["surcharge", 1, 1],
		["wax_seal", 0, 1], ["wax_seal", 2, 2], ["surcharge", 1, 1], ["hold", 0, 1],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 1, 0], ["entry_mark", 2, 1],
	]


static func _venturus_blank_script() -> Array:
	return [
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["surcharge", 2, 0], ["duty", 2, 1],
		["ledger_line", 0, 2], ["hold", 0, 0], ["wax_seal", 0, 1], ["entry_mark", 0, 0],
		["wax_seal", 0, 1], ["duty", 2, 0], ["entry_mark", 0, 0], ["surcharge", 1, 0],
		["wax_seal", 0, 1], ["surcharge", 2, 0], ["duty", 2, 1], ["hold", 1, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 0], ["wax_seal", 0, 1], ["ledger_line", 0, 2],
		["entry_mark", 0, 0], ["duty", 2, 1], ["surcharge", 1, 0], ["hold", 2, 0],
		["exemption", 0, 0], ["surcharge", 1, 0], ["entry_mark", 0, 1], ["ledger_line", 0, 2],
	]


static func _crucifixus_toll_script() -> Array:
	return [
		["duty", 2, 1], ["entry_mark", 0, 2], ["entry_mark", 1, 1],
		["surcharge", 1, 0], ["surcharge", 2, 0], ["entry_mark", 0, 0], ["hold", 2, 1],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 1, 0], ["entry_mark", 2, 1],
		["exemption", 2, 2], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 0],
		["hold", 2, 1], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 0],
		["duty", 2, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 2],
		["hold", 2, 1], ["entry_mark", 1, 0], ["entry_mark", 0, 0], ["duty", 2, 0],
		["duty", 2, 1], ["surcharge", 1, 2], ["surcharge", 2, 2], ["exemption", 0, 2],
	]


static func _crucifixus_fill_script() -> Array:
	return [
		["entry_mark", 1, 0], ["duty", 0, 0], ["duty", 2, 2],
		["exemption", 2, 0], ["hold", 2, 2], ["entry_mark", 1, 2], ["entry_mark", 0, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 2], ["surcharge", 2, 2], ["surcharge", 1, 2],
		["hold", 1, 2], ["entry_mark", 0, 0], ["duty", 2, 0], ["duty", 2, 2],
		["exemption", 2, 0], ["entry_mark", 2, 2], ["entry_mark", 0, 0], ["surcharge", 1, 0],
		["hold", 1, 2], ["entry_mark", 0, 0], ["duty", 2, 0], ["duty", 2, 2],
		["exemption", 2, 0], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 2],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 0], ["hold", 2, 2],
		["entry_mark", 2, 0], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 2],
	]


static func _crucifixus_pay_script() -> Array:
	return [
		["duty", 2, 0], ["surcharge", 1, 1], ["surcharge", 2, 1], ["entry_mark", 0, 1],
		["duty", 2, 0], ["entry_mark", 0, 0], ["hold", 1, 0], ["exemption", 2, 1],
		["entry_mark", 0, 0], ["entry_mark", 0, 2], ["surcharge", 2, 2], ["surcharge", 1, 2],
		["entry_mark", 0, 1], ["surcharge", 1, 1], ["duty", 2, 1], ["duty", 2, 0],
		["entry_mark", 0, 0], ["entry_mark", 1, 0], ["hold", 2, 0], ["exemption", 2, 1],
		["entry_mark", 0, 1], ["surcharge", 2, 1], ["surcharge", 1, 1], ["duty", 2, 0],
		["duty", 2, 1], ["surcharge", 1, 1], ["entry_mark", 0, 1], ["hold", 2, 0],
		["exemption", 2, 1], ["entry_mark", 2, 0], ["entry_mark", 0, 1], ["surcharge", 1, 1],
	]


static func _crucifixus_blank_script() -> Array:
	return [
		["entry_mark", 0, 0], ["surcharge", 2, 0], ["surcharge", 1, 0], ["duty", 2, 2],
		["hold", 2, 2], ["visa_dot", 1, 0], ["entry_mark", 0, 0], ["duty", 2, 0],
		["heavy_chop", 2, 0], ["surcharge", 1, 0], ["entry_mark", 0, 0], ["exemption", 2, 1],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 2, 0], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["visa_dot", 0, 1], ["hold", 2, 2],
		["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 0], ["heavy_chop", 2, 2],
		["duty", 2, 0], ["hold", 0, 2], ["exemption", 1, 2], ["duty", 2, 0],
		["entry_mark", 0, 0], ["entry_mark", 1, 0],
	]


static func _sepultus_toll_script() -> Array:
	return [
		["entry_mark", 0, 0], ["duty", 2, 0], ["surcharge", 1, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["hold", 1, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2], ["surcharge", 1, 0],
		["entry_mark", 0, 0], ["hold", 1, 0], ["surcharge", 2, 0], ["duty", 2, 1],
		["duty", 2, 0], ["duty", 2, 1], ["entry_mark", 0, 0], ["surcharge", 1, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2], ["hold", 1, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["duty", 2, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["hold", 1, 0], ["duty", 2, 0],
	]


static func _sepultus_fill_script() -> Array:
	return [
		["entry_mark", 0, 0], ["hold", 0, 1], ["duty", 2, 0],
		["hold", 0, 1], ["entry_mark", 0, 0], ["surcharge", 1, 0], ["duty", 2, 0],
		["surcharge", 1, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["duty", 2, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["hold", 1, 1], ["duty", 2, 0],
		["exemption", 0, 0], ["hold", 0, 1], ["surcharge", 1, 0], ["entry_mark", 0, 2],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["duty", 2, 0], ["surcharge", 1, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2],
		["hold", 0, 1], ["surcharge", 1, 1], ["surcharge", 2, 1], ["duty", 2, 0],
	]


static func _plan_facta_toll(state) -> Array:
	var found = _search_facta(Rules.clone(state), 9)
	return found["actions"]


static func _visibilium_toll_script() -> Array:
	return [
		["duty", 0, 0], ["surcharge", 1, 0], ["surcharge", 2, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2], ["hold", 1, 2],
		["duty", 0, 0], ["duty", 2, 1], ["surcharge", 1, 0], ["surcharge", 2, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2], ["surcharge", 1, 0],
		["duty", 2, 0], ["duty", 2, 1], ["entry_mark", 0, 0], ["hold", 0, 2],
		["duty", 2, 0], ["entry_mark", 0, 1], ["surcharge", 1, 1], ["surcharge", 2, 1],
	]


static func _visibilium_fill_script() -> Array:
	return [
		["duty", 2, 0], ["hold", 0, 0], ["surcharge", 1, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["surcharge", 1, 0],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2], ["pair_stamp", 1, 0],
		["duty", 2, 0], ["entry_mark", 0, 1], ["hold", 0, 0], ["surcharge", 1, 0],
		["duty", 2, 0], ["entry_mark", 0, 1], ["surcharge", 1, 1], ["surcharge", 2, 1],
		["entry_mark", 0, 0], ["entry_mark", 0, 1], ["entry_mark", 0, 2], ["pair_stamp", 1, 0],
		["duty", 2, 0], ["entry_mark", 0, 0], ["entry_mark", 0, 1], ["hold", 1, 0],
	]


static func _search_visibilium(state, _turns_left: int) -> Dictionary:
	var frontier: Array = _vis_openings(state)
	var best_score = -1
	var best_dead = -1
	var best_actions: Array = []
	if frontier.is_empty():
		return {"score": int(state.progress), "actions": [{"type": "end"}]}
	for _turn in 14:
		var ranked: Array = []
		for item in frontier:
			var sim_state = item["state"]
			if sim_state.phase == "draft" or sim_state.phase == "victory" or sim_state.phase == "relic":
				return {"score": 100000 + int(sim_state.progress), "actions": item["actions"]}
			if sim_state.phase != "play":
				continue
			var turn_before = int(sim_state.turn_number)
			for actions in _visibilium_options(sim_state):
				var sim = Rules.clone(sim_state)
				var played: Array = item["actions"].duplicate(true)
				var ok = true
				for action in actions:
					if not Rules.apply_action(sim, action):
						ok = false
						break
					played.append(action.duplicate())
					if sim.phase != "play" or int(sim.turn_number) != turn_before:
						break
				if not ok:
					continue
				if sim.phase == "play" and int(sim.turn_number) == turn_before:
					if not Rules.apply_action(sim, {"type": "end"}):
						continue
					played.append({"type": "end"})
				if sim.phase == "draft" or sim.phase == "victory" or sim.phase == "relic":
					return {"score": 100000 + int(sim.progress), "actions": played}
				if sim.phase != "play":
					if int(sim.progress) > best_dead:
						best_dead = int(sim.progress)
					continue
				ranked.append({"score": int(sim.progress) * 10 + int(sim.patience), "state": sim, "actions": played})
		if ranked.is_empty():
			break
		for i in range(ranked.size()):
			for j in range(i + 1, ranked.size()):
				if int(ranked[j]["score"]) > int(ranked[i]["score"]):
					var tmp = ranked[i]
					ranked[i] = ranked[j]
					ranked[j] = tmp
		if int(ranked[0]["score"]) > best_score:
			best_score = int(ranked[0]["score"])
			best_actions = ranked[0]["actions"]
		frontier = []
		var hold_kept = 0
		for entry in ranked:
			if hold_kept >= 20:
				break
			var has_hold = false
			for iid in entry["state"].hand:
				if Rules.card_id_of(entry["state"], int(iid)) == "hold":
					has_hold = true
					break
			if has_hold:
				frontier.append(entry)
				hold_kept += 1
		var progress_kept = 0
		for entry in ranked:
			if progress_kept >= 50:
				break
			frontier.append(entry)
			progress_kept += 1
	if best_actions.is_empty():
		return {"score": int(state.progress), "actions": [{"type": "end"}]}
	return {"score": best_score, "actions": best_actions}


static func _vis_openings(state) -> Array:
	var openings: Array = []
	var ids: Array = []
	for index in state.hand.size():
		ids.append(Rules.card_id_of(state, int(state.hand[index])))
	for combo in _facta_combinations(ids.size(), 3):
		var layout = _best_combo_layout(ids, combo, int(Rules.traveler(state)["lane"]), false)
		if int(layout["score"]) < 1000:
			continue
		var first = _apply_vis_actions(state, _ordered_facta_actions(layout["picks"]))
		if first.is_empty() or int(first["state"].turn_number) == int(state.turn_number):
			continue
		var second_state = first["state"]
		var second_ids: Array = []
		for index in second_state.hand.size():
			second_ids.append(Rules.card_id_of(second_state, int(second_state.hand[index])))
		for pair in _facta_combinations(second_ids.size(), 2):
			var pair_layout = _best_combo_layout(second_ids, pair, int(Rules.traveler(second_state)["lane"]), false)
			if int(pair_layout["score"]) < 0:
				continue
			var pair_actions = _ordered_facta_actions(pair_layout["picks"])
			pair_actions.append({"type": "end"})
			var second = _apply_vis_actions(second_state, pair_actions)
			if second.is_empty():
				continue
			var third_state = second["state"]
			if third_state.phase != "play":
				continue
			var third_ids: Array = []
			var hold_index = -1
			for index in third_state.hand.size():
				third_ids.append(Rules.card_id_of(third_state, int(third_state.hand[index])))
				if String(third_ids[index]) == "hold":
					hold_index = index
			if hold_index < 0:
				continue
			for combo3 in _facta_combinations(third_ids.size(), 3):
				var uses_hold = false
				for index in combo3:
					if int(index) == hold_index:
						uses_hold = true
				if not uses_hold:
					continue
				var third_layout = _best_combo_layout(third_ids, combo3, int(Rules.traveler(third_state)["lane"]), true)
				if int(third_layout["score"]) < 0:
					continue
				var hold_pick = {}
				var others: Array = []
				for pick in third_layout["picks"]:
					if String(third_ids[int(pick["hand_index"])]) == "hold":
						hold_pick = pick
					else:
						others.append(pick)
				if others.size() != 2:
					continue
				var ordered = _ordered_facta_actions([others[0], hold_pick, others[1]])
				var third = _apply_vis_actions(third_state, ordered)
				if third.is_empty() or third["state"].phase != "play":
					continue
				var redrawn = false
				for iid in third["state"].hand:
					if Rules.card_id_of(third["state"], int(iid)) == "hold":
						redrawn = true
				if not redrawn:
					continue
				var path: Array = first["actions"].duplicate(true)
				path.append_array(second["actions"])
				path.append_array(third["actions"])
				openings.append({"state": third["state"], "actions": path})
	return openings


static func _apply_vis_actions(state, actions: Array) -> Dictionary:
	var sim = Rules.clone(state)
	var played: Array = []
	var turn_before = int(state.turn_number)
	for action in actions:
		if not Rules.apply_action(sim, action):
			return {}
		played.append(action.duplicate())
		if sim.phase != "play" or int(sim.turn_number) != turn_before:
			break
	if int(sim.turn_number) == turn_before and sim.phase == "play":
		return {}
	return {"state": sim, "actions": played}


static func _visibilium_options(state) -> Array:
	var ids: Array = []
	for index in state.hand.size():
		ids.append(Rules.card_id_of(state, int(state.hand[index])))
	var lane = int(Rules.traveler(state)["lane"])
	var hold_index = -1
	for index in ids.size():
		if String(ids[index]) == "hold":
			hold_index = index
			break
	var layouts: Array = []
	if ids.size() >= 3:
		for combo in _facta_combinations(ids.size(), 3):
			if hold_index >= 0:
				var uses_hold = false
				for index in combo:
					if int(index) == hold_index:
						uses_hold = true
				if not uses_hold:
					continue
			var layout = _best_combo_layout(ids, combo, lane, hold_index >= 0)
			if int(layout["score"]) >= 0:
				layouts.append(layout)
	for i in range(layouts.size()):
		for j in range(i + 1, layouts.size()):
			if int(layouts[j]["score"]) > int(layouts[i]["score"]):
				var tmp = layouts[i]
				layouts[i] = layouts[j]
				layouts[j] = tmp
	var options: Array = []
	var seen = {}
	for layout in layouts:
		for picks in _facta_permutations(_layout_picks(layout)):
			var actions = _ordered_facta_actions(picks)
			var key = _facta_action_key(actions)
			if seen.has(key):
				continue
			seen[key] = true
			options.append(actions)
	return options


static func _best_combo_layout(ids: Array, combo: Array, lane: int, must_delay: bool) -> Dictionary:
	var best_rank = -1
	var best_picks: Array = []
	for order in _facta_cell_orders(combo.size()):
		var occupied = {}
		for cell in order:
			occupied[int(cell)] = true
		var score = 0
		var delays = false
		for k in combo.size():
			var row = int(int(order[k]) / 3)
			var col = int(order[k]) % 3
			var card_id = String(ids[int(combo[k])])
			if card_id == "duty":
				score += 4 if row == 2 else 2
			elif card_id == "surcharge":
				score += 5 if row > 0 and occupied.has((row - 1) * 3 + col) else 2
			elif card_id == "entry_mark":
				score += 2
			else:
				score += 1
			if card_id == "hold" and col == lane:
				delays = true
		if must_delay and not delays:
			continue
		var rank = score * 100 + (10 if delays else 0)
		if rank > best_rank:
			best_rank = rank
			best_picks = []
			for k in combo.size():
				best_picks.append({
					"hand_index": int(combo[k]),
					"row": int(int(order[k]) / 3),
					"col": int(order[k]) % 3,
				})
	return {"score": best_rank, "picks": best_picks}


static func _top_facta_layouts(ids: Array, lane: int, mode: int, keep: int) -> Array:
	var ranked: Array = []
	var n = ids.size()
	for count in [3, 2, 1]:
		if count > n:
			continue
		for combo in _facta_combinations(n, count):
			var holds_card = false
			for index in combo:
				if String(ids[int(index)]) == "hold":
					holds_card = true
			if mode == 0 and holds_card:
				continue
			if mode == 1 and not holds_card:
				continue
			for order in _facta_cell_orders(count):
				var occupied = {}
				for cell in order:
					occupied[int(cell)] = true
				var score = 0
				var delays = false
				for k in count:
					var row = int(int(order[k]) / 3)
					var col = int(order[k]) % 3
					var card_id = String(ids[int(combo[k])])
					if card_id == "duty":
						score += 4 if row == 2 else 2
					elif card_id == "surcharge":
						score += 5 if row > 0 and occupied.has((row - 1) * 3 + col) else 2
					elif card_id == "entry_mark":
						score += 2
					else:
						score += 1
					if card_id == "hold" and col == lane:
						delays = true
				if mode == 1 and not delays:
					continue
				var rank = score * 100 + (10 if delays else 0) + count
				var picks: Array = []
				for k in count:
					picks.append({
						"hand_index": int(combo[k]),
						"row": int(int(order[k]) / 3),
						"col": int(order[k]) % 3,
					})
				_remember_facta_layout(ranked, rank, picks, keep)
	return ranked


static func _remember_facta_layout(ranked: Array, rank: int, picks: Array, keep: int) -> void:
	for existing in ranked:
		if _same_facta_layout(existing, {"picks": picks}):
			return
	if ranked.size() >= keep and rank <= int(ranked[ranked.size() - 1]["score"]):
		return
	var entry = {"score": rank, "picks": picks}
	var placed = false
	for i in ranked.size():
		if rank > int(ranked[i]["score"]):
			ranked.insert(i, entry)
			placed = true
			break
	if not placed:
		ranked.append(entry)
	while ranked.size() > keep:
		ranked.pop_back()


static func _search_facta(state, turns_left: int) -> Dictionary:
	if state.phase != "play":
		var score = int(state.progress)
		if state.phase == "draft" or state.phase == "victory" or state.phase == "relic" or int(state.progress) >= int(Rules.traveler(state)["goal"]):
			score = 100000 + int(state.progress)
		return {"score": score, "actions": []}
	if turns_left <= 0:
		return {"score": int(state.progress), "actions": []}
	var best_score = -1
	var best_actions: Array = []
	var turn_before = int(state.turn_number)
	for actions in _facta_options(state):
		var sim = Rules.clone(state)
		var played: Array = []
		var ok = true
		for action in actions:
			if not Rules.apply_action(sim, action):
				ok = false
				break
			played.append(action.duplicate())
			if sim.phase != "play" or int(sim.turn_number) != turn_before:
				break
		if not ok:
			continue
		if sim.phase == "play" and int(sim.turn_number) == turn_before:
			if not Rules.apply_action(sim, {"type": "end"}):
				continue
			played.append({"type": "end"})
		var future = _search_facta(sim, turns_left - 1)
		if int(future["score"]) > best_score:
			best_score = int(future["score"])
			best_actions = played
			for action in future["actions"]:
				best_actions.append(action)
			if best_score >= 100000:
				break
	if best_actions.is_empty():
		return {"score": int(state.progress), "actions": [{"type": "end"}]}
	return {"score": best_score, "actions": best_actions}


static func _facta_options(state) -> Array:
	var ids: Array = []
	for index in state.hand.size():
		ids.append(Rules.card_id_of(state, int(state.hand[index])))
	var lane = int(Rules.traveler(state)["lane"])
	var best_any = _best_facta_layout(ids, lane, -1)
	var best_hold = _best_facta_layout(ids, lane, 1)
	var best_save = _best_facta_layout(ids, lane, 0)
	var layouts: Array = []
	if int(best_any["score"]) >= 0:
		layouts.append(best_any)
	if int(best_hold["score"]) >= 0 and not _same_facta_layout(best_hold, best_any):
		layouts.append(best_hold)
	if int(best_save["score"]) >= 0 and not _same_facta_layout(best_save, best_any) and not _same_facta_layout(best_save, best_hold):
		layouts.append(best_save)
	var shuffle_turn = state.draw_pile.size() <= 3
	var options: Array = []
	var seen = {}
	for layout in layouts:
		var orders: Array = [_layout_picks(layout)]
		if shuffle_turn:
			orders = _facta_permutations(_layout_picks(layout))
		for picks in orders:
			var actions = _ordered_facta_actions(picks)
			var key = _facta_action_key(actions)
			if seen.has(key):
				continue
			seen[key] = true
			options.append(actions)
	return options


static func _layout_picks(layout: Dictionary) -> Array:
	var picks: Array = []
	for pick in layout["picks"]:
		picks.append(pick)
	return picks


static func _facta_action_key(actions: Array) -> String:
	var key = ""
	for action in actions:
		key += "%d:%d:%d|" % [int(action["hand_index"]), int(action["row"]), int(action["col"])]
	return key


static func _facta_permutations(picks: Array) -> Array:
	var found: Array = []
	if picks.size() <= 1:
		found.append(picks)
		return found
	if picks.size() == 2:
		found.append([picks[0], picks[1]])
		found.append([picks[1], picks[0]])
		return found
	for order in [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]]:
		found.append([picks[order[0]], picks[order[1]], picks[order[2]]])
	return found


static func _same_facta_layout(a: Dictionary, b: Dictionary) -> bool:
	var left: Array = a["picks"]
	var right: Array = b["picks"]
	if left.size() != right.size():
		return false
	for i in left.size():
		if int(left[i]["hand_index"]) != int(right[i]["hand_index"]):
			return false
		if int(left[i]["row"]) != int(right[i]["row"]):
			return false
		if int(left[i]["col"]) != int(right[i]["col"]):
			return false
	return true


static func _ordered_facta_actions(picks: Array) -> Array:
	var removed: Array = []
	var actions: Array = []
	for pick in picks:
		var original = int(pick["hand_index"])
		var shifted = original
		for gone in removed:
			if int(gone) < original:
				shifted -= 1
		actions.append({
			"type": "play",
			"hand_index": shifted,
			"row": int(pick["row"]),
			"col": int(pick["col"]),
		})
		removed.append(original)
	return actions


static func _layout_actions(layout: Dictionary) -> Array:
	var ordered: Array = []
	for pick in layout["picks"]:
		ordered.append(pick)
	for i in range(ordered.size()):
		for j in range(i + 1, ordered.size()):
			if int(ordered[j]["hand_index"]) > int(ordered[i]["hand_index"]):
				var tmp = ordered[i]
				ordered[i] = ordered[j]
				ordered[j] = tmp
	var actions: Array = []
	for pick in ordered:
		actions.append({
			"type": "play",
			"hand_index": int(pick["hand_index"]),
			"row": int(pick["row"]),
			"col": int(pick["col"]),
		})
	return actions


static func _best_facta_layout(ids: Array, lane: int, mode: int) -> Dictionary:
	var best_rank = -1
	var best_picks: Array = []
	var n = ids.size()
	for count in [3, 2, 1]:
		if count > n:
			continue
		for combo in _facta_combinations(n, count):
			var holds_card = false
			for index in combo:
				if String(ids[int(index)]) == "hold":
					holds_card = true
			if mode == 0 and holds_card:
				continue
			if mode == 1 and not holds_card:
				continue
			for order in _facta_cell_orders(count):
				var occupied = {}
				for cell in order:
					occupied[int(cell)] = true
				var score = 0
				var delays = false
				for k in count:
					var row = int(int(order[k]) / 3)
					var col = int(order[k]) % 3
					var card_id = String(ids[int(combo[k])])
					if card_id == "duty":
						score += 4 if row == 2 else 2
					elif card_id == "surcharge":
						score += 5 if row > 0 and occupied.has((row - 1) * 3 + col) else 2
					elif card_id == "entry_mark":
						score += 2
					else:
						score += 1
					if card_id == "hold" and col == lane:
						delays = true
				if mode == 1 and not delays:
					continue
				var rank = score * 100 + (10 if delays else 0) + count
				if rank > best_rank:
					best_rank = rank
					best_picks = []
					for k in count:
						best_picks.append({
							"hand_index": int(combo[k]),
							"row": int(int(order[k]) / 3),
							"col": int(order[k]) % 3,
						})
	return {"score": best_rank, "picks": best_picks}


static func _facta_combinations(n: int, count: int) -> Array:
	var found: Array = []
	if count == 1:
		for i in n:
			found.append([i])
	elif count == 2:
		for i in n:
			for j in range(i + 1, n):
				found.append([i, j])
	else:
		for i in n:
			for j in range(i + 1, n):
				for k in range(j + 1, n):
					found.append([i, j, k])
	return found


static func _facta_cell_orders(count: int) -> Array:
	if _facta_orders_1.is_empty():
		for a in 9:
			_facta_orders_1.append([a])
			for b in 9:
				if b == a:
					continue
				_facta_orders_2.append([a, b])
				for c in 9:
					if c == a or c == b:
						continue
					_facta_orders_3.append([a, b, c])
	if count == 1:
		return _facta_orders_1
	if count == 2:
		return _facta_orders_2
	return _facta_orders_3


static func _ranked_plays(state) -> Array:
	var plays: Array = []
	if state.ink <= 0:
		return plays
	for hand_index in state.hand.size():
		var card_id = Rules.card_id_of(state, int(state.hand[hand_index]))
		if card_id == "" or int(Rules.CARDS[card_id]["cost"]) > state.ink:
			continue
		for row in 3:
			for col in 3:
				if state.form[row][col] != null:
					continue
				plays.append({
					"hand_index": hand_index,
					"row": row,
					"col": col,
					"card_id": card_id,
					"guess": _cheap(state, card_id, row, col),
				})
	_sort_plays(plays)
	return plays


static func _sort_plays(plays: Array) -> void:
	for i in range(plays.size()):
		for j in range(i + 1, plays.size()):
			if _play_before(plays[j], plays[i]):
				var tmp = plays[i]
				plays[i] = plays[j]
				plays[j] = tmp


static func _play_before(a: Dictionary, b: Dictionary) -> bool:
	if int(a["guess"]) != int(b["guess"]):
		return int(a["guess"]) > int(b["guess"])
	if int(a["hand_index"]) != int(b["hand_index"]):
		return int(a["hand_index"]) < int(b["hand_index"])
	if int(a["row"]) != int(b["row"]):
		return int(a["row"]) < int(b["row"])
	return int(a["col"]) < int(b["col"])


static func _cheap(state, card_id: String, row: int, col: int) -> int:
	var guess = 1
	match card_id:
		"duty":
			guess = 4 if row == 2 else 2
			if state.relic_id == Rules.RELIC_IRON_PAD:
				guess += 1
		"surcharge":
			guess = 2
			if row > 0 and state.form[row - 1][col] != null:
				guess += 3
		"entry_mark", "ripple":
			guess = 2
		"hold":
			if (state.shift == Rules.SHIFT_SAECULA or state.shift == Rules.SHIFT_OMNIA or state.shift == Rules.SHIFT_FACTA or state.shift == Rules.SHIFT_MUNDI or state.shift == Rules.SHIFT_PECCATA or state.shift == Rules.SHIFT_VISIBILIUM or state.shift == Rules.SHIFT_SEPULTUS or state.shift == Rules.SHIFT_CRUCIFIXUS or state.shift == Rules.SHIFT_VENTURUS or state.shift == Rules.SHIFT_MORTUOS or state.shift == Rules.SHIFT_CUIUS or state.shift == Rules.SHIFT_REGNI or state.shift == Rules.SHIFT_SPIRITUM or state.shift == Rules.SHIFT_SANCTUM or state.shift == Rules.SHIFT_VIVIFICANTEM or state.shift == Rules.SHIFT_QUI or state.shift == Rules.SHIFT_EX or state.shift == Rules.SHIFT_FILIOQUE or state.shift == Rules.SHIFT_PROCEDIT or state.shift == Rules.SHIFT_SIMUL or state.shift == Rules.SHIFT_ADORATUR or state.shift == Rules.SHIFT_CONGLORIFICATUR or state.shift == Rules.SHIFT_LOCUTUS or state.shift == Rules.SHIFT_PROPHETAS or state.shift == Rules.SHIFT_UNAM or state.shift == Rules.SHIFT_CATHOLICAM or state.shift == Rules.SHIFT_APOSTOLICAM or state.shift == Rules.SHIFT_ECCLESIAM or state.shift == Rules.SHIFT_CONFITEOR or state.shift == Rules.SHIFT_UNUM or state.shift == Rules.SHIFT_BAPTISMA or state.shift == Rules.SHIFT_IN or state.shift == Rules.SHIFT_REMISSIONEM or state.shift == Rules.SHIFT_PECCATORUM or state.shift == Rules.SHIFT_EXPECTO or state.shift == Rules.SHIFT_RESURRECTIONEM or state.shift == Rules.SHIFT_MORTUORUM or state.shift == Rules.SHIFT_VITAM or state.shift == Rules.SHIFT_VENTURI or state.shift == Rules.SHIFT_SAECULI or state.shift == Rules.SHIFT_AMEN) and col == int(Rules.traveler(state)["lane"]):
				guess = 8
		"visa_dot":
			guess = 3
		"wax_seal":
			guess = 6
		"heavy_chop":
			guess = 6 if row == 2 else 3
		"final_notice":
			guess = 3
			if row > 0 and row == 2 and state.form[row - 1][col] != null:
				guess += 3
		"queue_push":
			guess = 4 if row == 0 else 2
		"night_fee":
			guess = 1 + int(state.ink_spent)
		"ledger_line", "column_tally", "corner_notch", "pair_stamp", "cross_check", "waiver":
			guess = 2
		_:
			guess = 1
	var rule = String(Rules.traveler(state)["rule"])
	if rule == "refuse_top" and row == 0 and card_id != "exemption":
		guess -= 8
	if rule == "refuse_col1" and col == 0 and card_id != "exemption":
		guess -= 8
	if card_id == "exemption" and row == int(Rules.traveler(state)["exemption_row"]):
		guess += 4
	if rule == "yield_col2" and col == 1:
		guess += 3
	if rule == "yield_full_middle" and row == 1:
		guess += 3
	if rule == "double_patience_if_bottom_empty" and row == 2:
		guess += 3
	if rule == "double_patience_if_col3_empty" and col == 2:
		guess += 3
	if rule == "ignore_corners" and _is_corner(row, col) and card_id != "exemption":
		guess -= 8
	if rule == "refuse_middle" and row == 1 and card_id != "exemption":
		guess -= 8
	if rule == "yield_both_margins" and (col == 0 or col == 2):
		guess += 3
	if rule == "double_patience_if_center_empty" and row == 1 and col == 1:
		guess += 4
	if rule == "ignore_covered" and row > 0 and state.form[row - 1][col] != null and card_id != "exemption":
		guess -= 8
	if rule == "refuse_bottom" and row == 2 and card_id != "exemption":
		guess -= 8
	if rule == "yield_exact_two":
		var filled = 0
		for filled_row in 3:
			for filled_col in 3:
				if state.form[filled_row][filled_col] != null:
					filled += 1
		if filled == 1:
			guess += 3
		elif filled >= 2:
			guess -= 5
	if rule == "no_drop_if_every_row":
		var row_open = true
		for existing_col in 3:
			if state.form[row][existing_col] != null:
				row_open = false
		if row_open:
			guess += 3
	if rule == "double_last":
		guess += row * 2 + col
	if rule == "refuse_col2" and col == 1 and card_id != "exemption" and card_id != "hold":
		guess -= 8
	if rule == "yield_every_column":
		var column_open = true
		for existing_row in 3:
			if state.form[existing_row][col] != null:
				column_open = false
		if column_open:
			guess += 3
	if rule == "double_patience_if_col1_empty" and col == 0:
		guess += 3
	if rule == "ignore_adjacent" and card_id != "exemption":
		var touching = 0
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var beside_row = row + delta.x
			var beside_col = col + delta.y
			if beside_row < 0 or beside_col < 0 or beside_row > 2 or beside_col > 2:
				continue
			if state.form[beside_row][beside_col] != null:
				touching += 1
		if touching > 0:
			guess -= 8
	if rule == "refuse_center" and row == 1 and col == 1 and card_id != "exemption" and card_id != "hold":
		guess -= 8
	if rule == "yield_diagonal":
		var corner = false
		for delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var corner_row = row + delta.x
			var corner_col = col + delta.y
			if corner_row < 0 or corner_col < 0 or corner_row > 2 or corner_col > 2:
				continue
			if state.form[corner_row][corner_col] != null:
				corner = true
		if corner:
			guess += 4
	if rule == "drop_per_empty_row":
		var toll_open = true
		for toll_col in 3:
			if state.form[row][toll_col] != null:
				toll_open = false
		if toll_open:
			guess += 3
	if rule == "ignore_shared_row" and card_id != "exemption":
		var shared = false
		for shared_col in 3:
			if state.form[row][shared_col] != null:
				shared = true
		if shared:
			guess -= 8
	if rule == "refuse_col3" and col == 2 and card_id != "exemption" and card_id != "hold":
		guess -= 8
	if rule == "yield_side":
		var beside = false
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var beside_row = row + delta.x
			var beside_col = col + delta.y
			if beside_row < 0 or beside_col < 0 or beside_row > 2 or beside_col > 2:
				continue
			if state.form[beside_row][beside_col] != null:
				beside = true
		if beside:
			guess += 4
	if rule == "drop_per_empty_column":
		var column_open = true
		for existing_row in 3:
			if state.form[existing_row][col] != null:
				column_open = false
		if column_open:
			guess += 3
	if rule == "double_first":
		var earlier = false
		for earlier_row in range(0, row + 1):
			var end_col = 2
			if earlier_row == row:
				end_col = col - 1
			for earlier_col in range(0, end_col + 1):
				if state.form[earlier_row][earlier_col] != null:
					earlier = true
		if not earlier:
			guess += (2 - row) * 2 + (2 - col)
	if rule == "drop_if_shared_number":
		if _form_has_number(state, _stamp_number(state, card_id, row, col)):
			guess -= 2
	if rule == "yield_frame" and not (row == 1 and col == 1):
		guess += 3
	if rule == "zero_first":
		var head = true
		for head_row in range(0, row + 1):
			var head_end = 2
			if head_row == row:
				head_end = col - 1
			for head_col in range(0, head_end + 1):
				if state.form[head_row][head_col] != null:
					head = false
		if head and not (card_id == "exemption" and row == 0):
			guess = 2 - int(CARD_POWER.get(card_id, 40))
		elif not head:
			guess += 3
	if rule == "double_patience_if_center_filled" and row == 1 and col == 1:
		guess -= 12
	if rule == "yield_corner" and _is_corner(row, col):
		guess += 3
	if rule == "zero_last":
		var later_filled = false
		for later_row in range(row, 3):
			var start_col = 0
			if later_row == row:
				start_col = col + 1
			for later_col in range(start_col, 3):
				if state.form[later_row][later_col] != null:
					later_filled = true
		if later_filled:
			guess += 6
		else:
			guess -= 10
			if card_id == "exemption" and row == 2:
				guess += 12
	if rule == "double_center" and row == 1 and col == 1:
		guess += 4
	if rule == "refuse_stacked_col1" and col == 0 and card_id != "exemption" and card_id != "hold":
		var stacked = false
		for stacked_row in 3:
			if state.form[stacked_row][0] != null:
				stacked = true
		if stacked:
			guess -= 8
	if rule == "drop_if_queue_gap" and _placement_opens_gap(state, row, col):
		guess -= 6
	if rule == "refuse_stacked_bottom" and row == 2 and card_id != "exemption":
		var bottom_stacked = false
		for bottom_col in 3:
			if state.form[2][bottom_col] != null:
				bottom_stacked = true
		if bottom_stacked:
			guess -= 12
	if rule == "double_first_if_followed":
		var followed_earlier = false
		for followed_row in range(0, row + 1):
			var followed_end = 2
			if followed_row == row:
				followed_end = col - 1
			for followed_col in range(0, followed_end + 1):
				if state.form[followed_row][followed_col] != null:
					followed_earlier = true
		if not followed_earlier:
			guess += 5
	if rule == "zero_shared_later":
		var barred_number = _stamp_number(state, card_id, row, col)
		var barred_earlier = false
		for barred_row in range(0, row + 1):
			var barred_end = 2
			if barred_row == row:
				barred_end = col - 1
			for barred_col in range(0, barred_end + 1):
				var barred_stamp = state.form[barred_row][barred_col]
				if barred_stamp == null:
					continue
				if _stamp_number(state, String(barred_stamp["card_id"]), barred_row, barred_col) == barred_number:
					barred_earlier = true
		if barred_earlier:
			guess -= 20
		else:
			guess += 3
	if rule == "yield_empty":
		var occupied = 0
		for occupied_row in 3:
			for occupied_col in 3:
				if state.form[occupied_row][occupied_col] != null:
					occupied += 1
		guess += 8 - occupied
	if rule == "zero_side_later" and card_id != "exemption":
		var side = false
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var side_row = row + delta.x
			var side_col = col + delta.y
			if side_row < 0 or side_col < 0 or side_row > 2 or side_col > 2:
				continue
			if state.form[side_row][side_col] != null:
				side = true
		if side:
			guess -= 10
	if rule == "double_patience_if_last_col3":
		var tail_row = -1
		var tail_col = -1
		for scan_row in range(2, -1, -1):
			for scan_col in range(2, -1, -1):
				if state.form[scan_row][scan_col] != null:
					tail_row = scan_row
					tail_col = scan_col
					break
			if tail_row >= 0:
				break
		var becomes_tail = tail_row < 0 or row > tail_row or (row == tail_row and col > tail_col)
		if becomes_tail and col == 2:
			guess -= 12
		elif becomes_tail and tail_col == 2:
			guess += 6
	if rule == "double_frame_if_center":
		if row == 1 and col == 1:
			guess += 4
		elif state.form[1][1] != null:
			guess += 4
	if rule == "yield_queue_gap" and _placement_opens_gap(state, row, col):
		guess += 4
	if rule == "zero_corner_later":
		var corner_spared = card_id == "exemption" and row == int(Rules.traveler(state)["exemption_row"])
		if not corner_spared:
			var exempt_row = int(Rules.traveler(state)["exemption_row"])
			for scan_col in 3:
				var scan_stamp = state.form[exempt_row][scan_col]
				if scan_stamp != null and String(scan_stamp["card_id"]) == "exemption":
					corner_spared = true
		if not corner_spared:
			var cornered = false
			for delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var corner_row = row + delta.x
				var corner_col = col + delta.y
				if corner_row < 0 or corner_col < 0 or corner_row > 2 or corner_col > 2:
					continue
				if state.form[corner_row][corner_col] == null:
					continue
				if corner_row < row or (corner_row == row and corner_col < col):
					cornered = true
			if cornered:
				guess -= 12
	if rule == "double_patience_if_first_col1":
		var head_row = -1
		var head_col = -1
		for scan_row in 3:
			for scan_col in 3:
				if state.form[scan_row][scan_col] != null:
					head_row = scan_row
					head_col = scan_col
					break
			if head_row >= 0:
				break
		var becomes_head = head_row < 0 or row < head_row or (row == head_row and col < head_col)
		if becomes_head and col == 0:
			guess -= 12
		elif becomes_head and head_col == 0:
			guess += 6
	if rule == "double_full_row":
		var row_filled = 0
		for scan_col in 3:
			if state.form[row][scan_col] != null:
				row_filled += 1
		if row_filled == 2:
			guess += 10
		elif row_filled == 1:
			guess += 4
	if rule == "yield_row_wings" and (col == 0 or col == 2):
		var other_wing = 2 if col == 0 else 0
		if state.form[row][other_wing] != null:
			guess += 6
		else:
			guess += 2
	if rule == "drop_if_exact_three":
		var toll_filled = 0
		for toll_row in 3:
			for toll_col in 3:
				if state.form[toll_row][toll_col] != null:
					toll_filled += 1
		if toll_filled == 2:
			guess -= 6
		elif toll_filled == 3:
			guess += 4
	if rule == "double_lowest_earliest":
		var low_number = _stamp_number(state, card_id, row, col)
		var low_count = 1
		var earlier_lower = false
		var later_lower = false
		for low_row in range(0, row + 1):
			var low_end = 2
			if low_row == row:
				low_end = col - 1
			for low_col in range(0, low_end + 1):
				var low_stamp = state.form[low_row][low_col]
				if low_stamp == null:
					continue
				low_count += 1
				if _stamp_number(state, String(low_stamp["card_id"]), low_row, low_col) <= low_number:
					earlier_lower = true
		for low_row in range(row, 3):
			var low_start = 0
			if low_row == row:
				low_start = col + 1
			for low_col in range(low_start, 3):
				var low_stamp = state.form[low_row][low_col]
				if low_stamp == null:
					continue
				low_count += 1
				if _stamp_number(state, String(low_stamp["card_id"]), low_row, low_col) < low_number:
					later_lower = true
		if low_count >= 2 and not earlier_lower and not later_lower:
			guess += low_number
	if rule == "double_after_gap":
		if row == 0 and col == 0:
			guess += 2
		else:
			var before_row = row
			var before_col = col - 1
			if before_col < 0:
				before_row = row - 1
				before_col = 2
			if state.form[before_row][before_col] == null:
				var earlier_filled = false
				for scan_row in range(0, before_row + 1):
					var scan_end = 2
					if scan_row == before_row:
						scan_end = before_col - 1
					for scan_col in range(0, scan_end + 1):
						if state.form[scan_row][scan_col] != null:
							earlier_filled = true
				if earlier_filled:
					guess += _stamp_number(state, card_id, row, col)
	if rule == "double_highest_earliest":
		var high_number = _stamp_number(state, card_id, row, col)
		var high_count = 1
		var earlier_higher = false
		var later_higher = false
		for high_row in range(0, row + 1):
			var high_end = 2
			if high_row == row:
				high_end = col - 1
			for high_col in range(0, high_end + 1):
				var high_stamp = state.form[high_row][high_col]
				if high_stamp == null:
					continue
				high_count += 1
				if _stamp_number(state, String(high_stamp["card_id"]), high_row, high_col) >= high_number:
					earlier_higher = true
		for high_row in range(row, 3):
			var high_start = 0
			if high_row == row:
				high_start = col + 1
			for high_col in range(high_start, 3):
				var high_stamp = state.form[high_row][high_col]
				if high_stamp == null:
					continue
				high_count += 1
				if _stamp_number(state, String(high_stamp["card_id"]), high_row, high_col) > high_number:
					later_higher = true
		if high_count >= 2 and not earlier_higher and not later_higher:
			guess += high_number
	if rule == "drop_if_exact_four":
		var four_filled = 0
		for four_row in 3:
			for four_col in 3:
				if state.form[four_row][four_col] != null:
					four_filled += 1
		if four_filled == 3:
			guess -= 6
		elif four_filled == 4:
			guess += 4
	if rule == "double_before_gap":
		if row == 2 and col == 2:
			guess -= 1
		else:
			var after_row = row
			var after_col = col + 1
			if after_col > 2:
				after_row = row + 1
				after_col = 0
			if state.form[after_row][after_col] == null:
				var later_filled = false
				for scan_row in range(after_row, 3):
					var scan_start = 0
					if scan_row == after_row:
						scan_start = after_col + 1
					for scan_col in range(scan_start, 3):
						if state.form[scan_row][scan_col] != null:
							later_filled = true
				if later_filled:
					guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_column_pair":
		if row == 0 or row == 2:
			var other_end = 2 if row == 0 else 0
			if state.form[other_end][col] != null and state.form[1][col] == null:
				guess += 6
			elif state.form[1][col] == null:
				guess += 2
		elif row == 1 and (state.form[0][col] != null or state.form[2][col] != null):
			guess -= 4
	if rule == "yield_open_wing":
		if col == 0 or col == 2:
			var other_wing = 2 if col == 0 else 0
			if state.form[row][other_wing] != null and state.form[row][1] == null:
				guess += 6
			elif state.form[row][1] != null:
				guess -= 2
			else:
				guess += 2
		elif state.form[row][0] != null and state.form[row][2] != null:
			guess -= 6
		elif state.form[row][0] != null or state.form[row][2] != null:
			guess -= 2
	if rule == "drop_if_exact_five":
		var five_filled = 0
		for five_row in 3:
			for five_col in 3:
				if state.form[five_row][five_col] != null:
					five_filled += 1
		if five_filled == 4:
			guess -= 6
		elif five_filled == 5:
			guess += 4
	if rule == "double_highest_latest":
		var late_number = _stamp_number(state, card_id, row, col)
		var late_count = 1
		var strictly_higher = false
		var later_tied = false
		for late_row in range(0, row + 1):
			var late_end = 2
			if late_row == row:
				late_end = col - 1
			for late_col in range(0, late_end + 1):
				var late_stamp = state.form[late_row][late_col]
				if late_stamp == null:
					continue
				late_count += 1
				if _stamp_number(state, String(late_stamp["card_id"]), late_row, late_col) > late_number:
					strictly_higher = true
		for late_row in range(row, 3):
			var late_start = 0
			if late_row == row:
				late_start = col + 1
			for late_col in range(late_start, 3):
				var late_stamp = state.form[late_row][late_col]
				if late_stamp == null:
					continue
				late_count += 1
				if _stamp_number(state, String(late_stamp["card_id"]), late_row, late_col) >= late_number:
					later_tied = true
		if late_count >= 2 and not strictly_higher and not later_tied:
			guess += late_number
	if rule == "double_lowest_latest":
		var low_number = _stamp_number(state, card_id, row, col)
		var low_count = 1
		var strictly_lower = false
		var later_tied = false
		for low_row in range(0, row + 1):
			var low_end = 2
			if low_row == row:
				low_end = col - 1
			for low_col in range(0, low_end + 1):
				var low_stamp = state.form[low_row][low_col]
				if low_stamp == null:
					continue
				low_count += 1
				if _stamp_number(state, String(low_stamp["card_id"]), low_row, low_col) < low_number:
					strictly_lower = true
		for low_row in range(row, 3):
			var low_start = 0
			if low_row == row:
				low_start = col + 1
			for low_col in range(low_start, 3):
				var low_stamp = state.form[low_row][low_col]
				if low_stamp == null:
					continue
				low_count += 1
				if _stamp_number(state, String(low_stamp["card_id"]), low_row, low_col) <= low_number:
					later_tied = true
		if low_count >= 2 and not strictly_lower and not later_tied:
			guess += low_number
	if rule == "drop_if_exact_six":
		var six_filled = 0
		for six_row in 3:
			for six_col in 3:
				if state.form[six_row][six_col] != null:
					six_filled += 1
		if six_filled == 5:
			guess -= 6
		elif six_filled == 6:
			guess += 4
	if rule == "double_full_column":
		var column_filled = 0
		for scan_row in 3:
			if state.form[scan_row][col] != null:
				column_filled += 1
		if column_filled == 2:
			guess += 10
		elif column_filled == 1:
			guess += 4
	if rule == "double_side_later":
		var sided = false
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var side_row = row + delta.x
			var side_col = col + delta.y
			if side_row < 0 or side_col < 0 or side_row > 2 or side_col > 2:
				continue
			if state.form[side_row][side_col] == null:
				continue
			if side_row < row or (side_row == row and side_col < col):
				sided = true
		if sided:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_exact_seven":
		var seven_filled = 0
		for seven_row in 3:
			for seven_col in 3:
				if state.form[seven_row][seven_col] != null:
					seven_filled += 1
		if seven_filled == 6:
			guess -= 6
		elif seven_filled == 7:
			guess += 4
	if rule == "double_lone_column":
		var lone_filled = 0
		for lone_row in 3:
			if state.form[lone_row][col] != null:
				lone_filled += 1
		if lone_filled == 0:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
	if rule == "yield_side_pay":
		var side_pay = 0
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var pay_row = row + delta.x
			var pay_col = col + delta.y
			if pay_row < 0 or pay_col < 0 or pay_row > 2 or pay_col > 2:
				continue
			if state.form[pay_row][pay_col] != null:
				side_pay += 1
		if side_pay > 0:
			guess += 3
	if rule == "double_next_filled":
		var filled_next_row = row
		var filled_next_col = col + 1
		if filled_next_col > 2:
			filled_next_row = row + 1
			filled_next_col = 0
		if filled_next_row <= 2 and state.form[filled_next_row][filled_next_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		var filled_prev_row = row
		var filled_prev_col = col - 1
		if filled_prev_col < 0:
			filled_prev_row = row - 1
			filled_prev_col = 2
		if filled_prev_row >= 0 and state.form[filled_prev_row][filled_prev_col] != null:
			guess += 2
	if rule == "drop_if_exact_eight":
		var eight_filled = 0
		for eight_row in 3:
			for eight_col in 3:
				if state.form[eight_row][eight_col] != null:
					eight_filled += 1
		if eight_filled == 7:
			guess -= 6
		elif eight_filled == 8:
			guess += 4
	if rule == "double_prior_filled":
		var prior_row = row
		var prior_col = col - 1
		if prior_col < 0:
			prior_row = row - 1
			prior_col = 2
		if prior_row >= 0 and state.form[prior_row][prior_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		var prior_next_row = row
		var prior_next_col = col + 1
		if prior_next_col > 2:
			prior_next_row = row + 1
			prior_next_col = 0
		if prior_next_row <= 2 and state.form[prior_next_row][prior_next_col] != null:
			guess += 4
	if rule == "yield_corner_pay":
		var corner_pay = 0
		for delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var corner_row = row + delta.x
			var corner_col = col + delta.y
			if corner_row < 0 or corner_col < 0 or corner_row > 2 or corner_col > 2:
				continue
			if state.form[corner_row][corner_col] != null:
				corner_pay += 1
		if corner_pay > 0:
			guess += 8
	if rule == "double_short_row":
		var short_filled = 0
		for short_col in 3:
			if state.form[row][short_col] != null:
				short_filled += 1
		if short_filled == 1:
			guess += _stamp_number(state, card_id, row, col) + 4
		elif short_filled == 2:
			guess -= 8
	if rule == "drop_if_exact_nine":
		var nine_filled = 0
		for nine_row in 3:
			for nine_col in 3:
				if state.form[nine_row][nine_col] != null:
					nine_filled += 1
		if nine_filled == 8:
			guess -= 6
		elif nine_filled == 9:
			guess += 4
	if rule == "double_lone_row":
		var lone_row_filled = 0
		for lone_col in 3:
			if state.form[row][lone_col] != null:
				lone_row_filled += 1
		if lone_row_filled == 0:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
	if rule == "double_short_column":
		var short_col_filled = 0
		for short_row in 3:
			if state.form[short_row][col] != null:
				short_col_filled += 1
		if short_col_filled == 1:
			guess += _stamp_number(state, card_id, row, col) + 4
		elif short_col_filled == 2:
			guess -= 8
	if rule == "double_corner_later":
		var cornered_later = false
		for delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var corner_row = row + delta.x
			var corner_col = col + delta.y
			if corner_row < 0 or corner_col < 0 or corner_row > 2 or corner_col > 2:
				continue
			if state.form[corner_row][corner_col] == null:
				continue
			if corner_row < row or (corner_row == row and corner_col < col):
				cornered_later = true
		if cornered_later:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_diagonal_pair":
		var partner_row = -1
		var partner_col = -1
		if row == 0 and col == 0:
			partner_row = 2
			partner_col = 2
		elif row == 2 and col == 2:
			partner_row = 0
			partner_col = 0
		elif row == 0 and col == 2:
			partner_row = 2
			partner_col = 0
		elif row == 2 and col == 0:
			partner_row = 0
			partner_col = 2
		if partner_row >= 0:
			if state.form[1][1] == null and state.form[partner_row][partner_col] != null:
				guess += 6
			elif state.form[1][1] == null:
				guess += 2
		elif row == 1 and col == 1:
			var main_pair = state.form[0][0] != null and state.form[2][2] != null
			var anti_pair = state.form[0][2] != null and state.form[2][0] != null
			if main_pair or anti_pair:
				guess -= 6
			else:
				guess -= 2
	if rule == "yield_end_match":
		var first_number = -1
		var last_number = -1
		var filled = 0
		var match_head_row = -1
		var match_head_col = -1
		var match_tail_row = -1
		var match_tail_col = -1
		for scan_row in 3:
			for scan_col in 3:
				var scan_stamp = state.form[scan_row][scan_col]
				if scan_stamp == null:
					continue
				var scan_number = _stamp_number(state, String(scan_stamp["card_id"]), scan_row, scan_col)
				if filled == 0:
					first_number = scan_number
					match_head_row = scan_row
					match_head_col = scan_col
				last_number = scan_number
				match_tail_row = scan_row
				match_tail_col = scan_col
				filled += 1
		if filled >= 1:
			var mine = _stamp_number(state, card_id, row, col)
			var becomes_match_head = row < match_head_row or (row == match_head_row and col < match_head_col)
			var becomes_match_tail = row > match_tail_row or (row == match_tail_row and col > match_tail_col)
			var new_first = mine if becomes_match_head else first_number
			var new_last = mine if becomes_match_tail else last_number
			if new_first == new_last:
				guess += 4 + filled
			elif filled >= 2 and first_number == last_number:
				guess -= 6
	if rule == "double_shared_later":
		var shared_number = _stamp_number(state, card_id, row, col)
		var earlier_match = false
		for slip_row in range(0, row + 1):
			var slip_end = 2
			if slip_row == row:
				slip_end = col - 1
			for slip_col in range(0, slip_end + 1):
				var slip_stamp = state.form[slip_row][slip_col]
				if slip_stamp == null:
					continue
				if _stamp_number(state, String(slip_stamp["card_id"]), slip_row, slip_col) == shared_number:
					earlier_match = true
		if earlier_match:
			guess += shared_number
		guess += row
	if rule == "drop_if_odd_count":
		var odd_filled = 0
		for odd_row in 3:
			for odd_col in 3:
				if state.form[odd_row][odd_col] != null:
					odd_filled += 1
		if odd_filled % 2 == 0:
			guess -= 2
		else:
			guess += 2
	if rule == "double_next_empty":
		var blank_next_row = row
		var blank_next_col = col + 1
		if blank_next_col > 2:
			blank_next_row = row + 1
			blank_next_col = 0
		if blank_next_row > 2:
			guess -= 6
		elif state.form[blank_next_row][blank_next_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var blank_prev_row = row
		var blank_prev_col = col - 1
		if blank_prev_col < 0:
			blank_prev_row = row - 1
			blank_prev_col = 2
		if blank_prev_row >= 0 and state.form[blank_prev_row][blank_prev_col] != null:
			var blank_prev = state.form[blank_prev_row][blank_prev_col]
			guess -= _stamp_number(state, String(blank_prev["card_id"]), blank_prev_row, blank_prev_col)
	if rule == "double_corner_cell":
		if (row == 0 or row == 2) and (col == 0 or col == 2):
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 3
	if rule == "yield_middle_pay":
		if row == 1:
			guess += 6
		else:
			guess -= 1
	if rule == "drop_if_even_count":
		var even_filled = 0
		for even_row in 3:
			for even_col in 3:
				if state.form[even_row][even_col] != null:
					even_filled += 1
		if even_filled % 2 == 0:
			guess += 2
		else:
			guess -= 2
	if rule == "double_prior_empty":
		var blank_prior_row = row
		var blank_prior_col = col - 1
		if blank_prior_col < 0:
			blank_prior_row = row - 1
			blank_prior_col = 2
		if blank_prior_row < 0:
			guess -= 6
		elif state.form[blank_prior_row][blank_prior_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var blank_next_row = row
		var blank_next_col = col + 1
		if blank_next_col > 2:
			blank_next_row = row + 1
			blank_next_col = 0
		if blank_next_row <= 2 and state.form[blank_next_row][blank_next_col] != null:
			var blank_next = state.form[blank_next_row][blank_next_col]
			guess -= _stamp_number(state, String(blank_next["card_id"]), blank_next_row, blank_next_col)
	if rule == "double_edge_middle":
		var edge_middle = (row == 1 and col != 1) or (col == 1 and row != 1)
		if edge_middle:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 3
	if rule == "yield_top_pay":
		if row == 0:
			guess += 6
		else:
			guess -= 1
	if rule == "drop_if_square_count":
		var square_filled = 0
		for square_row in 3:
			for square_col in 3:
				if state.form[square_row][square_col] != null:
					square_filled += 1
		var square_next = square_filled + 1
		if square_next == 1 or square_next == 4 or square_next == 9:
			guess -= 2
		elif square_filled == 0 or square_filled == 1 or square_filled == 4 or square_filled == 9:
			guess += 2
	if rule == "double_end_blank":
		var end_prev_row = row
		var end_prev_col = col - 1
		if end_prev_col < 0:
			end_prev_row = row - 1
			end_prev_col = 2
		var end_next_row = row
		var end_next_col = col + 1
		if end_next_col > 2:
			end_next_row = row + 1
			end_next_col = 0
		var end_prev_filled = end_prev_row >= 0 and state.form[end_prev_row][end_prev_col] != null
		var end_next_filled = end_next_row <= 2 and state.form[end_next_row][end_next_col] != null
		if not end_prev_filled and not end_next_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if end_prev_filled:
			var spoil_prev_row = end_prev_row
			var spoil_prev_col = end_prev_col - 1
			if spoil_prev_col < 0:
				spoil_prev_row = end_prev_row - 1
				spoil_prev_col = 2
			var spoil_prev_filled = spoil_prev_row >= 0 and state.form[spoil_prev_row][spoil_prev_col] != null
			if not spoil_prev_filled:
				var spoiled_prev = state.form[end_prev_row][end_prev_col]
				guess -= _stamp_number(state, String(spoiled_prev["card_id"]), end_prev_row, end_prev_col)
		if end_next_filled:
			var spoil_next_row = end_next_row
			var spoil_next_col = end_next_col + 1
			if spoil_next_col > 2:
				spoil_next_row = end_next_row + 1
				spoil_next_col = 0
			var spoil_next_filled = spoil_next_row <= 2 and state.form[spoil_next_row][spoil_next_col] != null
			if not spoil_next_filled:
				var spoiled_next = state.form[end_next_row][end_next_col]
				guess -= _stamp_number(state, String(spoiled_next["card_id"]), end_next_row, end_next_col)
	if rule == "yield_frame_pay":
		if (row == 0 or row == 2) and (col == 0 or col == 2):
			guess += 6
		else:
			guess -= 1
	if rule == "yield_lane_pay":
		if col == 1:
			guess += 6
		else:
			guess -= 1
	if rule == "drop_if_triad_count":
		var triad_filled = 0
		for triad_row in 3:
			for triad_col in 3:
				if state.form[triad_row][triad_col] != null:
					triad_filled += 1
		var triad_next = triad_filled + 1
		if triad_next % 3 == 0:
			guess -= 2
		elif triad_filled % 3 == 0:
			guess += 2
	if rule == "double_skip_blank":
		var skip_back_row = row
		var skip_back_col = col - 2
		if skip_back_col < 0:
			skip_back_row = row - 1
			skip_back_col += 3
		if skip_back_row < 0:
			guess -= 4
		elif state.form[skip_back_row][skip_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var skip_ahead_row = row
		var skip_ahead_col = col + 2
		if skip_ahead_col > 2:
			skip_ahead_row = row + 1
			skip_ahead_col -= 3
		if skip_ahead_row <= 2 and state.form[skip_ahead_row][skip_ahead_col] != null:
			var skip_spoiled = state.form[skip_ahead_row][skip_ahead_col]
			guess -= _stamp_number(state, String(skip_spoiled["card_id"]), skip_ahead_row, skip_ahead_col)
	if rule == "yield_wing_pay":
		if row == 1 and col != 1:
			guess += 6
		else:
			guess -= 1
	if rule == "yield_gutter_pay":
		if col == 0:
			guess += 6
		else:
			guess -= 1
	if rule == "drop_if_high_count":
		var high_filled = 0
		for high_row in 3:
			for high_col in 3:
				if state.form[high_row][high_col] != null:
					high_filled += 1
		var high_next = high_filled + 1
		if high_next >= 7:
			guess -= 6
		elif high_filled >= 7:
			guess += 4
	if rule == "double_skip_fill":
		var fill_back_row = row
		var fill_back_col = col - 2
		if fill_back_col < 0:
			fill_back_row = row - 1
			fill_back_col += 3
		if fill_back_row < 0:
			guess -= 4
		elif state.form[fill_back_row][fill_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var fill_ahead_row = row
		var fill_ahead_col = col + 2
		if fill_ahead_col > 2:
			fill_ahead_row = row + 1
			fill_ahead_col -= 3
		if fill_ahead_row <= 2 and state.form[fill_ahead_row][fill_ahead_col] != null:
			var fill_helped = state.form[fill_ahead_row][fill_ahead_col]
			guess += _stamp_number(state, String(fill_helped["card_id"]), fill_ahead_row, fill_ahead_col)
	if rule == "yield_post_pay":
		if col == 2:
			guess += 6
		else:
			guess -= 1
	if rule == "yield_seam_pay":
		var seam_pay = 0
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var seam_row = row + delta.x
			var seam_col = col + delta.y
			if seam_row < 0 or seam_col < 0 or seam_row > 2 or seam_col > 2:
				continue
			if state.form[seam_row][seam_col] != null:
				seam_pay += 1
		if seam_pay > 0:
			guess += 4
		else:
			guess -= 1
	if rule == "drop_if_low_count":
		var low_filled = 0
		for low_row in 3:
			for low_col in 3:
				if state.form[low_row][low_col] != null:
					low_filled += 1
		var low_next = low_filled + 1
		if low_next <= 2:
			guess -= 4
		elif low_filled <= 2:
			guess += 5
	if rule == "double_skip_gap":
		var gap_ahead_row = row
		var gap_ahead_col = col + 2
		if gap_ahead_col > 2:
			gap_ahead_row = row + 1
			gap_ahead_col -= 3
		if gap_ahead_row > 2:
			guess -= 4
		elif state.form[gap_ahead_row][gap_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var gap_back_row = row
		var gap_back_col = col - 2
		if gap_back_col < 0:
			gap_back_row = row - 1
			gap_back_col += 3
		if gap_back_row >= 0 and state.form[gap_back_row][gap_back_col] != null:
			var gap_spoiled = state.form[gap_back_row][gap_back_col]
			guess -= _stamp_number(state, String(gap_spoiled["card_id"]), gap_back_row, gap_back_col)
	if rule == "yield_crown_pay":
		if row == 0 and col == 1:
			guess += 6
		else:
			guess -= 1
	if rule == "drop_if_cube_count":
		var cube_filled = 0
		for cube_row in 3:
			for cube_col in 3:
				if state.form[cube_row][cube_col] != null:
					cube_filled += 1
		var cube_next = cube_filled + 1
		if cube_next == 1 or cube_next == 8:
			guess -= 4
		elif cube_filled == 1 or cube_filled == 8:
			guess += 5
	if rule == "drop_if_short_count":
		var short_filled = 0
		for short_row in 3:
			for short_col in 3:
				if state.form[short_row][short_col] != null:
					short_filled += 1
		var short_next = short_filled + 1
		if short_next == 1 or short_next == 2:
			guess -= 4
		elif short_filled == 1 or short_filled == 2:
			guess += 5
	if rule == "double_far_blank":
		var far_ahead_row = row
		var far_ahead_col = col + 3
		if far_ahead_col > 2:
			far_ahead_row = row + 1
			far_ahead_col -= 3
		if far_ahead_row > 2:
			guess -= 4
		elif state.form[far_ahead_row][far_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var far_back_row = row
		var far_back_col = col - 3
		if far_back_col < 0:
			far_back_row = row - 1
			far_back_col += 3
		if far_back_row >= 0 and state.form[far_back_row][far_back_col] != null:
			var far_spoiled = state.form[far_back_row][far_back_col]
			guess -= _stamp_number(state, String(far_spoiled["card_id"]), far_back_row, far_back_col)
	if rule == "yield_heart_pay":
		if row == 1 and col == 1:
			guess += 6
		else:
			guess -= 1
	if rule == "yield_void_pay":
		var void_neighbors = 0
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var void_row = row + delta.x
			var void_col = col + delta.y
			if void_row < 0 or void_col < 0 or void_row > 2 or void_col > 2:
				continue
			if state.form[void_row][void_col] == null:
				continue
			void_neighbors += 1
			var neighbor_sides = 0
			for neighbor_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var neighbor_row = void_row + neighbor_delta.x
				var neighbor_col = void_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_sides += 1
			if neighbor_sides == 0:
				guess -= 2
		if void_neighbors == 0:
			guess += 4
		else:
			guess -= 1
	if rule == "drop_if_composite_count":
		var composite_filled = 0
		for composite_row in 3:
			for composite_col in 3:
				if state.form[composite_row][composite_col] != null:
					composite_filled += 1
		var composite_next = composite_filled + 1
		if composite_next == 4 or composite_next == 6 or composite_next == 8 or composite_next == 9:
			guess -= 4
		elif composite_filled == 4 or composite_filled == 6 or composite_filled == 8 or composite_filled == 9:
			guess += 5
	if rule == "double_far_fill":
		var fill_ahead_row = row
		var fill_ahead_col = col + 3
		if fill_ahead_col > 2:
			fill_ahead_row = row + 1
			fill_ahead_col -= 3
		if fill_ahead_row > 2:
			guess -= 4
		elif state.form[fill_ahead_row][fill_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var fill_back_row = row
		var fill_back_col = col - 3
		if fill_back_col < 0:
			fill_back_row = row - 1
			fill_back_col += 3
		if fill_back_row >= 0 and state.form[fill_back_row][fill_back_col] != null:
			var fill_helped = state.form[fill_back_row][fill_back_col]
			guess += _stamp_number(state, String(fill_helped["card_id"]), fill_back_row, fill_back_col)
	if rule == "yield_open_pay":
		var open_touches = 0
		for open_delta in [Vector2i(-1, -1), Vector2i(-1, 0), Vector2i(-1, 1), Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1)]:
			var open_row = row + open_delta.x
			var open_col = col + open_delta.y
			if open_row < 0 or open_col < 0 or open_row > 2 or open_col > 2:
				continue
			if state.form[open_row][open_col] == null:
				continue
			open_touches += 1
			var neighbor_touches = 0
			for neighbor_delta in [Vector2i(-1, -1), Vector2i(-1, 0), Vector2i(-1, 1), Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1)]:
				var neighbor_row = open_row + neighbor_delta.x
				var neighbor_col = open_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_touches += 1
			if neighbor_touches == 0:
				guess -= 2
		if open_touches == 0:
			guess += 4
		else:
			guess -= 1
	if rule == "double_long_blank":
		var long_ahead_row = row
		var long_ahead_col = col + 4
		while long_ahead_col > 2:
			long_ahead_row += 1
			long_ahead_col -= 3
		if long_ahead_row > 2:
			guess -= 4
		elif state.form[long_ahead_row][long_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var long_back_row = row
		var long_back_col = col - 4
		while long_back_col < 0:
			long_back_row -= 1
			long_back_col += 3
		if long_back_row >= 0 and state.form[long_back_row][long_back_col] != null:
			var long_spoiled = state.form[long_back_row][long_back_col]
			guess -= _stamp_number(state, String(long_spoiled["card_id"]), long_back_row, long_back_col)
	if rule == "drop_if_power_count":
		var power_filled = 0
		for power_row in 3:
			for power_col in 3:
				if state.form[power_row][power_col] != null:
					power_filled += 1
		var power_next = power_filled + 1
		if power_next == 1 or power_next == 2 or power_next == 4 or power_next == 8:
			guess -= 4
		elif power_filled == 1 or power_filled == 2 or power_filled == 4 or power_filled == 8:
			guess += 5
	if rule == "double_farther_blank":
		var farther_ahead_row = row
		var farther_ahead_col = col + 5
		while farther_ahead_col > 2:
			farther_ahead_row += 1
			farther_ahead_col -= 3
		if farther_ahead_row > 2:
			guess -= 4
		elif state.form[farther_ahead_row][farther_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var farther_back_row = row
		var farther_back_col = col - 5
		while farther_back_col < 0:
			farther_back_row -= 1
			farther_back_col += 3
		if farther_back_row >= 0 and state.form[farther_back_row][farther_back_col] != null:
			var farther_spoiled = state.form[farther_back_row][farther_back_col]
			guess -= _stamp_number(state, String(farther_spoiled["card_id"]), farther_back_row, farther_back_col)
	if rule == "yield_rim_pay":
		var rim = (row == 1 and col != 1) or (col == 1 and row != 1)
		if rim:
			guess += 6
		else:
			guess -= 1
	if rule == "double_long_fill":
		var fill_ahead_row = row
		var fill_ahead_col = col + 4
		while fill_ahead_col > 2:
			fill_ahead_row += 1
			fill_ahead_col -= 3
		if fill_ahead_row > 2:
			guess -= 4
		elif state.form[fill_ahead_row][fill_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var fill_back_row = row
		var fill_back_col = col - 4
		while fill_back_col < 0:
			fill_back_row -= 1
			fill_back_col += 3
		if fill_back_row >= 0 and state.form[fill_back_row][fill_back_col] != null:
			var fill_helped = state.form[fill_back_row][fill_back_col]
			guess += _stamp_number(state, String(fill_helped["card_id"]), fill_back_row, fill_back_col)
	if rule == "drop_if_mid_count":
		var mid_filled = 0
		for mid_row in 3:
			for mid_col in 3:
				if state.form[mid_row][mid_col] != null:
					mid_filled += 1
		var mid_next = mid_filled + 1
		if mid_next == 3 or mid_next == 4 or mid_next == 5 or mid_next == 6:
			guess -= 4
		elif mid_filled == 3 or mid_filled == 4 or mid_filled == 5 or mid_filled == 6:
			guess += 5
	if rule == "double_farther_fill":
		var farther_ahead_row = row
		var farther_ahead_col = col + 5
		while farther_ahead_col > 2:
			farther_ahead_row += 1
			farther_ahead_col -= 3
		if farther_ahead_row > 2:
			guess -= 4
		elif state.form[farther_ahead_row][farther_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var farther_back_row = row
		var farther_back_col = col - 5
		while farther_back_col < 0:
			farther_back_row -= 1
			farther_back_col += 3
		if farther_back_row >= 0 and state.form[farther_back_row][farther_back_col] != null:
			var farther_helped = state.form[farther_back_row][farther_back_col]
			guess += _stamp_number(state, String(farther_helped["card_id"]), farther_back_row, farther_back_col)
	if rule == "yield_mitre_pay":
		var mitre_corners = 0
		var mitre_sides = 0
		for mitre_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var mitre_row = row + mitre_delta.x
			var mitre_col = col + mitre_delta.y
			if mitre_row < 0 or mitre_col < 0 or mitre_row > 2 or mitre_col > 2:
				continue
			if state.form[mitre_row][mitre_col] != null:
				mitre_corners += 1
		for mitre_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var mitre_row = row + mitre_delta.x
			var mitre_col = col + mitre_delta.y
			if mitre_row < 0 or mitre_col < 0 or mitre_row > 2 or mitre_col > 2:
				continue
			if state.form[mitre_row][mitre_col] != null:
				mitre_sides += 1
		if mitre_corners > 0 and mitre_sides == 0:
			guess += 4
		else:
			guess -= 1
		for mitre_delta in [Vector2i(-1, -1), Vector2i(-1, 0), Vector2i(-1, 1), Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1)]:
			var near_row = row + mitre_delta.x
			var near_col = col + mitre_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var was_corner = 0
			var was_side = 0
			var now_corner = 0
			var now_side = 0
			for corner_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var look_row = near_row + corner_delta.x
				var look_col = near_col + corner_delta.y
				if look_row < 0 or look_col < 0 or look_row > 2 or look_col > 2:
					continue
				if state.form[look_row][look_col] != null or (look_row == row and look_col == col):
					now_corner += 1
					if not (look_row == row and look_col == col):
						was_corner += 1
			for side_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var look_row = near_row + side_delta.x
				var look_col = near_col + side_delta.y
				if look_row < 0 or look_col < 0 or look_row > 2 or look_col > 2:
					continue
				if state.form[look_row][look_col] != null or (look_row == row and look_col == col):
					now_side += 1
					if not (look_row == row and look_col == col):
						was_side += 1
			var was_mitre = was_corner > 0 and was_side == 0
			var now_mitre = now_corner > 0 and now_side == 0
			if was_mitre and not now_mitre:
				guess -= 2
			elif now_mitre and not was_mitre:
				guess += 2
	if rule == "double_long_back":
		var back_row = row
		var back_col = col - 4
		while back_col < 0:
			back_row -= 1
			back_col += 3
		if back_row < 0:
			guess -= 4
		elif state.form[back_row][back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var ahead_row = row
		var ahead_col = col + 4
		while ahead_col > 2:
			ahead_row += 1
			ahead_col -= 3
		if ahead_row <= 2 and state.form[ahead_row][ahead_col] != null:
			var back_helped = state.form[ahead_row][ahead_col]
			guess += _stamp_number(state, String(back_helped["card_id"]), ahead_row, ahead_col)
	if rule == "drop_if_outer_count":
		var outer_filled = 0
		for outer_row in 3:
			for outer_col in 3:
				if state.form[outer_row][outer_col] != null:
					outer_filled += 1
		var outer_next = outer_filled + 1
		if outer_next == 9:
			guess -= 4
		elif outer_filled == 0:
			guess += 5
	if rule == "double_near_blank":
		var near_back_row = row
		var near_back_col = col - 3
		while near_back_col < 0:
			near_back_row -= 1
			near_back_col += 3
		if near_back_row < 0:
			guess -= 4
		elif state.form[near_back_row][near_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var near_ahead_row = row
		var near_ahead_col = col + 3
		while near_ahead_col > 2:
			near_ahead_row += 1
			near_ahead_col -= 3
		if near_ahead_row <= 2 and state.form[near_ahead_row][near_ahead_col] != null:
			var near_spoiled = state.form[near_ahead_row][near_ahead_col]
			guess -= _stamp_number(state, String(near_spoiled["card_id"]), near_ahead_row, near_ahead_col)
	if rule == "yield_brace_pay":
		var brace_sides = 0
		var brace_corners = 0
		for brace_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var brace_row = row + brace_delta.x
			var brace_col = col + brace_delta.y
			if brace_row < 0 or brace_col < 0 or brace_row > 2 or brace_col > 2:
				continue
			if state.form[brace_row][brace_col] != null:
				brace_sides += 1
		for brace_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var brace_row = row + brace_delta.x
			var brace_col = col + brace_delta.y
			if brace_row < 0 or brace_col < 0 or brace_row > 2 or brace_col > 2:
				continue
			if state.form[brace_row][brace_col] != null:
				brace_corners += 1
		if brace_sides > 0 and brace_corners > 0:
			guess += 4
		else:
			guess -= 1
		for brace_delta in [Vector2i(-1, -1), Vector2i(-1, 0), Vector2i(-1, 1), Vector2i(0, -1), Vector2i(0, 1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1)]:
			var near_row = row + brace_delta.x
			var near_col = col + brace_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var was_corner = 0
			var was_side = 0
			var now_corner = 0
			var now_side = 0
			for corner_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var look_row = near_row + corner_delta.x
				var look_col = near_col + corner_delta.y
				if look_row < 0 or look_col < 0 or look_row > 2 or look_col > 2:
					continue
				if state.form[look_row][look_col] != null or (look_row == row and look_col == col):
					now_corner += 1
					if not (look_row == row and look_col == col):
						was_corner += 1
			for side_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var look_row = near_row + side_delta.x
				var look_col = near_col + side_delta.y
				if look_row < 0 or look_col < 0 or look_row > 2 or look_col > 2:
					continue
				if state.form[look_row][look_col] != null or (look_row == row and look_col == col):
					now_side += 1
					if not (look_row == row and look_col == col):
						was_side += 1
			var was_brace = was_side > 0 and was_corner > 0
			var now_brace = now_side > 0 and now_corner > 0
			if now_brace and not was_brace:
				guess += 2
	if rule == "double_farther_back":
		var farther_back_row = row
		var farther_back_col = col - 5
		while farther_back_col < 0:
			farther_back_row -= 1
			farther_back_col += 3
		if farther_back_row < 0:
			guess -= 4
		elif state.form[farther_back_row][farther_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var farther_ahead_row = row
		var farther_ahead_col = col + 5
		while farther_ahead_col > 2:
			farther_ahead_row += 1
			farther_ahead_col -= 3
		if farther_ahead_row <= 2 and state.form[farther_ahead_row][farther_ahead_col] != null:
			var farther_helped = state.form[farther_ahead_row][farther_ahead_col]
			guess += _stamp_number(state, String(farther_helped["card_id"]), farther_ahead_row, farther_ahead_col)
	if rule == "drop_if_span_count":
		var span_filled = 0
		for span_row in 3:
			for span_col in 3:
				if state.form[span_row][span_col] != null:
					span_filled += 1
		var span_next = span_filled + 1
		if span_next == 5 or span_next == 6:
			guess -= 4
		elif span_filled == 5 or span_filled == 6:
			guess += 5
	if rule == "double_near_fill":
		var near_back_row = row
		var near_back_col = col - 3
		while near_back_col < 0:
			near_back_row -= 1
			near_back_col += 3
		if near_back_row < 0:
			guess -= 4
		elif state.form[near_back_row][near_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var near_ahead_row = row
		var near_ahead_col = col + 3
		while near_ahead_col > 2:
			near_ahead_row += 1
			near_ahead_col -= 3
		if near_ahead_row <= 2 and state.form[near_ahead_row][near_ahead_col] != null:
			var near_helped = state.form[near_ahead_row][near_ahead_col]
			guess += _stamp_number(state, String(near_helped["card_id"]), near_ahead_row, near_ahead_col)
	if rule == "yield_twin_pay":
		var twin_sides = 0
		for twin_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var twin_row = row + twin_delta.x
			var twin_col = col + twin_delta.y
			if twin_row < 0 or twin_col < 0 or twin_row > 2 or twin_col > 2:
				continue
			if state.form[twin_row][twin_col] != null:
				twin_sides += 1
		if twin_sides >= 2:
			guess += 4
		elif twin_sides == 1:
			guess += 1
		else:
			guess -= 1
		for twin_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var near_row = row + twin_delta.x
			var near_col = col + twin_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var neighbor_sides = 0
			for neighbor_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var neighbor_row = near_row + neighbor_delta.x
				var neighbor_col = near_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_sides += 1
			if neighbor_sides == 1:
				guess += 2
	if rule == "double_farther_gap":
		var gap_back_row = row
		var gap_back_col = col - 5
		while gap_back_col < 0:
			gap_back_row -= 1
			gap_back_col += 3
		if gap_back_row < 0:
			guess -= 4
		elif state.form[gap_back_row][gap_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var gap_ahead_row = row
		var gap_ahead_col = col + 5
		while gap_ahead_col > 2:
			gap_ahead_row += 1
			gap_ahead_col -= 3
		if gap_ahead_row <= 2 and state.form[gap_ahead_row][gap_ahead_col] != null:
			var gap_spoiled = state.form[gap_ahead_row][gap_ahead_col]
			guess -= _stamp_number(state, String(gap_spoiled["card_id"]), gap_ahead_row, gap_ahead_col)
	if rule == "drop_if_band_count":
		var band_filled = 0
		for band_row in 3:
			for band_col in 3:
				if state.form[band_row][band_col] != null:
					band_filled += 1
		var band_next = band_filled + 1
		if band_next == 4 or band_next == 5:
			guess -= 4
		elif band_filled == 4 or band_filled == 5:
			guess += 5
	if rule == "double_step_fill":
		var step_ahead_row = row
		var step_ahead_col = col + 2
		if step_ahead_col > 2:
			step_ahead_row += 1
			step_ahead_col -= 3
		if step_ahead_row > 2:
			guess -= 4
		elif state.form[step_ahead_row][step_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var step_back_row = row
		var step_back_col = col - 2
		if step_back_col < 0:
			step_back_row -= 1
			step_back_col += 3
		if step_back_row >= 0 and state.form[step_back_row][step_back_col] != null:
			var step_helped = state.form[step_back_row][step_back_col]
			guess += _stamp_number(state, String(step_helped["card_id"]), step_back_row, step_back_col)
	if rule == "yield_trio_pay":
		var trio_sides = 0
		for trio_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var trio_row = row + trio_delta.x
			var trio_col = col + trio_delta.y
			if trio_row < 0 or trio_col < 0 or trio_row > 2 or trio_col > 2:
				continue
			if state.form[trio_row][trio_col] != null:
				trio_sides += 1
		if trio_sides == 3:
			guess += 4
		else:
			guess -= 1
		for trio_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var near_row = row + trio_delta.x
			var near_col = col + trio_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var neighbor_sides = 0
			for neighbor_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var neighbor_row = near_row + neighbor_delta.x
				var neighbor_col = near_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_sides += 1
			if neighbor_sides == 2:
				guess += 2
	if rule == "double_long_gap":
		var long_back_row = row
		var long_back_col = col - 4
		while long_back_col < 0:
			long_back_row -= 1
			long_back_col += 3
		if long_back_row < 0:
			guess -= 4
		elif state.form[long_back_row][long_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var long_ahead_row = row
		var long_ahead_col = col + 4
		while long_ahead_col > 2:
			long_ahead_row += 1
			long_ahead_col -= 3
		if long_ahead_row <= 2 and state.form[long_ahead_row][long_ahead_col] != null:
			var long_spoiled = state.form[long_ahead_row][long_ahead_col]
			guess -= _stamp_number(state, String(long_spoiled["card_id"]), long_ahead_row, long_ahead_col)
	if rule == "drop_if_crest_count":
		var crest_filled = 0
		for crest_row in 3:
			for crest_col in 3:
				if state.form[crest_row][crest_col] != null:
					crest_filled += 1
		var crest_next = crest_filled + 1
		if crest_next == 6 or crest_next == 7:
			guess -= 4
		elif crest_filled == 6 or crest_filled == 7:
			guess += 5
	if rule == "double_leap_fill":
		var leap_ahead_row = row
		var leap_ahead_col = col + 6
		while leap_ahead_col > 2:
			leap_ahead_row += 1
			leap_ahead_col -= 3
		if leap_ahead_row > 2:
			guess -= 4
		elif state.form[leap_ahead_row][leap_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var leap_back_row = row
		var leap_back_col = col - 6
		while leap_back_col < 0:
			leap_back_row -= 1
			leap_back_col += 3
		if leap_back_row >= 0 and state.form[leap_back_row][leap_back_col] != null:
			var leap_helped = state.form[leap_back_row][leap_back_col]
			guess += _stamp_number(state, String(leap_helped["card_id"]), leap_back_row, leap_back_col)
	if rule == "yield_quad_pay":
		var quad_sides = 0
		for quad_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var quad_row = row + quad_delta.x
			var quad_col = col + quad_delta.y
			if quad_row < 0 or quad_col < 0 or quad_row > 2 or quad_col > 2:
				continue
			if state.form[quad_row][quad_col] != null:
				quad_sides += 1
		if quad_sides == 4:
			guess += 4
		else:
			guess -= 1
		for quad_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var near_row = row + quad_delta.x
			var near_col = col + quad_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var neighbor_sides = 0
			for neighbor_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var neighbor_row = near_row + neighbor_delta.x
				var neighbor_col = near_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_sides += 1
			if neighbor_sides == 3:
				guess += 2
	if rule == "double_deep_gap":
		var deep_back_row = row
		var deep_back_col = col - 6
		while deep_back_col < 0:
			deep_back_row -= 1
			deep_back_col += 3
		if deep_back_row < 0:
			guess -= 4
		elif state.form[deep_back_row][deep_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var deep_ahead_row = row
		var deep_ahead_col = col + 6
		while deep_ahead_col > 2:
			deep_ahead_row += 1
			deep_ahead_col -= 3
		if deep_ahead_row <= 2 and state.form[deep_ahead_row][deep_ahead_col] != null:
			var deep_spoiled = state.form[deep_ahead_row][deep_ahead_col]
			guess -= _stamp_number(state, String(deep_spoiled["card_id"]), deep_ahead_row, deep_ahead_col)
	if rule == "drop_if_peak_count":
		var peak_filled = 0
		for peak_row in 3:
			for peak_col in 3:
				if state.form[peak_row][peak_col] != null:
					peak_filled += 1
		var peak_next = peak_filled + 1
		if peak_next == 8 or peak_next == 9:
			guess -= 4
		elif peak_filled == 8 or peak_filled == 9:
			guess += 5
	if rule == "double_pitch_fill":
		var pitch_ahead_row = row
		var pitch_ahead_col = col + 7
		while pitch_ahead_col > 2:
			pitch_ahead_row += 1
			pitch_ahead_col -= 3
		if pitch_ahead_row > 2:
			guess -= 4
		elif state.form[pitch_ahead_row][pitch_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pitch_back_row = row
		var pitch_back_col = col - 7
		while pitch_back_col < 0:
			pitch_back_row -= 1
			pitch_back_col += 3
		if pitch_back_row >= 0 and state.form[pitch_back_row][pitch_back_col] != null:
			var pitch_helped = state.form[pitch_back_row][pitch_back_col]
			guess += _stamp_number(state, String(pitch_helped["card_id"]), pitch_back_row, pitch_back_col)
	if rule == "yield_single_pay":
		var single_sides = 0
		for single_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var single_row = row + single_delta.x
			var single_col = col + single_delta.y
			if single_row < 0 or single_col < 0 or single_row > 2 or single_col > 2:
				continue
			if state.form[single_row][single_col] != null:
				single_sides += 1
		if single_sides == 1:
			guess += 4
		else:
			guess -= 1
		for single_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var near_row = row + single_delta.x
			var near_col = col + single_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var neighbor_sides = 0
			for neighbor_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var neighbor_row = near_row + neighbor_delta.x
				var neighbor_col = near_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_sides += 1
			if neighbor_sides == 0:
				guess += 2
			elif neighbor_sides >= 1:
				guess -= 2
	if rule == "double_pitch_gap":
		var gap_back_row = row
		var gap_back_col = col - 7
		while gap_back_col < 0:
			gap_back_row -= 1
			gap_back_col += 3
		if gap_back_row < 0:
			guess -= 4
		elif state.form[gap_back_row][gap_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var gap_ahead_row = row
		var gap_ahead_col = col + 7
		while gap_ahead_col > 2:
			gap_ahead_row += 1
			gap_ahead_col -= 3
		if gap_ahead_row <= 2 and state.form[gap_ahead_row][gap_ahead_col] != null:
			var gap_spoiled = state.form[gap_ahead_row][gap_ahead_col]
			guess -= _stamp_number(state, String(gap_spoiled["card_id"]), gap_ahead_row, gap_ahead_col)
	if rule == "drop_if_sill_count":
		var sill_filled = 0
		for sill_row in 3:
			for sill_col in 3:
				if state.form[sill_row][sill_col] != null:
					sill_filled += 1
		var sill_next = sill_filled + 1
		if sill_next == 0 or sill_next == 1:
			guess -= 4
		elif sill_filled == 0 or sill_filled == 1:
			guess += 5
	if rule == "double_reach_fill":
		var reach_ahead_row = row
		var reach_ahead_col = col + 8
		while reach_ahead_col > 2:
			reach_ahead_row += 1
			reach_ahead_col -= 3
		if reach_ahead_row > 2:
			guess -= 4
		elif state.form[reach_ahead_row][reach_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var reach_back_row = row
		var reach_back_col = col - 8
		while reach_back_col < 0:
			reach_back_row -= 1
			reach_back_col += 3
		if reach_back_row >= 0 and state.form[reach_back_row][reach_back_col] != null:
			var reach_helped = state.form[reach_back_row][reach_back_col]
			guess += _stamp_number(state, String(reach_helped["card_id"]), reach_back_row, reach_back_col)
	if rule == "yield_pair_pay":
		var pair_sides = 0
		for pair_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var pair_row = row + pair_delta.x
			var pair_col = col + pair_delta.y
			if pair_row < 0 or pair_col < 0 or pair_row > 2 or pair_col > 2:
				continue
			if state.form[pair_row][pair_col] != null:
				pair_sides += 1
		if pair_sides == 2:
			guess += 4
		else:
			guess -= 1
		for pair_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var near_row = row + pair_delta.x
			var near_col = col + pair_delta.y
			if near_row < 0 or near_col < 0 or near_row > 2 or near_col > 2:
				continue
			if state.form[near_row][near_col] == null:
				continue
			var neighbor_sides = 0
			for neighbor_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var neighbor_row = near_row + neighbor_delta.x
				var neighbor_col = near_col + neighbor_delta.y
				if neighbor_row < 0 or neighbor_col < 0 or neighbor_row > 2 or neighbor_col > 2:
					continue
				if neighbor_row == row and neighbor_col == col:
					continue
				if state.form[neighbor_row][neighbor_col] != null:
					neighbor_sides += 1
			if neighbor_sides == 1:
				guess += 2
			elif neighbor_sides == 2:
				guess -= 2
	if rule == "double_reach_gap":
		var reach_gap_back_row = row
		var reach_gap_back_col = col - 8
		while reach_gap_back_col < 0:
			reach_gap_back_row -= 1
			reach_gap_back_col += 3
		if reach_gap_back_row < 0:
			guess -= 4
		elif state.form[reach_gap_back_row][reach_gap_back_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var reach_gap_ahead_row = row
		var reach_gap_ahead_col = col + 8
		while reach_gap_ahead_col > 2:
			reach_gap_ahead_row += 1
			reach_gap_ahead_col -= 3
		if reach_gap_ahead_row <= 2 and state.form[reach_gap_ahead_row][reach_gap_ahead_col] != null:
			var reach_spoiled = state.form[reach_gap_ahead_row][reach_gap_ahead_col]
			guess -= _stamp_number(state, String(reach_spoiled["card_id"]), reach_gap_ahead_row, reach_gap_ahead_col)
	if rule == "drop_if_ridge_count":
		var ridge_filled = 0
		for ridge_row in 3:
			for ridge_col in 3:
				if state.form[ridge_row][ridge_col] != null:
					ridge_filled += 1
		var ridge_next = ridge_filled + 1
		if ridge_next == 2 or ridge_next == 3:
			guess -= 4
		elif ridge_filled == 2 or ridge_filled == 3:
			guess += 5
	if rule == "double_leap_blank":
		var leap_blank_ahead_row = row
		var leap_blank_ahead_col = col + 6
		while leap_blank_ahead_col > 2:
			leap_blank_ahead_row += 1
			leap_blank_ahead_col -= 3
		if leap_blank_ahead_row > 2:
			guess -= 4
		elif state.form[leap_blank_ahead_row][leap_blank_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var leap_blank_back_row = row
		var leap_blank_back_col = col - 6
		while leap_blank_back_col < 0:
			leap_blank_back_row -= 1
			leap_blank_back_col += 3
		if leap_blank_back_row >= 0 and state.form[leap_blank_back_row][leap_blank_back_col] != null:
			var leap_spoiled = state.form[leap_blank_back_row][leap_blank_back_col]
			guess -= _stamp_number(state, String(leap_spoiled["card_id"]), leap_blank_back_row, leap_blank_back_col)
	if rule == "yield_slant_pay":
		var slant_corners = 0
		for slant_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var slant_row = row + slant_delta.x
			var slant_col = col + slant_delta.y
			if slant_row < 0 or slant_col < 0 or slant_row > 2 or slant_col > 2:
				continue
			if state.form[slant_row][slant_col] != null:
				slant_corners += 1
		if slant_corners == 1:
			guess += 4
		else:
			guess -= 1
		for slant_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var slant_near_row = row + slant_delta.x
			var slant_near_col = col + slant_delta.y
			if slant_near_row < 0 or slant_near_col < 0 or slant_near_row > 2 or slant_near_col > 2:
				continue
			if state.form[slant_near_row][slant_near_col] == null:
				continue
			var other_corners = 0
			for other_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var other_row = slant_near_row + other_delta.x
				var other_col = slant_near_col + other_delta.y
				if other_row < 0 or other_col < 0 or other_row > 2 or other_col > 2:
					continue
				if other_row == row and other_col == col:
					continue
				if state.form[other_row][other_col] != null:
					other_corners += 1
			if other_corners == 0:
				guess += 2
			elif other_corners == 1:
				guess -= 2
	if rule == "double_deep_back":
		var deep_back_row = row
		var deep_back_col = col - 6
		while deep_back_col < 0:
			deep_back_row -= 1
			deep_back_col += 3
		if deep_back_row < 0:
			guess -= 4
		elif state.form[deep_back_row][deep_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var deep_ahead_row = row
		var deep_ahead_col = col + 6
		while deep_ahead_col > 2:
			deep_ahead_row += 1
			deep_ahead_col -= 3
		if deep_ahead_row <= 2 and state.form[deep_ahead_row][deep_ahead_col] != null:
			var deep_helped = state.form[deep_ahead_row][deep_ahead_col]
			guess += _stamp_number(state, String(deep_helped["card_id"]), deep_ahead_row, deep_ahead_col)
	if rule == "drop_if_ledge_count":
		var ledge_filled = 0
		for ledge_row in 3:
			for ledge_col in 3:
				if state.form[ledge_row][ledge_col] != null:
					ledge_filled += 1
		var ledge_next = ledge_filled + 1
		if ledge_next == 3 or ledge_next == 4:
			guess -= 4
		elif ledge_filled == 3 or ledge_filled == 4:
			guess += 5
	if rule == "double_pitch_blank":
		var pitch_blank_ahead_row = row
		var pitch_blank_ahead_col = col + 7
		while pitch_blank_ahead_col > 2:
			pitch_blank_ahead_row += 1
			pitch_blank_ahead_col -= 3
		if pitch_blank_ahead_row > 2:
			guess -= 4
		elif state.form[pitch_blank_ahead_row][pitch_blank_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pitch_blank_back_row = row
		var pitch_blank_back_col = col - 7
		while pitch_blank_back_col < 0:
			pitch_blank_back_row -= 1
			pitch_blank_back_col += 3
		if pitch_blank_back_row >= 0 and state.form[pitch_blank_back_row][pitch_blank_back_col] != null:
			var pitch_spoiled = state.form[pitch_blank_back_row][pitch_blank_back_col]
			guess -= _stamp_number(state, String(pitch_spoiled["card_id"]), pitch_blank_back_row, pitch_blank_back_col)
	if rule == "yield_wedge_pay":
		var wedge_corners = 0
		for wedge_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var wedge_row = row + wedge_delta.x
			var wedge_col = col + wedge_delta.y
			if wedge_row < 0 or wedge_col < 0 or wedge_row > 2 or wedge_col > 2:
				continue
			if state.form[wedge_row][wedge_col] != null:
				wedge_corners += 1
		if wedge_corners == 2:
			guess += 4
		else:
			guess -= 1
		for wedge_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var wedge_near_row = row + wedge_delta.x
			var wedge_near_col = col + wedge_delta.y
			if wedge_near_row < 0 or wedge_near_col < 0 or wedge_near_row > 2 or wedge_near_col > 2:
				continue
			if state.form[wedge_near_row][wedge_near_col] == null:
				continue
			var wedge_other = 0
			for wedge_other_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var wedge_other_row = wedge_near_row + wedge_other_delta.x
				var wedge_other_col = wedge_near_col + wedge_other_delta.y
				if wedge_other_row < 0 or wedge_other_col < 0 or wedge_other_row > 2 or wedge_other_col > 2:
					continue
				if wedge_other_row == row and wedge_other_col == col:
					continue
				if state.form[wedge_other_row][wedge_other_col] != null:
					wedge_other += 1
			if wedge_other == 1:
				guess += 2
			elif wedge_other == 2:
				guess -= 2
	if rule == "double_pitch_back":
		var pitch_back_row = row
		var pitch_back_col = col - 7
		while pitch_back_col < 0:
			pitch_back_row -= 1
			pitch_back_col += 3
		if pitch_back_row < 0:
			guess -= 4
		elif state.form[pitch_back_row][pitch_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pitch_ahead_row = row
		var pitch_ahead_col = col + 7
		while pitch_ahead_col > 2:
			pitch_ahead_row += 1
			pitch_ahead_col -= 3
		if pitch_ahead_row <= 2 and state.form[pitch_ahead_row][pitch_ahead_col] != null:
			var pitch_helped = state.form[pitch_ahead_row][pitch_ahead_col]
			guess += _stamp_number(state, String(pitch_helped["card_id"]), pitch_ahead_row, pitch_ahead_col)
	if rule == "drop_if_brow_count":
		var brow_filled = 0
		for brow_row in 3:
			for brow_col in 3:
				if state.form[brow_row][brow_col] != null:
					brow_filled += 1
		var brow_next = brow_filled + 1
		if brow_next == 7 or brow_next == 8:
			guess -= 4
		elif brow_filled == 7 or brow_filled == 8:
			guess += 5
	if rule == "double_reach_blank":
		var reach_blank_ahead_row = row
		var reach_blank_ahead_col = col + 8
		while reach_blank_ahead_col > 2:
			reach_blank_ahead_row += 1
			reach_blank_ahead_col -= 3
		if reach_blank_ahead_row > 2:
			guess -= 4
		elif state.form[reach_blank_ahead_row][reach_blank_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var reach_blank_back_row = row
		var reach_blank_back_col = col - 8
		while reach_blank_back_col < 0:
			reach_blank_back_row -= 1
			reach_blank_back_col += 3
		if reach_blank_back_row >= 0 and state.form[reach_blank_back_row][reach_blank_back_col] != null:
			var reach_spoiled = state.form[reach_blank_back_row][reach_blank_back_col]
			guess -= _stamp_number(state, String(reach_spoiled["card_id"]), reach_blank_back_row, reach_blank_back_col)
	if rule == "yield_apex_pay":
		var apex_corners = 0
		for apex_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var apex_row = row + apex_delta.x
			var apex_col = col + apex_delta.y
			if apex_row < 0 or apex_col < 0 or apex_row > 2 or apex_col > 2:
				continue
			if state.form[apex_row][apex_col] != null:
				apex_corners += 1
		if apex_corners == 3:
			guess += 4
		else:
			guess -= 1
		for apex_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var apex_near_row = row + apex_delta.x
			var apex_near_col = col + apex_delta.y
			if apex_near_row < 0 or apex_near_col < 0 or apex_near_row > 2 or apex_near_col > 2:
				continue
			if state.form[apex_near_row][apex_near_col] == null:
				continue
			var apex_other = 0
			for apex_other_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var apex_other_row = apex_near_row + apex_other_delta.x
				var apex_other_col = apex_near_col + apex_other_delta.y
				if apex_other_row < 0 or apex_other_col < 0 or apex_other_row > 2 or apex_other_col > 2:
					continue
				if apex_other_row == row and apex_other_col == col:
					continue
				if state.form[apex_other_row][apex_other_col] != null:
					apex_other += 1
			if apex_other == 2:
				guess += 2
			elif apex_other == 3:
				guess -= 2
	if rule == "double_reach_back":
		var reach_back_row = row
		var reach_back_col = col - 8
		while reach_back_col < 0:
			reach_back_row -= 1
			reach_back_col += 3
		if reach_back_row < 0:
			guess -= 4
		elif state.form[reach_back_row][reach_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var reach_ahead_row = row
		var reach_ahead_col = col + 8
		while reach_ahead_col > 2:
			reach_ahead_row += 1
			reach_ahead_col -= 3
		if reach_ahead_row <= 2 and state.form[reach_ahead_row][reach_ahead_col] != null:
			var reach_helped = state.form[reach_ahead_row][reach_ahead_col]
			guess += _stamp_number(state, String(reach_helped["card_id"]), reach_ahead_row, reach_ahead_col)
	if rule == "drop_if_cleft_count":
		var cleft_filled = 0
		for cleft_row in 3:
			for cleft_col in 3:
				if state.form[cleft_row][cleft_col] != null:
					cleft_filled += 1
		var cleft_next = cleft_filled + 1
		if cleft_next == 0 or cleft_next == 2:
			guess -= 4
		elif cleft_filled == 0 or cleft_filled == 2:
			guess += 5
	if rule == "double_pace_blank":
		var pace_blank_ahead_row = row
		var pace_blank_ahead_col = col + 1
		while pace_blank_ahead_col > 2:
			pace_blank_ahead_row += 1
			pace_blank_ahead_col -= 3
		if pace_blank_ahead_row > 2:
			guess -= 4
		elif state.form[pace_blank_ahead_row][pace_blank_ahead_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pace_spoiled_row = row
		var pace_spoiled_col = col - 1
		while pace_spoiled_col < 0:
			pace_spoiled_row -= 1
			pace_spoiled_col += 3
		if pace_spoiled_row >= 0 and state.form[pace_spoiled_row][pace_spoiled_col] != null:
			var pace_spoiled = state.form[pace_spoiled_row][pace_spoiled_col]
			guess -= _stamp_number(state, String(pace_spoiled["card_id"]), pace_spoiled_row, pace_spoiled_col)
	if rule == "yield_vault_pay":
		var vault_corners = 0
		for vault_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var vault_row = row + vault_delta.x
			var vault_col = col + vault_delta.y
			if vault_row < 0 or vault_col < 0 or vault_row > 2 or vault_col > 2:
				continue
			if state.form[vault_row][vault_col] != null:
				vault_corners += 1
		if vault_corners == 4:
			guess += 4
		else:
			guess -= 1
		for vault_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var vault_near_row = row + vault_delta.x
			var vault_near_col = col + vault_delta.y
			if vault_near_row < 0 or vault_near_col < 0 or vault_near_row > 2 or vault_near_col > 2:
				continue
			if state.form[vault_near_row][vault_near_col] == null:
				continue
			var vault_other = 0
			for vault_other_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var vault_other_row = vault_near_row + vault_other_delta.x
				var vault_other_col = vault_near_col + vault_other_delta.y
				if vault_other_row < 0 or vault_other_col < 0 or vault_other_row > 2 or vault_other_col > 2:
					continue
				if vault_other_row == row and vault_other_col == col:
					continue
				if state.form[vault_other_row][vault_other_col] != null:
					vault_other += 1
			if vault_other == 3:
				guess += 2
			elif vault_other == 4:
				guess -= 2
	if rule == "double_pace_back":
		var pace_back_row = row
		var pace_back_col = col - 1
		while pace_back_col < 0:
			pace_back_row -= 1
			pace_back_col += 3
		if pace_back_row < 0:
			guess -= 4
		elif state.form[pace_back_row][pace_back_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pace_ahead_row = row
		var pace_ahead_col = col + 1
		while pace_ahead_col > 2:
			pace_ahead_row += 1
			pace_ahead_col -= 3
		if pace_ahead_row <= 2 and state.form[pace_ahead_row][pace_ahead_col] != null:
			var pace_helped = state.form[pace_ahead_row][pace_ahead_col]
			guess += _stamp_number(state, String(pace_helped["card_id"]), pace_ahead_row, pace_ahead_col)
	if rule == "drop_if_notch_count":
		var notch_filled = 0
		for notch_row in 3:
			for notch_col in 3:
				if state.form[notch_row][notch_col] != null:
					notch_filled += 1
		var notch_next = notch_filled + 1
		if notch_next == 1 or notch_next == 3:
			guess -= 4
		elif notch_filled == 1 or notch_filled == 3:
			guess += 5
	if rule == "double_pace_fill":
		var pace_fill_ahead_row = row
		var pace_fill_ahead_col = col + 1
		while pace_fill_ahead_col > 2:
			pace_fill_ahead_row += 1
			pace_fill_ahead_col -= 3
		if pace_fill_ahead_row > 2:
			guess -= 4
		elif state.form[pace_fill_ahead_row][pace_fill_ahead_col] != null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pace_helped_row = row
		var pace_helped_col = col - 1
		while pace_helped_col < 0:
			pace_helped_row -= 1
			pace_helped_col += 3
		if pace_helped_row >= 0 and state.form[pace_helped_row][pace_helped_col] != null:
			var pace_helped = state.form[pace_helped_row][pace_helped_col]
			guess += _stamp_number(state, String(pace_helped["card_id"]), pace_helped_row, pace_helped_col)
	if rule == "yield_bare_pay":
		var bare_corners = 0
		for bare_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bare_row = row + bare_delta.x
			var bare_col = col + bare_delta.y
			if bare_row < 0 or bare_col < 0 or bare_row > 2 or bare_col > 2:
				continue
			if state.form[bare_row][bare_col] != null:
				bare_corners += 1
		if bare_corners == 0:
			guess += 4
		else:
			guess -= 1
		for bare_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bare_near_row = row + bare_delta.x
			var bare_near_col = col + bare_delta.y
			if bare_near_row < 0 or bare_near_col < 0 or bare_near_row > 2 or bare_near_col > 2:
				continue
			if state.form[bare_near_row][bare_near_col] == null:
				continue
			var bare_other = 0
			for bare_other_delta in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var bare_other_row = bare_near_row + bare_other_delta.x
				var bare_other_col = bare_near_col + bare_other_delta.y
				if bare_other_row < 0 or bare_other_col < 0 or bare_other_row > 2 or bare_other_col > 2:
					continue
				if bare_other_row == row and bare_other_col == col:
					continue
				if state.form[bare_other_row][bare_other_col] != null:
					bare_other += 1
			if bare_other == 0:
				guess -= 2
	if rule == "double_pace_gap":
		var pace_gap_row = row
		var pace_gap_col = col - 1
		while pace_gap_col < 0:
			pace_gap_row -= 1
			pace_gap_col += 3
		if pace_gap_row < 0:
			guess -= 4
		elif state.form[pace_gap_row][pace_gap_col] == null:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var pace_spoiled_row = row
		var pace_spoiled_col = col + 1
		while pace_spoiled_col > 2:
			pace_spoiled_row += 1
			pace_spoiled_col -= 3
		if pace_spoiled_row <= 2 and state.form[pace_spoiled_row][pace_spoiled_col] != null:
			var pace_spoiled = state.form[pace_spoiled_row][pace_spoiled_col]
			guess -= _stamp_number(state, String(pace_spoiled["card_id"]), pace_spoiled_row, pace_spoiled_col)
	if rule == "drop_if_rift_count":
		var rift_filled = 0
		for rift_row in 3:
			for rift_col in 3:
				if state.form[rift_row][rift_col] != null:
					rift_filled += 1
		var rift_next = rift_filled + 1
		if rift_next == 2 or rift_next == 4:
			guess -= 4
		elif rift_filled == 2 or rift_filled == 4:
			guess += 5
	if rule == "double_twin_blank":
		var twin_before_row = row
		var twin_before_col = col - 1
		while twin_before_col < 0:
			twin_before_row -= 1
			twin_before_col += 3
		var twin_after_row = row
		var twin_after_col = col + 1
		while twin_after_col > 2:
			twin_after_row += 1
			twin_after_col -= 3
		var twin_before_empty = twin_before_row >= 0 and state.form[twin_before_row][twin_before_col] == null
		var twin_after_empty = twin_after_row <= 2 and state.form[twin_after_row][twin_after_col] == null
		if twin_before_empty and twin_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if twin_before_row >= 0 and state.form[twin_before_row][twin_before_col] != null:
			var twin_earlier = state.form[twin_before_row][twin_before_col]
			var twin_earlier_before_row = twin_before_row
			var twin_earlier_before_col = twin_before_col - 1
			while twin_earlier_before_col < 0:
				twin_earlier_before_row -= 1
				twin_earlier_before_col += 3
			if twin_earlier_before_row >= 0 and state.form[twin_earlier_before_row][twin_earlier_before_col] == null:
				guess -= _stamp_number(state, String(twin_earlier["card_id"]), twin_before_row, twin_before_col)
		if twin_after_row <= 2 and state.form[twin_after_row][twin_after_col] != null:
			var twin_later = state.form[twin_after_row][twin_after_col]
			var twin_later_after_row = twin_after_row
			var twin_later_after_col = twin_after_col + 1
			while twin_later_after_col > 2:
				twin_later_after_row += 1
				twin_later_after_col -= 3
			if twin_later_after_row <= 2 and state.form[twin_later_after_row][twin_later_after_col] == null:
				guess -= _stamp_number(state, String(twin_later["card_id"]), twin_after_row, twin_after_col)
	if rule == "yield_flank_pay":
		var flank_sides = 0
		for flank_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var flank_row = row + flank_delta.x
			var flank_col = col + flank_delta.y
			if flank_row < 0 or flank_col < 0 or flank_row > 2 or flank_col > 2:
				continue
			if state.form[flank_row][flank_col] != null:
				flank_sides += 1
		if flank_sides == 1:
			guess += 4
		else:
			guess -= 1
		for flank_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var flank_near_row = row + flank_delta.x
			var flank_near_col = col + flank_delta.y
			if flank_near_row < 0 or flank_near_col < 0 or flank_near_row > 2 or flank_near_col > 2:
				continue
			if state.form[flank_near_row][flank_near_col] == null:
				continue
			var flank_other = 0
			for flank_other_delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var flank_other_row = flank_near_row + flank_other_delta.x
				var flank_other_col = flank_near_col + flank_other_delta.y
				if flank_other_row < 0 or flank_other_col < 0 or flank_other_row > 2 or flank_other_col > 2:
					continue
				if flank_other_row == row and flank_other_col == col:
					continue
				if state.form[flank_other_row][flank_other_col] != null:
					flank_other += 1
			if flank_other == 0:
				guess += 2
			elif flank_other == 1:
				guess -= 2
	if rule == "double_twin_fill":
		var fill_before_row = row
		var fill_before_col = col - 1
		while fill_before_col < 0:
			fill_before_row -= 1
			fill_before_col += 3
		var fill_after_row = row
		var fill_after_col = col + 1
		while fill_after_col > 2:
			fill_after_row += 1
			fill_after_col -= 3
		var fill_before_filled = fill_before_row >= 0 and state.form[fill_before_row][fill_before_col] != null
		var fill_after_filled = fill_after_row <= 2 and state.form[fill_after_row][fill_after_col] != null
		if fill_before_filled and fill_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if fill_before_filled:
			var fill_earlier = state.form[fill_before_row][fill_before_col]
			var fill_earlier_before_row = fill_before_row
			var fill_earlier_before_col = fill_before_col - 1
			while fill_earlier_before_col < 0:
				fill_earlier_before_row -= 1
				fill_earlier_before_col += 3
			if fill_earlier_before_row >= 0 and state.form[fill_earlier_before_row][fill_earlier_before_col] != null:
				guess += _stamp_number(state, String(fill_earlier["card_id"]), fill_before_row, fill_before_col)
		if fill_after_filled:
			var fill_later = state.form[fill_after_row][fill_after_col]
			var fill_later_after_row = fill_after_row
			var fill_later_after_col = fill_after_col + 1
			while fill_later_after_col > 2:
				fill_later_after_row += 1
				fill_later_after_col -= 3
			if fill_later_after_row <= 2 and state.form[fill_later_after_row][fill_later_after_col] != null:
				guess += _stamp_number(state, String(fill_later["card_id"]), fill_after_row, fill_after_col)
	if rule == "drop_if_split_count":
		var split_filled = 0
		for split_row in 3:
			for split_col in 3:
				if state.form[split_row][split_col] != null:
					split_filled += 1
		var split_next = split_filled + 1
		if split_next == 3 or split_next == 5:
			guess -= 4
		elif split_filled == 3 or split_filled == 5:
			guess += 5
	if rule == "double_skew_blank":
		var skew_before_row = row
		var skew_before_col = col - 1
		while skew_before_col < 0:
			skew_before_row -= 1
			skew_before_col += 3
		var skew_after_row = row
		var skew_after_col = col + 1
		while skew_after_col > 2:
			skew_after_row += 1
			skew_after_col -= 3
		var skew_before_filled = skew_before_row >= 0 and state.form[skew_before_row][skew_before_col] != null
		var skew_after_empty = skew_after_row <= 2 and state.form[skew_after_row][skew_after_col] == null
		if skew_before_filled and skew_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if skew_before_row >= 0 and state.form[skew_before_row][skew_before_col] != null:
			var skew_earlier = state.form[skew_before_row][skew_before_col]
			var skew_earlier_before_row = skew_before_row
			var skew_earlier_before_col = skew_before_col - 1
			while skew_earlier_before_col < 0:
				skew_earlier_before_row -= 1
				skew_earlier_before_col += 3
			if skew_earlier_before_row >= 0 and state.form[skew_earlier_before_row][skew_earlier_before_col] != null:
				guess -= _stamp_number(state, String(skew_earlier["card_id"]), skew_before_row, skew_before_col)
		if skew_after_row <= 2 and state.form[skew_after_row][skew_after_col] != null:
			var skew_later = state.form[skew_after_row][skew_after_col]
			var skew_later_after_row = skew_after_row
			var skew_later_after_col = skew_after_col + 1
			while skew_later_after_col > 2:
				skew_later_after_row += 1
				skew_later_after_col -= 3
			if skew_later_after_row <= 2 and state.form[skew_later_after_row][skew_later_after_col] == null:
				guess += _stamp_number(state, String(skew_later["card_id"]), skew_after_row, skew_after_col)
	if rule == "yield_hinge_pay":
		var hinge_sides = 0
		var hinge_corners = 0
		for hinge_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var hinge_row = row + hinge_side.x
			var hinge_col = col + hinge_side.y
			if hinge_row < 0 or hinge_col < 0 or hinge_row > 2 or hinge_col > 2:
				continue
			if state.form[hinge_row][hinge_col] != null:
				hinge_sides += 1
		for hinge_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var hinge_corner_row = row + hinge_corner.x
			var hinge_corner_col = col + hinge_corner.y
			if hinge_corner_row < 0 or hinge_corner_col < 0 or hinge_corner_row > 2 or hinge_corner_col > 2:
				continue
			if state.form[hinge_corner_row][hinge_corner_col] != null:
				hinge_corners += 1
		if hinge_sides == 1 and hinge_corners == 1:
			guess += 4
		else:
			guess -= 1
		for hinge_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var hinge_near_row = row + hinge_side.x
			var hinge_near_col = col + hinge_side.y
			if hinge_near_row < 0 or hinge_near_col < 0 or hinge_near_row > 2 or hinge_near_col > 2:
				continue
			if state.form[hinge_near_row][hinge_near_col] == null:
				continue
			var hinge_other_sides = 0
			var hinge_other_corners = 0
			for hinge_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var hinge_other_row = hinge_near_row + hinge_other.x
				var hinge_other_col = hinge_near_col + hinge_other.y
				if hinge_other_row < 0 or hinge_other_col < 0 or hinge_other_row > 2 or hinge_other_col > 2:
					continue
				if hinge_other_row == row and hinge_other_col == col:
					continue
				if state.form[hinge_other_row][hinge_other_col] != null:
					hinge_other_sides += 1
			for hinge_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var hinge_other_row = hinge_near_row + hinge_other.x
				var hinge_other_col = hinge_near_col + hinge_other.y
				if hinge_other_row < 0 or hinge_other_col < 0 or hinge_other_row > 2 or hinge_other_col > 2:
					continue
				if state.form[hinge_other_row][hinge_other_col] != null:
					hinge_other_corners += 1
			if hinge_other_sides == 0 and hinge_other_corners == 1:
				guess += 2
			elif hinge_other_sides == 1 and hinge_other_corners == 1:
				guess -= 2
		for hinge_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var hinge_near_row = row + hinge_corner.x
			var hinge_near_col = col + hinge_corner.y
			if hinge_near_row < 0 or hinge_near_col < 0 or hinge_near_row > 2 or hinge_near_col > 2:
				continue
			if state.form[hinge_near_row][hinge_near_col] == null:
				continue
			var hinge_other_sides = 0
			var hinge_other_corners = 0
			for hinge_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var hinge_other_row = hinge_near_row + hinge_other.x
				var hinge_other_col = hinge_near_col + hinge_other.y
				if hinge_other_row < 0 or hinge_other_col < 0 or hinge_other_row > 2 or hinge_other_col > 2:
					continue
				if state.form[hinge_other_row][hinge_other_col] != null:
					hinge_other_sides += 1
			for hinge_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var hinge_other_row = hinge_near_row + hinge_other.x
				var hinge_other_col = hinge_near_col + hinge_other.y
				if hinge_other_row < 0 or hinge_other_col < 0 or hinge_other_row > 2 or hinge_other_col > 2:
					continue
				if hinge_other_row == row and hinge_other_col == col:
					continue
				if state.form[hinge_other_row][hinge_other_col] != null:
					hinge_other_corners += 1
			if hinge_other_corners == 0 and hinge_other_sides == 1:
				guess += 2
			elif hinge_other_corners == 1 and hinge_other_sides == 1:
				guess -= 2
	if rule == "double_skew_fill":
		var fill_before_row = row
		var fill_before_col = col - 1
		while fill_before_col < 0:
			fill_before_row -= 1
			fill_before_col += 3
		var fill_after_row = row
		var fill_after_col = col + 1
		while fill_after_col > 2:
			fill_after_row += 1
			fill_after_col -= 3
		var fill_before_empty = fill_before_row >= 0 and state.form[fill_before_row][fill_before_col] == null
		var fill_after_filled = fill_after_row <= 2 and state.form[fill_after_row][fill_after_col] != null
		if fill_before_empty and fill_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if fill_before_row >= 0 and state.form[fill_before_row][fill_before_col] != null:
			var fill_earlier = state.form[fill_before_row][fill_before_col]
			var fill_earlier_before_row = fill_before_row
			var fill_earlier_before_col = fill_before_col - 1
			while fill_earlier_before_col < 0:
				fill_earlier_before_row -= 1
				fill_earlier_before_col += 3
			if fill_earlier_before_row >= 0 and state.form[fill_earlier_before_row][fill_earlier_before_col] == null:
				guess += _stamp_number(state, String(fill_earlier["card_id"]), fill_before_row, fill_before_col)
		if fill_after_filled:
			var fill_later = state.form[fill_after_row][fill_after_col]
			guess -= _stamp_number(state, String(fill_later["card_id"]), fill_after_row, fill_after_col)
	if rule == "drop_if_stride_count":
		var stride_filled = 0
		for stride_row in 3:
			for stride_col in 3:
				if state.form[stride_row][stride_col] != null:
					stride_filled += 1
		var stride_next = stride_filled + 1
		if stride_next == 4 or stride_next == 6:
			guess -= 4
		elif stride_filled == 4 or stride_filled == 6:
			guess += 5
	if rule == "double_stride_blank":
		var blank_before_row = row
		var blank_before_col = col - 2
		if blank_before_col < 0:
			blank_before_row -= 1
			blank_before_col += 3
		var blank_after_row = row
		var blank_after_col = col + 2
		if blank_after_col > 2:
			blank_after_row += 1
			blank_after_col -= 3
		var blank_before_filled = blank_before_row >= 0 and state.form[blank_before_row][blank_before_col] != null
		var blank_after_empty = blank_after_row <= 2 and state.form[blank_after_row][blank_after_col] == null
		if blank_before_filled and blank_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if blank_before_filled:
			var blank_earlier = state.form[blank_before_row][blank_before_col]
			var blank_earlier_before_row = blank_before_row
			var blank_earlier_before_col = blank_before_col - 2
			if blank_earlier_before_col < 0:
				blank_earlier_before_row -= 1
				blank_earlier_before_col += 3
			if blank_earlier_before_row >= 0 and state.form[blank_earlier_before_row][blank_earlier_before_col] != null:
				guess -= _stamp_number(state, String(blank_earlier["card_id"]), blank_before_row, blank_before_col)
		if blank_after_row <= 2 and state.form[blank_after_row][blank_after_col] != null:
			var blank_later = state.form[blank_after_row][blank_after_col]
			var blank_later_after_row = blank_after_row
			var blank_later_after_col = blank_after_col + 2
			if blank_later_after_col > 2:
				blank_later_after_row += 1
				blank_later_after_col -= 3
			if blank_later_after_row <= 2 and state.form[blank_later_after_row][blank_later_after_col] == null:
				guess += _stamp_number(state, String(blank_later["card_id"]), blank_after_row, blank_after_col)
	if rule == "yield_bevel_pay":
		var bevel_sides = 0
		var bevel_corners = 0
		for bevel_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bevel_side_row = row + bevel_side.x
			var bevel_side_col = col + bevel_side.y
			if bevel_side_row < 0 or bevel_side_col < 0 or bevel_side_row > 2 or bevel_side_col > 2:
				continue
			if state.form[bevel_side_row][bevel_side_col] != null:
				bevel_sides += 1
		for bevel_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bevel_corner_row = row + bevel_corner.x
			var bevel_corner_col = col + bevel_corner.y
			if bevel_corner_row < 0 or bevel_corner_col < 0 or bevel_corner_row > 2 or bevel_corner_col > 2:
				continue
			if state.form[bevel_corner_row][bevel_corner_col] != null:
				bevel_corners += 1
		if bevel_sides == 1 and bevel_corners == 2:
			guess += 4
		else:
			guess -= 1
		for bevel_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bevel_near_row = row + bevel_side.x
			var bevel_near_col = col + bevel_side.y
			if bevel_near_row < 0 or bevel_near_col < 0 or bevel_near_row > 2 or bevel_near_col > 2:
				continue
			if state.form[bevel_near_row][bevel_near_col] == null:
				continue
			var bevel_other_sides = 0
			var bevel_other_corners = 0
			for bevel_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var bevel_other_row = bevel_near_row + bevel_other.x
				var bevel_other_col = bevel_near_col + bevel_other.y
				if bevel_other_row < 0 or bevel_other_col < 0 or bevel_other_row > 2 or bevel_other_col > 2:
					continue
				if bevel_other_row == row and bevel_other_col == col:
					continue
				if state.form[bevel_other_row][bevel_other_col] != null:
					bevel_other_sides += 1
			for bevel_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var bevel_other_row = bevel_near_row + bevel_other.x
				var bevel_other_col = bevel_near_col + bevel_other.y
				if bevel_other_row < 0 or bevel_other_col < 0 or bevel_other_row > 2 or bevel_other_col > 2:
					continue
				if state.form[bevel_other_row][bevel_other_col] != null:
					bevel_other_corners += 1
			if bevel_other_sides == 0 and bevel_other_corners == 2:
				guess += 2
			elif bevel_other_sides == 1 and bevel_other_corners == 2:
				guess -= 2
		for bevel_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bevel_diag_row = row + bevel_corner.x
			var bevel_diag_col = col + bevel_corner.y
			if bevel_diag_row < 0 or bevel_diag_col < 0 or bevel_diag_row > 2 or bevel_diag_col > 2:
				continue
			if state.form[bevel_diag_row][bevel_diag_col] == null:
				continue
			var bevel_diag_sides = 0
			var bevel_diag_corners = 0
			for bevel_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var bevel_other_row = bevel_diag_row + bevel_other.x
				var bevel_other_col = bevel_diag_col + bevel_other.y
				if bevel_other_row < 0 or bevel_other_col < 0 or bevel_other_row > 2 or bevel_other_col > 2:
					continue
				if state.form[bevel_other_row][bevel_other_col] != null:
					bevel_diag_sides += 1
			for bevel_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var bevel_other_row = bevel_diag_row + bevel_other.x
				var bevel_other_col = bevel_diag_col + bevel_other.y
				if bevel_other_row < 0 or bevel_other_col < 0 or bevel_other_row > 2 or bevel_other_col > 2:
					continue
				if bevel_other_row == row and bevel_other_col == col:
					continue
				if state.form[bevel_other_row][bevel_other_col] != null:
					bevel_diag_corners += 1
			if bevel_diag_corners == 1 and bevel_diag_sides == 1:
				guess += 2
			elif bevel_diag_corners == 2 and bevel_diag_sides == 1:
				guess -= 2
	if rule == "double_stride_fill":
		var fill_before_row = row
		var fill_before_col = col - 2
		if fill_before_col < 0:
			fill_before_row -= 1
			fill_before_col += 3
		var fill_after_row = row
		var fill_after_col = col + 2
		if fill_after_col > 2:
			fill_after_row += 1
			fill_after_col -= 3
		var fill_before_empty = fill_before_row >= 0 and state.form[fill_before_row][fill_before_col] == null
		var fill_after_filled = fill_after_row <= 2 and state.form[fill_after_row][fill_after_col] != null
		if fill_before_empty and fill_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if fill_before_row >= 0 and state.form[fill_before_row][fill_before_col] != null:
			var fill_earlier = state.form[fill_before_row][fill_before_col]
			var fill_earlier_before_row = fill_before_row
			var fill_earlier_before_col = fill_before_col - 2
			if fill_earlier_before_col < 0:
				fill_earlier_before_row -= 1
				fill_earlier_before_col += 3
			if fill_earlier_before_row >= 0 and state.form[fill_earlier_before_row][fill_earlier_before_col] == null:
				guess += _stamp_number(state, String(fill_earlier["card_id"]), fill_before_row, fill_before_col)
		if fill_after_filled:
			var fill_later = state.form[fill_after_row][fill_after_col]
			guess -= _stamp_number(state, String(fill_later["card_id"]), fill_after_row, fill_after_col)
	if rule == "drop_if_helm_count":
		var helm_filled = 0
		for helm_row in 3:
			for helm_col in 3:
				if state.form[helm_row][helm_col] != null:
					helm_filled += 1
		var helm_next = helm_filled + 1
		if helm_next == 5 or helm_next == 7:
			guess -= 4
		elif helm_filled == 5 or helm_filled == 7:
			guess += 5
	if rule == "double_helm_blank":
		var helm_before_filled = row > 0 and state.form[row - 1][col] != null
		var helm_after_empty = row < 2 and state.form[row + 1][col] == null
		if helm_before_filled and helm_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if helm_before_filled:
			var helm_earlier = state.form[row - 1][col]
			if row - 1 > 0 and state.form[row - 2][col] != null:
				guess -= _stamp_number(state, String(helm_earlier["card_id"]), row - 1, col)
		if row < 2 and state.form[row + 1][col] != null:
			var helm_later = state.form[row + 1][col]
			if row + 1 < 2 and state.form[row + 2][col] == null:
				guess += _stamp_number(state, String(helm_later["card_id"]), row + 1, col)
	if rule == "yield_chevron_pay":
		var chevron_sides = 0
		var chevron_corners = 0
		for chevron_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var chevron_side_row = row + chevron_side.x
			var chevron_side_col = col + chevron_side.y
			if chevron_side_row < 0 or chevron_side_col < 0 or chevron_side_row > 2 or chevron_side_col > 2:
				continue
			if state.form[chevron_side_row][chevron_side_col] != null:
				chevron_sides += 1
		for chevron_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var chevron_corner_row = row + chevron_corner.x
			var chevron_corner_col = col + chevron_corner.y
			if chevron_corner_row < 0 or chevron_corner_col < 0 or chevron_corner_row > 2 or chevron_corner_col > 2:
				continue
			if state.form[chevron_corner_row][chevron_corner_col] != null:
				chevron_corners += 1
		if chevron_sides == 0 and chevron_corners == 2:
			guess += 4
		else:
			guess -= 1
		for chevron_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var chevron_near_row = row + chevron_side.x
			var chevron_near_col = col + chevron_side.y
			if chevron_near_row < 0 or chevron_near_col < 0 or chevron_near_row > 2 or chevron_near_col > 2:
				continue
			if state.form[chevron_near_row][chevron_near_col] == null:
				continue
			var chevron_other_sides = 0
			var chevron_other_corners = 0
			for chevron_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var chevron_other_row = chevron_near_row + chevron_other.x
				var chevron_other_col = chevron_near_col + chevron_other.y
				if chevron_other_row < 0 or chevron_other_col < 0 or chevron_other_row > 2 or chevron_other_col > 2:
					continue
				if chevron_other_row == row and chevron_other_col == col:
					continue
				if state.form[chevron_other_row][chevron_other_col] != null:
					chevron_other_sides += 1
			for chevron_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var chevron_other_row = chevron_near_row + chevron_other.x
				var chevron_other_col = chevron_near_col + chevron_other.y
				if chevron_other_row < 0 or chevron_other_col < 0 or chevron_other_row > 2 or chevron_other_col > 2:
					continue
				if state.form[chevron_other_row][chevron_other_col] != null:
					chevron_other_corners += 1
			if chevron_other_sides == 0 and chevron_other_corners == 2:
				guess -= 2
		for chevron_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var chevron_diag_row = row + chevron_corner.x
			var chevron_diag_col = col + chevron_corner.y
			if chevron_diag_row < 0 or chevron_diag_col < 0 or chevron_diag_row > 2 or chevron_diag_col > 2:
				continue
			if state.form[chevron_diag_row][chevron_diag_col] == null:
				continue
			var chevron_diag_sides = 0
			var chevron_diag_corners = 0
			for chevron_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var chevron_other_row = chevron_diag_row + chevron_other.x
				var chevron_other_col = chevron_diag_col + chevron_other.y
				if chevron_other_row < 0 or chevron_other_col < 0 or chevron_other_row > 2 or chevron_other_col > 2:
					continue
				if state.form[chevron_other_row][chevron_other_col] != null:
					chevron_diag_sides += 1
			for chevron_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var chevron_other_row = chevron_diag_row + chevron_other.x
				var chevron_other_col = chevron_diag_col + chevron_other.y
				if chevron_other_row < 0 or chevron_other_col < 0 or chevron_other_row > 2 or chevron_other_col > 2:
					continue
				if chevron_other_row == row and chevron_other_col == col:
					continue
				if state.form[chevron_other_row][chevron_other_col] != null:
					chevron_diag_corners += 1
			if chevron_diag_corners == 1 and chevron_diag_sides == 0:
				guess += 2
			elif chevron_diag_corners == 2 and chevron_diag_sides == 0:
				guess -= 2
	if rule == "double_helm_fill":
		var helm_fill_before_empty = row > 0 and state.form[row - 1][col] == null
		var helm_fill_after_filled = row < 2 and state.form[row + 1][col] != null
		if helm_fill_before_empty and helm_fill_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if row > 0 and state.form[row - 1][col] != null:
			var helm_fill_earlier = state.form[row - 1][col]
			if row - 1 > 0 and state.form[row - 2][col] == null:
				guess += _stamp_number(state, String(helm_fill_earlier["card_id"]), row - 1, col)
		if helm_fill_after_filled:
			var helm_fill_later = state.form[row + 1][col]
			if row + 1 < 2 and state.form[row + 2][col] != null:
				guess -= _stamp_number(state, String(helm_fill_later["card_id"]), row + 1, col)
	if rule == "drop_if_gauge_count":
		var gauge_filled = 0
		for gauge_row in 3:
			for gauge_col in 3:
				if state.form[gauge_row][gauge_col] != null:
					gauge_filled += 1
		var gauge_next = gauge_filled + 1
		if gauge_next == 6 or gauge_next == 8:
			guess -= 4
		elif gauge_filled == 6 or gauge_filled == 8:
			guess += 5
	if rule == "double_bias_blank":
		var bias_before_row = row
		var bias_before_col = col - 4
		while bias_before_col < 0:
			bias_before_row -= 1
			bias_before_col += 3
		var bias_after_row = row
		var bias_after_col = col + 4
		while bias_after_col > 2:
			bias_after_row += 1
			bias_after_col -= 3
		var bias_before_filled = bias_before_row >= 0 and state.form[bias_before_row][bias_before_col] != null
		var bias_after_empty = bias_after_row <= 2 and state.form[bias_after_row][bias_after_col] == null
		if bias_before_filled and bias_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if bias_before_filled:
			var bias_earlier = state.form[bias_before_row][bias_before_col]
			var bias_earlier_before_row = bias_before_row
			var bias_earlier_before_col = bias_before_col - 4
			while bias_earlier_before_col < 0:
				bias_earlier_before_row -= 1
				bias_earlier_before_col += 3
			if bias_earlier_before_row >= 0 and state.form[bias_earlier_before_row][bias_earlier_before_col] != null:
				guess -= _stamp_number(state, String(bias_earlier["card_id"]), bias_before_row, bias_before_col)
		if bias_after_row <= 2 and state.form[bias_after_row][bias_after_col] != null:
			var bias_later = state.form[bias_after_row][bias_after_col]
			var bias_later_after_row = bias_after_row
			var bias_later_after_col = bias_after_col + 4
			while bias_later_after_col > 2:
				bias_later_after_row += 1
				bias_later_after_col -= 3
			if bias_later_after_row <= 2 and state.form[bias_later_after_row][bias_later_after_col] == null:
				guess += _stamp_number(state, String(bias_later["card_id"]), bias_after_row, bias_after_col)
	if rule == "yield_trine_pay":
		var trine_sides = 0
		var trine_corners = 0
		for trine_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var trine_side_row = row + trine_side.x
			var trine_side_col = col + trine_side.y
			if trine_side_row < 0 or trine_side_col < 0 or trine_side_row > 2 or trine_side_col > 2:
				continue
			if state.form[trine_side_row][trine_side_col] != null:
				trine_sides += 1
		for trine_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var trine_corner_row = row + trine_corner.x
			var trine_corner_col = col + trine_corner.y
			if trine_corner_row < 0 or trine_corner_col < 0 or trine_corner_row > 2 or trine_corner_col > 2:
				continue
			if state.form[trine_corner_row][trine_corner_col] != null:
				trine_corners += 1
		if trine_sides == 0 and trine_corners == 3:
			guess += 4
		else:
			guess -= 1
		for trine_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var trine_near_row = row + trine_side.x
			var trine_near_col = col + trine_side.y
			if trine_near_row < 0 or trine_near_col < 0 or trine_near_row > 2 or trine_near_col > 2:
				continue
			if state.form[trine_near_row][trine_near_col] == null:
				continue
			var trine_other_sides = 0
			var trine_other_corners = 0
			for trine_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var trine_other_row = trine_near_row + trine_other.x
				var trine_other_col = trine_near_col + trine_other.y
				if trine_other_row < 0 or trine_other_col < 0 or trine_other_row > 2 or trine_other_col > 2:
					continue
				if trine_other_row == row and trine_other_col == col:
					continue
				if state.form[trine_other_row][trine_other_col] != null:
					trine_other_sides += 1
			for trine_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var trine_other_row = trine_near_row + trine_other.x
				var trine_other_col = trine_near_col + trine_other.y
				if trine_other_row < 0 or trine_other_col < 0 or trine_other_row > 2 or trine_other_col > 2:
					continue
				if state.form[trine_other_row][trine_other_col] != null:
					trine_other_corners += 1
			if trine_other_sides == 0 and trine_other_corners == 3:
				guess -= 2
		for trine_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var trine_diag_row = row + trine_corner.x
			var trine_diag_col = col + trine_corner.y
			if trine_diag_row < 0 or trine_diag_col < 0 or trine_diag_row > 2 or trine_diag_col > 2:
				continue
			if state.form[trine_diag_row][trine_diag_col] == null:
				continue
			var trine_diag_sides = 0
			var trine_diag_corners = 0
			for trine_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var trine_other_row = trine_diag_row + trine_other.x
				var trine_other_col = trine_diag_col + trine_other.y
				if trine_other_row < 0 or trine_other_col < 0 or trine_other_row > 2 or trine_other_col > 2:
					continue
				if state.form[trine_other_row][trine_other_col] != null:
					trine_diag_sides += 1
			for trine_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var trine_other_row = trine_diag_row + trine_other.x
				var trine_other_col = trine_diag_col + trine_other.y
				if trine_other_row < 0 or trine_other_col < 0 or trine_other_row > 2 or trine_other_col > 2:
					continue
				if trine_other_row == row and trine_other_col == col:
					continue
				if state.form[trine_other_row][trine_other_col] != null:
					trine_diag_corners += 1
			if trine_diag_corners == 2 and trine_diag_sides == 0:
				guess += 2
			elif trine_diag_corners == 3 and trine_diag_sides == 0:
				guess -= 2
	if rule == "double_bias_fill":
		var bias_fill_before_row = row
		var bias_fill_before_col = col - 4
		while bias_fill_before_col < 0:
			bias_fill_before_row -= 1
			bias_fill_before_col += 3
		var bias_fill_after_row = row
		var bias_fill_after_col = col + 4
		while bias_fill_after_col > 2:
			bias_fill_after_row += 1
			bias_fill_after_col -= 3
		var bias_fill_before_empty = bias_fill_before_row >= 0 and state.form[bias_fill_before_row][bias_fill_before_col] == null
		var bias_fill_after_filled = bias_fill_after_row <= 2 and state.form[bias_fill_after_row][bias_fill_after_col] != null
		if bias_fill_before_empty and bias_fill_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if bias_fill_before_row >= 0 and state.form[bias_fill_before_row][bias_fill_before_col] != null:
			var bias_fill_earlier = state.form[bias_fill_before_row][bias_fill_before_col]
			var bias_fill_earlier_before_row = bias_fill_before_row
			var bias_fill_earlier_before_col = bias_fill_before_col - 4
			while bias_fill_earlier_before_col < 0:
				bias_fill_earlier_before_row -= 1
				bias_fill_earlier_before_col += 3
			if bias_fill_earlier_before_row >= 0 and state.form[bias_fill_earlier_before_row][bias_fill_earlier_before_col] == null:
				guess += _stamp_number(state, String(bias_fill_earlier["card_id"]), bias_fill_before_row, bias_fill_before_col)
		if bias_fill_after_filled:
			var bias_fill_later = state.form[bias_fill_after_row][bias_fill_after_col]
			var bias_fill_later_after_row = bias_fill_after_row
			var bias_fill_later_after_col = bias_fill_after_col + 4
			while bias_fill_later_after_col > 2:
				bias_fill_later_after_row += 1
				bias_fill_later_after_col -= 3
			if bias_fill_later_after_row <= 2 and state.form[bias_fill_later_after_row][bias_fill_later_after_col] != null:
				guess -= _stamp_number(state, String(bias_fill_later["card_id"]), bias_fill_after_row, bias_fill_after_col)
	if rule == "drop_if_latch_count":
		var latch_filled = 0
		for latch_row in 3:
			for latch_col in 3:
				if state.form[latch_row][latch_col] != null:
					latch_filled += 1
		var latch_next = latch_filled + 1
		if latch_next == 7 or latch_next == 9:
			guess -= 4
		elif latch_filled == 7 or latch_filled == 9:
			guess += 5
	if rule == "double_full_fill":
		var full_before_row = row
		var full_before_col = col - 4
		while full_before_col < 0:
			full_before_row -= 1
			full_before_col += 3
		var full_after_row = row
		var full_after_col = col + 4
		while full_after_col > 2:
			full_after_row += 1
			full_after_col -= 3
		var full_before_filled = full_before_row >= 0 and state.form[full_before_row][full_before_col] != null
		var full_after_filled = full_after_row <= 2 and state.form[full_after_row][full_after_col] != null
		if full_before_filled and full_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if full_before_filled:
			var full_earlier = state.form[full_before_row][full_before_col]
			var full_earlier_before_row = full_before_row
			var full_earlier_before_col = full_before_col - 4
			while full_earlier_before_col < 0:
				full_earlier_before_row -= 1
				full_earlier_before_col += 3
			if full_earlier_before_row >= 0 and state.form[full_earlier_before_row][full_earlier_before_col] != null:
				guess += _stamp_number(state, String(full_earlier["card_id"]), full_before_row, full_before_col)
		if full_after_filled:
			var full_later = state.form[full_after_row][full_after_col]
			var full_later_after_row = full_after_row
			var full_later_after_col = full_after_col + 4
			while full_later_after_col > 2:
				full_later_after_row += 1
				full_later_after_col -= 3
			if full_later_after_row <= 2 and state.form[full_later_after_row][full_later_after_col] != null:
				guess += _stamp_number(state, String(full_later["card_id"]), full_after_row, full_after_col)
	if rule == "yield_clasp_pay":
		var clasp_sides = 0
		var clasp_corners = 0
		for clasp_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var clasp_side_row = row + clasp_side.x
			var clasp_side_col = col + clasp_side.y
			if clasp_side_row < 0 or clasp_side_col < 0 or clasp_side_row > 2 or clasp_side_col > 2:
				continue
			if state.form[clasp_side_row][clasp_side_col] != null:
				clasp_sides += 1
		for clasp_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var clasp_corner_row = row + clasp_corner.x
			var clasp_corner_col = col + clasp_corner.y
			if clasp_corner_row < 0 or clasp_corner_col < 0 or clasp_corner_row > 2 or clasp_corner_col > 2:
				continue
			if state.form[clasp_corner_row][clasp_corner_col] != null:
				clasp_corners += 1
		if clasp_sides == 1 and clasp_corners == 3:
			guess += 4
		else:
			guess -= 1
		for clasp_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var clasp_near_row = row + clasp_side.x
			var clasp_near_col = col + clasp_side.y
			if clasp_near_row < 0 or clasp_near_col < 0 or clasp_near_row > 2 or clasp_near_col > 2:
				continue
			if state.form[clasp_near_row][clasp_near_col] == null:
				continue
			var clasp_other_sides = 0
			var clasp_other_corners = 0
			for clasp_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var clasp_other_row = clasp_near_row + clasp_other.x
				var clasp_other_col = clasp_near_col + clasp_other.y
				if clasp_other_row < 0 or clasp_other_col < 0 or clasp_other_row > 2 or clasp_other_col > 2:
					continue
				if clasp_other_row == row and clasp_other_col == col:
					continue
				if state.form[clasp_other_row][clasp_other_col] != null:
					clasp_other_sides += 1
			for clasp_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var clasp_other_row = clasp_near_row + clasp_other.x
				var clasp_other_col = clasp_near_col + clasp_other.y
				if clasp_other_row < 0 or clasp_other_col < 0 or clasp_other_row > 2 or clasp_other_col > 2:
					continue
				if state.form[clasp_other_row][clasp_other_col] != null:
					clasp_other_corners += 1
			if clasp_other_sides == 0 and clasp_other_corners == 3:
				guess += 2
			elif clasp_other_sides == 1 and clasp_other_corners == 3:
				guess -= 2
		for clasp_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var clasp_diag_row = row + clasp_corner.x
			var clasp_diag_col = col + clasp_corner.y
			if clasp_diag_row < 0 or clasp_diag_col < 0 or clasp_diag_row > 2 or clasp_diag_col > 2:
				continue
			if state.form[clasp_diag_row][clasp_diag_col] == null:
				continue
			var clasp_diag_sides = 0
			var clasp_diag_corners = 0
			for clasp_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var clasp_other_row = clasp_diag_row + clasp_other.x
				var clasp_other_col = clasp_diag_col + clasp_other.y
				if clasp_other_row < 0 or clasp_other_col < 0 or clasp_other_row > 2 or clasp_other_col > 2:
					continue
				if state.form[clasp_other_row][clasp_other_col] != null:
					clasp_diag_sides += 1
			for clasp_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var clasp_other_row = clasp_diag_row + clasp_other.x
				var clasp_other_col = clasp_diag_col + clasp_other.y
				if clasp_other_row < 0 or clasp_other_col < 0 or clasp_other_row > 2 or clasp_other_col > 2:
					continue
				if clasp_other_row == row and clasp_other_col == col:
					continue
				if state.form[clasp_other_row][clasp_other_col] != null:
					clasp_diag_corners += 1
			if clasp_diag_corners == 2 and clasp_diag_sides == 1:
				guess += 2
			elif clasp_diag_corners == 3 and clasp_diag_sides == 1:
				guess -= 2
	if rule == "double_full_blank":
		var blank_before_row = row
		var blank_before_col = col - 4
		while blank_before_col < 0:
			blank_before_row -= 1
			blank_before_col += 3
		var blank_after_row = row
		var blank_after_col = col + 4
		while blank_after_col > 2:
			blank_after_row += 1
			blank_after_col -= 3
		var blank_before_empty = blank_before_row >= 0 and state.form[blank_before_row][blank_before_col] == null
		var blank_after_empty = blank_after_row <= 2 and state.form[blank_after_row][blank_after_col] == null
		if blank_before_empty and blank_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if blank_before_row >= 0 and state.form[blank_before_row][blank_before_col] != null:
			var blank_earlier = state.form[blank_before_row][blank_before_col]
			var blank_earlier_before_row = blank_before_row
			var blank_earlier_before_col = blank_before_col - 4
			while blank_earlier_before_col < 0:
				blank_earlier_before_row -= 1
				blank_earlier_before_col += 3
			if blank_earlier_before_row >= 0 and state.form[blank_earlier_before_row][blank_earlier_before_col] == null:
				guess -= _stamp_number(state, String(blank_earlier["card_id"]), blank_before_row, blank_before_col)
		if blank_after_row <= 2 and state.form[blank_after_row][blank_after_col] != null:
			var blank_later = state.form[blank_after_row][blank_after_col]
			var blank_later_after_row = blank_after_row
			var blank_later_after_col = blank_after_col + 4
			while blank_later_after_col > 2:
				blank_later_after_row += 1
				blank_later_after_col -= 3
			if blank_later_after_row <= 2 and state.form[blank_later_after_row][blank_later_after_col] == null:
				guess -= _stamp_number(state, String(blank_later["card_id"]), blank_after_row, blank_after_col)
	if rule == "drop_if_fork_count":
		var fork_filled = 0
		for fork_row in 3:
			for fork_col in 3:
				if state.form[fork_row][fork_col] != null:
					fork_filled += 1
		var fork_next = fork_filled + 1
		if fork_next == 0 or fork_next == 3:
			guess -= 4
		elif fork_filled == 0 or fork_filled == 3:
			guess += 5
	if rule == "double_yoke_fill":
		var yoke_before_row = row
		var yoke_before_col = col - 3
		while yoke_before_col < 0:
			yoke_before_row -= 1
			yoke_before_col += 3
		var yoke_after_row = row
		var yoke_after_col = col + 3
		while yoke_after_col > 2:
			yoke_after_row += 1
			yoke_after_col -= 3
		var yoke_before_filled = yoke_before_row >= 0 and state.form[yoke_before_row][yoke_before_col] != null
		var yoke_after_filled = yoke_after_row <= 2 and state.form[yoke_after_row][yoke_after_col] != null
		if yoke_before_filled and yoke_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if yoke_before_filled:
			var yoke_earlier = state.form[yoke_before_row][yoke_before_col]
			var yoke_earlier_before_row = yoke_before_row
			var yoke_earlier_before_col = yoke_before_col - 3
			while yoke_earlier_before_col < 0:
				yoke_earlier_before_row -= 1
				yoke_earlier_before_col += 3
			if yoke_earlier_before_row >= 0 and state.form[yoke_earlier_before_row][yoke_earlier_before_col] != null:
				guess += _stamp_number(state, String(yoke_earlier["card_id"]), yoke_before_row, yoke_before_col)
		if yoke_after_filled:
			var yoke_later = state.form[yoke_after_row][yoke_after_col]
			var yoke_later_after_row = yoke_after_row
			var yoke_later_after_col = yoke_after_col + 3
			while yoke_later_after_col > 2:
				yoke_later_after_row += 1
				yoke_later_after_col -= 3
			if yoke_later_after_row <= 2 and state.form[yoke_later_after_row][yoke_later_after_col] != null:
				guess += _stamp_number(state, String(yoke_later["card_id"]), yoke_after_row, yoke_after_col)
	if rule == "yield_hasp_pay":
		var hasp_sides = 0
		var hasp_corners = 0
		for hasp_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var hasp_side_row = row + hasp_side.x
			var hasp_side_col = col + hasp_side.y
			if hasp_side_row < 0 or hasp_side_col < 0 or hasp_side_row > 2 or hasp_side_col > 2:
				continue
			if state.form[hasp_side_row][hasp_side_col] != null:
				hasp_sides += 1
		for hasp_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var hasp_corner_row = row + hasp_corner.x
			var hasp_corner_col = col + hasp_corner.y
			if hasp_corner_row < 0 or hasp_corner_col < 0 or hasp_corner_row > 2 or hasp_corner_col > 2:
				continue
			if state.form[hasp_corner_row][hasp_corner_col] != null:
				hasp_corners += 1
		if hasp_sides == 2 and hasp_corners == 3:
			guess += 4
		else:
			guess -= 1
		for hasp_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var hasp_near_row = row + hasp_side.x
			var hasp_near_col = col + hasp_side.y
			if hasp_near_row < 0 or hasp_near_col < 0 or hasp_near_row > 2 or hasp_near_col > 2:
				continue
			if state.form[hasp_near_row][hasp_near_col] == null:
				continue
			var hasp_other_sides = 0
			var hasp_other_corners = 0
			for hasp_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var hasp_other_row = hasp_near_row + hasp_other.x
				var hasp_other_col = hasp_near_col + hasp_other.y
				if hasp_other_row < 0 or hasp_other_col < 0 or hasp_other_row > 2 or hasp_other_col > 2:
					continue
				if hasp_other_row == row and hasp_other_col == col:
					continue
				if state.form[hasp_other_row][hasp_other_col] != null:
					hasp_other_sides += 1
			for hasp_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var hasp_other_row = hasp_near_row + hasp_other.x
				var hasp_other_col = hasp_near_col + hasp_other.y
				if hasp_other_row < 0 or hasp_other_col < 0 or hasp_other_row > 2 or hasp_other_col > 2:
					continue
				if state.form[hasp_other_row][hasp_other_col] != null:
					hasp_other_corners += 1
			if hasp_other_sides == 1 and hasp_other_corners == 3:
				guess += 2
			elif hasp_other_sides == 2 and hasp_other_corners == 3:
				guess -= 2
		for hasp_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var hasp_diag_row = row + hasp_corner.x
			var hasp_diag_col = col + hasp_corner.y
			if hasp_diag_row < 0 or hasp_diag_col < 0 or hasp_diag_row > 2 or hasp_diag_col > 2:
				continue
			if state.form[hasp_diag_row][hasp_diag_col] == null:
				continue
			var hasp_diag_sides = 0
			var hasp_diag_corners = 0
			for hasp_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var hasp_other_row = hasp_diag_row + hasp_other.x
				var hasp_other_col = hasp_diag_col + hasp_other.y
				if hasp_other_row < 0 or hasp_other_col < 0 or hasp_other_row > 2 or hasp_other_col > 2:
					continue
				if state.form[hasp_other_row][hasp_other_col] != null:
					hasp_diag_sides += 1
			for hasp_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var hasp_other_row = hasp_diag_row + hasp_other.x
				var hasp_other_col = hasp_diag_col + hasp_other.y
				if hasp_other_row < 0 or hasp_other_col < 0 or hasp_other_row > 2 or hasp_other_col > 2:
					continue
				if hasp_other_row == row and hasp_other_col == col:
					continue
				if state.form[hasp_other_row][hasp_other_col] != null:
					hasp_diag_corners += 1
			if hasp_diag_corners == 2 and hasp_diag_sides == 2:
				guess += 2
			elif hasp_diag_corners == 3 and hasp_diag_sides == 2:
				guess -= 2
	if rule == "double_yoke_blank":
		var yokeb_before_row = row
		var yokeb_before_col = col - 3
		while yokeb_before_col < 0:
			yokeb_before_row -= 1
			yokeb_before_col += 3
		var yokeb_after_row = row
		var yokeb_after_col = col + 3
		while yokeb_after_col > 2:
			yokeb_after_row += 1
			yokeb_after_col -= 3
		var yokeb_before_empty = yokeb_before_row >= 0 and state.form[yokeb_before_row][yokeb_before_col] == null
		var yokeb_after_empty = yokeb_after_row <= 2 and state.form[yokeb_after_row][yokeb_after_col] == null
		if yokeb_before_empty and yokeb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if yokeb_before_row >= 0 and state.form[yokeb_before_row][yokeb_before_col] != null:
			var yokeb_earlier = state.form[yokeb_before_row][yokeb_before_col]
			var yokeb_earlier_before_row = yokeb_before_row
			var yokeb_earlier_before_col = yokeb_before_col - 3
			while yokeb_earlier_before_col < 0:
				yokeb_earlier_before_row -= 1
				yokeb_earlier_before_col += 3
			if yokeb_earlier_before_row >= 0 and state.form[yokeb_earlier_before_row][yokeb_earlier_before_col] == null:
				guess -= _stamp_number(state, String(yokeb_earlier["card_id"]), yokeb_before_row, yokeb_before_col)
		if yokeb_after_row <= 2 and state.form[yokeb_after_row][yokeb_after_col] != null:
			var yokeb_later = state.form[yokeb_after_row][yokeb_after_col]
			var yokeb_later_after_row = yokeb_after_row
			var yokeb_later_after_col = yokeb_after_col + 3
			while yokeb_later_after_col > 2:
				yokeb_later_after_row += 1
				yokeb_later_after_col -= 3
			if yokeb_later_after_row <= 2 and state.form[yokeb_later_after_row][yokeb_later_after_col] == null:
				guess -= _stamp_number(state, String(yokeb_later["card_id"]), yokeb_after_row, yokeb_after_col)
	if rule == "drop_if_dent_count":
		var dent_filled = 0
		for dent_row in 3:
			for dent_col in 3:
				if state.form[dent_row][dent_col] != null:
					dent_filled += 1
		var dent_next = dent_filled + 1
		if dent_next == 1 or dent_next == 4:
			guess -= 4
		elif dent_filled == 1 or dent_filled == 4:
			guess += 5
	if rule == "double_peg_fill":
		var peg_before_row = row
		var peg_before_col = col - 2
		while peg_before_col < 0:
			peg_before_row -= 1
			peg_before_col += 3
		var peg_after_row = row
		var peg_after_col = col + 2
		while peg_after_col > 2:
			peg_after_row += 1
			peg_after_col -= 3
		var peg_before_filled = peg_before_row >= 0 and state.form[peg_before_row][peg_before_col] != null
		var peg_after_filled = peg_after_row <= 2 and state.form[peg_after_row][peg_after_col] != null
		if peg_before_filled and peg_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if peg_before_filled:
			var peg_earlier = state.form[peg_before_row][peg_before_col]
			var peg_earlier_before_row = peg_before_row
			var peg_earlier_before_col = peg_before_col - 2
			while peg_earlier_before_col < 0:
				peg_earlier_before_row -= 1
				peg_earlier_before_col += 3
			if peg_earlier_before_row >= 0 and state.form[peg_earlier_before_row][peg_earlier_before_col] != null:
				guess += _stamp_number(state, String(peg_earlier["card_id"]), peg_before_row, peg_before_col)
		if peg_after_filled:
			var peg_later = state.form[peg_after_row][peg_after_col]
			var peg_later_after_row = peg_after_row
			var peg_later_after_col = peg_after_col + 2
			while peg_later_after_col > 2:
				peg_later_after_row += 1
				peg_later_after_col -= 3
			if peg_later_after_row <= 2 and state.form[peg_later_after_row][peg_later_after_col] != null:
				guess += _stamp_number(state, String(peg_later["card_id"]), peg_after_row, peg_after_col)
	if rule == "yield_bolt_pay":
		var bolt_sides = 0
		var bolt_corners = 0
		for bolt_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bolt_side_row = row + bolt_side.x
			var bolt_side_col = col + bolt_side.y
			if bolt_side_row < 0 or bolt_side_col < 0 or bolt_side_row > 2 or bolt_side_col > 2:
				continue
			if state.form[bolt_side_row][bolt_side_col] != null:
				bolt_sides += 1
		for bolt_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bolt_corner_row = row + bolt_corner.x
			var bolt_corner_col = col + bolt_corner.y
			if bolt_corner_row < 0 or bolt_corner_col < 0 or bolt_corner_row > 2 or bolt_corner_col > 2:
				continue
			if state.form[bolt_corner_row][bolt_corner_col] != null:
				bolt_corners += 1
		if bolt_sides == 3 and bolt_corners == 3:
			guess += 4
		else:
			guess -= 1
		for bolt_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bolt_near_row = row + bolt_side.x
			var bolt_near_col = col + bolt_side.y
			if bolt_near_row < 0 or bolt_near_col < 0 or bolt_near_row > 2 or bolt_near_col > 2:
				continue
			if state.form[bolt_near_row][bolt_near_col] == null:
				continue
			var bolt_other_sides = 0
			var bolt_other_corners = 0
			for bolt_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var bolt_other_row = bolt_near_row + bolt_other.x
				var bolt_other_col = bolt_near_col + bolt_other.y
				if bolt_other_row < 0 or bolt_other_col < 0 or bolt_other_row > 2 or bolt_other_col > 2:
					continue
				if bolt_other_row == row and bolt_other_col == col:
					continue
				if state.form[bolt_other_row][bolt_other_col] != null:
					bolt_other_sides += 1
			for bolt_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var bolt_other_row = bolt_near_row + bolt_other.x
				var bolt_other_col = bolt_near_col + bolt_other.y
				if bolt_other_row < 0 or bolt_other_col < 0 or bolt_other_row > 2 or bolt_other_col > 2:
					continue
				if state.form[bolt_other_row][bolt_other_col] != null:
					bolt_other_corners += 1
			if bolt_other_sides == 2 and bolt_other_corners == 3:
				guess += 2
			elif bolt_other_sides == 3 and bolt_other_corners == 3:
				guess -= 2
		for bolt_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bolt_diag_row = row + bolt_corner.x
			var bolt_diag_col = col + bolt_corner.y
			if bolt_diag_row < 0 or bolt_diag_col < 0 or bolt_diag_row > 2 or bolt_diag_col > 2:
				continue
			if state.form[bolt_diag_row][bolt_diag_col] == null:
				continue
			var bolt_diag_sides = 0
			var bolt_diag_corners = 0
			for bolt_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var bolt_other_row = bolt_diag_row + bolt_other.x
				var bolt_other_col = bolt_diag_col + bolt_other.y
				if bolt_other_row < 0 or bolt_other_col < 0 or bolt_other_row > 2 or bolt_other_col > 2:
					continue
				if state.form[bolt_other_row][bolt_other_col] != null:
					bolt_diag_sides += 1
			for bolt_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var bolt_other_row = bolt_diag_row + bolt_other.x
				var bolt_other_col = bolt_diag_col + bolt_other.y
				if bolt_other_row < 0 or bolt_other_col < 0 or bolt_other_row > 2 or bolt_other_col > 2:
					continue
				if bolt_other_row == row and bolt_other_col == col:
					continue
				if state.form[bolt_other_row][bolt_other_col] != null:
					bolt_diag_corners += 1
			if bolt_diag_corners == 2 and bolt_diag_sides == 3:
				guess += 2
			elif bolt_diag_corners == 3 and bolt_diag_sides == 3:
				guess -= 2
	if rule == "double_peg_blank":
		var pegb_before_row = row
		var pegb_before_col = col - 2
		while pegb_before_col < 0:
			pegb_before_row -= 1
			pegb_before_col += 3
		var pegb_after_row = row
		var pegb_after_col = col + 2
		while pegb_after_col > 2:
			pegb_after_row += 1
			pegb_after_col -= 3
		var pegb_before_empty = pegb_before_row >= 0 and state.form[pegb_before_row][pegb_before_col] == null
		var pegb_after_empty = pegb_after_row <= 2 and state.form[pegb_after_row][pegb_after_col] == null
		if pegb_before_empty and pegb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		if pegb_before_row >= 0 and state.form[pegb_before_row][pegb_before_col] != null:
			var pegb_earlier = state.form[pegb_before_row][pegb_before_col]
			var pegb_earlier_before_row = pegb_before_row
			var pegb_earlier_before_col = pegb_before_col - 2
			while pegb_earlier_before_col < 0:
				pegb_earlier_before_row -= 1
				pegb_earlier_before_col += 3
			if pegb_earlier_before_row >= 0 and state.form[pegb_earlier_before_row][pegb_earlier_before_col] == null:
				guess -= _stamp_number(state, String(pegb_earlier["card_id"]), pegb_before_row, pegb_before_col)
		if pegb_after_row <= 2 and state.form[pegb_after_row][pegb_after_col] != null:
			var pegb_later = state.form[pegb_after_row][pegb_after_col]
			var pegb_later_after_row = pegb_after_row
			var pegb_later_after_col = pegb_after_col + 2
			while pegb_later_after_col > 2:
				pegb_later_after_row += 1
				pegb_later_after_col -= 3
			if pegb_later_after_row <= 2 and state.form[pegb_later_after_row][pegb_later_after_col] == null:
				guess -= _stamp_number(state, String(pegb_later["card_id"]), pegb_after_row, pegb_after_col)
	if rule == "drop_if_gash_count":
		var gash_filled = 0
		for gash_row in 3:
			for gash_col in 3:
				if state.form[gash_row][gash_col] != null:
					gash_filled += 1
		var gash_next = gash_filled + 1
		if gash_next == 2 or gash_next == 5:
			guess -= 4
		elif gash_filled == 2 or gash_filled == 5:
			guess += 5
	if rule == "double_hitch_fill":
		var hitch_before_row = row
		var hitch_before_col = col - 2
		while hitch_before_col < 0:
			hitch_before_row -= 1
			hitch_before_col += 3
		var hitch_after_row = row
		var hitch_after_col = col + 1
		while hitch_after_col > 2:
			hitch_after_row += 1
			hitch_after_col -= 3
		var hitch_before_filled = hitch_before_row >= 0 and state.form[hitch_before_row][hitch_before_col] != null
		var hitch_after_filled = hitch_after_row <= 2 and state.form[hitch_after_row][hitch_after_col] != null
		if hitch_before_filled and hitch_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var hitch_prior_row = row
		var hitch_prior_col = col - 1
		while hitch_prior_col < 0:
			hitch_prior_row -= 1
			hitch_prior_col += 3
		if hitch_prior_row >= 0 and state.form[hitch_prior_row][hitch_prior_col] != null:
			var hitch_prior = state.form[hitch_prior_row][hitch_prior_col]
			var hitch_prior_before_row = hitch_prior_row
			var hitch_prior_before_col = hitch_prior_col - 2
			while hitch_prior_before_col < 0:
				hitch_prior_before_row -= 1
				hitch_prior_before_col += 3
			if hitch_prior_before_row >= 0 and state.form[hitch_prior_before_row][hitch_prior_before_col] != null:
				guess += _stamp_number(state, String(hitch_prior["card_id"]), hitch_prior_row, hitch_prior_col)
		var hitch_later_row = row
		var hitch_later_col = col + 2
		while hitch_later_col > 2:
			hitch_later_row += 1
			hitch_later_col -= 3
		if hitch_later_row <= 2 and state.form[hitch_later_row][hitch_later_col] != null:
			var hitch_later = state.form[hitch_later_row][hitch_later_col]
			var hitch_later_after_row = hitch_later_row
			var hitch_later_after_col = hitch_later_col + 1
			while hitch_later_after_col > 2:
				hitch_later_after_row += 1
				hitch_later_after_col -= 3
			if hitch_later_after_row <= 2 and state.form[hitch_later_after_row][hitch_later_after_col] != null:
				guess += _stamp_number(state, String(hitch_later["card_id"]), hitch_later_row, hitch_later_col)
	if rule == "yield_pin_pay":
		var pin_sides = 0
		var pin_corners = 0
		for pin_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var pin_side_row = row + pin_side.x
			var pin_side_col = col + pin_side.y
			if pin_side_row < 0 or pin_side_col < 0 or pin_side_row > 2 or pin_side_col > 2:
				continue
			if state.form[pin_side_row][pin_side_col] != null:
				pin_sides += 1
		for pin_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var pin_corner_row = row + pin_corner.x
			var pin_corner_col = col + pin_corner.y
			if pin_corner_row < 0 or pin_corner_col < 0 or pin_corner_row > 2 or pin_corner_col > 2:
				continue
			if state.form[pin_corner_row][pin_corner_col] != null:
				pin_corners += 1
		if pin_sides == 4 and pin_corners == 3:
			guess += 4
		else:
			guess -= 1
		for pin_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var pin_near_row = row + pin_side.x
			var pin_near_col = col + pin_side.y
			if pin_near_row < 0 or pin_near_col < 0 or pin_near_row > 2 or pin_near_col > 2:
				continue
			if state.form[pin_near_row][pin_near_col] == null:
				continue
			var pin_other_sides = 0
			var pin_other_corners = 0
			for pin_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var pin_other_row = pin_near_row + pin_other.x
				var pin_other_col = pin_near_col + pin_other.y
				if pin_other_row < 0 or pin_other_col < 0 or pin_other_row > 2 or pin_other_col > 2:
					continue
				if pin_other_row == row and pin_other_col == col:
					continue
				if state.form[pin_other_row][pin_other_col] != null:
					pin_other_sides += 1
			for pin_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var pin_other_row = pin_near_row + pin_other.x
				var pin_other_col = pin_near_col + pin_other.y
				if pin_other_row < 0 or pin_other_col < 0 or pin_other_row > 2 or pin_other_col > 2:
					continue
				if state.form[pin_other_row][pin_other_col] != null:
					pin_other_corners += 1
			if pin_other_sides == 3 and pin_other_corners == 3:
				guess += 2
			elif pin_other_sides == 4 and pin_other_corners == 3:
				guess -= 2
		for pin_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var pin_diag_row = row + pin_corner.x
			var pin_diag_col = col + pin_corner.y
			if pin_diag_row < 0 or pin_diag_col < 0 or pin_diag_row > 2 or pin_diag_col > 2:
				continue
			if state.form[pin_diag_row][pin_diag_col] == null:
				continue
			var pin_diag_sides = 0
			var pin_diag_corners = 0
			for pin_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var pin_other_row = pin_diag_row + pin_other.x
				var pin_other_col = pin_diag_col + pin_other.y
				if pin_other_row < 0 or pin_other_col < 0 or pin_other_row > 2 or pin_other_col > 2:
					continue
				if state.form[pin_other_row][pin_other_col] != null:
					pin_diag_sides += 1
			for pin_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var pin_other_row = pin_diag_row + pin_other.x
				var pin_other_col = pin_diag_col + pin_other.y
				if pin_other_row < 0 or pin_other_col < 0 or pin_other_row > 2 or pin_other_col > 2:
					continue
				if pin_other_row == row and pin_other_col == col:
					continue
				if state.form[pin_other_row][pin_other_col] != null:
					pin_diag_corners += 1
			if pin_diag_corners == 2 and pin_diag_sides == 4:
				guess += 2
			elif pin_diag_corners == 3 and pin_diag_sides == 4:
				guess -= 2
	if rule == "double_hitch_blank":
		var hitchb_before_row = row
		var hitchb_before_col = col - 2
		while hitchb_before_col < 0:
			hitchb_before_row -= 1
			hitchb_before_col += 3
		var hitchb_after_row = row
		var hitchb_after_col = col + 1
		while hitchb_after_col > 2:
			hitchb_after_row += 1
			hitchb_after_col -= 3
		var hitchb_before_empty = hitchb_before_row >= 0 and state.form[hitchb_before_row][hitchb_before_col] == null
		var hitchb_after_empty = hitchb_after_row <= 2 and state.form[hitchb_after_row][hitchb_after_col] == null
		if hitchb_before_empty and hitchb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var hitchb_prior_row = row
		var hitchb_prior_col = col - 1
		while hitchb_prior_col < 0:
			hitchb_prior_row -= 1
			hitchb_prior_col += 3
		if hitchb_prior_row >= 0 and state.form[hitchb_prior_row][hitchb_prior_col] != null:
			var hitchb_prior = state.form[hitchb_prior_row][hitchb_prior_col]
			var hitchb_prior_before_row = hitchb_prior_row
			var hitchb_prior_before_col = hitchb_prior_col - 2
			while hitchb_prior_before_col < 0:
				hitchb_prior_before_row -= 1
				hitchb_prior_before_col += 3
			if hitchb_prior_before_row >= 0 and state.form[hitchb_prior_before_row][hitchb_prior_before_col] == null:
				guess -= _stamp_number(state, String(hitchb_prior["card_id"]), hitchb_prior_row, hitchb_prior_col)
		var hitchb_later_row = row
		var hitchb_later_col = col + 2
		while hitchb_later_col > 2:
			hitchb_later_row += 1
			hitchb_later_col -= 3
		if hitchb_later_row <= 2 and state.form[hitchb_later_row][hitchb_later_col] != null:
			var hitchb_later = state.form[hitchb_later_row][hitchb_later_col]
			var hitchb_later_after_row = hitchb_later_row
			var hitchb_later_after_col = hitchb_later_col + 1
			while hitchb_later_after_col > 2:
				hitchb_later_after_row += 1
				hitchb_later_after_col -= 3
			if hitchb_later_after_row <= 2 and state.form[hitchb_later_after_row][hitchb_later_after_col] == null:
				guess -= _stamp_number(state, String(hitchb_later["card_id"]), hitchb_later_row, hitchb_later_col)
	if rule == "drop_if_gouge_count":
		var gouge_filled = 0
		for gouge_row in 3:
			for gouge_col in 3:
				if state.form[gouge_row][gouge_col] != null:
					gouge_filled += 1
		var gouge_next = gouge_filled + 1
		if gouge_next == 3 or gouge_next == 6:
			guess -= 4
		elif gouge_filled == 3 or gouge_filled == 6:
			guess += 5
	if rule == "double_bight_fill":
		var bight_before_row = row
		var bight_before_col = col - 3
		while bight_before_col < 0:
			bight_before_row -= 1
			bight_before_col += 3
		var bight_after_row = row
		var bight_after_col = col + 1
		while bight_after_col > 2:
			bight_after_row += 1
			bight_after_col -= 3
		var bight_before_filled = bight_before_row >= 0 and state.form[bight_before_row][bight_before_col] != null
		var bight_after_filled = bight_after_row <= 2 and state.form[bight_after_row][bight_after_col] != null
		if bight_before_filled and bight_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var bight_prior_row = row
		var bight_prior_col = col - 1
		while bight_prior_col < 0:
			bight_prior_row -= 1
			bight_prior_col += 3
		if bight_prior_row >= 0 and state.form[bight_prior_row][bight_prior_col] != null:
			var bight_prior = state.form[bight_prior_row][bight_prior_col]
			var bight_prior_before_row = bight_prior_row
			var bight_prior_before_col = bight_prior_col - 3
			while bight_prior_before_col < 0:
				bight_prior_before_row -= 1
				bight_prior_before_col += 3
			if bight_prior_before_row >= 0 and state.form[bight_prior_before_row][bight_prior_before_col] != null:
				guess += _stamp_number(state, String(bight_prior["card_id"]), bight_prior_row, bight_prior_col)
		var bight_later_row = row
		var bight_later_col = col + 3
		while bight_later_col > 2:
			bight_later_row += 1
			bight_later_col -= 3
		if bight_later_row <= 2 and state.form[bight_later_row][bight_later_col] != null:
			var bight_later = state.form[bight_later_row][bight_later_col]
			var bight_later_after_row = bight_later_row
			var bight_later_after_col = bight_later_col + 1
			while bight_later_after_col > 2:
				bight_later_after_row += 1
				bight_later_after_col -= 3
			if bight_later_after_row <= 2 and state.form[bight_later_after_row][bight_later_after_col] != null:
				guess += _stamp_number(state, String(bight_later["card_id"]), bight_later_row, bight_later_col)
	if rule == "yield_brad_pay":
		var brad_sides = 0
		var brad_corners = 0
		for brad_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var brad_side_row = row + brad_side.x
			var brad_side_col = col + brad_side.y
			if brad_side_row < 0 or brad_side_col < 0 or brad_side_row > 2 or brad_side_col > 2:
				continue
			if state.form[brad_side_row][brad_side_col] != null:
				brad_sides += 1
		for brad_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var brad_corner_row = row + brad_corner.x
			var brad_corner_col = col + brad_corner.y
			if brad_corner_row < 0 or brad_corner_col < 0 or brad_corner_row > 2 or brad_corner_col > 2:
				continue
			if state.form[brad_corner_row][brad_corner_col] != null:
				brad_corners += 1
		if brad_sides == 1 and brad_corners == 4:
			guess += 4
		else:
			guess -= 1
		for brad_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var brad_near_row = row + brad_side.x
			var brad_near_col = col + brad_side.y
			if brad_near_row < 0 or brad_near_col < 0 or brad_near_row > 2 or brad_near_col > 2:
				continue
			if state.form[brad_near_row][brad_near_col] == null:
				continue
			var brad_other_sides = 0
			var brad_other_corners = 0
			for brad_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var brad_other_row = brad_near_row + brad_other.x
				var brad_other_col = brad_near_col + brad_other.y
				if brad_other_row < 0 or brad_other_col < 0 or brad_other_row > 2 or brad_other_col > 2:
					continue
				if brad_other_row == row and brad_other_col == col:
					continue
				if state.form[brad_other_row][brad_other_col] != null:
					brad_other_sides += 1
			for brad_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var brad_other_row = brad_near_row + brad_other.x
				var brad_other_col = brad_near_col + brad_other.y
				if brad_other_row < 0 or brad_other_col < 0 or brad_other_row > 2 or brad_other_col > 2:
					continue
				if state.form[brad_other_row][brad_other_col] != null:
					brad_other_corners += 1
			if brad_other_sides == 0 and brad_other_corners == 4:
				guess += 2
			elif brad_other_sides == 1 and brad_other_corners == 4:
				guess -= 2
		for brad_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var brad_diag_row = row + brad_corner.x
			var brad_diag_col = col + brad_corner.y
			if brad_diag_row < 0 or brad_diag_col < 0 or brad_diag_row > 2 or brad_diag_col > 2:
				continue
			if state.form[brad_diag_row][brad_diag_col] == null:
				continue
			var brad_diag_sides = 0
			var brad_diag_corners = 0
			for brad_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var brad_other_row = brad_diag_row + brad_other.x
				var brad_other_col = brad_diag_col + brad_other.y
				if brad_other_row < 0 or brad_other_col < 0 or brad_other_row > 2 or brad_other_col > 2:
					continue
				if state.form[brad_other_row][brad_other_col] != null:
					brad_diag_sides += 1
			for brad_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var brad_other_row = brad_diag_row + brad_other.x
				var brad_other_col = brad_diag_col + brad_other.y
				if brad_other_row < 0 or brad_other_col < 0 or brad_other_row > 2 or brad_other_col > 2:
					continue
				if brad_other_row == row and brad_other_col == col:
					continue
				if state.form[brad_other_row][brad_other_col] != null:
					brad_diag_corners += 1
			if brad_diag_corners == 3 and brad_diag_sides == 1:
				guess += 2
			elif brad_diag_corners == 4 and brad_diag_sides == 1:
				guess -= 2
	if rule == "double_bight_blank":
		var bightb_before_row = row
		var bightb_before_col = col - 3
		while bightb_before_col < 0:
			bightb_before_row -= 1
			bightb_before_col += 3
		var bightb_after_row = row
		var bightb_after_col = col + 1
		while bightb_after_col > 2:
			bightb_after_row += 1
			bightb_after_col -= 3
		var bightb_before_empty = bightb_before_row >= 0 and state.form[bightb_before_row][bightb_before_col] == null
		var bightb_after_empty = bightb_after_row <= 2 and state.form[bightb_after_row][bightb_after_col] == null
		if bightb_before_empty and bightb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var bightb_prior_row = row
		var bightb_prior_col = col - 1
		while bightb_prior_col < 0:
			bightb_prior_row -= 1
			bightb_prior_col += 3
		if bightb_prior_row >= 0 and state.form[bightb_prior_row][bightb_prior_col] != null:
			var bightb_prior = state.form[bightb_prior_row][bightb_prior_col]
			var bightb_prior_before_row = bightb_prior_row
			var bightb_prior_before_col = bightb_prior_col - 3
			while bightb_prior_before_col < 0:
				bightb_prior_before_row -= 1
				bightb_prior_before_col += 3
			if bightb_prior_before_row >= 0 and state.form[bightb_prior_before_row][bightb_prior_before_col] == null:
				guess -= _stamp_number(state, String(bightb_prior["card_id"]), bightb_prior_row, bightb_prior_col)
		var bightb_later_row = row
		var bightb_later_col = col + 3
		while bightb_later_col > 2:
			bightb_later_row += 1
			bightb_later_col -= 3
		if bightb_later_row <= 2 and state.form[bightb_later_row][bightb_later_col] != null:
			var bightb_later = state.form[bightb_later_row][bightb_later_col]
			var bightb_later_after_row = bightb_later_row
			var bightb_later_after_col = bightb_later_col + 1
			while bightb_later_after_col > 2:
				bightb_later_after_row += 1
				bightb_later_after_col -= 3
			if bightb_later_after_row <= 2 and state.form[bightb_later_after_row][bightb_later_after_col] == null:
				guess -= _stamp_number(state, String(bightb_later["card_id"]), bightb_later_row, bightb_later_col)
	if rule == "drop_if_kerf_count":
		var kerf_filled = 0
		for kerf_row in 3:
			for kerf_col in 3:
				if state.form[kerf_row][kerf_col] != null:
					kerf_filled += 1
		var kerf_next = kerf_filled + 1
		if kerf_next == 4 or kerf_next == 7:
			guess -= 4
		elif kerf_filled == 4 or kerf_filled == 7:
			guess += 5
	if rule == "double_crook_fill":
		var crook_before_row = row
		var crook_before_col = col - 4
		while crook_before_col < 0:
			crook_before_row -= 1
			crook_before_col += 3
		var crook_after_row = row
		var crook_after_col = col + 1
		while crook_after_col > 2:
			crook_after_row += 1
			crook_after_col -= 3
		var crook_before_filled = crook_before_row >= 0 and state.form[crook_before_row][crook_before_col] != null
		var crook_after_filled = crook_after_row <= 2 and state.form[crook_after_row][crook_after_col] != null
		if crook_before_filled and crook_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var crook_prior_row = row
		var crook_prior_col = col - 1
		while crook_prior_col < 0:
			crook_prior_row -= 1
			crook_prior_col += 3
		if crook_prior_row >= 0 and state.form[crook_prior_row][crook_prior_col] != null:
			var crook_prior = state.form[crook_prior_row][crook_prior_col]
			var crook_prior_before_row = crook_prior_row
			var crook_prior_before_col = crook_prior_col - 4
			while crook_prior_before_col < 0:
				crook_prior_before_row -= 1
				crook_prior_before_col += 3
			if crook_prior_before_row >= 0 and state.form[crook_prior_before_row][crook_prior_before_col] != null:
				guess += _stamp_number(state, String(crook_prior["card_id"]), crook_prior_row, crook_prior_col)
		var crook_later_row = row
		var crook_later_col = col + 4
		while crook_later_col > 2:
			crook_later_row += 1
			crook_later_col -= 3
		if crook_later_row <= 2 and state.form[crook_later_row][crook_later_col] != null:
			var crook_later = state.form[crook_later_row][crook_later_col]
			var crook_later_after_row = crook_later_row
			var crook_later_after_col = crook_later_col + 1
			while crook_later_after_col > 2:
				crook_later_after_row += 1
				crook_later_after_col -= 3
			if crook_later_after_row <= 2 and state.form[crook_later_after_row][crook_later_after_col] != null:
				guess += _stamp_number(state, String(crook_later["card_id"]), crook_later_row, crook_later_col)
	if rule == "yield_rivet_pay":
		var rivet_sides = 0
		var rivet_corners = 0
		for rivet_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var rivet_side_row = row + rivet_side.x
			var rivet_side_col = col + rivet_side.y
			if rivet_side_row < 0 or rivet_side_col < 0 or rivet_side_row > 2 or rivet_side_col > 2:
				continue
			if state.form[rivet_side_row][rivet_side_col] != null:
				rivet_sides += 1
		for rivet_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var rivet_corner_row = row + rivet_corner.x
			var rivet_corner_col = col + rivet_corner.y
			if rivet_corner_row < 0 or rivet_corner_col < 0 or rivet_corner_row > 2 or rivet_corner_col > 2:
				continue
			if state.form[rivet_corner_row][rivet_corner_col] != null:
				rivet_corners += 1
		if rivet_sides == 2 and rivet_corners == 4:
			guess += 4
		else:
			guess -= 1
		for rivet_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var rivet_near_row = row + rivet_side.x
			var rivet_near_col = col + rivet_side.y
			if rivet_near_row < 0 or rivet_near_col < 0 or rivet_near_row > 2 or rivet_near_col > 2:
				continue
			if state.form[rivet_near_row][rivet_near_col] == null:
				continue
			var rivet_other_sides = 0
			var rivet_other_corners = 0
			for rivet_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var rivet_other_row = rivet_near_row + rivet_other.x
				var rivet_other_col = rivet_near_col + rivet_other.y
				if rivet_other_row < 0 or rivet_other_col < 0 or rivet_other_row > 2 or rivet_other_col > 2:
					continue
				if rivet_other_row == row and rivet_other_col == col:
					continue
				if state.form[rivet_other_row][rivet_other_col] != null:
					rivet_other_sides += 1
			for rivet_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var rivet_other_row = rivet_near_row + rivet_other.x
				var rivet_other_col = rivet_near_col + rivet_other.y
				if rivet_other_row < 0 or rivet_other_col < 0 or rivet_other_row > 2 or rivet_other_col > 2:
					continue
				if state.form[rivet_other_row][rivet_other_col] != null:
					rivet_other_corners += 1
			if rivet_other_sides == 1 and rivet_other_corners == 4:
				guess += 2
			elif rivet_other_sides == 2 and rivet_other_corners == 4:
				guess -= 2
		for rivet_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var rivet_diag_row = row + rivet_corner.x
			var rivet_diag_col = col + rivet_corner.y
			if rivet_diag_row < 0 or rivet_diag_col < 0 or rivet_diag_row > 2 or rivet_diag_col > 2:
				continue
			if state.form[rivet_diag_row][rivet_diag_col] == null:
				continue
			var rivet_diag_sides = 0
			var rivet_diag_corners = 0
			for rivet_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var rivet_other_row = rivet_diag_row + rivet_other.x
				var rivet_other_col = rivet_diag_col + rivet_other.y
				if rivet_other_row < 0 or rivet_other_col < 0 or rivet_other_row > 2 or rivet_other_col > 2:
					continue
				if state.form[rivet_other_row][rivet_other_col] != null:
					rivet_diag_sides += 1
			for rivet_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var rivet_other_row = rivet_diag_row + rivet_other.x
				var rivet_other_col = rivet_diag_col + rivet_other.y
				if rivet_other_row < 0 or rivet_other_col < 0 or rivet_other_row > 2 or rivet_other_col > 2:
					continue
				if rivet_other_row == row and rivet_other_col == col:
					continue
				if state.form[rivet_other_row][rivet_other_col] != null:
					rivet_diag_corners += 1
			if rivet_diag_corners == 3 and rivet_diag_sides == 2:
				guess += 2
			elif rivet_diag_corners == 4 and rivet_diag_sides == 2:
				guess -= 2
	if rule == "double_crook_blank":
		var crookb_before_row = row
		var crookb_before_col = col - 4
		while crookb_before_col < 0:
			crookb_before_row -= 1
			crookb_before_col += 3
		var crookb_after_row = row
		var crookb_after_col = col + 1
		while crookb_after_col > 2:
			crookb_after_row += 1
			crookb_after_col -= 3
		var crookb_before_empty = crookb_before_row >= 0 and state.form[crookb_before_row][crookb_before_col] == null
		var crookb_after_empty = crookb_after_row <= 2 and state.form[crookb_after_row][crookb_after_col] == null
		if crookb_before_empty and crookb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var crookb_prior_row = row
		var crookb_prior_col = col - 1
		while crookb_prior_col < 0:
			crookb_prior_row -= 1
			crookb_prior_col += 3
		if crookb_prior_row >= 0 and state.form[crookb_prior_row][crookb_prior_col] != null:
			var crookb_prior = state.form[crookb_prior_row][crookb_prior_col]
			var crookb_prior_before_row = crookb_prior_row
			var crookb_prior_before_col = crookb_prior_col - 4
			while crookb_prior_before_col < 0:
				crookb_prior_before_row -= 1
				crookb_prior_before_col += 3
			if crookb_prior_before_row >= 0 and state.form[crookb_prior_before_row][crookb_prior_before_col] == null:
				guess -= _stamp_number(state, String(crookb_prior["card_id"]), crookb_prior_row, crookb_prior_col)
		var crookb_later_row = row
		var crookb_later_col = col + 4
		while crookb_later_col > 2:
			crookb_later_row += 1
			crookb_later_col -= 3
		if crookb_later_row <= 2 and state.form[crookb_later_row][crookb_later_col] != null:
			var crookb_later = state.form[crookb_later_row][crookb_later_col]
			var crookb_later_after_row = crookb_later_row
			var crookb_later_after_col = crookb_later_col + 1
			while crookb_later_after_col > 2:
				crookb_later_after_row += 1
				crookb_later_after_col -= 3
			if crookb_later_after_row <= 2 and state.form[crookb_later_after_row][crookb_later_after_col] == null:
				guess -= _stamp_number(state, String(crookb_later["card_id"]), crookb_later_row, crookb_later_col)
	if rule == "drop_if_ream_count":
		var ream_filled = 0
		for ream_row in 3:
			for ream_col in 3:
				if state.form[ream_row][ream_col] != null:
					ream_filled += 1
		var ream_next = ream_filled + 1
		if ream_next == 5 or ream_next == 8:
			guess -= 4
		elif ream_filled == 5 or ream_filled == 8:
			guess += 5
	if rule == "double_bend_fill":
		var bend_before_row = row
		var bend_before_col = col - 5
		while bend_before_col < 0:
			bend_before_row -= 1
			bend_before_col += 3
		var bend_after_row = row
		var bend_after_col = col + 1
		while bend_after_col > 2:
			bend_after_row += 1
			bend_after_col -= 3
		var bend_before_filled = bend_before_row >= 0 and state.form[bend_before_row][bend_before_col] != null
		var bend_after_filled = bend_after_row <= 2 and state.form[bend_after_row][bend_after_col] != null
		if bend_before_filled and bend_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var bend_prior_row = row
		var bend_prior_col = col - 1
		while bend_prior_col < 0:
			bend_prior_row -= 1
			bend_prior_col += 3
		if bend_prior_row >= 0 and state.form[bend_prior_row][bend_prior_col] != null:
			var bend_prior = state.form[bend_prior_row][bend_prior_col]
			var bend_prior_before_row = bend_prior_row
			var bend_prior_before_col = bend_prior_col - 5
			while bend_prior_before_col < 0:
				bend_prior_before_row -= 1
				bend_prior_before_col += 3
			if bend_prior_before_row >= 0 and state.form[bend_prior_before_row][bend_prior_before_col] != null:
				guess += _stamp_number(state, String(bend_prior["card_id"]), bend_prior_row, bend_prior_col)
		var bend_later_row = row
		var bend_later_col = col + 5
		while bend_later_col > 2:
			bend_later_row += 1
			bend_later_col -= 3
		if bend_later_row <= 2 and state.form[bend_later_row][bend_later_col] != null:
			var bend_later = state.form[bend_later_row][bend_later_col]
			var bend_later_after_row = bend_later_row
			var bend_later_after_col = bend_later_col + 1
			while bend_later_after_col > 2:
				bend_later_after_row += 1
				bend_later_after_col -= 3
			if bend_later_after_row <= 2 and state.form[bend_later_after_row][bend_later_after_col] != null:
				guess += _stamp_number(state, String(bend_later["card_id"]), bend_later_row, bend_later_col)
	if rule == "yield_clinch_pay":
		var clinch_sides = 0
		var clinch_corners = 0
		for clinch_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var clinch_side_row = row + clinch_side.x
			var clinch_side_col = col + clinch_side.y
			if clinch_side_row < 0 or clinch_side_col < 0 or clinch_side_row > 2 or clinch_side_col > 2:
				continue
			if state.form[clinch_side_row][clinch_side_col] != null:
				clinch_sides += 1
		for clinch_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var clinch_corner_row = row + clinch_corner.x
			var clinch_corner_col = col + clinch_corner.y
			if clinch_corner_row < 0 or clinch_corner_col < 0 or clinch_corner_row > 2 or clinch_corner_col > 2:
				continue
			if state.form[clinch_corner_row][clinch_corner_col] != null:
				clinch_corners += 1
		if clinch_sides == 3 and clinch_corners == 4:
			guess += 4
		else:
			guess -= 1
		for clinch_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var clinch_near_row = row + clinch_side.x
			var clinch_near_col = col + clinch_side.y
			if clinch_near_row < 0 or clinch_near_col < 0 or clinch_near_row > 2 or clinch_near_col > 2:
				continue
			if state.form[clinch_near_row][clinch_near_col] == null:
				continue
			var clinch_other_sides = 0
			var clinch_other_corners = 0
			for clinch_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var clinch_other_row = clinch_near_row + clinch_other.x
				var clinch_other_col = clinch_near_col + clinch_other.y
				if clinch_other_row < 0 or clinch_other_col < 0 or clinch_other_row > 2 or clinch_other_col > 2:
					continue
				if clinch_other_row == row and clinch_other_col == col:
					continue
				if state.form[clinch_other_row][clinch_other_col] != null:
					clinch_other_sides += 1
			for clinch_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var clinch_other_row = clinch_near_row + clinch_other.x
				var clinch_other_col = clinch_near_col + clinch_other.y
				if clinch_other_row < 0 or clinch_other_col < 0 or clinch_other_row > 2 or clinch_other_col > 2:
					continue
				if state.form[clinch_other_row][clinch_other_col] != null:
					clinch_other_corners += 1
			if clinch_other_sides == 2 and clinch_other_corners == 4:
				guess += 2
			elif clinch_other_sides == 3 and clinch_other_corners == 4:
				guess -= 2
		for clinch_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var clinch_diag_row = row + clinch_corner.x
			var clinch_diag_col = col + clinch_corner.y
			if clinch_diag_row < 0 or clinch_diag_col < 0 or clinch_diag_row > 2 or clinch_diag_col > 2:
				continue
			if state.form[clinch_diag_row][clinch_diag_col] == null:
				continue
			var clinch_diag_sides = 0
			var clinch_diag_corners = 0
			for clinch_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var clinch_other_row = clinch_diag_row + clinch_other.x
				var clinch_other_col = clinch_diag_col + clinch_other.y
				if clinch_other_row < 0 or clinch_other_col < 0 or clinch_other_row > 2 or clinch_other_col > 2:
					continue
				if state.form[clinch_other_row][clinch_other_col] != null:
					clinch_diag_sides += 1
			for clinch_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var clinch_other_row = clinch_diag_row + clinch_other.x
				var clinch_other_col = clinch_diag_col + clinch_other.y
				if clinch_other_row < 0 or clinch_other_col < 0 or clinch_other_row > 2 or clinch_other_col > 2:
					continue
				if clinch_other_row == row and clinch_other_col == col:
					continue
				if state.form[clinch_other_row][clinch_other_col] != null:
					clinch_diag_corners += 1
			if clinch_diag_corners == 3 and clinch_diag_sides == 3:
				guess += 2
			elif clinch_diag_corners == 4 and clinch_diag_sides == 3:
				guess -= 2
	if rule == "double_bend_blank":
		var bendb_before_row = row
		var bendb_before_col = col - 5
		while bendb_before_col < 0:
			bendb_before_row -= 1
			bendb_before_col += 3
		var bendb_after_row = row
		var bendb_after_col = col + 1
		while bendb_after_col > 2:
			bendb_after_row += 1
			bendb_after_col -= 3
		var bendb_before_empty = bendb_before_row >= 0 and state.form[bendb_before_row][bendb_before_col] == null
		var bendb_after_empty = bendb_after_row <= 2 and state.form[bendb_after_row][bendb_after_col] == null
		if bendb_before_empty and bendb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var bendb_prior_row = row
		var bendb_prior_col = col - 1
		while bendb_prior_col < 0:
			bendb_prior_row -= 1
			bendb_prior_col += 3
		if bendb_prior_row >= 0 and state.form[bendb_prior_row][bendb_prior_col] != null:
			var bendb_prior = state.form[bendb_prior_row][bendb_prior_col]
			var bendb_prior_before_row = bendb_prior_row
			var bendb_prior_before_col = bendb_prior_col - 5
			while bendb_prior_before_col < 0:
				bendb_prior_before_row -= 1
				bendb_prior_before_col += 3
			if bendb_prior_before_row >= 0 and state.form[bendb_prior_before_row][bendb_prior_before_col] == null:
				guess -= _stamp_number(state, String(bendb_prior["card_id"]), bendb_prior_row, bendb_prior_col)
		var bendb_later_row = row
		var bendb_later_col = col + 5
		while bendb_later_col > 2:
			bendb_later_row += 1
			bendb_later_col -= 3
		if bendb_later_row <= 2 and state.form[bendb_later_row][bendb_later_col] != null:
			var bendb_later = state.form[bendb_later_row][bendb_later_col]
			var bendb_later_after_row = bendb_later_row
			var bendb_later_after_col = bendb_later_col + 1
			while bendb_later_after_col > 2:
				bendb_later_after_row += 1
				bendb_later_after_col -= 3
			if bendb_later_after_row <= 2 and state.form[bendb_later_after_row][bendb_later_after_col] == null:
				guess -= _stamp_number(state, String(bendb_later["card_id"]), bendb_later_row, bendb_later_col)
	if rule == "drop_if_burr_count":
		var burr_filled = 0
		for burr_row in 3:
			for burr_col in 3:
				if state.form[burr_row][burr_col] != null:
					burr_filled += 1
		var burr_next = burr_filled + 1
		if burr_next == 6 or burr_next == 9:
			guess -= 4
		elif burr_filled == 6 or burr_filled == 9:
			guess += 5
	if rule == "double_kink_fill":
		var kink_before_row = row
		var kink_before_col = col - 6
		while kink_before_col < 0:
			kink_before_row -= 1
			kink_before_col += 3
		var kink_after_row = row
		var kink_after_col = col + 1
		while kink_after_col > 2:
			kink_after_row += 1
			kink_after_col -= 3
		var kink_before_filled = kink_before_row >= 0 and state.form[kink_before_row][kink_before_col] != null
		var kink_after_filled = kink_after_row <= 2 and state.form[kink_after_row][kink_after_col] != null
		if kink_before_filled and kink_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var kink_prior_row = row
		var kink_prior_col = col - 1
		while kink_prior_col < 0:
			kink_prior_row -= 1
			kink_prior_col += 3
		if kink_prior_row >= 0 and state.form[kink_prior_row][kink_prior_col] != null:
			var kink_prior = state.form[kink_prior_row][kink_prior_col]
			var kink_prior_before_row = kink_prior_row
			var kink_prior_before_col = kink_prior_col - 6
			while kink_prior_before_col < 0:
				kink_prior_before_row -= 1
				kink_prior_before_col += 3
			if kink_prior_before_row >= 0 and state.form[kink_prior_before_row][kink_prior_before_col] != null:
				guess += _stamp_number(state, String(kink_prior["card_id"]), kink_prior_row, kink_prior_col)
		var kink_later_row = row
		var kink_later_col = col + 6
		while kink_later_col > 2:
			kink_later_row += 1
			kink_later_col -= 3
		if kink_later_row <= 2 and state.form[kink_later_row][kink_later_col] != null:
			var kink_later = state.form[kink_later_row][kink_later_col]
			var kink_later_after_row = kink_later_row
			var kink_later_after_col = kink_later_col + 1
			while kink_later_after_col > 2:
				kink_later_after_row += 1
				kink_later_after_col -= 3
			if kink_later_after_row <= 2 and state.form[kink_later_after_row][kink_later_after_col] != null:
				guess += _stamp_number(state, String(kink_later["card_id"]), kink_later_row, kink_later_col)
	if rule == "yield_clench_pay":
		var clench_sides = 0
		var clench_corners = 0
		for clench_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var clench_side_row = row + clench_side.x
			var clench_side_col = col + clench_side.y
			if clench_side_row < 0 or clench_side_col < 0 or clench_side_row > 2 or clench_side_col > 2:
				continue
			if state.form[clench_side_row][clench_side_col] != null:
				clench_sides += 1
		for clench_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var clench_corner_row = row + clench_corner.x
			var clench_corner_col = col + clench_corner.y
			if clench_corner_row < 0 or clench_corner_col < 0 or clench_corner_row > 2 or clench_corner_col > 2:
				continue
			if state.form[clench_corner_row][clench_corner_col] != null:
				clench_corners += 1
		if clench_sides == 4 and clench_corners == 4:
			guess += 4
		else:
			guess -= 1
		for clench_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var clench_near_row = row + clench_side.x
			var clench_near_col = col + clench_side.y
			if clench_near_row < 0 or clench_near_col < 0 or clench_near_row > 2 or clench_near_col > 2:
				continue
			if state.form[clench_near_row][clench_near_col] == null:
				continue
			var clench_other_sides = 0
			var clench_other_corners = 0
			for clench_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var clench_other_row = clench_near_row + clench_other.x
				var clench_other_col = clench_near_col + clench_other.y
				if clench_other_row < 0 or clench_other_col < 0 or clench_other_row > 2 or clench_other_col > 2:
					continue
				if clench_other_row == row and clench_other_col == col:
					continue
				if state.form[clench_other_row][clench_other_col] != null:
					clench_other_sides += 1
			for clench_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var clench_other_row = clench_near_row + clench_other.x
				var clench_other_col = clench_near_col + clench_other.y
				if clench_other_row < 0 or clench_other_col < 0 or clench_other_row > 2 or clench_other_col > 2:
					continue
				if state.form[clench_other_row][clench_other_col] != null:
					clench_other_corners += 1
			if clench_other_sides == 3 and clench_other_corners == 4:
				guess += 2
			elif clench_other_sides == 4 and clench_other_corners == 4:
				guess -= 2
		for clench_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var clench_diag_row = row + clench_corner.x
			var clench_diag_col = col + clench_corner.y
			if clench_diag_row < 0 or clench_diag_col < 0 or clench_diag_row > 2 or clench_diag_col > 2:
				continue
			if state.form[clench_diag_row][clench_diag_col] == null:
				continue
			var clench_diag_sides = 0
			var clench_diag_corners = 0
			for clench_other in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				var clench_other_row = clench_diag_row + clench_other.x
				var clench_other_col = clench_diag_col + clench_other.y
				if clench_other_row < 0 or clench_other_col < 0 or clench_other_row > 2 or clench_other_col > 2:
					continue
				if state.form[clench_other_row][clench_other_col] != null:
					clench_diag_sides += 1
			for clench_other in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
				var clench_other_row = clench_diag_row + clench_other.x
				var clench_other_col = clench_diag_col + clench_other.y
				if clench_other_row < 0 or clench_other_col < 0 or clench_other_row > 2 or clench_other_col > 2:
					continue
				if clench_other_row == row and clench_other_col == col:
					continue
				if state.form[clench_other_row][clench_other_col] != null:
					clench_diag_corners += 1
			if clench_diag_corners == 3 and clench_diag_sides == 4:
				guess += 2
			elif clench_diag_corners == 4 and clench_diag_sides == 4:
				guess -= 2
	if rule == "double_kink_blank":
		var kinkb_before_row = row
		var kinkb_before_col = col - 6
		while kinkb_before_col < 0:
			kinkb_before_row -= 1
			kinkb_before_col += 3
		var kinkb_after_row = row
		var kinkb_after_col = col + 1
		while kinkb_after_col > 2:
			kinkb_after_row += 1
			kinkb_after_col -= 3
		var kinkb_before_empty = kinkb_before_row >= 0 and state.form[kinkb_before_row][kinkb_before_col] == null
		var kinkb_after_empty = kinkb_after_row <= 2 and state.form[kinkb_after_row][kinkb_after_col] == null
		if kinkb_before_empty and kinkb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var kinkb_prior_row = row
		var kinkb_prior_col = col - 1
		while kinkb_prior_col < 0:
			kinkb_prior_row -= 1
			kinkb_prior_col += 3
		if kinkb_prior_row >= 0 and state.form[kinkb_prior_row][kinkb_prior_col] != null:
			var kinkb_prior = state.form[kinkb_prior_row][kinkb_prior_col]
			var kinkb_prior_before_row = kinkb_prior_row
			var kinkb_prior_before_col = kinkb_prior_col - 6
			while kinkb_prior_before_col < 0:
				kinkb_prior_before_row -= 1
				kinkb_prior_before_col += 3
			if kinkb_prior_before_row >= 0 and state.form[kinkb_prior_before_row][kinkb_prior_before_col] == null:
				guess -= _stamp_number(state, String(kinkb_prior["card_id"]), kinkb_prior_row, kinkb_prior_col)
		var kinkb_later_row = row
		var kinkb_later_col = col + 6
		while kinkb_later_col > 2:
			kinkb_later_row += 1
			kinkb_later_col -= 3
		if kinkb_later_row <= 2 and state.form[kinkb_later_row][kinkb_later_col] != null:
			var kinkb_later = state.form[kinkb_later_row][kinkb_later_col]
			var kinkb_later_after_row = kinkb_later_row
			var kinkb_later_after_col = kinkb_later_col + 1
			while kinkb_later_after_col > 2:
				kinkb_later_after_row += 1
				kinkb_later_after_col -= 3
			if kinkb_later_after_row <= 2 and state.form[kinkb_later_after_row][kinkb_later_after_col] == null:
				guess -= _stamp_number(state, String(kinkb_later["card_id"]), kinkb_later_row, kinkb_later_col)
	if rule == "drop_if_chamfer_count":
		var chamfer_filled = 0
		for chamfer_row in 3:
			for chamfer_col in 3:
				if state.form[chamfer_row][chamfer_col] != null:
					chamfer_filled += 1
		var chamfer_next = chamfer_filled + 1
		if chamfer_next == 7 or chamfer_next == 10:
			guess -= 4
		elif chamfer_filled == 7 or chamfer_filled == 10:
			guess += 5
	if rule == "double_nick_fill":
		var nick_before_row = row
		var nick_before_col = col - 7
		while nick_before_col < 0:
			nick_before_row -= 1
			nick_before_col += 3
		var nick_after_row = row
		var nick_after_col = col + 1
		while nick_after_col > 2:
			nick_after_row += 1
			nick_after_col -= 3
		var nick_before_filled = nick_before_row >= 0 and state.form[nick_before_row][nick_before_col] != null
		var nick_after_filled = nick_after_row <= 2 and state.form[nick_after_row][nick_after_col] != null
		if nick_before_filled and nick_after_filled:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var nick_prior_row = row
		var nick_prior_col = col - 1
		while nick_prior_col < 0:
			nick_prior_row -= 1
			nick_prior_col += 3
		if nick_prior_row >= 0 and state.form[nick_prior_row][nick_prior_col] != null:
			var nick_prior = state.form[nick_prior_row][nick_prior_col]
			var nick_prior_before_row = nick_prior_row
			var nick_prior_before_col = nick_prior_col - 7
			while nick_prior_before_col < 0:
				nick_prior_before_row -= 1
				nick_prior_before_col += 3
			if nick_prior_before_row >= 0 and state.form[nick_prior_before_row][nick_prior_before_col] != null:
				guess += _stamp_number(state, String(nick_prior["card_id"]), nick_prior_row, nick_prior_col)
		var nick_later_row = row
		var nick_later_col = col + 7
		while nick_later_col > 2:
			nick_later_row += 1
			nick_later_col -= 3
		if nick_later_row <= 2 and state.form[nick_later_row][nick_later_col] != null:
			var nick_later = state.form[nick_later_row][nick_later_col]
			var nick_later_after_row = nick_later_row
			var nick_later_after_col = nick_later_col + 1
			while nick_later_after_col > 2:
				nick_later_after_row += 1
				nick_later_after_col -= 3
			if nick_later_after_row <= 2 and state.form[nick_later_after_row][nick_later_after_col] != null:
				guess += _stamp_number(state, String(nick_later["card_id"]), nick_later_row, nick_later_col)
	if rule == "yield_stake_pay":
		var stake_sides = 0
		var stake_corners = 0
		for stake_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var stake_side_row = row + stake_side.x
			var stake_side_col = col + stake_side.y
			if stake_side_row < 0 or stake_side_col < 0 or stake_side_row > 2 or stake_side_col > 2:
				continue
			if state.form[stake_side_row][stake_side_col] != null:
				stake_sides += 1
		for stake_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var stake_corner_row = row + stake_corner.x
			var stake_corner_col = col + stake_corner.y
			if stake_corner_row < 0 or stake_corner_col < 0 or stake_corner_row > 2 or stake_corner_col > 2:
				continue
			if state.form[stake_corner_row][stake_corner_col] != null:
				stake_corners += 1
		if stake_sides == 5 and stake_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_nick_blank":
		var nickb_before_row = row
		var nickb_before_col = col - 7
		while nickb_before_col < 0:
			nickb_before_row -= 1
			nickb_before_col += 3
		var nickb_after_row = row
		var nickb_after_col = col + 1
		while nickb_after_col > 2:
			nickb_after_row += 1
			nickb_after_col -= 3
		var nickb_before_empty = nickb_before_row >= 0 and state.form[nickb_before_row][nickb_before_col] == null
		var nickb_after_empty = nickb_after_row <= 2 and state.form[nickb_after_row][nickb_after_col] == null
		if nickb_before_empty and nickb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
		else:
			guess -= 4
		var nickb_prior_row = row
		var nickb_prior_col = col - 1
		while nickb_prior_col < 0:
			nickb_prior_row -= 1
			nickb_prior_col += 3
		if nickb_prior_row >= 0 and state.form[nickb_prior_row][nickb_prior_col] != null:
			var nickb_prior = state.form[nickb_prior_row][nickb_prior_col]
			var nickb_prior_before_row = nickb_prior_row
			var nickb_prior_before_col = nickb_prior_col - 7
			while nickb_prior_before_col < 0:
				nickb_prior_before_row -= 1
				nickb_prior_before_col += 3
			if nickb_prior_before_row >= 0 and state.form[nickb_prior_before_row][nickb_prior_before_col] == null:
				guess -= _stamp_number(state, String(nickb_prior["card_id"]), nickb_prior_row, nickb_prior_col)
		var nickb_later_row = row
		var nickb_later_col = col + 7
		while nickb_later_col > 2:
			nickb_later_row += 1
			nickb_later_col -= 3
		if nickb_later_row <= 2 and state.form[nickb_later_row][nickb_later_col] != null:
			var nickb_later = state.form[nickb_later_row][nickb_later_col]
			var nickb_later_after_row = nickb_later_row
			var nickb_later_after_col = nickb_later_col + 1
			while nickb_later_after_col > 2:
				nickb_later_after_row += 1
				nickb_later_after_col -= 3
			if nickb_later_after_row <= 2 and state.form[nickb_later_after_row][nickb_later_after_col] == null:
				guess -= _stamp_number(state, String(nickb_later["card_id"]), nickb_later_row, nickb_later_col)
	if rule == "drop_if_broach_count":
		var broach_filled = 0
		for broach_row in 3:
			for broach_col in 3:
				if state.form[broach_row][broach_col] != null:
					broach_filled += 1
		var broach_next = broach_filled + 1
		if broach_next == 8 or broach_next == 11:
			guess -= 4
		elif broach_filled == 8 or broach_filled == 11:
			guess += 5
	if rule == "double_jog_fill":
		var jog_before_row = row
		var jog_before_col = col - 8
		while jog_before_col < 0:
			jog_before_row -= 1
			jog_before_col += 3
		var jog_after_row = row
		var jog_after_col = col + 1
		while jog_after_col > 2:
			jog_after_row += 1
			jog_after_col -= 3
		var jog_before_filled = jog_before_row >= 0 and state.form[jog_before_row][jog_before_col] != null
		var jog_after_filled = jog_after_row <= 2 and state.form[jog_after_row][jog_after_col] != null
		if jog_before_filled and jog_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_peen_pay":
		var peen_sides = 0
		var peen_corners = 0
		for peen_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var peen_side_row = row + peen_side.x
			var peen_side_col = col + peen_side.y
			if peen_side_row < 0 or peen_side_col < 0 or peen_side_row > 2 or peen_side_col > 2:
				continue
			if state.form[peen_side_row][peen_side_col] != null:
				peen_sides += 1
		for peen_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var peen_corner_row = row + peen_corner.x
			var peen_corner_col = col + peen_corner.y
			if peen_corner_row < 0 or peen_corner_col < 0 or peen_corner_row > 2 or peen_corner_col > 2:
				continue
			if state.form[peen_corner_row][peen_corner_col] != null:
				peen_corners += 1
		if peen_sides == 6 and peen_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_jog_blank":
		var jogb_before_row = row
		var jogb_before_col = col - 8
		while jogb_before_col < 0:
			jogb_before_row -= 1
			jogb_before_col += 3
		var jogb_after_row = row
		var jogb_after_col = col + 1
		while jogb_after_col > 2:
			jogb_after_row += 1
			jogb_after_col -= 3
		var jogb_before_empty = jogb_before_row >= 0 and state.form[jogb_before_row][jogb_before_col] == null
		var jogb_after_empty = jogb_after_row <= 2 and state.form[jogb_after_row][jogb_after_col] == null
		if jogb_before_empty and jogb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_crible_count":
		var crible_filled = 0
		for crible_row in 3:
			for crible_col in 3:
				if state.form[crible_row][crible_col] != null:
					crible_filled += 1
		var crible_next = crible_filled + 1
		if crible_next == 150 or crible_next == 153:
			guess -= 4
		elif crible_filled == 150 or crible_filled == 153:
			guess += 5
	if rule == "double_fluting_fill":
		var fluting_before_row = row
		var fluting_before_col = col - 57
		while fluting_before_col < 0:
			fluting_before_row -= 1
			fluting_before_col += 3
		var fluting_after_row = row
		var fluting_after_col = col + 1
		while fluting_after_col > 2:
			fluting_after_row += 1
			fluting_after_col -= 3
		var fluting_before_filled = fluting_before_row >= 0 and state.form[fluting_before_row][fluting_before_col] != null
		var fluting_after_filled = fluting_after_row <= 2 and state.form[fluting_after_row][fluting_after_col] != null
		if fluting_before_filled and fluting_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_granulation_pay":
		var granulation_sides = 0
		var granulation_corners = 0
		for granulation_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var granulation_side_row = row + granulation_side.x
			var granulation_side_col = col + granulation_side.y
			if granulation_side_row < 0 or granulation_side_col < 0 or granulation_side_row > 2 or granulation_side_col > 2:
				continue
			if state.form[granulation_side_row][granulation_side_col] != null:
				granulation_sides += 1
		for granulation_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var granulation_corner_row = row + granulation_corner.x
			var granulation_corner_col = col + granulation_corner.y
			if granulation_corner_row < 0 or granulation_corner_col < 0 or granulation_corner_row > 2 or granulation_corner_col > 2:
				continue
			if state.form[granulation_corner_row][granulation_corner_col] != null:
				granulation_corners += 1
		if granulation_sides == 55 and granulation_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_fluting_blank":
		var flutingb_before_row = row
		var flutingb_before_col = col - 57
		while flutingb_before_col < 0:
			flutingb_before_row -= 1
			flutingb_before_col += 3
		var flutingb_after_row = row
		var flutingb_after_col = col + 1
		while flutingb_after_col > 2:
			flutingb_after_row += 1
			flutingb_after_col -= 3
		var flutingb_before_empty = flutingb_before_row >= 0 and state.form[flutingb_before_row][flutingb_before_col] == null
		var flutingb_after_empty = flutingb_after_row <= 2 and state.form[flutingb_after_row][flutingb_after_col] == null
		if flutingb_before_empty and flutingb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_dabber_count":
		var dabber_filled = 0
		for dabber_row in 3:
			for dabber_col in 3:
				if state.form[dabber_row][dabber_col] != null:
					dabber_filled += 1
		var dabber_next = dabber_filled + 1
		if dabber_next == 146 or dabber_next == 149:
			guess -= 4
		elif dabber_filled == 146 or dabber_filled == 149:
			guess += 5
	if rule == "double_bolection_fill":
		var bolection_before_row = row
		var bolection_before_col = col - 56
		while bolection_before_col < 0:
			bolection_before_row -= 1
			bolection_before_col += 3
		var bolection_after_row = row
		var bolection_after_col = col + 1
		while bolection_after_col > 2:
			bolection_after_row += 1
			bolection_after_col -= 3
		var bolection_before_filled = bolection_before_row >= 0 and state.form[bolection_before_row][bolection_before_col] != null
		var bolection_after_filled = bolection_after_row <= 2 and state.form[bolection_after_row][bolection_after_col] != null
		if bolection_before_filled and bolection_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_niello_pay":
		var niello_sides = 0
		var niello_corners = 0
		for niello_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var niello_side_row = row + niello_side.x
			var niello_side_col = col + niello_side.y
			if niello_side_row < 0 or niello_side_col < 0 or niello_side_row > 2 or niello_side_col > 2:
				continue
			if state.form[niello_side_row][niello_side_col] != null:
				niello_sides += 1
		for niello_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var niello_corner_row = row + niello_corner.x
			var niello_corner_col = col + niello_corner.y
			if niello_corner_row < 0 or niello_corner_col < 0 or niello_corner_row > 2 or niello_corner_col > 2:
				continue
			if state.form[niello_corner_row][niello_corner_col] != null:
				niello_corners += 1
		if niello_sides == 54 and niello_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_bolection_blank":
		var bolectionb_before_row = row
		var bolectionb_before_col = col - 56
		while bolectionb_before_col < 0:
			bolectionb_before_row -= 1
			bolectionb_before_col += 3
		var bolectionb_after_row = row
		var bolectionb_after_col = col + 1
		while bolectionb_after_col > 2:
			bolectionb_after_row += 1
			bolectionb_after_col -= 3
		var bolectionb_before_empty = bolectionb_before_row >= 0 and state.form[bolectionb_before_row][bolectionb_before_col] == null
		var bolectionb_after_empty = bolectionb_after_row <= 2 and state.form[bolectionb_after_row][bolectionb_after_col] == null
		if bolectionb_before_empty and bolectionb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_foulbite_count":
		var foulbite_filled = 0
		for foulbite_row in 3:
			for foulbite_col in 3:
				if state.form[foulbite_row][foulbite_col] != null:
					foulbite_filled += 1
		var foulbite_next = foulbite_filled + 1
		if foulbite_next == 142 or foulbite_next == 145:
			guess -= 4
		elif foulbite_filled == 142 or foulbite_filled == 145:
			guess += 5
	if rule == "double_cable_fill":
		var cable_before_row = row
		var cable_before_col = col - 55
		while cable_before_col < 0:
			cable_before_row -= 1
			cable_before_col += 3
		var cable_after_row = row
		var cable_after_col = col + 1
		while cable_after_col > 2:
			cable_after_row += 1
			cable_after_col -= 3
		var cable_before_filled = cable_before_row >= 0 and state.form[cable_before_row][cable_before_col] != null
		var cable_after_filled = cable_after_row <= 2 and state.form[cable_after_row][cable_after_col] != null
		if cable_before_filled and cable_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_filigree_pay":
		var filigree_sides = 0
		var filigree_corners = 0
		for filigree_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var filigree_side_row = row + filigree_side.x
			var filigree_side_col = col + filigree_side.y
			if filigree_side_row < 0 or filigree_side_col < 0 or filigree_side_row > 2 or filigree_side_col > 2:
				continue
			if state.form[filigree_side_row][filigree_side_col] != null:
				filigree_sides += 1
		for filigree_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var filigree_corner_row = row + filigree_corner.x
			var filigree_corner_col = col + filigree_corner.y
			if filigree_corner_row < 0 or filigree_corner_col < 0 or filigree_corner_row > 2 or filigree_corner_col > 2:
				continue
			if state.form[filigree_corner_row][filigree_corner_col] != null:
				filigree_corners += 1
		if filigree_sides == 53 and filigree_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_cable_blank":
		var cableb_before_row = row
		var cableb_before_col = col - 55
		while cableb_before_col < 0:
			cableb_before_row -= 1
			cableb_before_col += 3
		var cableb_after_row = row
		var cableb_after_col = col + 1
		while cableb_after_col > 2:
			cableb_after_row += 1
			cableb_after_col -= 3
		var cableb_before_empty = cableb_before_row >= 0 and state.form[cableb_before_row][cableb_before_col] == null
		var cableb_after_empty = cableb_after_row <= 2 and state.form[cableb_after_row][cableb_after_col] == null
		if cableb_before_empty and cableb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_tarlatan_count":
		var tarlatan_filled = 0
		for tarlatan_row in 3:
			for tarlatan_col in 3:
				if state.form[tarlatan_row][tarlatan_col] != null:
					tarlatan_filled += 1
		var tarlatan_next = tarlatan_filled + 1
		if tarlatan_next == 138 or tarlatan_next == 141:
			guess -= 4
		elif tarlatan_filled == 138 or tarlatan_filled == 141:
			guess += 5
	if rule == "double_apophyge_fill":
		var apophyge_before_row = row
		var apophyge_before_col = col - 54
		while apophyge_before_col < 0:
			apophyge_before_row -= 1
			apophyge_before_col += 3
		var apophyge_after_row = row
		var apophyge_after_col = col + 1
		while apophyge_after_col > 2:
			apophyge_after_row += 1
			apophyge_after_col -= 3
		var apophyge_before_filled = apophyge_before_row >= 0 and state.form[apophyge_before_row][apophyge_before_col] != null
		var apophyge_after_filled = apophyge_after_row <= 2 and state.form[apophyge_after_row][apophyge_after_col] != null
		if apophyge_before_filled and apophyge_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_vintage_pay":
		var vintage_sides = 0
		var vintage_corners = 0
		for vintage_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var vintage_side_row = row + vintage_side.x
			var vintage_side_col = col + vintage_side.y
			if vintage_side_row < 0 or vintage_side_col < 0 or vintage_side_row > 2 or vintage_side_col > 2:
				continue
			if state.form[vintage_side_row][vintage_side_col] != null:
				vintage_sides += 1
		for vintage_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var vintage_corner_row = row + vintage_corner.x
			var vintage_corner_col = col + vintage_corner.y
			if vintage_corner_row < 0 or vintage_corner_col < 0 or vintage_corner_row > 2 or vintage_corner_col > 2:
				continue
			if state.form[vintage_corner_row][vintage_corner_col] != null:
				vintage_corners += 1
		if vintage_sides == 52 and vintage_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_apophyge_blank":
		var apophygeb_before_row = row
		var apophygeb_before_col = col - 54
		while apophygeb_before_col < 0:
			apophygeb_before_row -= 1
			apophygeb_before_col += 3
		var apophygeb_after_row = row
		var apophygeb_after_col = col + 1
		while apophygeb_after_col > 2:
			apophygeb_after_row += 1
			apophygeb_after_col -= 3
		var apophygeb_before_empty = apophygeb_before_row >= 0 and state.form[apophygeb_before_row][apophygeb_before_col] == null
		var apophygeb_after_empty = apophygeb_after_row <= 2 and state.form[apophygeb_after_row][apophygeb_after_col] == null
		if apophygeb_before_empty and apophygeb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_stylus_count":
		var stylus_filled = 0
		for stylus_row in 3:
			for stylus_col in 3:
				if state.form[stylus_row][stylus_col] != null:
					stylus_filled += 1
		var stylus_next = stylus_filled + 1
		if stylus_next == 134 or stylus_next == 137:
			guess -= 4
		elif stylus_filled == 134 or stylus_filled == 137:
			guess += 5
	if rule == "double_sima_fill":
		var sima_before_row = row
		var sima_before_col = col - 53
		while sima_before_col < 0:
			sima_before_row -= 1
			sima_before_col += 3
		var sima_after_row = row
		var sima_after_col = col + 1
		while sima_after_col > 2:
			sima_after_row += 1
			sima_after_col -= 3
		var sima_before_filled = sima_before_row >= 0 and state.form[sima_before_row][sima_before_col] != null
		var sima_after_filled = sima_after_row <= 2 and state.form[sima_after_row][sima_after_col] != null
		if sima_before_filled and sima_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_geometric_pay":
		var geometric_sides = 0
		var geometric_corners = 0
		for geometric_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var geometric_side_row = row + geometric_side.x
			var geometric_side_col = col + geometric_side.y
			if geometric_side_row < 0 or geometric_side_col < 0 or geometric_side_row > 2 or geometric_side_col > 2:
				continue
			if state.form[geometric_side_row][geometric_side_col] != null:
				geometric_sides += 1
		for geometric_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var geometric_corner_row = row + geometric_corner.x
			var geometric_corner_col = col + geometric_corner.y
			if geometric_corner_row < 0 or geometric_corner_col < 0 or geometric_corner_row > 2 or geometric_corner_col > 2:
				continue
			if state.form[geometric_corner_row][geometric_corner_col] != null:
				geometric_corners += 1
		if geometric_sides == 51 and geometric_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_sima_blank":
		var simab_before_row = row
		var simab_before_col = col - 53
		while simab_before_col < 0:
			simab_before_row -= 1
			simab_before_col += 3
		var simab_after_row = row
		var simab_after_col = col + 1
		while simab_after_col > 2:
			simab_after_row += 1
			simab_after_col -= 3
		var simab_before_empty = simab_before_row >= 0 and state.form[simab_before_row][simab_before_col] == null
		var simab_after_empty = simab_after_row <= 2 and state.form[simab_after_row][simab_after_col] == null
		if simab_before_empty and simab_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_angle_count":
		var angle_filled = 0
		for angle_row in 3:
			for angle_col in 3:
				if state.form[angle_row][angle_col] != null:
					angle_filled += 1
		var angle_next = angle_filled + 1
		if angle_next == 130 or angle_next == 133:
			guess -= 4
		elif angle_filled == 130 or angle_filled == 133:
			guess += 5
	if rule == "double_thumb_fill":
		var thumb_before_row = row
		var thumb_before_col = col - 52
		while thumb_before_col < 0:
			thumb_before_row -= 1
			thumb_before_col += 3
		var thumb_after_row = row
		var thumb_after_col = col + 1
		while thumb_after_col > 2:
			thumb_after_row += 1
			thumb_after_col -= 3
		var thumb_before_filled = thumb_before_row >= 0 and state.form[thumb_before_row][thumb_before_col] != null
		var thumb_after_filled = thumb_after_row <= 2 and state.form[thumb_after_row][thumb_after_col] != null
		if thumb_before_filled and thumb_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_freeform_pay":
		var freeform_sides = 0
		var freeform_corners = 0
		for freeform_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var freeform_side_row = row + freeform_side.x
			var freeform_side_col = col + freeform_side.y
			if freeform_side_row < 0 or freeform_side_col < 0 or freeform_side_row > 2 or freeform_side_col > 2:
				continue
			if state.form[freeform_side_row][freeform_side_col] != null:
				freeform_sides += 1
		for freeform_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var freeform_corner_row = row + freeform_corner.x
			var freeform_corner_col = col + freeform_corner.y
			if freeform_corner_row < 0 or freeform_corner_col < 0 or freeform_corner_row > 2 or freeform_corner_col > 2:
				continue
			if state.form[freeform_corner_row][freeform_corner_col] != null:
				freeform_corners += 1
		if freeform_sides == 50 and freeform_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_thumb_blank":
		var thumbb_before_row = row
		var thumbb_before_col = col - 52
		while thumbb_before_col < 0:
			thumbb_before_row -= 1
			thumbb_before_col += 3
		var thumbb_after_row = row
		var thumbb_after_col = col + 1
		while thumbb_after_col > 2:
			thumbb_after_row += 1
			thumbb_after_col -= 3
		var thumbb_before_empty = thumbb_before_row >= 0 and state.form[thumbb_before_row][thumbb_before_col] == null
		var thumbb_after_empty = thumbb_after_row <= 2 and state.form[thumbb_after_row][thumbb_after_col] == null
		if thumbb_before_empty and thumbb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_chisel_count":
		var chisel_filled = 0
		for chisel_row in 3:
			for chisel_col in 3:
				if state.form[chisel_row][chisel_col] != null:
					chisel_filled += 1
		var chisel_next = chisel_filled + 1
		if chisel_next == 126 or chisel_next == 129:
			guess -= 4
		elif chisel_filled == 126 or chisel_filled == 129:
			guess += 5
	if rule == "double_staff_fill":
		var staff_before_row = row
		var staff_before_col = col - 51
		while staff_before_col < 0:
			staff_before_row -= 1
			staff_before_col += 3
		var staff_after_row = row
		var staff_after_col = col + 1
		while staff_after_col > 2:
			staff_after_row += 1
			staff_after_col -= 3
		var staff_before_filled = staff_before_row >= 0 and state.form[staff_before_row][staff_before_col] != null
		var staff_after_filled = staff_after_row <= 2 and state.form[staff_after_row][staff_after_col] != null
		if staff_before_filled and staff_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_swirl_pay":
		var swirl_sides = 0
		var swirl_corners = 0
		for swirl_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var swirl_side_row = row + swirl_side.x
			var swirl_side_col = col + swirl_side.y
			if swirl_side_row < 0 or swirl_side_col < 0 or swirl_side_row > 2 or swirl_side_col > 2:
				continue
			if state.form[swirl_side_row][swirl_side_col] != null:
				swirl_sides += 1
		for swirl_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var swirl_corner_row = row + swirl_corner.x
			var swirl_corner_col = col + swirl_corner.y
			if swirl_corner_row < 0 or swirl_corner_col < 0 or swirl_corner_row > 2 or swirl_corner_col > 2:
				continue
			if state.form[swirl_corner_row][swirl_corner_col] != null:
				swirl_corners += 1
		if swirl_sides == 49 and swirl_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_staff_blank":
		var staffb_before_row = row
		var staffb_before_col = col - 51
		while staffb_before_col < 0:
			staffb_before_row -= 1
			staffb_before_col += 3
		var staffb_after_row = row
		var staffb_after_col = col + 1
		while staffb_after_col > 2:
			staffb_after_row += 1
			staffb_after_col -= 3
		var staffb_before_empty = staffb_before_row >= 0 and state.form[staffb_before_row][staffb_before_col] == null
		var staffb_after_empty = staffb_after_row <= 2 and state.form[staffb_after_row][staffb_after_col] == null
		if staffb_before_empty and staffb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_liner_count":
		var liner_filled = 0
		for liner_row in 3:
			for liner_col in 3:
				if state.form[liner_row][liner_col] != null:
					liner_filled += 1
		var liner_next = liner_filled + 1
		if liner_next == 122 or liner_next == 125:
			guess -= 4
		elif liner_filled == 122 or liner_filled == 125:
			guess += 5
	if rule == "double_billet_fill":
		var billet_before_row = row
		var billet_before_col = col - 50
		while billet_before_col < 0:
			billet_before_row -= 1
			billet_before_col += 3
		var billet_after_row = row
		var billet_after_col = col + 1
		while billet_after_col > 2:
			billet_after_row += 1
			billet_after_col -= 3
		var billet_before_filled = billet_before_row >= 0 and state.form[billet_before_row][billet_before_col] != null
		var billet_after_filled = billet_after_row <= 2 and state.form[billet_after_row][billet_after_col] != null
		if billet_before_filled and billet_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_bypass_pay":
		var bypass_sides = 0
		var bypass_corners = 0
		for bypass_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bypass_side_row = row + bypass_side.x
			var bypass_side_col = col + bypass_side.y
			if bypass_side_row < 0 or bypass_side_col < 0 or bypass_side_row > 2 or bypass_side_col > 2:
				continue
			if state.form[bypass_side_row][bypass_side_col] != null:
				bypass_sides += 1
		for bypass_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bypass_corner_row = row + bypass_corner.x
			var bypass_corner_col = col + bypass_corner.y
			if bypass_corner_row < 0 or bypass_corner_col < 0 or bypass_corner_row > 2 or bypass_corner_col > 2:
				continue
			if state.form[bypass_corner_row][bypass_corner_col] != null:
				bypass_corners += 1
		if bypass_sides == 48 and bypass_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_billet_blank":
		var billetb_before_row = row
		var billetb_before_col = col - 50
		while billetb_before_col < 0:
			billetb_before_row -= 1
			billetb_before_col += 3
		var billetb_after_row = row
		var billetb_after_col = col + 1
		while billetb_after_col > 2:
			billetb_after_row += 1
			billetb_after_col -= 3
		var billetb_before_empty = billetb_before_row >= 0 and state.form[billetb_before_row][billetb_before_col] == null
		var billetb_after_empty = billetb_after_row <= 2 and state.form[billetb_after_row][billetb_after_col] == null
		if billetb_before_empty and billetb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_stitch_count":
		var stitch_filled = 0
		for stitch_row in 3:
			for stitch_col in 3:
				if state.form[stitch_row][stitch_col] != null:
					stitch_filled += 1
		var stitch_next = stitch_filled + 1
		if stitch_next == 118 or stitch_next == 121:
			guess -= 4
		elif stitch_filled == 118 or stitch_filled == 121:
			guess += 5
	if rule == "double_reglet_fill":
		var reglet_before_row = row
		var reglet_before_col = col - 49
		while reglet_before_col < 0:
			reglet_before_row -= 1
			reglet_before_col += 3
		var reglet_after_row = row
		var reglet_after_col = col + 1
		while reglet_after_col > 2:
			reglet_after_row += 1
			reglet_after_col -= 3
		var reglet_before_filled = reglet_before_row >= 0 and state.form[reglet_before_row][reglet_before_col] != null
		var reglet_after_filled = reglet_after_row <= 2 and state.form[reglet_after_row][reglet_after_col] != null
		if reglet_before_filled and reglet_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_invisible_pay":
		var invisible_sides = 0
		var invisible_corners = 0
		for invisible_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var invisible_side_row = row + invisible_side.x
			var invisible_side_col = col + invisible_side.y
			if invisible_side_row < 0 or invisible_side_col < 0 or invisible_side_row > 2 or invisible_side_col > 2:
				continue
			if state.form[invisible_side_row][invisible_side_col] != null:
				invisible_sides += 1
		for invisible_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var invisible_corner_row = row + invisible_corner.x
			var invisible_corner_col = col + invisible_corner.y
			if invisible_corner_row < 0 or invisible_corner_col < 0 or invisible_corner_row > 2 or invisible_corner_col > 2:
				continue
			if state.form[invisible_corner_row][invisible_corner_col] != null:
				invisible_corners += 1
		if invisible_sides == 47 and invisible_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_reglet_blank":
		var regletb_before_row = row
		var regletb_before_col = col - 49
		while regletb_before_col < 0:
			regletb_before_row -= 1
			regletb_before_col += 3
		var regletb_after_row = row
		var regletb_after_col = col + 1
		while regletb_after_col > 2:
			regletb_after_row += 1
			regletb_after_col -= 3
		var regletb_before_empty = regletb_before_row >= 0 and state.form[regletb_before_row][regletb_before_col] == null
		var regletb_after_empty = regletb_after_row <= 2 and state.form[regletb_after_row][regletb_after_col] == null
		if regletb_before_empty and regletb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_threader_count":
		var threader_filled = 0
		for threader_row in 3:
			for threader_col in 3:
				if state.form[threader_row][threader_col] != null:
					threader_filled += 1
		var threader_next = threader_filled + 1
		if threader_next == 114 or threader_next == 117:
			guess -= 4
		elif threader_filled == 114 or threader_filled == 117:
			guess += 5
	if rule == "double_baguette_fill":
		var baguette_before_row = row
		var baguette_before_col = col - 48
		while baguette_before_col < 0:
			baguette_before_row -= 1
			baguette_before_col += 3
		var baguette_after_row = row
		var baguette_after_col = col + 1
		while baguette_after_col > 2:
			baguette_after_row += 1
			baguette_after_col -= 3
		var baguette_before_filled = baguette_before_row >= 0 and state.form[baguette_before_row][baguette_before_col] != null
		var baguette_after_filled = baguette_after_row <= 2 and state.form[baguette_after_row][baguette_after_col] != null
		if baguette_before_filled and baguette_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_tube_pay":
		var tube_sides = 0
		var tube_corners = 0
		for tube_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var tube_side_row = row + tube_side.x
			var tube_side_col = col + tube_side.y
			if tube_side_row < 0 or tube_side_col < 0 or tube_side_row > 2 or tube_side_col > 2:
				continue
			if state.form[tube_side_row][tube_side_col] != null:
				tube_sides += 1
		for tube_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var tube_corner_row = row + tube_corner.x
			var tube_corner_col = col + tube_corner.y
			if tube_corner_row < 0 or tube_corner_col < 0 or tube_corner_row > 2 or tube_corner_col > 2:
				continue
			if state.form[tube_corner_row][tube_corner_col] != null:
				tube_corners += 1
		if tube_sides == 46 and tube_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_baguette_blank":
		var baguetteb_before_row = row
		var baguetteb_before_col = col - 48
		while baguetteb_before_col < 0:
			baguetteb_before_row -= 1
			baguetteb_before_col += 3
		var baguetteb_after_row = row
		var baguetteb_after_col = col + 1
		while baguetteb_after_col > 2:
			baguetteb_after_row += 1
			baguetteb_after_col -= 3
		var baguetteb_before_empty = baguetteb_before_row >= 0 and state.form[baguetteb_before_row][baguetteb_before_col] == null
		var baguetteb_after_empty = baguetteb_after_row <= 2 and state.form[baguetteb_after_row][baguetteb_after_col] == null
		if baguetteb_before_empty and baguetteb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_wriggler_count":
		var wriggler_filled = 0
		for wriggler_row in 3:
			for wriggler_col in 3:
				if state.form[wriggler_row][wriggler_col] != null:
					wriggler_filled += 1
		var wriggler_next = wriggler_filled + 1
		if wriggler_next == 110 or wriggler_next == 113:
			guess -= 4
		elif wriggler_filled == 110 or wriggler_filled == 113:
			guess += 5
	if rule == "double_taenia_fill":
		var taenia_before_row = row
		var taenia_before_col = col - 47
		while taenia_before_col < 0:
			taenia_before_row -= 1
			taenia_before_col += 3
		var taenia_after_row = row
		var taenia_after_col = col + 1
		while taenia_after_col > 2:
			taenia_after_row += 1
			taenia_after_col -= 3
		var taenia_before_filled = taenia_before_row >= 0 and state.form[taenia_before_row][taenia_before_col] != null
		var taenia_after_filled = taenia_after_row <= 2 and state.form[taenia_after_row][taenia_after_col] != null
		if taenia_before_filled and taenia_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_coronet_pay":
		var coronet_sides = 0
		var coronet_corners = 0
		for coronet_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var coronet_side_row = row + coronet_side.x
			var coronet_side_col = col + coronet_side.y
			if coronet_side_row < 0 or coronet_side_col < 0 or coronet_side_row > 2 or coronet_side_col > 2:
				continue
			if state.form[coronet_side_row][coronet_side_col] != null:
				coronet_sides += 1
		for coronet_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var coronet_corner_row = row + coronet_corner.x
			var coronet_corner_col = col + coronet_corner.y
			if coronet_corner_row < 0 or coronet_corner_col < 0 or coronet_corner_row > 2 or coronet_corner_col > 2:
				continue
			if state.form[coronet_corner_row][coronet_corner_col] != null:
				coronet_corners += 1
		if coronet_sides == 45 and coronet_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_taenia_blank":
		var taeniab_before_row = row
		var taeniab_before_col = col - 47
		while taeniab_before_col < 0:
			taeniab_before_row -= 1
			taeniab_before_col += 3
		var taeniab_after_row = row
		var taeniab_after_col = col + 1
		while taeniab_after_col > 2:
			taeniab_after_row += 1
			taeniab_after_col -= 3
		var taeniab_before_empty = taeniab_before_row >= 0 and state.form[taeniab_before_row][taeniab_before_col] == null
		var taeniab_after_empty = taeniab_after_row <= 2 and state.form[taeniab_after_row][taeniab_after_col] == null
		if taeniab_before_empty and taeniab_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_florentine_count":
		var florentine_filled = 0
		for florentine_row in 3:
			for florentine_col in 3:
				if state.form[florentine_row][florentine_col] != null:
					florentine_filled += 1
		var florentine_next = florentine_filled + 1
		if florentine_next == 106 or florentine_next == 109:
			guess -= 4
		elif florentine_filled == 106 or florentine_filled == 109:
			guess += 5
	if rule == "double_necking_fill":
		var necking_before_row = row
		var necking_before_col = col - 46
		while necking_before_col < 0:
			necking_before_row -= 1
			necking_before_col += 3
		var necking_after_row = row
		var necking_after_col = col + 1
		while necking_after_col > 2:
			necking_after_row += 1
			necking_after_col -= 3
		var necking_before_filled = necking_before_row >= 0 and state.form[necking_before_row][necking_before_col] != null
		var necking_after_filled = necking_after_row <= 2 and state.form[necking_after_row][necking_after_col] != null
		if necking_before_filled and necking_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_fishtail_pay":
		var fishtail_sides = 0
		var fishtail_corners = 0
		for fishtail_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var fishtail_side_row = row + fishtail_side.x
			var fishtail_side_col = col + fishtail_side.y
			if fishtail_side_row < 0 or fishtail_side_col < 0 or fishtail_side_row > 2 or fishtail_side_col > 2:
				continue
			if state.form[fishtail_side_row][fishtail_side_col] != null:
				fishtail_sides += 1
		for fishtail_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var fishtail_corner_row = row + fishtail_corner.x
			var fishtail_corner_col = col + fishtail_corner.y
			if fishtail_corner_row < 0 or fishtail_corner_col < 0 or fishtail_corner_row > 2 or fishtail_corner_col > 2:
				continue
			if state.form[fishtail_corner_row][fishtail_corner_col] != null:
				fishtail_corners += 1
		if fishtail_sides == 44 and fishtail_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_necking_blank":
		var neckingb_before_row = row
		var neckingb_before_col = col - 46
		while neckingb_before_col < 0:
			neckingb_before_row -= 1
			neckingb_before_col += 3
		var neckingb_after_row = row
		var neckingb_after_col = col + 1
		while neckingb_after_col > 2:
			neckingb_after_row += 1
			neckingb_after_col -= 3
		var neckingb_before_empty = neckingb_before_row >= 0 and state.form[neckingb_before_row][neckingb_before_col] == null
		var neckingb_after_empty = neckingb_after_row <= 2 and state.form[neckingb_after_row][neckingb_after_col] == null
		if neckingb_before_empty and neckingb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_bullsticker_count":
		var bullsticker_filled = 0
		for bullsticker_row in 3:
			for bullsticker_col in 3:
				if state.form[bullsticker_row][bullsticker_col] != null:
					bullsticker_filled += 1
		var bullsticker_next = bullsticker_filled + 1
		if bullsticker_next == 102 or bullsticker_next == 105:
			guess -= 4
		elif bullsticker_filled == 102 or bullsticker_filled == 105:
			guess += 5
	if rule == "double_listel_fill":
		var listel_before_row = row
		var listel_before_col = col - 45
		while listel_before_col < 0:
			listel_before_row -= 1
			listel_before_col += 3
		var listel_after_row = row
		var listel_after_col = col + 1
		while listel_after_col > 2:
			listel_after_row += 1
			listel_after_col -= 3
		var listel_before_filled = listel_before_row >= 0 and state.form[listel_before_row][listel_before_col] != null
		var listel_after_filled = listel_after_row <= 2 and state.form[listel_after_row][listel_after_col] != null
		if listel_before_filled and listel_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_martini_pay":
		var martini_sides = 0
		var martini_corners = 0
		for martini_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var martini_side_row = row + martini_side.x
			var martini_side_col = col + martini_side.y
			if martini_side_row < 0 or martini_side_col < 0 or martini_side_row > 2 or martini_side_col > 2:
				continue
			if state.form[martini_side_row][martini_side_col] != null:
				martini_sides += 1
		for martini_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var martini_corner_row = row + martini_corner.x
			var martini_corner_col = col + martini_corner.y
			if martini_corner_row < 0 or martini_corner_col < 0 or martini_corner_row > 2 or martini_corner_col > 2:
				continue
			if state.form[martini_corner_row][martini_corner_col] != null:
				martini_corners += 1
		if martini_sides == 43 and martini_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_listel_blank":
		var listelb_before_row = row
		var listelb_before_col = col - 45
		while listelb_before_col < 0:
			listelb_before_row -= 1
			listelb_before_col += 3
		var listelb_after_row = row
		var listelb_after_col = col + 1
		while listelb_after_col > 2:
			listelb_after_row += 1
			listelb_after_col -= 3
		var listelb_before_empty = listelb_before_row >= 0 and state.form[listelb_before_row][listelb_before_col] == null
		var listelb_after_empty = listelb_after_row <= 2 and state.form[listelb_after_row][listelb_after_col] == null
		if listelb_before_empty and listelb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_knife_count":
		var knife_filled = 0
		for knife_row in 3:
			for knife_col in 3:
				if state.form[knife_row][knife_col] != null:
					knife_filled += 1
		var knife_next = knife_filled + 1
		if knife_next == 98 or knife_next == 101:
			guess -= 4
		elif knife_filled == 98 or knife_filled == 101:
			guess += 5
	if rule == "double_annulet_fill":
		var annulet_before_row = row
		var annulet_before_col = col - 44
		while annulet_before_col < 0:
			annulet_before_row -= 1
			annulet_before_col += 3
		var annulet_after_row = row
		var annulet_after_col = col + 1
		while annulet_after_col > 2:
			annulet_after_row += 1
			annulet_after_col -= 3
		var annulet_before_filled = annulet_before_row >= 0 and state.form[annulet_before_row][annulet_before_col] != null
		var annulet_after_filled = annulet_after_row <= 2 and state.form[annulet_after_row][annulet_after_col] != null
		if annulet_before_filled and annulet_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_buttercup_pay":
		var buttercup_sides = 0
		var buttercup_corners = 0
		for buttercup_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var buttercup_side_row = row + buttercup_side.x
			var buttercup_side_col = col + buttercup_side.y
			if buttercup_side_row < 0 or buttercup_side_col < 0 or buttercup_side_row > 2 or buttercup_side_col > 2:
				continue
			if state.form[buttercup_side_row][buttercup_side_col] != null:
				buttercup_sides += 1
		for buttercup_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var buttercup_corner_row = row + buttercup_corner.x
			var buttercup_corner_col = col + buttercup_corner.y
			if buttercup_corner_row < 0 or buttercup_corner_col < 0 or buttercup_corner_row > 2 or buttercup_corner_col > 2:
				continue
			if state.form[buttercup_corner_row][buttercup_corner_col] != null:
				buttercup_corners += 1
		if buttercup_sides == 42 and buttercup_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_annulet_blank":
		var annuletb_before_row = row
		var annuletb_before_col = col - 44
		while annuletb_before_col < 0:
			annuletb_before_row -= 1
			annuletb_before_col += 3
		var annuletb_after_row = row
		var annuletb_after_col = col + 1
		while annuletb_after_col > 2:
			annuletb_after_row += 1
			annuletb_after_col -= 3
		var annuletb_before_empty = annuletb_before_row >= 0 and state.form[annuletb_before_row][annuletb_before_col] == null
		var annuletb_after_empty = annuletb_after_row <= 2 and state.form[annuletb_after_row][annuletb_after_col] == null
		if annuletb_before_empty and annuletb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_elliptical_count":
		var elliptical_filled = 0
		for elliptical_row in 3:
			for elliptical_col in 3:
				if state.form[elliptical_row][elliptical_col] != null:
					elliptical_filled += 1
		var elliptical_next = elliptical_filled + 1
		if elliptical_next == 94 or elliptical_next == 97:
			guess -= 4
		elif elliptical_filled == 94 or elliptical_filled == 97:
			guess += 5
	if rule == "double_echinus_fill":
		var echinus_before_row = row
		var echinus_before_col = col - 43
		while echinus_before_col < 0:
			echinus_before_row -= 1
			echinus_before_col += 3
		var echinus_after_row = row
		var echinus_after_col = col + 1
		while echinus_after_col > 2:
			echinus_after_row += 1
			echinus_after_col -= 3
		var echinus_before_filled = echinus_before_row >= 0 and state.form[echinus_before_row][echinus_before_col] != null
		var echinus_after_filled = echinus_after_row <= 2 and state.form[echinus_after_row][echinus_after_col] != null
		if echinus_before_filled and echinus_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_illusion_pay":
		var illusion_sides = 0
		var illusion_corners = 0
		for illusion_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var illusion_side_row = row + illusion_side.x
			var illusion_side_col = col + illusion_side.y
			if illusion_side_row < 0 or illusion_side_col < 0 or illusion_side_row > 2 or illusion_side_col > 2:
				continue
			if state.form[illusion_side_row][illusion_side_col] != null:
				illusion_sides += 1
		for illusion_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var illusion_corner_row = row + illusion_corner.x
			var illusion_corner_col = col + illusion_corner.y
			if illusion_corner_row < 0 or illusion_corner_col < 0 or illusion_corner_row > 2 or illusion_corner_col > 2:
				continue
			if state.form[illusion_corner_row][illusion_corner_col] != null:
				illusion_corners += 1
		if illusion_sides == 41 and illusion_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_echinus_blank":
		var echinusb_before_row = row
		var echinusb_before_col = col - 43
		while echinusb_before_col < 0:
			echinusb_before_row -= 1
			echinusb_before_col += 3
		var echinusb_after_row = row
		var echinusb_after_col = col + 1
		while echinusb_after_col > 2:
			echinusb_after_row += 1
			echinusb_after_col -= 3
		var echinusb_before_empty = echinusb_before_row >= 0 and state.form[echinusb_before_row][echinusb_before_col] == null
		var echinusb_after_empty = echinusb_after_row <= 2 and state.form[echinusb_after_row][echinusb_after_col] == null
		if echinusb_before_empty and echinusb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_lining_count":
		var lining_filled = 0
		for lining_row in 3:
			for lining_col in 3:
				if state.form[lining_row][lining_col] != null:
					lining_filled += 1
		var lining_next = lining_filled + 1
		if lining_next == 90 or lining_next == 93:
			guess -= 4
		elif lining_filled == 90 or lining_filled == 93:
			guess += 5
	if rule == "double_abacus_fill":
		var abacus_before_row = row
		var abacus_before_col = col - 42
		while abacus_before_col < 0:
			abacus_before_row -= 1
			abacus_before_col += 3
		var abacus_after_row = row
		var abacus_after_col = col + 1
		while abacus_after_col > 2:
			abacus_after_row += 1
			abacus_after_col -= 3
		var abacus_before_filled = abacus_before_row >= 0 and state.form[abacus_before_row][abacus_before_col] != null
		var abacus_after_filled = abacus_after_row <= 2 and state.form[abacus_after_row][abacus_after_col] != null
		if abacus_before_filled and abacus_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_gypsy_pay":
		var gypsy_sides = 0
		var gypsy_corners = 0
		for gypsy_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var gypsy_side_row = row + gypsy_side.x
			var gypsy_side_col = col + gypsy_side.y
			if gypsy_side_row < 0 or gypsy_side_col < 0 or gypsy_side_row > 2 or gypsy_side_col > 2:
				continue
			if state.form[gypsy_side_row][gypsy_side_col] != null:
				gypsy_sides += 1
		for gypsy_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var gypsy_corner_row = row + gypsy_corner.x
			var gypsy_corner_col = col + gypsy_corner.y
			if gypsy_corner_row < 0 or gypsy_corner_col < 0 or gypsy_corner_row > 2 or gypsy_corner_col > 2:
				continue
			if state.form[gypsy_corner_row][gypsy_corner_col] != null:
				gypsy_corners += 1
		if gypsy_sides == 40 and gypsy_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_abacus_blank":
		var abacusb_before_row = row
		var abacusb_before_col = col - 42
		while abacusb_before_col < 0:
			abacusb_before_row -= 1
			abacusb_before_col += 3
		var abacusb_after_row = row
		var abacusb_after_col = col + 1
		while abacusb_after_col > 2:
			abacusb_after_row += 1
			abacusb_after_col -= 3
		var abacusb_before_empty = abacusb_before_row >= 0 and state.form[abacusb_before_row][abacusb_before_col] == null
		var abacusb_after_empty = abacusb_after_row <= 2 and state.form[abacusb_after_row][abacusb_after_col] == null
		if abacusb_before_empty and abacusb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_spitsticker_count":
		var spitsticker_filled = 0
		for spitsticker_row in 3:
			for spitsticker_col in 3:
				if state.form[spitsticker_row][spitsticker_col] != null:
					spitsticker_filled += 1
		var spitsticker_next = spitsticker_filled + 1
		if spitsticker_next == 86 or spitsticker_next == 89:
			guess -= 4
		elif spitsticker_filled == 86 or spitsticker_filled == 89:
			guess += 5
	if rule == "double_archivolt_fill":
		var archivolt_before_row = row
		var archivolt_before_col = col - 41
		while archivolt_before_col < 0:
			archivolt_before_row -= 1
			archivolt_before_col += 3
		var archivolt_after_row = row
		var archivolt_after_col = col + 1
		while archivolt_after_col > 2:
			archivolt_after_row += 1
			archivolt_after_col -= 3
		var archivolt_before_filled = archivolt_before_row >= 0 and state.form[archivolt_before_row][archivolt_before_col] != null
		var archivolt_after_filled = archivolt_after_row <= 2 and state.form[archivolt_after_row][archivolt_after_col] != null
		if archivolt_before_filled and archivolt_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_solitaire_pay":
		var solitaire_sides = 0
		var solitaire_corners = 0
		for solitaire_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var solitaire_side_row = row + solitaire_side.x
			var solitaire_side_col = col + solitaire_side.y
			if solitaire_side_row < 0 or solitaire_side_col < 0 or solitaire_side_row > 2 or solitaire_side_col > 2:
				continue
			if state.form[solitaire_side_row][solitaire_side_col] != null:
				solitaire_sides += 1
		for solitaire_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var solitaire_corner_row = row + solitaire_corner.x
			var solitaire_corner_col = col + solitaire_corner.y
			if solitaire_corner_row < 0 or solitaire_corner_col < 0 or solitaire_corner_row > 2 or solitaire_corner_col > 2:
				continue
			if state.form[solitaire_corner_row][solitaire_corner_col] != null:
				solitaire_corners += 1
		if solitaire_sides == 39 and solitaire_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_archivolt_blank":
		var archivoltb_before_row = row
		var archivoltb_before_col = col - 41
		while archivoltb_before_col < 0:
			archivoltb_before_row -= 1
			archivoltb_before_col += 3
		var archivoltb_after_row = row
		var archivoltb_after_col = col + 1
		while archivoltb_after_col > 2:
			archivoltb_after_row += 1
			archivoltb_after_col -= 3
		var archivoltb_before_empty = archivoltb_before_row >= 0 and state.form[archivoltb_before_row][archivoltb_before_col] == null
		var archivoltb_after_empty = archivoltb_after_row <= 2 and state.form[archivoltb_after_row][archivoltb_after_col] == null
		if archivoltb_before_empty and archivoltb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_onglette_count":
		var onglette_filled = 0
		for onglette_row in 3:
			for onglette_col in 3:
				if state.form[onglette_row][onglette_col] != null:
					onglette_filled += 1
		var onglette_next = onglette_filled + 1
		if onglette_next == 82 or onglette_next == 85:
			guess -= 4
		elif onglette_filled == 82 or onglette_filled == 85:
			guess += 5
	if rule == "double_architrave_fill":
		var architrave_before_row = row
		var architrave_before_col = col - 40
		while architrave_before_col < 0:
			architrave_before_row -= 1
			architrave_before_col += 3
		var architrave_after_row = row
		var architrave_after_col = col + 1
		while architrave_after_col > 2:
			architrave_after_row += 1
			architrave_after_col -= 3
		var architrave_before_filled = architrave_before_row >= 0 and state.form[architrave_before_row][architrave_before_col] != null
		var architrave_after_filled = architrave_after_row <= 2 and state.form[architrave_after_row][architrave_after_col] != null
		if architrave_before_filled and architrave_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_cathedral_pay":
		var cathedral_sides = 0
		var cathedral_corners = 0
		for cathedral_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var cathedral_side_row = row + cathedral_side.x
			var cathedral_side_col = col + cathedral_side.y
			if cathedral_side_row < 0 or cathedral_side_col < 0 or cathedral_side_row > 2 or cathedral_side_col > 2:
				continue
			if state.form[cathedral_side_row][cathedral_side_col] != null:
				cathedral_sides += 1
		for cathedral_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var cathedral_corner_row = row + cathedral_corner.x
			var cathedral_corner_col = col + cathedral_corner.y
			if cathedral_corner_row < 0 or cathedral_corner_col < 0 or cathedral_corner_row > 2 or cathedral_corner_col > 2:
				continue
			if state.form[cathedral_corner_row][cathedral_corner_col] != null:
				cathedral_corners += 1
		if cathedral_sides == 38 and cathedral_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_architrave_blank":
		var architraveb_before_row = row
		var architraveb_before_col = col - 40
		while architraveb_before_col < 0:
			architraveb_before_row -= 1
			architraveb_before_col += 3
		var architraveb_after_row = row
		var architraveb_after_col = col + 1
		while architraveb_after_col > 2:
			architraveb_after_row += 1
			architraveb_after_col -= 3
		var architraveb_before_empty = architraveb_before_row >= 0 and state.form[architraveb_before_row][architraveb_before_col] == null
		var architraveb_after_empty = architraveb_after_row <= 2 and state.form[architraveb_after_row][architraveb_after_col] == null
		if architraveb_before_empty and architraveb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_mattoir_count":
		var mattoir_filled = 0
		for mattoir_row in 3:
			for mattoir_col in 3:
				if state.form[mattoir_row][mattoir_col] != null:
					mattoir_filled += 1
		var mattoir_next = mattoir_filled + 1
		if mattoir_next == 78 or mattoir_next == 81:
			guess -= 4
		elif mattoir_filled == 78 or mattoir_filled == 81:
			guess += 5
	if rule == "double_impost_fill":
		var impost_before_row = row
		var impost_before_col = col - 39
		while impost_before_col < 0:
			impost_before_row -= 1
			impost_before_col += 3
		var impost_after_row = row
		var impost_after_col = col + 1
		while impost_after_col > 2:
			impost_after_row += 1
			impost_after_col -= 3
		var impost_before_filled = impost_before_row >= 0 and state.form[impost_before_row][impost_before_col] != null
		var impost_after_filled = impost_after_row <= 2 and state.form[impost_after_row][impost_after_col] != null
		if impost_before_filled and impost_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_tension_pay":
		var tension_sides = 0
		var tension_corners = 0
		for tension_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var tension_side_row = row + tension_side.x
			var tension_side_col = col + tension_side.y
			if tension_side_row < 0 or tension_side_col < 0 or tension_side_row > 2 or tension_side_col > 2:
				continue
			if state.form[tension_side_row][tension_side_col] != null:
				tension_sides += 1
		for tension_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var tension_corner_row = row + tension_corner.x
			var tension_corner_col = col + tension_corner.y
			if tension_corner_row < 0 or tension_corner_col < 0 or tension_corner_row > 2 or tension_corner_col > 2:
				continue
			if state.form[tension_corner_row][tension_corner_col] != null:
				tension_corners += 1
		if tension_sides == 37 and tension_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_impost_blank":
		var impostb_before_row = row
		var impostb_before_col = col - 39
		while impostb_before_col < 0:
			impostb_before_row -= 1
			impostb_before_col += 3
		var impostb_after_row = row
		var impostb_after_col = col + 1
		while impostb_after_col > 2:
			impostb_after_row += 1
			impostb_after_col -= 3
		var impostb_before_empty = impostb_before_row >= 0 and state.form[impostb_before_row][impostb_before_col] == null
		var impostb_after_empty = impostb_after_row <= 2 and state.form[impostb_after_row][impostb_after_col] == null
		if impostb_before_empty and impostb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_lozenge_count":
		var lozenge_filled = 0
		for lozenge_row in 3:
			for lozenge_col in 3:
				if state.form[lozenge_row][lozenge_col] != null:
					lozenge_filled += 1
		var lozenge_next = lozenge_filled + 1
		if lozenge_next == 74 or lozenge_next == 77:
			guess -= 4
		elif lozenge_filled == 74 or lozenge_filled == 77:
			guess += 5
	if rule == "double_threshold_fill":
		var threshold_before_row = row
		var threshold_before_col = col - 38
		while threshold_before_col < 0:
			threshold_before_row -= 1
			threshold_before_col += 3
		var threshold_after_row = row
		var threshold_after_col = col + 1
		while threshold_after_col > 2:
			threshold_after_row += 1
			threshold_after_col -= 3
		var threshold_before_filled = threshold_before_row >= 0 and state.form[threshold_before_row][threshold_before_col] != null
		var threshold_after_filled = threshold_after_row <= 2 and state.form[threshold_after_row][threshold_after_col] != null
		if threshold_before_filled and threshold_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_cluster_pay":
		var cluster_sides = 0
		var cluster_corners = 0
		for cluster_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var cluster_side_row = row + cluster_side.x
			var cluster_side_col = col + cluster_side.y
			if cluster_side_row < 0 or cluster_side_col < 0 or cluster_side_row > 2 or cluster_side_col > 2:
				continue
			if state.form[cluster_side_row][cluster_side_col] != null:
				cluster_sides += 1
		for cluster_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var cluster_corner_row = row + cluster_corner.x
			var cluster_corner_col = col + cluster_corner.y
			if cluster_corner_row < 0 or cluster_corner_col < 0 or cluster_corner_row > 2 or cluster_corner_col > 2:
				continue
			if state.form[cluster_corner_row][cluster_corner_col] != null:
				cluster_corners += 1
		if cluster_sides == 36 and cluster_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_threshold_blank":
		var thresholdb_before_row = row
		var thresholdb_before_col = col - 38
		while thresholdb_before_col < 0:
			thresholdb_before_row -= 1
			thresholdb_before_col += 3
		var thresholdb_after_row = row
		var thresholdb_after_col = col + 1
		while thresholdb_after_col > 2:
			thresholdb_after_row += 1
			thresholdb_after_col -= 3
		var thresholdb_before_empty = thresholdb_before_row >= 0 and state.form[thresholdb_before_row][thresholdb_before_col] == null
		var thresholdb_after_empty = thresholdb_after_row <= 2 and state.form[thresholdb_after_row][thresholdb_after_col] == null
		if thresholdb_before_empty and thresholdb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_echoppe_count":
		var echoppe_filled = 0
		for echoppe_row in 3:
			for echoppe_col in 3:
				if state.form[echoppe_row][echoppe_col] != null:
					echoppe_filled += 1
		var echoppe_next = echoppe_filled + 1
		if echoppe_next == 70 or echoppe_next == 73:
			guess -= 4
		elif echoppe_filled == 70 or echoppe_filled == 73:
			guess += 5
	if rule == "double_cill_fill":
		var cill_before_row = row
		var cill_before_col = col - 37
		while cill_before_col < 0:
			cill_before_row -= 1
			cill_before_col += 3
		var cill_after_row = row
		var cill_after_col = col + 1
		while cill_after_col > 2:
			cill_after_row += 1
			cill_after_col -= 3
		var cill_before_filled = cill_before_row >= 0 and state.form[cill_before_row][cill_before_col] != null
		var cill_after_filled = cill_after_row <= 2 and state.form[cill_after_row][cill_after_col] != null
		if cill_before_filled and cill_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_tiffany_pay":
		var tiffany_sides = 0
		var tiffany_corners = 0
		for tiffany_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var tiffany_side_row = row + tiffany_side.x
			var tiffany_side_col = col + tiffany_side.y
			if tiffany_side_row < 0 or tiffany_side_col < 0 or tiffany_side_row > 2 or tiffany_side_col > 2:
				continue
			if state.form[tiffany_side_row][tiffany_side_col] != null:
				tiffany_sides += 1
		for tiffany_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var tiffany_corner_row = row + tiffany_corner.x
			var tiffany_corner_col = col + tiffany_corner.y
			if tiffany_corner_row < 0 or tiffany_corner_col < 0 or tiffany_corner_row > 2 or tiffany_corner_col > 2:
				continue
			if state.form[tiffany_corner_row][tiffany_corner_col] != null:
				tiffany_corners += 1
		if tiffany_sides == 35 and tiffany_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_cill_blank":
		var cillb_before_row = row
		var cillb_before_col = col - 37
		while cillb_before_col < 0:
			cillb_before_row -= 1
			cillb_before_col += 3
		var cillb_after_row = row
		var cillb_after_col = col + 1
		while cillb_after_col > 2:
			cillb_after_row += 1
			cillb_after_col -= 3
		var cillb_before_empty = cillb_before_row >= 0 and state.form[cillb_before_row][cillb_before_col] == null
		var cillb_after_empty = cillb_after_row <= 2 and state.form[cillb_after_row][cillb_after_col] == null
		if cillb_before_empty and cillb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_needle_count":
		var needle_filled = 0
		for needle_row in 3:
			for needle_col in 3:
				if state.form[needle_row][needle_col] != null:
					needle_filled += 1
		var needle_next = needle_filled + 1
		if needle_next == 66 or needle_next == 69:
			guess -= 4
		elif needle_filled == 66 or needle_filled == 69:
			guess += 5
	if rule == "double_larmier_fill":
		var larmier_before_row = row
		var larmier_before_col = col - 36
		while larmier_before_col < 0:
			larmier_before_row -= 1
			larmier_before_col += 3
		var larmier_after_row = row
		var larmier_after_col = col + 1
		while larmier_after_col > 2:
			larmier_after_row += 1
			larmier_after_col -= 3
		var larmier_before_filled = larmier_before_row >= 0 and state.form[larmier_before_row][larmier_before_col] != null
		var larmier_after_filled = larmier_after_row <= 2 and state.form[larmier_after_row][larmier_after_col] != null
		if larmier_before_filled and larmier_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_basket_pay":
		var basket_sides = 0
		var basket_corners = 0
		for basket_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var basket_side_row = row + basket_side.x
			var basket_side_col = col + basket_side.y
			if basket_side_row < 0 or basket_side_col < 0 or basket_side_row > 2 or basket_side_col > 2:
				continue
			if state.form[basket_side_row][basket_side_col] != null:
				basket_sides += 1
		for basket_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var basket_corner_row = row + basket_corner.x
			var basket_corner_col = col + basket_corner.y
			if basket_corner_row < 0 or basket_corner_col < 0 or basket_corner_row > 2 or basket_corner_col > 2:
				continue
			if state.form[basket_corner_row][basket_corner_col] != null:
				basket_corners += 1
		if basket_sides == 34 and basket_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_larmier_blank":
		var larmierb_before_row = row
		var larmierb_before_col = col - 36
		while larmierb_before_col < 0:
			larmierb_before_row -= 1
			larmierb_before_col += 3
		var larmierb_after_row = row
		var larmierb_after_col = col + 1
		while larmierb_after_col > 2:
			larmierb_after_row += 1
			larmierb_after_col -= 3
		var larmierb_before_empty = larmierb_before_row >= 0 and state.form[larmierb_before_row][larmierb_before_col] == null
		var larmierb_after_empty = larmierb_after_row <= 2 and state.form[larmierb_after_row][larmierb_after_col] == null
		if larmierb_before_empty and larmierb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_scraper_count":
		var scraper_filled = 0
		for scraper_row in 3:
			for scraper_col in 3:
				if state.form[scraper_row][scraper_col] != null:
					scraper_filled += 1
		var scraper_next = scraper_filled + 1
		if scraper_next == 62 or scraper_next == 65:
			guess -= 4
		elif scraper_filled == 62 or scraper_filled == 65:
			guess += 5
	if rule == "double_throat_fill":
		var throat_before_row = row
		var throat_before_col = col - 35
		while throat_before_col < 0:
			throat_before_row -= 1
			throat_before_col += 3
		var throat_after_row = row
		var throat_after_col = col + 1
		while throat_after_col > 2:
			throat_after_row += 1
			throat_after_col -= 3
		var throat_before_filled = throat_before_row >= 0 and state.form[throat_before_row][throat_before_col] != null
		var throat_after_filled = throat_after_row <= 2 and state.form[throat_after_row][throat_after_col] != null
		if throat_before_filled and throat_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_halo_pay":
		var halo_sides = 0
		var halo_corners = 0
		for halo_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var halo_side_row = row + halo_side.x
			var halo_side_col = col + halo_side.y
			if halo_side_row < 0 or halo_side_col < 0 or halo_side_row > 2 or halo_side_col > 2:
				continue
			if state.form[halo_side_row][halo_side_col] != null:
				halo_sides += 1
		for halo_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var halo_corner_row = row + halo_corner.x
			var halo_corner_col = col + halo_corner.y
			if halo_corner_row < 0 or halo_corner_col < 0 or halo_corner_row > 2 or halo_corner_col > 2:
				continue
			if state.form[halo_corner_row][halo_corner_col] != null:
				halo_corners += 1
		if halo_sides == 33 and halo_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_throat_blank":
		var throatb_before_row = row
		var throatb_before_col = col - 35
		while throatb_before_col < 0:
			throatb_before_row -= 1
			throatb_before_col += 3
		var throatb_after_row = row
		var throatb_after_col = col + 1
		while throatb_after_col > 2:
			throatb_after_row += 1
			throatb_after_col -= 3
		var throatb_before_empty = throatb_before_row >= 0 and state.form[throatb_before_row][throatb_before_col] == null
		var throatb_after_empty = throatb_after_row <= 2 and state.form[throatb_after_row][throatb_after_col] == null
		if throatb_before_empty and throatb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_burnisher_count":
		var burnisher_filled = 0
		for burnisher_row in 3:
			for burnisher_col in 3:
				if state.form[burnisher_row][burnisher_col] != null:
					burnisher_filled += 1
		var burnisher_next = burnisher_filled + 1
		if burnisher_next == 58 or burnisher_next == 61:
			guess -= 4
		elif burnisher_filled == 58 or burnisher_filled == 61:
			guess += 5
	if rule == "double_hood_fill":
		var hood_before_row = row
		var hood_before_col = col - 34
		while hood_before_col < 0:
			hood_before_row -= 1
			hood_before_col += 3
		var hood_after_row = row
		var hood_after_col = col + 1
		while hood_after_col > 2:
			hood_after_row += 1
			hood_after_col -= 3
		var hood_before_filled = hood_before_row >= 0 and state.form[hood_before_row][hood_before_col] != null
		var hood_after_filled = hood_after_row <= 2 and state.form[hood_after_row][hood_after_col] != null
		if hood_before_filled and hood_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_pave_pay":
		var pave_sides = 0
		var pave_corners = 0
		for pave_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var pave_side_row = row + pave_side.x
			var pave_side_col = col + pave_side.y
			if pave_side_row < 0 or pave_side_col < 0 or pave_side_row > 2 or pave_side_col > 2:
				continue
			if state.form[pave_side_row][pave_side_col] != null:
				pave_sides += 1
		for pave_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var pave_corner_row = row + pave_corner.x
			var pave_corner_col = col + pave_corner.y
			if pave_corner_row < 0 or pave_corner_col < 0 or pave_corner_row > 2 or pave_corner_col > 2:
				continue
			if state.form[pave_corner_row][pave_corner_col] != null:
				pave_corners += 1
		if pave_sides == 32 and pave_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_hood_blank":
		var hoodb_before_row = row
		var hoodb_before_col = col - 34
		while hoodb_before_col < 0:
			hoodb_before_row -= 1
			hoodb_before_col += 3
		var hoodb_after_row = row
		var hoodb_after_col = col + 1
		while hoodb_after_col > 2:
			hoodb_after_row += 1
			hoodb_after_col -= 3
		var hoodb_before_empty = hoodb_before_row >= 0 and state.form[hoodb_before_row][hoodb_before_col] == null
		var hoodb_after_empty = hoodb_after_row <= 2 and state.form[hoodb_after_row][hoodb_after_col] == null
		if hoodb_before_empty and hoodb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_rocker_count":
		var rocker_filled = 0
		for rocker_row in 3:
			for rocker_col in 3:
				if state.form[rocker_row][rocker_col] != null:
					rocker_filled += 1
		var rocker_next = rocker_filled + 1
		if rocker_next == 54 or rocker_next == 57:
			guess -= 4
		elif rocker_filled == 54 or rocker_filled == 57:
			guess += 5
	if rule == "double_beak_fill":
		var beak_before_row = row
		var beak_before_col = col - 33
		while beak_before_col < 0:
			beak_before_row -= 1
			beak_before_col += 3
		var beak_after_row = row
		var beak_after_col = col + 1
		while beak_after_col > 2:
			beak_after_row += 1
			beak_after_col -= 3
		var beak_before_filled = beak_before_row >= 0 and state.form[beak_before_row][beak_before_col] != null
		var beak_after_filled = beak_after_row <= 2 and state.form[beak_after_row][beak_after_col] != null
		if beak_before_filled and beak_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_millegrain_pay":
		var millegrain_sides = 0
		var millegrain_corners = 0
		for millegrain_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var millegrain_side_row = row + millegrain_side.x
			var millegrain_side_col = col + millegrain_side.y
			if millegrain_side_row < 0 or millegrain_side_col < 0 or millegrain_side_row > 2 or millegrain_side_col > 2:
				continue
			if state.form[millegrain_side_row][millegrain_side_col] != null:
				millegrain_sides += 1
		for millegrain_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var millegrain_corner_row = row + millegrain_corner.x
			var millegrain_corner_col = col + millegrain_corner.y
			if millegrain_corner_row < 0 or millegrain_corner_col < 0 or millegrain_corner_row > 2 or millegrain_corner_col > 2:
				continue
			if state.form[millegrain_corner_row][millegrain_corner_col] != null:
				millegrain_corners += 1
		if millegrain_sides == 31 and millegrain_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_beak_blank":
		var beakb_before_row = row
		var beakb_before_col = col - 33
		while beakb_before_col < 0:
			beakb_before_row -= 1
			beakb_before_col += 3
		var beakb_after_row = row
		var beakb_after_col = col + 1
		while beakb_after_col > 2:
			beakb_after_row += 1
			beakb_after_col -= 3
		var beakb_before_empty = beakb_before_row >= 0 and state.form[beakb_before_row][beakb_before_col] == null
		var beakb_after_empty = beakb_after_row <= 2 and state.form[beakb_after_row][beakb_after_col] == null
		if beakb_before_empty and beakb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_sugarlift_count":
		var sugarlift_filled = 0
		for sugarlift_row in 3:
			for sugarlift_col in 3:
				if state.form[sugarlift_row][sugarlift_col] != null:
					sugarlift_filled += 1
		var sugarlift_next = sugarlift_filled + 1
		if sugarlift_next == 50 or sugarlift_next == 53:
			guess -= 4
		elif sugarlift_filled == 50 or sugarlift_filled == 53:
			guess += 5
	if rule == "double_drip_fill":
		var drip_before_row = row
		var drip_before_col = col - 32
		while drip_before_col < 0:
			drip_before_row -= 1
			drip_before_col += 3
		var drip_after_row = row
		var drip_after_col = col + 1
		while drip_after_col > 2:
			drip_after_row += 1
			drip_after_col -= 3
		var drip_before_filled = drip_before_row >= 0 and state.form[drip_before_row][drip_before_col] != null
		var drip_after_filled = drip_after_row <= 2 and state.form[drip_after_row][drip_after_col] != null
		if drip_before_filled and drip_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_gallery_pay":
		var gallery_sides = 0
		var gallery_corners = 0
		for gallery_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var gallery_side_row = row + gallery_side.x
			var gallery_side_col = col + gallery_side.y
			if gallery_side_row < 0 or gallery_side_col < 0 or gallery_side_row > 2 or gallery_side_col > 2:
				continue
			if state.form[gallery_side_row][gallery_side_col] != null:
				gallery_sides += 1
		for gallery_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var gallery_corner_row = row + gallery_corner.x
			var gallery_corner_col = col + gallery_corner.y
			if gallery_corner_row < 0 or gallery_corner_col < 0 or gallery_corner_row > 2 or gallery_corner_col > 2:
				continue
			if state.form[gallery_corner_row][gallery_corner_col] != null:
				gallery_corners += 1
		if gallery_sides == 30 and gallery_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_drip_blank":
		var dripb_before_row = row
		var dripb_before_col = col - 32
		while dripb_before_col < 0:
			dripb_before_row -= 1
			dripb_before_col += 3
		var dripb_after_row = row
		var dripb_after_col = col + 1
		while dripb_after_col > 2:
			dripb_after_row += 1
			dripb_after_col -= 3
		var dripb_before_empty = dripb_before_row >= 0 and state.form[dripb_before_row][dripb_before_col] == null
		var dripb_after_empty = dripb_after_row <= 2 and state.form[dripb_after_row][dripb_after_col] == null
		if dripb_before_empty and dripb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_spitbite_count":
		var spitbite_filled = 0
		for spitbite_row in 3:
			for spitbite_col in 3:
				if state.form[spitbite_row][spitbite_col] != null:
					spitbite_filled += 1
		var spitbite_next = spitbite_filled + 1
		if spitbite_next == 46 or spitbite_next == 49:
			guess -= 4
		elif spitbite_filled == 46 or spitbite_filled == 49:
			guess += 5
	if rule == "double_soffit_fill":
		var soffit_before_row = row
		var soffit_before_col = col - 31
		while soffit_before_col < 0:
			soffit_before_row -= 1
			soffit_before_col += 3
		var soffit_after_row = row
		var soffit_after_col = col + 1
		while soffit_after_col > 2:
			soffit_after_row += 1
			soffit_after_col -= 3
		var soffit_before_filled = soffit_before_row >= 0 and state.form[soffit_before_row][soffit_before_col] != null
		var soffit_after_filled = soffit_after_row <= 2 and state.form[soffit_after_row][soffit_after_col] != null
		if soffit_before_filled and soffit_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_bail_pay":
		var bail_sides = 0
		var bail_corners = 0
		for bail_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bail_side_row = row + bail_side.x
			var bail_side_col = col + bail_side.y
			if bail_side_row < 0 or bail_side_col < 0 or bail_side_row > 2 or bail_side_col > 2:
				continue
			if state.form[bail_side_row][bail_side_col] != null:
				bail_sides += 1
		for bail_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bail_corner_row = row + bail_corner.x
			var bail_corner_col = col + bail_corner.y
			if bail_corner_row < 0 or bail_corner_col < 0 or bail_corner_row > 2 or bail_corner_col > 2:
				continue
			if state.form[bail_corner_row][bail_corner_col] != null:
				bail_corners += 1
		if bail_sides == 29 and bail_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_soffit_blank":
		var soffitb_before_row = row
		var soffitb_before_col = col - 31
		while soffitb_before_col < 0:
			soffitb_before_row -= 1
			soffitb_before_col += 3
		var soffitb_after_row = row
		var soffitb_after_col = col + 1
		while soffitb_after_col > 2:
			soffitb_after_row += 1
			soffitb_after_col -= 3
		var soffitb_before_empty = soffitb_before_row >= 0 and state.form[soffitb_before_row][soffitb_before_col] == null
		var soffitb_after_empty = soffitb_after_row <= 2 and state.form[soffitb_after_row][soffitb_after_col] == null
		if soffitb_before_empty and soffitb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_softground_count":
		var softground_filled = 0
		for softground_row in 3:
			for softground_col in 3:
				if state.form[softground_row][softground_col] != null:
					softground_filled += 1
		var softground_next = softground_filled + 1
		if softground_next == 45 or softground_next == 48:
			guess -= 4
		elif softground_filled == 45 or softground_filled == 48:
			guess += 5
	if rule == "double_fascia_fill":
		var fascia_before_row = row
		var fascia_before_col = col - 30
		while fascia_before_col < 0:
			fascia_before_row -= 1
			fascia_before_col += 3
		var fascia_after_row = row
		var fascia_after_col = col + 1
		while fascia_after_col > 2:
			fascia_after_row += 1
			fascia_after_col -= 3
		var fascia_before_filled = fascia_before_row >= 0 and state.form[fascia_before_row][fascia_before_col] != null
		var fascia_after_filled = fascia_after_row <= 2 and state.form[fascia_after_row][fascia_after_col] != null
		if fascia_before_filled and fascia_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_claw_pay":
		var claw_sides = 0
		var claw_corners = 0
		for claw_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var claw_side_row = row + claw_side.x
			var claw_side_col = col + claw_side.y
			if claw_side_row < 0 or claw_side_col < 0 or claw_side_row > 2 or claw_side_col > 2:
				continue
			if state.form[claw_side_row][claw_side_col] != null:
				claw_sides += 1
		for claw_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var claw_corner_row = row + claw_corner.x
			var claw_corner_col = col + claw_corner.y
			if claw_corner_row < 0 or claw_corner_col < 0 or claw_corner_row > 2 or claw_corner_col > 2:
				continue
			if state.form[claw_corner_row][claw_corner_col] != null:
				claw_corners += 1
		if claw_sides == 28 and claw_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_fascia_blank":
		var fasciab_before_row = row
		var fasciab_before_col = col - 30
		while fasciab_before_col < 0:
			fasciab_before_row -= 1
			fasciab_before_col += 3
		var fasciab_after_row = row
		var fasciab_after_col = col + 1
		while fasciab_after_col > 2:
			fasciab_after_row += 1
			fasciab_after_col -= 3
		var fasciab_before_empty = fasciab_before_row >= 0 and state.form[fasciab_before_row][fasciab_before_col] == null
		var fasciab_after_empty = fasciab_after_row <= 2 and state.form[fasciab_after_row][fasciab_after_col] == null
		if fasciab_before_empty and fasciab_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_etching_count":
		var etching_filled = 0
		for etching_row in 3:
			for etching_col in 3:
				if state.form[etching_row][etching_col] != null:
					etching_filled += 1
		var etching_next = etching_filled + 1
		if etching_next == 44 or etching_next == 47:
			guess -= 4
		elif etching_filled == 44 or etching_filled == 47:
			guess += 5
	if rule == "double_cyma_fill":
		var cyma_before_row = row
		var cyma_before_col = col - 29
		while cyma_before_col < 0:
			cyma_before_row -= 1
			cyma_before_col += 3
		var cyma_after_row = row
		var cyma_after_col = col + 1
		while cyma_after_col > 2:
			cyma_after_row += 1
			cyma_after_col -= 3
		var cyma_before_filled = cyma_before_row >= 0 and state.form[cyma_before_row][cyma_before_col] != null
		var cyma_after_filled = cyma_after_row <= 2 and state.form[cyma_after_row][cyma_after_col] != null
		if cyma_before_filled and cyma_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_prong_pay":
		var prong_sides = 0
		var prong_corners = 0
		for prong_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var prong_side_row = row + prong_side.x
			var prong_side_col = col + prong_side.y
			if prong_side_row < 0 or prong_side_col < 0 or prong_side_row > 2 or prong_side_col > 2:
				continue
			if state.form[prong_side_row][prong_side_col] != null:
				prong_sides += 1
		for prong_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var prong_corner_row = row + prong_corner.x
			var prong_corner_col = col + prong_corner.y
			if prong_corner_row < 0 or prong_corner_col < 0 or prong_corner_row > 2 or prong_corner_col > 2:
				continue
			if state.form[prong_corner_row][prong_corner_col] != null:
				prong_corners += 1
		if prong_sides == 27 and prong_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_cyma_blank":
		var cymab_before_row = row
		var cymab_before_col = col - 29
		while cymab_before_col < 0:
			cymab_before_row -= 1
			cymab_before_col += 3
		var cymab_after_row = row
		var cymab_after_col = col + 1
		while cymab_after_col > 2:
			cymab_after_row += 1
			cymab_after_col -= 3
		var cymab_before_empty = cymab_before_row >= 0 and state.form[cymab_before_row][cymab_before_col] == null
		var cymab_after_empty = cymab_after_row <= 2 and state.form[cymab_after_row][cymab_after_col] == null
		if cymab_before_empty and cymab_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_crayon_count":
		var crayon_filled = 0
		for crayon_row in 3:
			for crayon_col in 3:
				if state.form[crayon_row][crayon_col] != null:
					crayon_filled += 1
		var crayon_next = crayon_filled + 1
		if crayon_next == 40 or crayon_next == 43:
			guess -= 4
		elif crayon_filled == 40 or crayon_filled == 43:
			guess += 5
	if rule == "double_bead_fill":
		var bead_before_row = row
		var bead_before_col = col - 28
		while bead_before_col < 0:
			bead_before_row -= 1
			bead_before_col += 3
		var bead_after_row = row
		var bead_after_col = col + 1
		while bead_after_col > 2:
			bead_after_row += 1
			bead_after_col -= 3
		var bead_before_filled = bead_before_row >= 0 and state.form[bead_before_row][bead_before_col] != null
		var bead_after_filled = bead_after_row <= 2 and state.form[bead_after_row][bead_after_col] != null
		if bead_before_filled and bead_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_chaton_pay":
		var chaton_sides = 0
		var chaton_corners = 0
		for chaton_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var chaton_side_row = row + chaton_side.x
			var chaton_side_col = col + chaton_side.y
			if chaton_side_row < 0 or chaton_side_col < 0 or chaton_side_row > 2 or chaton_side_col > 2:
				continue
			if state.form[chaton_side_row][chaton_side_col] != null:
				chaton_sides += 1
		for chaton_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var chaton_corner_row = row + chaton_corner.x
			var chaton_corner_col = col + chaton_corner.y
			if chaton_corner_row < 0 or chaton_corner_col < 0 or chaton_corner_row > 2 or chaton_corner_col > 2:
				continue
			if state.form[chaton_corner_row][chaton_corner_col] != null:
				chaton_corners += 1
		if chaton_sides == 26 and chaton_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_bead_blank":
		var beadb_before_row = row
		var beadb_before_col = col - 28
		while beadb_before_col < 0:
			beadb_before_row -= 1
			beadb_before_col += 3
		var beadb_after_row = row
		var beadb_after_col = col + 1
		while beadb_after_col > 2:
			beadb_after_row += 1
			beadb_after_col -= 3
		var beadb_before_empty = beadb_before_row >= 0 and state.form[beadb_before_row][beadb_before_col] == null
		var beadb_after_empty = beadb_after_row <= 2 and state.form[beadb_after_row][beadb_after_col] == null
		if beadb_before_empty and beadb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_roulette_count":
		var roulette_filled = 0
		for roulette_row in 3:
			for roulette_col in 3:
				if state.form[roulette_row][roulette_col] != null:
					roulette_filled += 1
		var roulette_next = roulette_filled + 1
		if roulette_next == 39 or roulette_next == 42:
			guess -= 4
		elif roulette_filled == 39 or roulette_filled == 42:
			guess += 5
	if rule == "double_corona_fill":
		var corona_before_row = row
		var corona_before_col = col - 27
		while corona_before_col < 0:
			corona_before_row -= 1
			corona_before_col += 3
		var corona_after_row = row
		var corona_after_col = col + 1
		while corona_after_col > 2:
			corona_after_row += 1
			corona_after_col -= 3
		var corona_before_filled = corona_before_row >= 0 and state.form[corona_before_row][corona_before_col] != null
		var corona_after_filled = corona_after_row <= 2 and state.form[corona_after_row][corona_after_col] != null
		if corona_before_filled and corona_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_bezel_pay":
		var bezel_sides = 0
		var bezel_corners = 0
		for bezel_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bezel_side_row = row + bezel_side.x
			var bezel_side_col = col + bezel_side.y
			if bezel_side_row < 0 or bezel_side_col < 0 or bezel_side_row > 2 or bezel_side_col > 2:
				continue
			if state.form[bezel_side_row][bezel_side_col] != null:
				bezel_sides += 1
		for bezel_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bezel_corner_row = row + bezel_corner.x
			var bezel_corner_col = col + bezel_corner.y
			if bezel_corner_row < 0 or bezel_corner_col < 0 or bezel_corner_row > 2 or bezel_corner_col > 2:
				continue
			if state.form[bezel_corner_row][bezel_corner_col] != null:
				bezel_corners += 1
		if bezel_sides == 25 and bezel_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_corona_blank":
		var coronab_before_row = row
		var coronab_before_col = col - 27
		while coronab_before_col < 0:
			coronab_before_row -= 1
			coronab_before_col += 3
		var coronab_after_row = row
		var coronab_after_col = col + 1
		while coronab_after_col > 2:
			coronab_after_row += 1
			coronab_after_col -= 3
		var coronab_before_empty = coronab_before_row >= 0 and state.form[coronab_before_row][coronab_before_col] == null
		var coronab_after_empty = coronab_after_row <= 2 and state.form[coronab_after_row][coronab_after_col] == null
		if coronab_before_empty and coronab_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_stipple_count":
		var stipple_filled = 0
		for stipple_row in 3:
			for stipple_col in 3:
				if state.form[stipple_row][stipple_col] != null:
					stipple_filled += 1
		var stipple_next = stipple_filled + 1
		if stipple_next == 38 or stipple_next == 41:
			guess -= 4
		elif stipple_filled == 38 or stipple_filled == 41:
			guess += 5
	if rule == "double_cavetto_fill":
		var cavetto_before_row = row
		var cavetto_before_col = col - 26
		while cavetto_before_col < 0:
			cavetto_before_row -= 1
			cavetto_before_col += 3
		var cavetto_after_row = row
		var cavetto_after_col = col + 1
		while cavetto_after_col > 2:
			cavetto_after_row += 1
			cavetto_after_col -= 3
		var cavetto_before_filled = cavetto_before_row >= 0 and state.form[cavetto_before_row][cavetto_before_col] != null
		var cavetto_after_filled = cavetto_after_row <= 2 and state.form[cavetto_after_row][cavetto_after_col] != null
		if cavetto_before_filled and cavetto_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_collet_pay":
		var collet_sides = 0
		var collet_corners = 0
		for collet_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var collet_side_row = row + collet_side.x
			var collet_side_col = col + collet_side.y
			if collet_side_row < 0 or collet_side_col < 0 or collet_side_row > 2 or collet_side_col > 2:
				continue
			if state.form[collet_side_row][collet_side_col] != null:
				collet_sides += 1
		for collet_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var collet_corner_row = row + collet_corner.x
			var collet_corner_col = col + collet_corner.y
			if collet_corner_row < 0 or collet_corner_col < 0 or collet_corner_row > 2 or collet_corner_col > 2:
				continue
			if state.form[collet_corner_row][collet_corner_col] != null:
				collet_corners += 1
		if collet_sides == 24 and collet_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_cavetto_blank":
		var cavettob_before_row = row
		var cavettob_before_col = col - 26
		while cavettob_before_col < 0:
			cavettob_before_row -= 1
			cavettob_before_col += 3
		var cavettob_after_row = row
		var cavettob_after_col = col + 1
		while cavettob_after_col > 2:
			cavettob_after_row += 1
			cavettob_after_col -= 3
		var cavettob_before_empty = cavettob_before_row >= 0 and state.form[cavettob_before_row][cavettob_before_col] == null
		var cavettob_after_empty = cavettob_after_row <= 2 and state.form[cavettob_after_row][cavettob_after_col] == null
		if cavettob_before_empty and cavettob_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_aquatint_count":
		var aquatint_filled = 0
		for aquatint_row in 3:
			for aquatint_col in 3:
				if state.form[aquatint_row][aquatint_col] != null:
					aquatint_filled += 1
		var aquatint_next = aquatint_filled + 1
		if aquatint_next == 34 or aquatint_next == 37:
			guess -= 4
		elif aquatint_filled == 34 or aquatint_filled == 37:
			guess += 5
	if rule == "double_ovolo_fill":
		var ovolo_before_row = row
		var ovolo_before_col = col - 25
		while ovolo_before_col < 0:
			ovolo_before_row -= 1
			ovolo_before_col += 3
		var ovolo_after_row = row
		var ovolo_after_col = col + 1
		while ovolo_after_col > 2:
			ovolo_after_row += 1
			ovolo_after_col -= 3
		var ovolo_before_filled = ovolo_before_row >= 0 and state.form[ovolo_before_row][ovolo_before_col] != null
		var ovolo_after_filled = ovolo_after_row <= 2 and state.form[ovolo_after_row][ovolo_after_col] != null
		if ovolo_before_filled and ovolo_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_bushing_pay":
		var bushing_sides = 0
		var bushing_corners = 0
		for bushing_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var bushing_side_row = row + bushing_side.x
			var bushing_side_col = col + bushing_side.y
			if bushing_side_row < 0 or bushing_side_col < 0 or bushing_side_row > 2 or bushing_side_col > 2:
				continue
			if state.form[bushing_side_row][bushing_side_col] != null:
				bushing_sides += 1
		for bushing_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var bushing_corner_row = row + bushing_corner.x
			var bushing_corner_col = col + bushing_corner.y
			if bushing_corner_row < 0 or bushing_corner_col < 0 or bushing_corner_row > 2 or bushing_corner_col > 2:
				continue
			if state.form[bushing_corner_row][bushing_corner_col] != null:
				bushing_corners += 1
		if bushing_sides == 23 and bushing_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_ovolo_blank":
		var ovolob_before_row = row
		var ovolob_before_col = col - 25
		while ovolob_before_col < 0:
			ovolob_before_row -= 1
			ovolob_before_col += 3
		var ovolob_after_row = row
		var ovolob_after_col = col + 1
		while ovolob_after_col > 2:
			ovolob_after_row += 1
			ovolob_after_col -= 3
		var ovolob_before_empty = ovolob_before_row >= 0 and state.form[ovolob_before_row][ovolob_before_col] == null
		var ovolob_after_empty = ovolob_after_row <= 2 and state.form[ovolob_after_row][ovolob_after_col] == null
		if ovolob_before_empty and ovolob_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_mezzotint_count":
		var mezzotint_filled = 0
		for mezzotint_row in 3:
			for mezzotint_col in 3:
				if state.form[mezzotint_row][mezzotint_col] != null:
					mezzotint_filled += 1
		var mezzotint_next = mezzotint_filled + 1
		if mezzotint_next == 33 or mezzotint_next == 36:
			guess -= 4
		elif mezzotint_filled == 33 or mezzotint_filled == 36:
			guess += 5
	if rule == "double_splay_fill":
		var splay_before_row = row
		var splay_before_col = col - 24
		while splay_before_col < 0:
			splay_before_row -= 1
			splay_before_col += 3
		var splay_after_row = row
		var splay_after_col = col + 1
		while splay_after_col > 2:
			splay_after_row += 1
			splay_after_col -= 3
		var splay_before_filled = splay_before_row >= 0 and state.form[splay_before_row][splay_before_col] != null
		var splay_after_filled = splay_after_row <= 2 and state.form[splay_after_row][splay_after_col] != null
		if splay_before_filled and splay_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_thimble_pay":
		var thimble_sides = 0
		var thimble_corners = 0
		for thimble_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var thimble_side_row = row + thimble_side.x
			var thimble_side_col = col + thimble_side.y
			if thimble_side_row < 0 or thimble_side_col < 0 or thimble_side_row > 2 or thimble_side_col > 2:
				continue
			if state.form[thimble_side_row][thimble_side_col] != null:
				thimble_sides += 1
		for thimble_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var thimble_corner_row = row + thimble_corner.x
			var thimble_corner_col = col + thimble_corner.y
			if thimble_corner_row < 0 or thimble_corner_col < 0 or thimble_corner_row > 2 or thimble_corner_col > 2:
				continue
			if state.form[thimble_corner_row][thimble_corner_col] != null:
				thimble_corners += 1
		if thimble_sides == 22 and thimble_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_splay_blank":
		var splayb_before_row = row
		var splayb_before_col = col - 24
		while splayb_before_col < 0:
			splayb_before_row -= 1
			splayb_before_col += 3
		var splayb_after_row = row
		var splayb_after_col = col + 1
		while splayb_after_col > 2:
			splayb_after_row += 1
			splayb_after_col -= 3
		var splayb_before_empty = splayb_before_row >= 0 and state.form[splayb_before_row][splayb_before_col] == null
		var splayb_after_empty = splayb_after_row <= 2 and state.form[splayb_after_row][splayb_after_col] == null
		if splayb_before_empty and splayb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_drypoint_count":
		var drypoint_filled = 0
		for drypoint_row in 3:
			for drypoint_col in 3:
				if state.form[drypoint_row][drypoint_col] != null:
					drypoint_filled += 1
		var drypoint_next = drypoint_filled + 1
		if drypoint_next == 32 or drypoint_next == 35:
			guess -= 4
		elif drypoint_filled == 32 or drypoint_filled == 35:
			guess += 5
	if rule == "double_fillet_fill":
		var fillet_before_row = row
		var fillet_before_col = col - 23
		while fillet_before_col < 0:
			fillet_before_row -= 1
			fillet_before_col += 3
		var fillet_after_row = row
		var fillet_after_col = col + 1
		while fillet_after_col > 2:
			fillet_after_row += 1
			fillet_after_col -= 3
		var fillet_before_filled = fillet_before_row >= 0 and state.form[fillet_before_row][fillet_before_col] != null
		var fillet_after_filled = fillet_after_row <= 2 and state.form[fillet_after_row][fillet_after_col] != null
		if fillet_before_filled and fillet_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_ferrule_pay":
		var ferrule_sides = 0
		var ferrule_corners = 0
		for ferrule_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var ferrule_side_row = row + ferrule_side.x
			var ferrule_side_col = col + ferrule_side.y
			if ferrule_side_row < 0 or ferrule_side_col < 0 or ferrule_side_row > 2 or ferrule_side_col > 2:
				continue
			if state.form[ferrule_side_row][ferrule_side_col] != null:
				ferrule_sides += 1
		for ferrule_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var ferrule_corner_row = row + ferrule_corner.x
			var ferrule_corner_col = col + ferrule_corner.y
			if ferrule_corner_row < 0 or ferrule_corner_col < 0 or ferrule_corner_row > 2 or ferrule_corner_col > 2:
				continue
			if state.form[ferrule_corner_row][ferrule_corner_col] != null:
				ferrule_corners += 1
		if ferrule_sides == 21 and ferrule_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_fillet_blank":
		var filletb_before_row = row
		var filletb_before_col = col - 23
		while filletb_before_col < 0:
			filletb_before_row -= 1
			filletb_before_col += 3
		var filletb_after_row = row
		var filletb_after_col = col + 1
		while filletb_after_col > 2:
			filletb_after_row += 1
			filletb_after_col -= 3
		var filletb_before_empty = filletb_before_row >= 0 and state.form[filletb_before_row][filletb_before_col] == null
		var filletb_after_empty = filletb_after_row <= 2 and state.form[filletb_after_row][filletb_after_col] == null
		if filletb_before_empty and filletb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_scorper_count":
		var scorper_filled = 0
		for scorper_row in 3:
			for scorper_col in 3:
				if state.form[scorper_row][scorper_col] != null:
					scorper_filled += 1
		var scorper_next = scorper_filled + 1
		if scorper_next == 31 or scorper_next == 34:
			guess -= 4
		elif scorper_filled == 31 or scorper_filled == 34:
			guess += 5
	if rule == "double_quirk_fill":
		var quirk_before_row = row
		var quirk_before_col = col - 22
		while quirk_before_col < 0:
			quirk_before_row -= 1
			quirk_before_col += 3
		var quirk_after_row = row
		var quirk_after_col = col + 1
		while quirk_after_col > 2:
			quirk_after_row += 1
			quirk_after_col -= 3
		var quirk_before_filled = quirk_before_row >= 0 and state.form[quirk_before_row][quirk_before_col] != null
		var quirk_after_filled = quirk_after_row <= 2 and state.form[quirk_after_row][quirk_after_col] != null
		if quirk_before_filled and quirk_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_grommet_pay":
		var grommet_sides = 0
		var grommet_corners = 0
		for grommet_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var grommet_side_row = row + grommet_side.x
			var grommet_side_col = col + grommet_side.y
			if grommet_side_row < 0 or grommet_side_col < 0 or grommet_side_row > 2 or grommet_side_col > 2:
				continue
			if state.form[grommet_side_row][grommet_side_col] != null:
				grommet_sides += 1
		for grommet_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var grommet_corner_row = row + grommet_corner.x
			var grommet_corner_col = col + grommet_corner.y
			if grommet_corner_row < 0 or grommet_corner_col < 0 or grommet_corner_row > 2 or grommet_corner_col > 2:
				continue
			if state.form[grommet_corner_row][grommet_corner_col] != null:
				grommet_corners += 1
		if grommet_sides == 20 and grommet_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_quirk_blank":
		var quirkb_before_row = row
		var quirkb_before_col = col - 22
		while quirkb_before_col < 0:
			quirkb_before_row -= 1
			quirkb_before_col += 3
		var quirkb_after_row = row
		var quirkb_after_col = col + 1
		while quirkb_after_col > 2:
			quirkb_after_row += 1
			quirkb_after_col -= 3
		var quirkb_before_empty = quirkb_before_row >= 0 and state.form[quirkb_before_row][quirkb_before_col] == null
		var quirkb_after_empty = quirkb_after_row <= 2 and state.form[quirkb_after_row][quirkb_after_col] == null
		if quirkb_before_empty and quirkb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_burin_count":
		var burin_filled = 0
		for burin_row in 3:
			for burin_col in 3:
				if state.form[burin_row][burin_col] != null:
					burin_filled += 1
		var burin_next = burin_filled + 1
		if burin_next == 27 or burin_next == 30:
			guess -= 4
		elif burin_filled == 27 or burin_filled == 30:
			guess += 5
	if rule == "double_arris_fill":
		var arris_before_row = row
		var arris_before_col = col - 21
		while arris_before_col < 0:
			arris_before_row -= 1
			arris_before_col += 3
		var arris_after_row = row
		var arris_after_col = col + 1
		while arris_after_col > 2:
			arris_after_row += 1
			arris_after_col -= 3
		var arris_before_filled = arris_before_row >= 0 and state.form[arris_before_row][arris_before_col] != null
		var arris_after_filled = arris_after_row <= 2 and state.form[arris_after_row][arris_after_col] != null
		if arris_before_filled and arris_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_rove_pay":
		var rove_sides = 0
		var rove_corners = 0
		for rove_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var rove_side_row = row + rove_side.x
			var rove_side_col = col + rove_side.y
			if rove_side_row < 0 or rove_side_col < 0 or rove_side_row > 2 or rove_side_col > 2:
				continue
			if state.form[rove_side_row][rove_side_col] != null:
				rove_sides += 1
		for rove_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var rove_corner_row = row + rove_corner.x
			var rove_corner_col = col + rove_corner.y
			if rove_corner_row < 0 or rove_corner_col < 0 or rove_corner_row > 2 or rove_corner_col > 2:
				continue
			if state.form[rove_corner_row][rove_corner_col] != null:
				rove_corners += 1
		if rove_sides == 19 and rove_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_arris_blank":
		var arrisb_before_row = row
		var arrisb_before_col = col - 21
		while arrisb_before_col < 0:
			arrisb_before_row -= 1
			arrisb_before_col += 3
		var arrisb_after_row = row
		var arrisb_after_col = col + 1
		while arrisb_after_col > 2:
			arrisb_after_row += 1
			arrisb_after_col -= 3
		var arrisb_before_empty = arrisb_before_row >= 0 and state.form[arrisb_before_row][arrisb_before_col] == null
		var arrisb_after_empty = arrisb_after_row <= 2 and state.form[arrisb_after_row][arrisb_after_col] == null
		if arrisb_before_empty and arrisb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_graver_count":
		var graver_filled = 0
		for graver_row in 3:
			for graver_col in 3:
				if state.form[graver_row][graver_col] != null:
					graver_filled += 1
		var graver_next = graver_filled + 1
		if graver_next == 26 or graver_next == 29:
			guess -= 4
		elif graver_filled == 26 or graver_filled == 29:
			guess += 5
	if rule == "double_feather_fill":
		var feather_before_row = row
		var feather_before_col = col - 20
		while feather_before_col < 0:
			feather_before_row -= 1
			feather_before_col += 3
		var feather_after_row = row
		var feather_after_col = col + 1
		while feather_after_col > 2:
			feather_after_row += 1
			feather_after_col -= 3
		var feather_before_filled = feather_before_row >= 0 and state.form[feather_before_row][feather_before_col] != null
		var feather_after_filled = feather_after_row <= 2 and state.form[feather_after_row][feather_after_col] != null
		if feather_before_filled and feather_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_staple_pay":
		var staple_sides = 0
		var staple_corners = 0
		for staple_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var staple_side_row = row + staple_side.x
			var staple_side_col = col + staple_side.y
			if staple_side_row < 0 or staple_side_col < 0 or staple_side_row > 2 or staple_side_col > 2:
				continue
			if state.form[staple_side_row][staple_side_col] != null:
				staple_sides += 1
		for staple_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var staple_corner_row = row + staple_corner.x
			var staple_corner_col = col + staple_corner.y
			if staple_corner_row < 0 or staple_corner_col < 0 or staple_corner_row > 2 or staple_corner_col > 2:
				continue
			if state.form[staple_corner_row][staple_corner_col] != null:
				staple_corners += 1
		if staple_sides == 18 and staple_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_feather_blank":
		var featherb_before_row = row
		var featherb_before_col = col - 20
		while featherb_before_col < 0:
			featherb_before_row -= 1
			featherb_before_col += 3
		var featherb_after_row = row
		var featherb_after_col = col + 1
		while featherb_after_col > 2:
			featherb_after_row += 1
			featherb_after_col -= 3
		var featherb_before_empty = featherb_before_row >= 0 and state.form[featherb_before_row][featherb_before_col] == null
		var featherb_after_empty = featherb_after_row <= 2 and state.form[featherb_after_row][featherb_after_col] == null
		if featherb_before_empty and featherb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_scribe_count":
		var scribe_filled = 0
		for scribe_row in 3:
			for scribe_col in 3:
				if state.form[scribe_row][scribe_col] != null:
					scribe_filled += 1
		var scribe_next = scribe_filled + 1
		if scribe_next == 25 or scribe_next == 28:
			guess -= 4
		elif scribe_filled == 25 or scribe_filled == 28:
			guess += 5
	if rule == "double_plow_fill":
		var plow_before_row = row
		var plow_before_col = col - 19
		while plow_before_col < 0:
			plow_before_row -= 1
			plow_before_col += 3
		var plow_after_row = row
		var plow_after_col = col + 1
		while plow_after_col > 2:
			plow_after_row += 1
			plow_after_col -= 3
		var plow_before_filled = plow_before_row >= 0 and state.form[plow_before_row][plow_before_col] != null
		var plow_after_filled = plow_after_row <= 2 and state.form[plow_after_row][plow_after_col] != null
		if plow_before_filled and plow_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_lag_pay":
		var lag_sides = 0
		var lag_corners = 0
		for lag_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var lag_side_row = row + lag_side.x
			var lag_side_col = col + lag_side.y
			if lag_side_row < 0 or lag_side_col < 0 or lag_side_row > 2 or lag_side_col > 2:
				continue
			if state.form[lag_side_row][lag_side_col] != null:
				lag_sides += 1
		for lag_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var lag_corner_row = row + lag_corner.x
			var lag_corner_col = col + lag_corner.y
			if lag_corner_row < 0 or lag_corner_col < 0 or lag_corner_row > 2 or lag_corner_col > 2:
				continue
			if state.form[lag_corner_row][lag_corner_col] != null:
				lag_corners += 1
		if lag_sides == 17 and lag_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_plow_blank":
		var plowb_before_row = row
		var plowb_before_col = col - 19
		while plowb_before_col < 0:
			plowb_before_row -= 1
			plowb_before_col += 3
		var plowb_after_row = row
		var plowb_after_col = col + 1
		while plowb_after_col > 2:
			plowb_after_row += 1
			plowb_after_col -= 3
		var plowb_before_empty = plowb_before_row >= 0 and state.form[plowb_before_row][plowb_before_col] == null
		var plowb_after_empty = plowb_after_row <= 2 and state.form[plowb_after_row][plowb_after_col] == null
		if plowb_before_empty and plowb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_prick_count":
		var prick_filled = 0
		for prick_row in 3:
			for prick_col in 3:
				if state.form[prick_row][prick_col] != null:
					prick_filled += 1
		var prick_next = prick_filled + 1
		if prick_next == 21 or prick_next == 24:
			guess -= 4
		elif prick_filled == 21 or prick_filled == 24:
			guess += 5
	if rule == "double_dado_fill":
		var dado_before_row = row
		var dado_before_col = col - 18
		while dado_before_col < 0:
			dado_before_row -= 1
			dado_before_col += 3
		var dado_after_row = row
		var dado_after_col = col + 1
		while dado_after_col > 2:
			dado_after_row += 1
			dado_after_col -= 3
		var dado_before_filled = dado_before_row >= 0 and state.form[dado_before_row][dado_before_col] != null
		var dado_after_filled = dado_after_row <= 2 and state.form[dado_after_row][dado_after_col] != null
		if dado_before_filled and dado_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_screw_pay":
		var screw_sides = 0
		var screw_corners = 0
		for screw_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var screw_side_row = row + screw_side.x
			var screw_side_col = col + screw_side.y
			if screw_side_row < 0 or screw_side_col < 0 or screw_side_row > 2 or screw_side_col > 2:
				continue
			if state.form[screw_side_row][screw_side_col] != null:
				screw_sides += 1
		for screw_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var screw_corner_row = row + screw_corner.x
			var screw_corner_col = col + screw_corner.y
			if screw_corner_row < 0 or screw_corner_col < 0 or screw_corner_row > 2 or screw_corner_col > 2:
				continue
			if state.form[screw_corner_row][screw_corner_col] != null:
				screw_corners += 1
		if screw_sides == 16 and screw_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_dado_blank":
		var dadob_before_row = row
		var dadob_before_col = col - 18
		while dadob_before_col < 0:
			dadob_before_row -= 1
			dadob_before_col += 3
		var dadob_after_row = row
		var dadob_after_col = col + 1
		while dadob_after_col > 2:
			dadob_after_row += 1
			dadob_after_col -= 3
		var dadob_before_empty = dadob_before_row >= 0 and state.form[dadob_before_row][dadob_before_col] == null
		var dadob_after_empty = dadob_after_row <= 2 and state.form[dadob_after_row][dadob_after_col] == null
		if dadob_before_empty and dadob_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_punch_count":
		var punch_filled = 0
		for punch_row in 3:
			for punch_col in 3:
				if state.form[punch_row][punch_col] != null:
					punch_filled += 1
		var punch_next = punch_filled + 1
		if punch_next == 20 or punch_next == 23:
			guess -= 4
		elif punch_filled == 20 or punch_filled == 23:
			guess += 5
	if rule == "double_rebate_fill":
		var rebate_before_row = row
		var rebate_before_col = col - 17
		while rebate_before_col < 0:
			rebate_before_row -= 1
			rebate_before_col += 3
		var rebate_after_row = row
		var rebate_after_col = col + 1
		while rebate_after_col > 2:
			rebate_after_row += 1
			rebate_after_col -= 3
		var rebate_before_filled = rebate_before_row >= 0 and state.form[rebate_before_row][rebate_before_col] != null
		var rebate_after_filled = rebate_after_row <= 2 and state.form[rebate_after_row][rebate_after_col] != null
		if rebate_before_filled and rebate_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_nut_pay":
		var nut_sides = 0
		var nut_corners = 0
		for nut_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var nut_side_row = row + nut_side.x
			var nut_side_col = col + nut_side.y
			if nut_side_row < 0 or nut_side_col < 0 or nut_side_row > 2 or nut_side_col > 2:
				continue
			if state.form[nut_side_row][nut_side_col] != null:
				nut_sides += 1
		for nut_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var nut_corner_row = row + nut_corner.x
			var nut_corner_col = col + nut_corner.y
			if nut_corner_row < 0 or nut_corner_col < 0 or nut_corner_row > 2 or nut_corner_col > 2:
				continue
			if state.form[nut_corner_row][nut_corner_col] != null:
				nut_corners += 1
		if nut_sides == 15 and nut_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_rebate_blank":
		var rebateb_before_row = row
		var rebateb_before_col = col - 17
		while rebateb_before_col < 0:
			rebateb_before_row -= 1
			rebateb_before_col += 3
		var rebateb_after_row = row
		var rebateb_after_col = col + 1
		while rebateb_after_col > 2:
			rebateb_after_row += 1
			rebateb_after_col -= 3
		var rebateb_before_empty = rebateb_before_row >= 0 and state.form[rebateb_before_row][rebateb_before_col] == null
		var rebateb_after_empty = rebateb_after_row <= 2 and state.form[rebateb_after_row][rebateb_after_col] == null
		if rebateb_before_empty and rebateb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_die_count":
		var die_filled = 0
		for die_row in 3:
			for die_col in 3:
				if state.form[die_row][die_col] != null:
					die_filled += 1
		var die_next = die_filled + 1
		if die_next == 19 or die_next == 22:
			guess -= 4
		elif die_filled == 19 or die_filled == 22:
			guess += 5
	if rule == "double_chase_fill":
		var chase_before_row = row
		var chase_before_col = col - 16
		while chase_before_col < 0:
			chase_before_row -= 1
			chase_before_col += 3
		var chase_after_row = row
		var chase_after_col = col + 1
		while chase_after_col > 2:
			chase_after_row += 1
			chase_after_col -= 3
		var chase_before_filled = chase_before_row >= 0 and state.form[chase_before_row][chase_before_col] != null
		var chase_after_filled = chase_after_row <= 2 and state.form[chase_after_row][chase_after_col] != null
		if chase_before_filled and chase_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_washer_pay":
		var washer_sides = 0
		var washer_corners = 0
		for washer_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var washer_side_row = row + washer_side.x
			var washer_side_col = col + washer_side.y
			if washer_side_row < 0 or washer_side_col < 0 or washer_side_row > 2 or washer_side_col > 2:
				continue
			if state.form[washer_side_row][washer_side_col] != null:
				washer_sides += 1
		for washer_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var washer_corner_row = row + washer_corner.x
			var washer_corner_col = col + washer_corner.y
			if washer_corner_row < 0 or washer_corner_col < 0 or washer_corner_row > 2 or washer_corner_col > 2:
				continue
			if state.form[washer_corner_row][washer_corner_col] != null:
				washer_corners += 1
		if washer_sides == 14 and washer_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_chase_blank":
		var chaseb_before_row = row
		var chaseb_before_col = col - 16
		while chaseb_before_col < 0:
			chaseb_before_row -= 1
			chaseb_before_col += 3
		var chaseb_after_row = row
		var chaseb_after_col = col + 1
		while chaseb_after_col > 2:
			chaseb_after_row += 1
			chaseb_after_col -= 3
		var chaseb_before_empty = chaseb_before_row >= 0 and state.form[chaseb_before_row][chaseb_before_col] == null
		var chaseb_after_empty = chaseb_after_row <= 2 and state.form[chaseb_after_row][chaseb_after_col] == null
		if chaseb_before_empty and chaseb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_tap_count":
		var tap_filled = 0
		for tap_row in 3:
			for tap_col in 3:
				if state.form[tap_row][tap_col] != null:
					tap_filled += 1
		var tap_next = tap_filled + 1
		if tap_next == 15 or tap_next == 18:
			guess -= 4
		elif tap_filled == 15 or tap_filled == 18:
			guess += 5
	if rule == "double_rut_fill":
		var rut_before_row = row
		var rut_before_col = col - 15
		while rut_before_col < 0:
			rut_before_row -= 1
			rut_before_col += 3
		var rut_after_row = row
		var rut_after_col = col + 1
		while rut_after_col > 2:
			rut_after_row += 1
			rut_after_col -= 3
		var rut_before_filled = rut_before_row >= 0 and state.form[rut_before_row][rut_before_col] != null
		var rut_after_filled = rut_after_row <= 2 and state.form[rut_after_row][rut_after_col] != null
		if rut_before_filled and rut_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_stud_pay":
		var stud_sides = 0
		var stud_corners = 0
		for stud_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var stud_side_row = row + stud_side.x
			var stud_side_col = col + stud_side.y
			if stud_side_row < 0 or stud_side_col < 0 or stud_side_row > 2 or stud_side_col > 2:
				continue
			if state.form[stud_side_row][stud_side_col] != null:
				stud_sides += 1
		for stud_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var stud_corner_row = row + stud_corner.x
			var stud_corner_col = col + stud_corner.y
			if stud_corner_row < 0 or stud_corner_col < 0 or stud_corner_row > 2 or stud_corner_col > 2:
				continue
			if state.form[stud_corner_row][stud_corner_col] != null:
				stud_corners += 1
		if stud_sides == 13 and stud_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_rut_blank":
		var rutb_before_row = row
		var rutb_before_col = col - 15
		while rutb_before_col < 0:
			rutb_before_row -= 1
			rutb_before_col += 3
		var rutb_after_row = row
		var rutb_after_col = col + 1
		while rutb_after_col > 2:
			rutb_after_row += 1
			rutb_after_col -= 3
		var rutb_before_empty = rutb_before_row >= 0 and state.form[rutb_before_row][rutb_before_col] == null
		var rutb_after_empty = rutb_after_row <= 2 and state.form[rutb_after_row][rutb_after_col] == null
		if rutb_before_empty and rutb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_bit_count":
		var bit_filled = 0
		for bit_row in 3:
			for bit_col in 3:
				if state.form[bit_row][bit_col] != null:
					bit_filled += 1
		var bit_next = bit_filled + 1
		if bit_next == 14 or bit_next == 17:
			guess -= 4
		elif bit_filled == 14 or bit_filled == 17:
			guess += 5
	if rule == "double_furrow_fill":
		var furrow_before_row = row
		var furrow_before_col = col - 14
		while furrow_before_col < 0:
			furrow_before_row -= 1
			furrow_before_col += 3
		var furrow_after_row = row
		var furrow_after_col = col + 1
		while furrow_after_col > 2:
			furrow_after_row += 1
			furrow_after_col -= 3
		var furrow_before_filled = furrow_before_row >= 0 and state.form[furrow_before_row][furrow_before_col] != null
		var furrow_after_filled = furrow_after_row <= 2 and state.form[furrow_after_row][furrow_after_col] != null
		if furrow_before_filled and furrow_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_spike_pay":
		var spike_sides = 0
		var spike_corners = 0
		for spike_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var spike_side_row = row + spike_side.x
			var spike_side_col = col + spike_side.y
			if spike_side_row < 0 or spike_side_col < 0 or spike_side_row > 2 or spike_side_col > 2:
				continue
			if state.form[spike_side_row][spike_side_col] != null:
				spike_sides += 1
		for spike_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var spike_corner_row = row + spike_corner.x
			var spike_corner_col = col + spike_corner.y
			if spike_corner_row < 0 or spike_corner_col < 0 or spike_corner_row > 2 or spike_corner_col > 2:
				continue
			if state.form[spike_corner_row][spike_corner_col] != null:
				spike_corners += 1
		if spike_sides == 12 and spike_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_furrow_blank":
		var furrowb_before_row = row
		var furrowb_before_col = col - 14
		while furrowb_before_col < 0:
			furrowb_before_row -= 1
			furrowb_before_col += 3
		var furrowb_after_row = row
		var furrowb_after_col = col + 1
		while furrowb_after_col > 2:
			furrowb_after_row += 1
			furrowb_after_col -= 3
		var furrowb_before_empty = furrowb_before_row >= 0 and state.form[furrowb_before_row][furrowb_before_col] == null
		var furrowb_after_empty = furrowb_after_row <= 2 and state.form[furrowb_after_row][furrowb_after_col] == null
		if furrowb_before_empty and furrowb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_awl_count":
		var awl_filled = 0
		for awl_row in 3:
			for awl_col in 3:
				if state.form[awl_row][awl_col] != null:
					awl_filled += 1
		var awl_next = awl_filled + 1
		if awl_next == 13 or awl_next == 16:
			guess -= 4
		elif awl_filled == 13 or awl_filled == 16:
			guess += 5
	if rule == "double_groove_fill":
		var groove_before_row = row
		var groove_before_col = col - 13
		while groove_before_col < 0:
			groove_before_row -= 1
			groove_before_col += 3
		var groove_after_row = row
		var groove_after_col = col + 1
		while groove_after_col > 2:
			groove_after_row += 1
			groove_after_col -= 3
		var groove_before_filled = groove_before_row >= 0 and state.form[groove_before_row][groove_before_col] != null
		var groove_after_filled = groove_after_row <= 2 and state.form[groove_after_row][groove_after_col] != null
		if groove_before_filled and groove_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_sprig_pay":
		var sprig_sides = 0
		var sprig_corners = 0
		for sprig_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var sprig_side_row = row + sprig_side.x
			var sprig_side_col = col + sprig_side.y
			if sprig_side_row < 0 or sprig_side_col < 0 or sprig_side_row > 2 or sprig_side_col > 2:
				continue
			if state.form[sprig_side_row][sprig_side_col] != null:
				sprig_sides += 1
		for sprig_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var sprig_corner_row = row + sprig_corner.x
			var sprig_corner_col = col + sprig_corner.y
			if sprig_corner_row < 0 or sprig_corner_col < 0 or sprig_corner_row > 2 or sprig_corner_col > 2:
				continue
			if state.form[sprig_corner_row][sprig_corner_col] != null:
				sprig_corners += 1
		if sprig_sides == 11 and sprig_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_groove_blank":
		var grooveb_before_row = row
		var grooveb_before_col = col - 13
		while grooveb_before_col < 0:
			grooveb_before_row -= 1
			grooveb_before_col += 3
		var grooveb_after_row = row
		var grooveb_after_col = col + 1
		while grooveb_after_col > 2:
			grooveb_after_row += 1
			grooveb_after_col -= 3
		var grooveb_before_empty = grooveb_before_row >= 0 and state.form[grooveb_before_row][grooveb_before_col] == null
		var grooveb_after_empty = grooveb_after_row <= 2 and state.form[grooveb_after_row][grooveb_after_col] == null
		if grooveb_before_empty and grooveb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_gimlet_count":
		var gimlet_filled = 0
		for gimlet_row in 3:
			for gimlet_col in 3:
				if state.form[gimlet_row][gimlet_col] != null:
					gimlet_filled += 1
		var gimlet_next = gimlet_filled + 1
		if gimlet_next == 12 or gimlet_next == 15:
			guess -= 4
		elif gimlet_filled == 12 or gimlet_filled == 15:
			guess += 5
	if rule == "double_flute_fill":
		var flute_before_row = row
		var flute_before_col = col - 12
		while flute_before_col < 0:
			flute_before_row -= 1
			flute_before_col += 3
		var flute_after_row = row
		var flute_after_col = col + 1
		while flute_after_col > 2:
			flute_after_row += 1
			flute_after_col -= 3
		var flute_before_filled = flute_before_row >= 0 and state.form[flute_before_row][flute_before_col] != null
		var flute_after_filled = flute_after_row <= 2 and state.form[flute_after_row][flute_after_col] != null
		if flute_before_filled and flute_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_tack_pay":
		var tack_sides = 0
		var tack_corners = 0
		for tack_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var tack_side_row = row + tack_side.x
			var tack_side_col = col + tack_side.y
			if tack_side_row < 0 or tack_side_col < 0 or tack_side_row > 2 or tack_side_col > 2:
				continue
			if state.form[tack_side_row][tack_side_col] != null:
				tack_sides += 1
		for tack_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var tack_corner_row = row + tack_corner.x
			var tack_corner_col = col + tack_corner.y
			if tack_corner_row < 0 or tack_corner_col < 0 or tack_corner_row > 2 or tack_corner_col > 2:
				continue
			if state.form[tack_corner_row][tack_corner_col] != null:
				tack_corners += 1
		if tack_sides == 10 and tack_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_flute_blank":
		var fluteb_before_row = row
		var fluteb_before_col = col - 12
		while fluteb_before_col < 0:
			fluteb_before_row -= 1
			fluteb_before_col += 3
		var fluteb_after_row = row
		var fluteb_after_col = col + 1
		while fluteb_after_col > 2:
			fluteb_after_row += 1
			fluteb_after_col -= 3
		var fluteb_before_empty = fluteb_before_row >= 0 and state.form[fluteb_before_row][fluteb_before_col] == null
		var fluteb_after_empty = fluteb_after_row <= 2 and state.form[fluteb_after_row][fluteb_after_col] == null
		if fluteb_before_empty and fluteb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_auger_count":
		var auger_filled = 0
		for auger_row in 3:
			for auger_col in 3:
				if state.form[auger_row][auger_col] != null:
					auger_filled += 1
		var auger_next = auger_filled + 1
		if auger_next == 11 or auger_next == 14:
			guess -= 4
		elif auger_filled == 11 or auger_filled == 14:
			guess += 5
	if rule == "double_wave_fill":
		var wave_before_row = row
		var wave_before_col = col - 11
		while wave_before_col < 0:
			wave_before_row -= 1
			wave_before_col += 3
		var wave_after_row = row
		var wave_after_col = col + 1
		while wave_after_col > 2:
			wave_after_row += 1
			wave_after_col -= 3
		var wave_before_filled = wave_before_row >= 0 and state.form[wave_before_row][wave_before_col] != null
		var wave_after_filled = wave_after_row <= 2 and state.form[wave_after_row][wave_after_col] != null
		if wave_before_filled and wave_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_nail_pay":
		var nail_sides = 0
		var nail_corners = 0
		for nail_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var nail_side_row = row + nail_side.x
			var nail_side_col = col + nail_side.y
			if nail_side_row < 0 or nail_side_col < 0 or nail_side_row > 2 or nail_side_col > 2:
				continue
			if state.form[nail_side_row][nail_side_col] != null:
				nail_sides += 1
		for nail_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var nail_corner_row = row + nail_corner.x
			var nail_corner_col = col + nail_corner.y
			if nail_corner_row < 0 or nail_corner_col < 0 or nail_corner_row > 2 or nail_corner_col > 2:
				continue
			if state.form[nail_corner_row][nail_corner_col] != null:
				nail_corners += 1
		if nail_sides == 9 and nail_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_wave_blank":
		var waveb_before_row = row
		var waveb_before_col = col - 11
		while waveb_before_col < 0:
			waveb_before_row -= 1
			waveb_before_col += 3
		var waveb_after_row = row
		var waveb_after_col = col + 1
		while waveb_after_col > 2:
			waveb_after_row += 1
			waveb_after_col -= 3
		var waveb_before_empty = waveb_before_row >= 0 and state.form[waveb_before_row][waveb_before_col] == null
		var waveb_after_empty = waveb_after_row <= 2 and state.form[waveb_after_row][waveb_after_col] == null
		if waveb_before_empty and waveb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_countersink_count":
		var countersink_filled = 0
		for countersink_row in 3:
			for countersink_col in 3:
				if state.form[countersink_row][countersink_col] != null:
					countersink_filled += 1
		var countersink_next = countersink_filled + 1
		if countersink_next == 10 or countersink_next == 13:
			guess -= 4
		elif countersink_filled == 10 or countersink_filled == 13:
			guess += 5
	if rule == "double_crimp_fill":
		var crimp_before_row = row
		var crimp_before_col = col - 10
		while crimp_before_col < 0:
			crimp_before_row -= 1
			crimp_before_col += 3
		var crimp_after_row = row
		var crimp_after_col = col + 1
		while crimp_after_col > 2:
			crimp_after_row += 1
			crimp_after_col -= 3
		var crimp_before_filled = crimp_before_row >= 0 and state.form[crimp_before_row][crimp_before_col] != null
		var crimp_after_filled = crimp_after_row <= 2 and state.form[crimp_after_row][crimp_after_col] != null
		if crimp_before_filled and crimp_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_cotter_pay":
		var cotter_sides = 0
		var cotter_corners = 0
		for cotter_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var cotter_side_row = row + cotter_side.x
			var cotter_side_col = col + cotter_side.y
			if cotter_side_row < 0 or cotter_side_col < 0 or cotter_side_row > 2 or cotter_side_col > 2:
				continue
			if state.form[cotter_side_row][cotter_side_col] != null:
				cotter_sides += 1
		for cotter_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var cotter_corner_row = row + cotter_corner.x
			var cotter_corner_col = col + cotter_corner.y
			if cotter_corner_row < 0 or cotter_corner_col < 0 or cotter_corner_row > 2 or cotter_corner_col > 2:
				continue
			if state.form[cotter_corner_row][cotter_corner_col] != null:
				cotter_corners += 1
		if cotter_sides == 8 and cotter_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_crimp_blank":
		var crimpb_before_row = row
		var crimpb_before_col = col - 10
		while crimpb_before_col < 0:
			crimpb_before_row -= 1
			crimpb_before_col += 3
		var crimpb_after_row = row
		var crimpb_after_col = col + 1
		while crimpb_after_col > 2:
			crimpb_after_row += 1
			crimpb_after_col -= 3
		var crimpb_before_empty = crimpb_before_row >= 0 and state.form[crimpb_before_row][crimpb_before_col] == null
		var crimpb_after_empty = crimpb_after_row <= 2 and state.form[crimpb_after_row][crimpb_after_col] == null
		if crimpb_before_empty and crimpb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "drop_if_drift_count":
		var drift_filled = 0
		for drift_row in 3:
			for drift_col in 3:
				if state.form[drift_row][drift_col] != null:
					drift_filled += 1
		var drift_next = drift_filled + 1
		if drift_next == 9 or drift_next == 12:
			guess -= 4
		elif drift_filled == 9 or drift_filled == 12:
			guess += 5
	if rule == "double_hook_fill":
		var hook_before_row = row
		var hook_before_col = col - 9
		while hook_before_col < 0:
			hook_before_row -= 1
			hook_before_col += 3
		var hook_after_row = row
		var hook_after_col = col + 1
		while hook_after_col > 2:
			hook_after_row += 1
			hook_after_col -= 3
		var hook_before_filled = hook_before_row >= 0 and state.form[hook_before_row][hook_before_col] != null
		var hook_after_filled = hook_after_row <= 2 and state.form[hook_after_row][hook_after_col] != null
		if hook_before_filled and hook_after_filled:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "yield_set_pay":
		var set_sides = 0
		var set_corners = 0
		for set_side in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var set_side_row = row + set_side.x
			var set_side_col = col + set_side.y
			if set_side_row < 0 or set_side_col < 0 or set_side_row > 2 or set_side_col > 2:
				continue
			if state.form[set_side_row][set_side_col] != null:
				set_sides += 1
		for set_corner in [Vector2i(-1, -1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(1, 1)]:
			var set_corner_row = row + set_corner.x
			var set_corner_col = col + set_corner.y
			if set_corner_row < 0 or set_corner_col < 0 or set_corner_row > 2 or set_corner_col > 2:
				continue
			if state.form[set_corner_row][set_corner_col] != null:
				set_corners += 1
		if set_sides == 7 and set_corners == 4:
			guess += 4
		else:
			guess -= 1
	if rule == "double_hook_blank":
		var hookb_before_row = row
		var hookb_before_col = col - 9
		while hookb_before_col < 0:
			hookb_before_row -= 1
			hookb_before_col += 3
		var hookb_after_row = row
		var hookb_after_col = col + 1
		while hookb_after_col > 2:
			hookb_after_row += 1
			hookb_after_col -= 3
		var hookb_before_empty = hookb_before_row >= 0 and state.form[hookb_before_row][hookb_before_col] == null
		var hookb_after_empty = hookb_after_row <= 2 and state.form[hookb_after_row][hookb_after_col] == null
		if hookb_before_empty and hookb_after_empty:
			guess += _stamp_number(state, card_id, row, col)
	if rule == "ignore_isolated":
		var neighbors = 0
		for delta in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
			var next_row = row + delta.x
			var next_col = col + delta.y
			if next_row < 0 or next_col < 0 or next_row > 2 or next_col > 2:
				continue
			if state.form[next_row][next_col] != null:
				neighbors += 1
		guess += neighbors * 3
		if neighbors == 0:
			guess -= 1
	if card_id == "hold" and col == int(Rules.traveler(state)["lane"]) and state.patience <= 2:
		guess += 6
	return guess


static func _is_corner(row: int, col: int) -> bool:
	return (row == 0 or row == 2) and (col == 0 or col == 2)


static func _stamp_number(state, card_id: String, row: int, col: int) -> int:
	match card_id:
		"duty":
			var duty_amount = 4 if row == 2 else 2
			if state.relic_id == Rules.RELIC_IRON_PAD:
				duty_amount += 1
			return duty_amount
		"exemption", "hold", "echo", "reply":
			return 1
		"surcharge":
			var surcharge_amount = 2
			if row > 0 and state.form[row - 1][col] != null:
				surcharge_amount += 3
			return surcharge_amount
		"entry_mark", "ripple":
			return 2
		"visa_dot":
			return 3
		"wax_seal":
			return 6
		"heavy_chop":
			return 6 if row == 2 else 3
		"queue_push":
			return 4 if row == 0 else 2
		"night_fee":
			return 1 + int(state.ink_spent)
		"final_notice":
			var notice = 3
			if row == 2 and state.form[row - 1][col] != null:
				notice += 3
			return notice
		_:
			return 2


static func _placement_opens_gap(state, row: int, col: int) -> bool:
	var first = -1
	var last = -1
	var count = 0
	var index = 0
	for scan_row in 3:
		for scan_col in 3:
			if state.form[scan_row][scan_col] != null or (scan_row == row and scan_col == col):
				if first < 0:
					first = index
				last = index
				count += 1
			index += 1
	if count < 2:
		return false
	return last - first + 1 > count


static func _form_has_number(state, number: int) -> bool:
	for row in 3:
		for col in 3:
			var stamp = state.form[row][col]
			if stamp == null:
				continue
			if _stamp_number(state, String(stamp["card_id"]), row, col) == number:
				return true
	return false
