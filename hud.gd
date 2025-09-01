extends CanvasLayer

signal start_game

func _ready():
	GlobalData.scoreChange.connect(_on_score_change)
	

func _on_score_change():
	update_score(GlobalData.score)

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
func show_game_over():
	show_message("Game Over")
	await $MessageTimer.timeout

	$Message.text = "Defeat the cult!"
	$Message.show()
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
	
func update_score(score):
	$ScoreLabel.text = str(score)

func _on_start_button_pressed() -> void:
	print("here")
	$StartButton.hide()
	start_game.emit()

func _close_dialog_box() -> void:
	$Message.text = ""
	$NinePatchRect.hide()
	$TextureRect.hide()

func _on_message_timer_timeout() -> void:
	$Message.hide()
