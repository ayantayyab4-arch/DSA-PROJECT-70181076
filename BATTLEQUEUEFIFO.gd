class_name BattleQueueFIFO
extends RefCounted

var queue: Array = []

func enqueue(combatant: Dictionary) -> void:
	queue.append(combatant)

func dequeue() -> Dictionary:
	if not queue.is_empty():
		return queue.pop_front()
	return {}

func peek() -> Dictionary:
	if not queue.is_empty():
		return queue[0]
	return {}

func is_empty() -> bool:
	return queue.is_empty()

func size() -> int:
	return queue.size()

func clear() -> void:
	queue.clear()
