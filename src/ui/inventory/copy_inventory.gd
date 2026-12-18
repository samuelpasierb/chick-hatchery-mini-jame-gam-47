extends HBoxContainer

func _ready() -> void:
	
	for i in range(1, SaveManager.unlocked_levels):
		if i > 4: continue
		get_node("Slot" + str(i)).modulate.a = 1

func _on_slot1_click(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and $Slot1.modulate.a == 1 and not $Slot1/Background.material: 
		Signaler.create_copy.emit("INVERT")
		$Slot1/Background.material = load("res://ui/inventory/grayscale.tres")
		$Sound.play(1)
	
func _on_slot2_click(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and $Slot2.modulate.a == 1 and not $Slot2/Background.material: 
		Signaler.create_copy.emit("SHORT")
		$Slot2/Background.material = load("res://ui/inventory/grayscale.tres")
		$Sound.play(1)
	
func _on_slot3_click(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and $Slot3.modulate.a == 1 and not $Slot3/Background.material: 
		Signaler.create_copy.emit("BLIND")
		$Slot3/Background.material = load("res://ui/inventory/grayscale.tres")
		$Sound.play(1)
	
func _on_slot4_click(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and $Slot4.modulate.a == 1 and not $Slot4/Background.material: 
		Signaler.create_copy.emit("FLOAT")
		$Slot4/Background.material = load("res://ui/inventory/grayscale.tres")
		$Sound.play(1)

func _on_disable_click(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed: 
		Signaler.disable_copy.emit()
		change()
		$Sound.play(1)

func change() -> void:
	for child in get_children():
		child.visible = not child.visible
