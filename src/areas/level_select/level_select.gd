extends Node2D

var level_button: Resource

func _ready() -> void:
	
	level_button = load("res://ui/level_button/level_button.tscn")
	
	for index in range(1, 9):
		var node: Control = level_button.instantiate()
		node.unlocked = index <= SaveManager.unlocked_levels
		node.level = index
		$Levels.add_child(node)
