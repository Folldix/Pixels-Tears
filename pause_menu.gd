extends CanvasLayer

func _on_tomenu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")  # змінити на свою сцену
