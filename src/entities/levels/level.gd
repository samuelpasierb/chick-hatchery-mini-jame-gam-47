class_name Level
extends Resource

@export var number: int
@export var name: String
@export var time: int
@export var scene: Resource

func _init() -> void:
	number = 0
	name = ""
	time = 0
	scene = null
