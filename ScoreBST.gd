class_name ScoreBST
extends RefCounted

class BSTNode:
	var score: int
	var name: String
	var grade: String
	var left: BSTNode = null
	var right: BSTNode = null
	func _init(n: String, s: int, g: String = "B") -> void:
		name = n
		score = s
		grade = g

var root: BSTNode = null
var count: int = 0

func insert(player_name: String, score: int, grade: String = "B") -> void:
	count += 1
	if root == null:
		root = BSTNode.new(player_name, score, grade)
		return
	var cur := root
	while true:
		if score < cur.score:
			if cur.left == null:
				cur.left = BSTNode.new(player_name, score, grade)
				return
			cur = cur.left
		else:
			if cur.right == null:
				cur.right = BSTNode.new(player_name, score, grade)
				return
			cur = cur.right

func top(limit: int = 5) -> Array:
	var out: Array = []
	_reverse_inorder(root, out, limit)
	return out

func _reverse_inorder(node: BSTNode, out: Array, limit: int) -> void:
	if node == null or out.size() >= limit:
		return
	_reverse_inorder(node.right, out, limit)
	if out.size() < limit:
		out.append({"name": node.name, "score": node.score, "grade": node.grade})
	_reverse_inorder(node.left, out, limit)
