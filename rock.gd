extends Control

var food: int = 100
var clean: int = 100
var happiness: int = 100

const MAX_STAT = 100

func _ready():
	load_game()
	
	$Timer.wait_time = 5.0
	$Timer.start()
	
	update_ui()

func _on_timer_timeout():
	food = max(food - 1, 0)
	clean = max(clean - 1, 0)
	happiness = max(happiness - 1, 0)
	
	update_ui()

func get_mood() -> String:
	if happiness > 70:
		return "Content Rock"
	elif happiness > 40:
		return "Bored Rock"
	else:
		return "Angry Rock"

func update_ui():
	$VBoxContainer/MoodLabel.text = get_mood()
	
	$VBoxContainer/FoodRow/FoodBar
	
	if happiness < 40:
		$VBoxContainer/Rock.modulate = Color(1, 0.7, 0.7)
	else:
		$VBoxContainer/Rock.modulate = Color.WHITE

func _on_feed_pressed():
	food = min(food + 3, MAX_STAT)
	happiness = min(happiness + 5, MAX_STAT)
	update_ui()


func _on_clean_pressed() -> void:
	clean = min(clean + 5, MAX_STAT)
	happiness = min(happiness + 10, MAX_STAT)
	update_ui()


func _on_rock_gui_input(event):
	if (event is InputEventMouseButton and event.pressed) \
	or (event is InputEventScreenTouch and event.pressed):
		happiness = min(happiness + 2, MAX_STAT)
		update_ui()

const SAVE_PATH := "user://petrock.save"

func save_game():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_var({
		"food": food,
		"clean": clean,
		"happiness": happiness
	})

func load_game():
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		var data = file.get_var()
		food = data.food
		clean = data.clean
		happiness = data.happiness

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game()
