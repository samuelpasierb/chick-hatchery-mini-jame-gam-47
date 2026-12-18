extends Node

func change_to(scene_name: String) -> void:
	get_tree().paused = false
	call_deferred("_change_to", scene_name)

func load_level(level: String) -> void:
	if level == "level_00":
		change_to("intro")
	else:
		change_to("level")
		await Signaler.load_level
		get_tree().current_scene.level = load("res://entities/levels/" + level + "/" + level + ".tres")

func _change_to(scene_name: String) -> void:
	get_tree().change_scene_to_file("res://areas/" + scene_name + "/" + scene_name + ".tscn")
