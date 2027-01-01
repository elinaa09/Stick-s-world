extends Node2D

const CHUNKS = [
	preload("res://chunk.tscn"),
	preload("res://chunk2.tscn"),
	preload("res://chunk3.tscn"),
]
const WIDTH = 4610
var next_x = WIDTH

func _process(_delta):
	if $Player.position.x + WIDTH > next_x:
		var c = CHUNKS.pick_random().instantiate()
		c.position.x = next_x
		add_child(c)
		move_child(c, 0)
		next_x += WIDTH
