class_name MinHeapPQ
extends RefCounted

var _heap: Array = []

func push(priority: float, value) -> void:
	_heap.append([priority, value])
	_sift_up(_heap.size() - 1)

func pop():
	if _heap.is_empty():
		return null
	var top = _heap[0][1]
	var last = _heap.pop_back()
	if not _heap.is_empty():
		_heap[0] = last
		_sift_down(0)
	return top

func peek_priority() -> float:
	if _heap.is_empty():
		return INF
	return _heap[0][0]

func is_empty() -> bool:
	return _heap.is_empty()

func size() -> int:
	return _heap.size()

func clear() -> void:
	_heap.clear()

func _sift_up(i: int) -> void:
	while i > 0:
		var parent := (i - 1) / 2
		if _heap[parent][0] <= _heap[i][0]:
			break
		var tmp = _heap[parent]
		_heap[parent] = _heap[i]
		_heap[i] = tmp
		i = parent

func _sift_down(i: int) -> void:
	var n := _heap.size()
	while true:
		var l := 2 * i + 1
		var r := 2 * i + 2
		var smallest := i
		if l < n and _heap[l][0] < _heap[smallest][0]:
			smallest = l
		if r < n and _heap[r][0] < _heap[smallest][0]:
			smallest = r
		if smallest == i:
			break
		var tmp = _heap[smallest]
		_heap[smallest] = _heap[i]
		_heap[i] = tmp
		i = smallest
