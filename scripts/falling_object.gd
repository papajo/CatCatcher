extends RigidBody2D
## FallingObject - Drops from the shelf when a cat pushes it.
## Good objects (green) give points when caught. Dangerous objects (red) cost lives.

signal missed

enum ObjectType { GOOD, DANGEROUS }

@export var object_type: ObjectType = ObjectType.GOOD

var was_caught := false
var _miss_zone_y: float = 0.0


func _ready() -> void:
	add_to_group("falling_object")
	_update_sprite_region()
	# Miss zone: below basket area
	_miss_zone_y = get_viewport_rect().size.y + 50


func _physics_process(_delta: float) -> void:
	if was_caught:
		return
	# Check if fell off screen (miss)
	if global_position.y > _miss_zone_y:
		_missed()


func caught_by_basket() -> void:
	if was_caught:
		return
	was_caught = true
	set_physics_process(false)
	freeze = true
	linear_velocity = Vector2.ZERO
	# Disable collision and hide during catch effect
	collision_layer = 0
	collision_mask = 0
	
	if object_type == ObjectType.GOOD:
		GameManager.on_catch_success()
		AudioManager.play_catch()
	else:
		GameManager.on_dangerous_catch()
		AudioManager.play_catch()
	
	# Quick scale pop effect
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.3, 1.3), 0.05)
	tween.tween_property(self, "scale", Vector2(0, 0), 0.15)
	tween.tween_callback(queue_free)


func _missed() -> void:
	if was_caught:
		return
	was_caught = true
	set_physics_process(false)
	GameManager.on_miss()
	missed.emit()
	AudioManager.play_miss()
	queue_free()


func setup_type(is_good: bool) -> void:
	object_type = ObjectType.GOOD if is_good else ObjectType.DANGEROUS
	_update_sprite_region()


func _update_sprite_region() -> void:
	var sprite := $Visual as Sprite2D
	if sprite.texture == null:
		return
	var tex_width := sprite.texture.get_width()
	var tex_height := sprite.texture.get_height()
	if tex_width <= 0:
		return
	var half_width := tex_width / 2
	if object_type == ObjectType.GOOD:
		sprite.region_rect = Rect2(0, 0, half_width, tex_height)
	else:
		sprite.region_rect = Rect2(half_width, 0, half_width, tex_height)
