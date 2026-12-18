extends Node2D

func _ready() -> void:
	SaveManager.load_data()
	if not Signaler.quitting.is_connected(SaveManager.save_data): Signaler.quitting.connect(SaveManager.save_data)
