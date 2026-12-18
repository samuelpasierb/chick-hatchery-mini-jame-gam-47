extends Node

const PATH: String = "user://egg_jame_gam.save"
 
var unlocked_levels: int = 0

func save_data() -> void:
	var file = FileAccess.open(PATH, FileAccess.WRITE)
	file.store_8(unlocked_levels)
	
func load_data() -> void:
	if FileAccess.file_exists(PATH):
		var file = FileAccess.open(PATH, FileAccess.READ)
		unlocked_levels = file.get_8()
