extends Control		

@export var text: String

func _ready() -> void:
	$Button/Text.text = text

func _on_button_pressed() -> void:
	$Click.play(0.2)
	await get_tree().create_timer(0.2).timeout
	
	if text == "QUIT THE GAME": 
		Signaler.quitting.emit()
		get_tree().quit()
	
	if text == "START": SceneManager.load_level("level_0" + str(SaveManager.unlocked_levels))
	
	if text == "RESUME": Signaler.resume_game.emit()
	
	if text == "TRY AGAIN": SceneManager.load_level("level_0" + str(get_tree().current_scene.level.number))
	
	if text == "MAIN MENU": SceneManager.change_to("main_menu")
	
	if text == "LEVEL SELECT": SceneManager.change_to("level_select")	
