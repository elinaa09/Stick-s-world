extends CharacterBody2D

func _physics_process(delta):
	velocity.y += 1500 * delta
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * 350
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -700
		move_and_slide()
		
	var anim = $AnimatedSprite2D
	if direction != 0:
		anim.flip_h = direction < 0
	var busy = anim.animation in ["punch", "kick"] and anim.is_playing()
	if not busy:
		if Input.is_action_just_pressed("punch"):
			anim.play("punch")
		elif Input.is_action_just_pressed("kick"):
			anim.play("kick")
		elif not is_on_floor():
			anim.play("jump")
		elif direction != 0:
			anim.play("run")
		else:
			anim.play("idle")
			
	if position.y > 900:
		get_tree().reload_current_scene()
