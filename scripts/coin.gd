extends Area2D


func _on_body_entered(body: Node2D) -> void:
	get_tree().call_group("coins_label", "add_coin", 1)
	hide()
	$CollisionShape2D.call_deferred("queue_free")
	$CoinSFX.play()
	pass # Replace with function body.


func _on_coin_sfx_finished() -> void:
	queue_free()
	pass # Replace with function body.
