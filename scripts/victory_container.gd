extends CenterContainer


func _ready() -> void:
	hide()

func _on_play_again_button_pressed() -> void:
	get_tree().reload_current_scene()
	pass # Replace with function body.
