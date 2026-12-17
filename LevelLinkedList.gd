class_name LevelLinkedList
extends RefCounted

class LLNode:
	var data: Dictionary
	var next: LLNode = null
	var prev: LLNode = null
	func _init(d: Dictionary) -> void:
		data = d

var head: LLNode = null
var tail: LLNode = null
var count: int = 0

func append(data: Dictionary) -> void:
	var n := LLNode.new(data)
	if head == null:
		head = n
		tail = n
	else:
		tail.next = n
		n.prev = tail
		tail = n
	count += 1

func get_at(index: int) -> LLNode:
	var cur := head
	var i := 0
	while cur != null and i < index:
		cur = cur.next
		i += 1
	return cur

func clear() -> void:
	head = null
	tail = null
	count = 0

func to_array() -> Array:
	var out: Array = []
	var cur := head
	while cur != null:
		out.append(cur.data)
		cur = cur.next
	return out
