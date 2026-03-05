extends Area2D
## Basket - Player-controlled catcher at the bottom of the screen.
## Use A/Left or D/Right to move. Catches falling objects.

const SPEED := 400.0
const MARGIN := 60.0

var screen_width: float = 720.0


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	# Get viewport width
	var viewport = get_viewport_rect()
	screen_width = viewport.size.x


func _physics_process(delta: float) -> void:
	var direction := 0.0
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("ui_left"):
		direction -= 1.0
	if Input.is_action_pressed("move_right") or Input.is_action_pressed("ui_right"):
		direction += 1.0

	if direction != 0.0:
		position.x += direction * SPEED * delta
		position.x = clampf(position.x, MARGIN, screen_width - MARGIN)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("falling_object"):
		body.caught_by_basket()


func set_color(c: Color) -> void:
	$Visual.modulate = c
