extends CharacterBody2D

var hearts = 4
var safe = 0.0
var start
var label

func _ready():
	motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED
	up_direction = Vector2.UP
	start = position
	
	var layer = CanvasLayer.new()
	add_child(layer)
	label = Label.new()
	label.position = Vector2(20, 10)
	label.add_theme_font_size_override("font_size", 48)
	label.add_theme_color_override("font_color", Color.RED)
	label.text = "♥".repeat(hearts)
	layer.add_child(label)
	
func hurt(cause = "Spikes"):
	if safe > 0 or hearts <= 0:
		return
	hearts -= 1
	label.text = "♥".repeat(hearts)
	safe = 1.5
	velocity.y = -500
	if hearts == 0:
		die(cause)
		
func die(cause):
	var floaters = get_node_or_null("../Floaters")
	var score = floaters.score if floaters else 0

	var file = ConfigFile.new()
	file.load("user://save.cfg")
	var best = max(score, file.get_value("game", "best", 0))
	file.set_value("game", "best", best)
	file.save("user://save.cfg")
   
	$"../DeathScreen/Score".text = "Score: %d" % score
	$"../DeathScreen/Best".text = "High score: %d" % best
	$"../DeathScreen/Cause".text =  "Cause of Death: " + cause
	$"../DeathScreen".show()
	if not $"../DeathScreen/Again".pressed.is_connected(restart):
		$"../DeathScreen/Again".pressed.connect(restart)
	get_tree().paused = true
	
func restart():
	get_tree().paused = false
	get_tree().reload_current_scene()
	

func _physics_process(delta):
	safe = max(safe - delta, 0.0)
	modulate.a = 0.4 if safe > 0 else 1.0
	
	velocity.y += 1500 * delta
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * 350
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -700
		$jump_sound.play()      # sound
	move_and_slide()
	
	if Input.is_action_just_pressed("jump"):
		print("W pressed, floor=", is_on_floor())
	if Engine.get_physics_frames() % 60 == 0:
		print("floor=", is_on_floor(), " anim=", $AnimatedSprite2D.animation)
	
		
	var anim = $AnimatedSprite2D
	if direction != 0:
		anim.flip_h = direction < 0
		
	var busy = anim.animation in ["punch", "kick"] and anim.is_playing()
	if not busy:
		if Input.is_action_just_pressed("punch"):
			anim.play("punch")
			$punch_sound.play()
		elif Input.is_action_just_pressed("kick"):
			anim.play("kick")
			$kick_sound.play()
		elif not is_on_floor():
			anim.play("jump")
		
		elif direction != 0:
			anim.play("run")

		else:
			anim.play("idle")
			
			
	if direction != 0 and is_on_floor():
		if not $run_sound.playing:
			$run_sound.play()
	else:
		$run_sound.stop()

	if position.y > 900:
		position = start
		velocity = Vector2.ZERO
		safe = 0.0
		hurt("Fell into a gap")
