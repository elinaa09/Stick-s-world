extends Node2D

var balls = []
var timer = 2.0
var score = 0
var label

func _ready():
	var layer = CanvasLayer.new()
	add_child(layer)
	label = Label.new()
	label.position = Vector2(940, 10)
	label.add_theme_font_size_override("font_size", 36)
	label.add_theme_color_override("font_color", Color.BLACK)
	label.text = "Score: 0"
	layer.add_child(label)
	
func _physics_process(delta):
	var player = $"../Player"
	var anim = player.get_node("AnimatedSprite2D")
	var attacking = anim.animation in ["punch", "kick"] and anim.is_playing()
	var facing = -1 if anim.flip_h else 1
	
	timer -= delta
	if timer <= 0:
		timer = randf_range(1.2, 3.0)
		balls.append(player.position + Vector2(800, randf_range(-50, 20)))
		
	for i in range(balls.size() - 1, -1, -1):
		balls[i].x -= 220 * delta
		var gap = balls[i] - player.position
		if attacking and gap.length() < 120 and gap.x * facing > -20:
			score += 1
			balls.remove_at(i)
		   
		elif gap.length() < 50:
			score = max(score - 1, 0)
			balls.remove_at(i)
		elif gap.x < -900:
			balls.remove_at(i)
			
	label.text = "Score: %d" % score
	queue_redraw()
	
func _draw():
	var t = Time.get_ticks_msec() / 120.0
	for b in balls:
		var p = b + Vector2(0, sin(t / 2.0 + b.x / 80.0) * 8)
		var pts = PackedVector2Array()
		for k in 8:
			var r = 32.0 if k % 2 == 0 else 10.0
			pts.append(p + Vector2.from_angle(k * TAU / 8 - t) * r)
		draw_colored_polygon(pts, Color.BLACK)
		draw_circle(p, 5, Color.WHITE)
		for line in [[-14, 40, 75], [0, 45, 95], [14, 38, 68]]:
			draw_line(p + Vector2(line[1], line[0]), p + Vector2(line[2], line[0]), Color.BLACK, 2)
