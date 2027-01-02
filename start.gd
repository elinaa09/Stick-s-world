extends Node2D

const WIDTH = 2304
const GROUND = 512
const MAPS = [
	preload("res://map1.jpg"),
	preload("res://map2.jpg"),
	preload("res://map3.jpg"),
	preload("res://map4.jpg"),
	preload("res://map5.jpg"),
	]
	

var next_x = WIDTH

func _process(_delta):
	if $Player.position.x + WIDTH > next_x:
		var c = MAPS.pick_random().instantiate()
		c.position.x = next_x
		add_child(c)
		move_child(c, 0)
		next_x += WIDTH
