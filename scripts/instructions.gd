extends Control

func _ready() -> void:
	%BackButton.pressed.connect(_on_back_pressed)


func _on_back_pressed() -> void:
	GameManager.go_to_title()
