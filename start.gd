extends Node2D

const CHUNK = preload("res://start_chunk.tscn")
const WIDTH = 11520
var next_x = WIDTH

func _process(_delta):
	if $Player.position.x + WIDTH > next_x:
		var c = CHUNK.instantiate()
		c.position.x = next_x
		add_child(c)
		move_child(c, 0)
		next_x += WIDTH
