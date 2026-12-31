extends CanvasLayer

var pickup

func _ready():
	add_to_group("controls")
	make("W", 100, 480, "jump", [KEY_W, KEY_SPACE])
	make("A", 20, 560, "move_left", [KEY_A])
	make("S", 100, 560, "down", [KEY_S])
	make("D", 180, 560, "move_right", [KEY_D])
	make("Punch", 920, 560, "punch", [KEY_J])
	make("Kick", 1030, 560, "kick", [KEY_K])
	make("Use", 1030, 480, "use", [KEY_E])
	pickup = make("Pick up", 920, 480, "pickup", [KEY_F])
	pickup.hide()

func make(text, x, y, action, keys):
	if not InputMap.has_action(action):
		InputMap.add_action(action)
		for k in keys:
			var e = InputEventKey.new()
			e.physical_keycode = k
			InputMap.action_add_event(action, e)
	var b = Button.new()
	b.text = text
	b.position = Vector2(x, y)
	b.size = Vector2(70, 70) if x < 500 else Vector2(100, 70)
	b.focus_mode = Control.FOCUS_NONE
	b.button_down.connect(func(): Input.action_press(action))
	b.button_up.connect(func(): Input.action_release(action))
	add_child(b)
	return b

func show_pickup(on):
	pickup.visible = on
