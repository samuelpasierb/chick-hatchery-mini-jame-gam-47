extends Node2D

var run: bool = true

func _process(delta: float) -> void:
	
	if visible and run: $Path/Pos.progress_ratio += delta / 5
		
	if $Path/Pos.progress_ratio >= 0.5 and $Path/Pos.progress_ratio < 0.505:
		run = false
		$Path/Pos/Chick.play("look")
		await $Path/Pos/Chick.animation_finished
		$Path/Pos/Chick.play("default")
		run = true
