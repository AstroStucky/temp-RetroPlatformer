extends Area2D


func _on_body_entered(body: Node2D) -> void:
	$Sprite2D.frame = 1
	$DoorSFX.play()
	get_tree().call_group("victory_container", "show")
	get_tree().paused = true
	pass # Replace with function body.
