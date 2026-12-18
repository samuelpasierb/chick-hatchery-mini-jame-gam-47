extends Node2D

var index: int = 0

var texts: Array[String] = [
	"Thank you, for coming on such short notice.",
	"It is important that we make sure to keep our precious eggs safe in their incubators.",
	"Unfortunately, a problem has come up. One of the eggs did not make it into its incubator.",
	"It is now your job to make sure that it safely gets there before it hatches.",
	"Beware for this is no mere task!",
	"You need to get to the incubator before the time runs out and the chick hatches.",
	"You will have a given amount of time to get through each room in the barn and into the incubator room.",
	"Be careful with the egg!", 
	"If you hit it against something when rushing, it will be fatal to the egg.",
	"Now if you go and good luck. We are counting on you!"
]

func _ready() -> void:
	$Speech/Text.text = "Welcome fellow helper!"

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("talk"): 
		if index == len(texts): 
			$Door.play(0.3)
			await $Door.finished
			SaveManager.unlocked_levels = 1
			SaveManager.save_data()
			SceneManager.load_level("level_01")
		else: next_text()
	
func next_text() -> void:
	$Speech/Text.text = texts[index]
	index += 1
