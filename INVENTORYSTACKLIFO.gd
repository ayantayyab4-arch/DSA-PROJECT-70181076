class_name InventoryStackLIFO
extends RefCounted

var stack: Array = []
var max_capacity: int = 10

func push(item: Dictionary) -> bool:
	if stack.size() < max_capacity:
		stack.append(item)
		return true
	return false

func pop() -> Dictionary:
	if not stack.is_empty():
		return stack.pop_back()
	return {}

func peek() -> Dictionary:
	if not stack.is_empty():
		return stack[stack.size() - 1]
	return {}

func is_empty() -> bool:
	return stack.is_empty()

func is_full() -> bool:
	return stack.size() >= max_capacity

func size() -> int:
	return stack.size()

func clear() -> void:
	stack.clear()

func top_first() -> Array:
	var result: Array = stack.duplicate()
	result.reverse()
	return result
