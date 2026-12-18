extends Node2D

@export var level: Level

var current_copy

func _ready() -> void:
	Signaler.load_level.emit()
	
	Signaler.finish_level.connect(finish_level)
	
	Signaler.create_copy.connect(create_copy)
	Signaler.disable_copy.connect(disable_copy)
	
	Signaler.open_gate.connect(open_gate)
	Signaler.close_gate.connect(close_gate)
	
	Signaler.egg_cracked.connect(func(): $Timer.timeout.emit())
	
	Signaler.get_copy.connect(get_copy)
	
	$LevelTitle.text = level.name
	$EggTimer/TimeLeft.text = str(level.time)
	
	$Sound.play()

func _process(delta: float) -> void:

	$EggTimer/TimeLeft.text = str(int($Timer.time_left))

	if Input.is_action_just_pressed("restart"): SceneManager.load_level("level_0" + str(level.number))
	
	if $LevelTitle.modulate.a > 0: $LevelTitle.modulate.a -= delta / 2.5
	
	if $Timer.time_left <= 10: 
		$EggTimer/TimeLeft.add_theme_color_override("font_color", Color.RED)
		if not $EggTimer/Ticking.playing: $EggTimer/Ticking.play()

func _on_ready() -> void:
	
	# Add the level layout
	$LevelHolder.add_child(level.scene.instantiate())
	
	# Set the position of the player
	$LevelHolder/Player.position = $LevelHolder.get_child(-1).get_node("StartPosition").position
	
	# Set timer
	$Timer.start(level.time)

func _on_time_run_out() -> void:
	$LevelHolder/Player/Animation.animation = "idle"
	if $Timer.time_left < 1: Signaler.hatch_egg.emit()
	get_tree().paused = true
	$GameOverMenu.visible = true

func disable_copy() -> void:
	current_copy.disabled = true
	if current_copy.has_node("Light"): current_copy.get_node("Light").visible = false
	$LevelHolder/Player.disabled = false
	$LevelHolder/Blindness.visible = false
	if $LevelHolder.get_node("Level0" + str(level.number)).has_node("Invisible"):
		$LevelHolder.get_node("Level0" + str(level.number)).get_node("Invisible").modulate.a = 0.5
		$LevelHolder.get_node("Level0" + str(level.number)).get_node("Invisible").collision_enabled = true

## Unlock copy
func get_copy(copy_type: String) -> void:
	$CopyInventory.get_node({
		"INVERT": "Slot1", "SHORT": "Slot2", "BLIND": "Slot3", "FLOAT": "Slot4"
	}[copy_type]).modulate.a = 1

## Create copy of a player
func create_copy(copy_type: String) -> void:
	 
	# Disable original player
	$LevelHolder/Player.disabled = true
	$CopyInventory.change()
	
	# Create correct copy
	match copy_type:
		"INVERT": invert_copy()
		"SHORT": short_copy()
		"BLIND": blind_copy()
		"FLOAT": float_copy()
		_: return
		
## Create invert copy
func invert_copy() -> void:
	var player_copy = load("res://entities/invert_player/invert_player.tscn").instantiate()
	player_copy.position = $LevelHolder/Player.position
	player_copy.scale = Vector2(1.5, 1.5)
	player_copy.rotation_degrees = 180
	current_copy = player_copy
	$LevelHolder.add_child(player_copy)

## Create short copy
func short_copy() -> void:
	var player_copy = load("res://entities/short_player/short_player.tscn").instantiate()
	player_copy.position = $LevelHolder/Player.position
	player_copy.scale = Vector2(0.95, 0.95)
	current_copy = player_copy
	$LevelHolder.add_child(player_copy)

## Create blind copy
func blind_copy() -> void:
	var player_copy = load("res://entities/blind_player/blind_player.tscn").instantiate()
	$LevelHolder/Blindness.visible = true
	if $LevelHolder.get_node("Level0" + str(level.number)).has_node("Invisible"):
		$LevelHolder.get_node("Level0" + str(level.number)).get_node("Invisible").modulate.a = 0.5
		$LevelHolder.get_node("Level0" + str(level.number)).get_node("Invisible").collision_enabled = false
	player_copy.position = $LevelHolder/Player.position
	player_copy.scale = Vector2(1.5, 1.5)
	current_copy = player_copy
	$LevelHolder.add_child(player_copy)

## Create floating copy
func float_copy() -> void:
	var player_copy = load("res://entities/floating_player/floating_player.tscn").instantiate()
	player_copy.position = $LevelHolder/Player.position
	player_copy.scale = Vector2(1.5, 1.5)
	current_copy = player_copy
	$LevelHolder.add_child(player_copy)

## Opens gate
func open_gate(colour: String) -> void:
	if $LevelHolder.get_node("Level0" + str(level.number)).has_node(colour.capitalize()): 
		$LevelHolder.get_node("Level0" + str(level.number)).get_node(colour.capitalize()).collision_enabled = false
		$LevelHolder.get_node("Level0" + str(level.number)).get_node(colour.capitalize()).modulate.a = 0.2
	
## Closes gate
func close_gate(colour: String) -> void:
	if $LevelHolder.get_node("Level0" + str(level.number)).has_node(colour.capitalize()): 
		$LevelHolder.get_node("Level0" + str(level.number)).get_node(colour.capitalize()).collision_enabled = true
		$LevelHolder.get_node("Level0" + str(level.number)).get_node(colour.capitalize()).modulate.a = 1

func finish_level() -> void:
	SaveManager.unlocked_levels = min(max(level.number + 1, SaveManager.unlocked_levels), 8)
	SaveManager.save_data()
	if level.number == 8: SceneManager.change_to("ending")
	else: SceneManager.load_level("level_0" + str(level.number + 1))
