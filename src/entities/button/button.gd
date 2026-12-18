extends StaticBody2D

@export var colour: String

func _ready() -> void:
	match colour:
		"RED": $Image.material = load("res://entities/button/materials/red.tres")
		"GREEN": $Image.material = load("res://entities/button/materials/green.tres")
		"BLUE": $Image.material = load("res://entities/button/materials/blue.tres")
		_: pass

func _process(delta: float) -> void:
	
	if move_and_collide(Vector2.ZERO, true): 
		$Image.texture = load("res://entities/button/button_pressed.png")
		Signaler.open_gate.emit(colour)
		
	else: 
		$Image.texture = load("res://entities/button/button.png")
		Signaler.close_gate.emit(colour)
