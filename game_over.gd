extends Node2D
func _ready():
	$TextureButton.pressed.connect(start)
func start():
	get_tree().change_scene_to_file("res://szenen/hauptmenü.tscn")
