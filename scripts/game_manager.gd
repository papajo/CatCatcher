extends Node
## GameManager - Autoload singleton for game state and scene transitions
## Manages score, lives, and navigation between title, instructions, gameplay, and game over

signal score_changed(new_score: int)
signal lives_changed(new_lives: int)
signal game_over

const MAX_LIVES := 3
const POINTS_PER_CATCH := 10
const POINTS_LOST_PER_MISS := 5
const DANGEROUS_OBJECT_PENALTY := 20

var score: int = 0
var lives: int = MAX_LIVES
var is_game_over: bool = false

# Basket customization (can be expanded)
var basket_color: Color = Color("#E67E22")
var basket_style: int = 0


func _ready() -> void:
	reset_game()


func reset_game() -> void:
	score = 0
	lives = MAX_LIVES
	is_game_over = false
	score_changed.emit(score)
	lives_changed.emit(lives)


func add_score(points: int) -> void:
	score += points
	if score < 0:
		score = 0
	score_changed.emit(score)


func on_catch_success() -> void:
	add_score(POINTS_PER_CATCH)


func on_miss() -> void:
	add_score(-POINTS_LOST_PER_MISS)
	lose_life()


func on_dangerous_catch() -> void:
	add_score(-DANGEROUS_OBJECT_PENALTY)
	lose_life()


func lose_life() -> void:
	lives -= 1
	lives_changed.emit(lives)
	if lives <= 0:
		lives = 0
		is_game_over = true
		game_over.emit()


func go_to_title() -> void:
	get_tree().change_scene_to_file("res://scenes/title_screen.tscn")


func go_to_instructions() -> void:
	get_tree().change_scene_to_file("res://scenes/instructions.tscn")


func go_to_gameplay() -> void:
	reset_game()
	get_tree().change_scene_to_file("res://scenes/gameplay.tscn")


func go_to_game_over() -> void:
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
