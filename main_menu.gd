extends Control

var pages = {
	"start": "res://start.tscn",
	"map": "res://map.tscn",
	"char": "res://customize.tscn",
	"sound": "res://sound.tscn",
}

func _ready():
	for button in get_children():
		if button is Button:
			button.mouse_entered.connect(grow.bind(button, 1.12))
			button.mouse_exited.connect(grow.bind(button, 1.0))
			button.pressed.connect(open_page.bind(button))

func grow(button, amount):
	button.pivot_offset = button.size / 2
	var tween = button.create_tween()
	tween.tween_property(button, "scale", Vector2(amount, amount), 0.12)

func open_page(button):
	for key in pages:
		if str(button.name).to_lower().begins_with(key):
			if ResourceLoader.exists(pages[key]):
				get_tree().change_scene_to_file(pages[key])
			else:
				print("Make this page first: ", pages[key])
