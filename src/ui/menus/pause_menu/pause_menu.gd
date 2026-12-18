extends Node2D

func _ready() -> void:
	
	Signaler.resume_game.connect(resume_game)

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("pause") and not get_parent().get_node("GameOverMenu").visible: 
		visible = not visible
		get_tree().paused = not get_tree().paused

func resume_game() -> void:
	visible = false
	get_tree().paused = false
