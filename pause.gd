extends TextureButton




func _on_pressed() -> void:
	get_tree().paused = true
	$".".hide()
	$"../labels buttons usw/Geschenk bar".hide()
	$"../spieler/Fadenkreuz".hide()
	$"../CanvasLayer2/Pausmenü/resume".show()
	$"../CanvasLayer2/Pausmenü/resume/Label".show()
	$"../CanvasLayer2/Pausmenü/main menu".show()
	$"../CanvasLayer2/Pausmenü/main menu/Label".show()


func _on_resume_pressed() -> void:
	get_tree().paused = false
	$".".show()
	$"../labels buttons usw/Geschenk bar".show()
	$"../spieler/Fadenkreuz".show()
	$"../CanvasLayer2/Pausmenü/resume".hide()
	$"../CanvasLayer2/Pausmenü/resume/Label".hide()
	$"../CanvasLayer2/Pausmenü/main menu".hide()
	$"../CanvasLayer2/Pausmenü/main menu/Label".hide()


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://szenen/hauptmenü.tscn")
