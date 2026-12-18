extends Area2D

func _on_player_entered(body: Node2D) -> void:
	Signaler.hide_egg.emit()
	$Animation.play("hatching")
	$Crack.play()

	# Wait until finished
	await $Animation.animation_finished
	
	get_parent().get_node("GameCompleted").visible = true
	get_tree().paused = true
	
	# Loop
	$Chirp.play()
	$Animation.play("hatched")
	$Animation.animation_looped.connect(func(): $Chirp.play())
