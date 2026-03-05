extends Control

@onready var score_label: Label = $VBox/ScoreLabel
@onready var restart_button: Button = $VBox/RestartButton


func _ready() -> void:
	AudioManager.play_game_over()
	score_label.text = "Final Score: %d" % GameManager.score
	restart_button.pressed.connect(_on_restart_pressed)


func _on_restart_pressed() -> void:
	GameManager.go_to_gameplay()
