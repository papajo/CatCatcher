extends Node2D
## Cat - Spawns at top, walks to a position, then "pushes" an object off the shelf.
## Emits pushed_object when it's time to spawn a falling object.

signal pushed_object(position_x: float)

const WALK_SPEED := 150.0
const PUSH_DELAY := 0.5

var target_x: float = 0.0
var _is_pushing := false


func _ready() -> void:
	# Face direction of movement
	if target_x < position.x:
		scale.x = -1


func start_walk(to_x: float) -> void:
	target_x = to_x


func _process(delta: float) -> void:
	if _is_pushing:
		return
	if abs(position.x - target_x) < 5.0:
		_perform_push()
		return
	var dir := signf(target_x - position.x)
	position.x += dir * WALK_SPEED * delta


func _perform_push() -> void:
	_is_pushing = true
	# Brief "push" animation - scale bounce
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.1)
	tween.tween_callback(_on_push_complete)


func _on_push_complete() -> void:
	pushed_object.emit(position.x)
	AudioManager.play_push()
	# Cat walks off screen or disappears
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
