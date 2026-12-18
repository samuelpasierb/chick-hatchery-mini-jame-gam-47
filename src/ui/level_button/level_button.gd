extends Control

var level: int
var unlocked: bool = false

func _ready() -> void:
	$Button/Text.text = "0" + str(level)
	$Button.disabled = not unlocked

func _on_button_pressed() -> void:
	$Click.play(0.2)
	await get_tree().create_timer(0.2).timeout
	SceneManager.load_level("level_0" + str(level))
