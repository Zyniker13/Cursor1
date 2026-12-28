class_name LampSession
extends RefCounted

const Rules = preload("res://rules/rules.gd")

var state: Dictionary = {}
var undo_stack: Array = []


func reset(rows: PackedStringArray, lamps: Array, guards: Array) -> void:
	state = Rules.build(rows, lamps, guards)
	undo_stack.clear()


func act(action: Dictionary, allow_toggle: bool = true) -> Dictionary:
	var out: Dictionary = Rules.apply(state, action, allow_toggle)
	# A refused step can still change the room. Stepping toward a batiste, or
	# leaving an organdy, returns ILLEGAL and a new state. Dropping that state
	# leaves the cloth unchanged, so the rule the room is teaching never happens.
	# A refusal that returns the same state, such as a wall, records nothing.
	if out["result"] == Rules.Result.ILLEGAL and out["state"] == state:
		return out
	undo_stack.append(Rules.clone(state))
	state = out["state"]
	return out


func undo() -> bool:
	if undo_stack.is_empty():
		return false
	state = undo_stack.pop_back()
	return true
