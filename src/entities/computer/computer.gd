extends StaticBody2D

@export var copy: String

func _process(delta: float) -> void:
	if move_and_collide(Vector2.ZERO, true): 
		Signaler.get_copy.emit(copy)
		get_parent().get_node("Hint4").visible = true
		get_parent().get_node("Hint5").visible = true
