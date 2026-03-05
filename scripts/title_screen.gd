extends Control

@onready var start_button: Button = $VBox/StartButton
@onready var instructions_button: Button = $VBox/InstructionsButton


func _ready() -> void:
	AudioManager.play_bgm()
	start_button.pressed.connect(_on_start_pressed)
	instructions_button.pressed.connect(_on_instructions_pressed)


func _on_start_pressed() -> void:
	GameManager.go_to_gameplay()


func _on_instructions_pressed() -> void:
	GameManager.go_to_instructions()
