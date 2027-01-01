extends Area2D

var near = false

func _ready():
	body_entered.connect(func(body): set_near(body, true))
	body_exited.connect(func(body): set_near(body, false))
	
func set_near(body, on):
	if body.name == "Player":
		near = on
		get_tree().call_group("controls", "show_pickup", on)

func _process(_delta):
	if near and Input.is_action_just_pressed("pickup"):
		get_tree().call_group("controls", "show_pickup", false)
		queue_free()
