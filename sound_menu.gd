extends VBoxContainer

func _ready():
	position = Vector2(376, 150)
	size = Vector2(400, 0)

	var file = ConfigFile.new() 
	file.load("user://save.cfg")
	var player = AudioStreamPlayer.new()
	add_child(player)
	var sounds = Array(ResourceLoader.list_directory("res://sounds"))
