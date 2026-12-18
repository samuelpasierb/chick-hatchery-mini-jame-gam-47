extends Area2D


func _on_player_entered(body: Node2D) -> void:
	if body is Player: Signaler.finish_level.emit()
