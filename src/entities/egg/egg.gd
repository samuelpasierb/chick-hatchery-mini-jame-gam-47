extends StaticBody2D

func _ready() -> void:
	Signaler.hatch_egg.connect(hatch)

func _process(delta: float) -> void:
	if move_and_collide(Vector2.ZERO, true) and $Animation.animation not in ["crack", "hatch", "hatch loop"]: 
		$Animation.animation = "crack"
		$Crack.play(1)
		Signaler.egg_cracked.emit()
		
	if $Animation.animation == "hatch_loop" and not $Chirp.playing: $Chirp.play()
	
func hatch() -> void:
	$Animation.animation = "hatch"
	$Crack.play(1)
	$Chirp.play()
	await $Animation.animation_finished
	$Animation.play("hatch_loop")
