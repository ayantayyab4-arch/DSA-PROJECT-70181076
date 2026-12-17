class_name MapGraph
extends RefCounted

const CELL := 2.4
const FLOOR_H := 3.3

var width: int = 18
var height: int = 18
var floors: int = 2
var adj: Dictionary = {}
var blocked_cells: Dictionary = {}

func _init(w: int = 18, h: int = 18, num_floors: int = 2) -> void:
	width = w
	height = h
	floors = num_floors
	for f in floors:
		for x in w:
			for z in h:
				adj[Vector3i(x, f, z)] = []
	for f in floors:
		for x in w:
			for z in h:
				var c := Vector3i(x, f, z)
				for d in [Vector3i(1, 0, 0), Vector3i(-1, 0, 0), Vector3i(0, 0, 1), Vector3i(0, 0, -1)]:
					var n: Vector3i = c + d
					if adj.has(n):
						adj[c].append(n)

func has_node(c: Vector3i) -> bool:
	return adj.has(c)

func set_cell_blocked(c: Vector3i, blocked: bool) -> void:
	if blocked:
		blocked_cells[c] = true
	else:
		blocked_cells.erase(c)

func is_cell_blocked(c: Vector3i) -> bool:
	return blocked_cells.has(c)

func remove_node(c: Vector3i) -> void:
	if not adj.has(c):
		return
	for n in adj[c]:
		adj[n].erase(c)
	adj.erase(c)
	blocked_cells.erase(c)

func connect_nodes(a: Vector3i, b: Vector3i) -> void:
	if adj.has(a) and adj.has(b):
		if not (b in adj[a]):
			adj[a].append(b)
		if not (a in adj[b]):
			adj[b].append(a)

func disconnect_nodes(a: Vector3i, b: Vector3i) -> void:
	if adj.has(a):
		adj[a].erase(b)
	if adj.has(b):
		adj[b].erase(a)

func neighbors(c: Vector3i) -> Array:
	var raw: Array = adj.get(c, [])
	if blocked_cells.is_empty():
		return raw
	var out: Array = []
	for n: Vector3i in raw:
		if not blocked_cells.has(n):
			out.append(n)
	return out

func distance_field(source: Vector3i) -> Dictionary:
	var dist: Dictionary = {}
	if not adj.has(source):
		return dist
	var frontier: Array = [source]
	dist[source] = 0
	var i := 0
	while i < frontier.size():
		var cur: Vector3i = frontier[i]
		i += 1
		for n: Vector3i in adj[cur]:
			if blocked_cells.has(n) and n != source:
				continue
			if not dist.has(n):
				dist[n] = dist[cur] + 1
				frontier.append(n)
	return dist

func world_to_cell(p: Vector3) -> Vector3i:
	var fl := 1 if p.y >= FLOOR_H * 0.56 else 0
	var gx := clampi(int(floor(p.x / CELL + width / 2.0)), 0, width - 1)
	var gz := clampi(int(floor(p.z / CELL + height / 2.0)), 0, height - 1)
	# Canonical stairwell shaft mapping (x == 8, z == 11..15) so climbing/descending never flips floors mid-ramp
	if gx == 8 and gz >= 12 and gz <= 15:
		if gz == 12 and p.y >= FLOOR_H * 0.35:
			return Vector3i(8, 1, 12)
		if gz >= 13 and p.y >= 0.15:
			return Vector3i(8, 0, gz)
	return Vector3i(gx, fl, gz)

func cell_to_world(c: Vector3i, y_offset: float = 0.0) -> Vector3:
	var base_y := float(c.y) * FLOOR_H + y_offset
	return Vector3((c.x - width / 2.0 + 0.5) * CELL, base_y, (c.z - height / 2.0 + 0.5) * CELL)
