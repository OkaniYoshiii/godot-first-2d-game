class_name HUD

extends CanvasLayer

signal start_game

@onready var message: Label = $Message
@onready var message_timer: Timer = $MessageTimer
@onready var start_button: Button = $StartButton
@onready var score_label: Label = $ScoreLabel

func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	message_timer.timeout.connect(_on_message_timer_timeout)


func _on_start_button_pressed():
	start_button.hide()
	start_game.emit()

func _on_message_timer_timeout():
	message.hide()

func show_message(text: String):
	message.text = text
	message.show()
	message_timer.start()

func show_game_over():
	show_message("Game Over")
	await message_timer.timeout

	message.text = "Dodge the Creeps!"
	message.show()

	await get_tree().create_timer(1.0).timeout
	start_button.show()

func update_score(score: int):
	score_label.text = str(score)
