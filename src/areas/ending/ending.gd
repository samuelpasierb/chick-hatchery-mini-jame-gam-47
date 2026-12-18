extends Node2D

func _ready() -> void:
	$Music.play()
	Signaler.hide_egg.connect(hide_egg)
	
func hide_egg() -> void:
	$Player/Egg.visible = false
	
