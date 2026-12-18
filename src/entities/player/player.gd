class_name Player
extends CharacterBody2D

const WALK_SPEED: int = 300
const GRAVITY: int = 1000
const JUMP_FORCE: int = 500
# const FLOAT_POWER: int = 350

var disabled: bool = false

func _process(delta: float) -> void:
	
	# Fell out of the map -> egg cracked
	for i in range(get_slide_collision_count()):
		if get_slide_collision(i).get_collider().name == "Death": Signaler.egg_cracked.emit()
	
	velocity.x = 0
	if not disabled and not is_on_floor(): velocity.y += delta * GRAVITY
	
	# Left or right
	if Input.is_action_pressed("right") and not disabled: velocity.x = WALK_SPEED
	if Input.is_action_pressed("left") and not disabled: velocity.x = -WALK_SPEED
	
	# Jump
	if Input.is_action_pressed("jump") and is_on_floor() and not disabled: velocity.y = -JUMP_FORCE
	# elif Input.is_action_pressed("jump") and velocity.y > 0: velocity.y -= delta * FLOAT_POWER
	
	if velocity.x != 0:
		$Egg/Animation.animation = "walking"
		$Animation.animation = "walking" 
		if not $Creak.playing and randi() % 100 >= 90 and is_on_floor(): $Creak.play()
		if velocity.x > 0: $Animation.flip_h = false
		else: $Animation.flip_h = true
		$Egg/Animation.play()
		$Animation.play()
	elif velocity.x == 0 and is_on_floor(): 
		$Egg/Animation.animation = "idle"
		$Animation.animation = "idle"
	
	move_and_slide()
