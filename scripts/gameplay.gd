extends Node2D
## Gameplay - Main game scene. Manages cat spawning, object spawning, and game over.

const CAT_SPAWN_INTERVAL := 2.5
const MIN_CAT_DELAY := 1.5
const DANGEROUS_CHANCE := 0.25  # 25% chance of dangerous object

const SHELF_LEFT := 100.0
const SHELF_RIGHT := 620.0
const SHELF_Y := 120.0
const BASKET_Y := 1200.0

@onready var game_world: Node2D = $GameWorld
@onready var cats_container: Node2D = $GameWorld/Cats
@onready var falling_objects_container: Node2D = $GameWorld/FallingObjects
@onready var basket: Area2D = $GameWorld/Basket
@onready var score_label: Label = $HUD/Margin/HBox/ScoreLabel
@onready var lives_label: Label = $HUD/Margin/HBox/LivesLabel

var _cat_scene: PackedScene
var _falling_object_scene: PackedScene
var _spawn_timer: float = 0.0


func _ready() -> void:
	AudioManager.stop_bgm()
	_cat_scene = preload("res://scenes/cat.tscn")
	_falling_object_scene = preload("res://scenes/falling_object.tscn")

	GameManager.score_changed.connect(_on_score_changed)
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.game_over.connect(_on_game_over)

	_update_hud()
	_spawn_timer = CAT_SPAWN_INTERVAL  # First cat after initial delay
	# Apply basket color from GameManager customization
	basket.set_color(GameManager.basket_color)


func _process(delta: float) -> void:
	if GameManager.is_game_over:
		return

	_spawn_timer -= delta
	if _spawn_timer <= 0.0:
		_spawn_cat()
		_spawn_timer = CAT_SPAWN_INTERVAL + randf_range(-0.5, 0.5)
		_spawn_timer = maxf(_spawn_timer, MIN_CAT_DELAY)


func _spawn_cat() -> void:
	var cat := _cat_scene.instantiate() as Node2D
	cats_container.add_child(cat)

	# Spawn at random position along top
	var spawn_x := randf_range(80.0, 640.0)
	var push_x := randf_range(SHELF_LEFT, SHELF_RIGHT)

	cat.position = Vector2(spawn_x, 80.0)
	cat.start_walk(push_x)
	cat.pushed_object.connect(_on_cat_pushed_object)


func _on_cat_pushed_object(position_x: float) -> void:
	_spawn_falling_object(position_x)


func _spawn_falling_object(x: float) -> void:
	var obj := _falling_object_scene.instantiate() as RigidBody2D
	falling_objects_container.add_child(obj)

	var is_good := randf() > DANGEROUS_CHANCE
	obj.setup_type(is_good)
	obj.position = Vector2(x, SHELF_Y + 30)
	obj.linear_velocity = Vector2(randf_range(-20, 20), 0)


func _on_score_changed(new_score: int) -> void:
	score_label.text = "Score: %d" % new_score


func _on_lives_changed(new_lives: int) -> void:
	lives_label.text = "Lives: %d" % new_lives


func _on_game_over() -> void:
	# Brief delay then transition
	await get_tree().create_timer(0.5).timeout
	GameManager.go_to_game_over()


func _update_hud() -> void:
	score_label.text = "Score: %d" % GameManager.score
	lives_label.text = "Lives: %d" % GameManager.lives
