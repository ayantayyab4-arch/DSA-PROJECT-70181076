class_name CircularQueue
extends RefCounted

var _buf: Array = []
var _head: int = 0
var _count: int = 0
var capacity: int = 6

func _init(cap: int = 6) -> void:
	capacity = cap
	_buf.resize(cap)

func enqueue(value) -> void:
	var tail := (_head + _count) % capacity
	if _count == capacity:
		_buf[_head] = value
		_head = (_head + 1) % capacity
	else:
		_buf[tail] = value
		_count += 1

func to_array() -> Array:
	var out: Array = []
	for i in _count:
		out.append(_buf[(_head + i) % capacity])
	return out

func size() -> int:
	return _count
