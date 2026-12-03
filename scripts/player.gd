extends CharacterBody2D


const SPEED = 60.0


@onready var animation = $AnimatedSprite2D


func animation_player():
	if velocity.x == SPEED:
		animation.play("walk")
		animation.flip_h = false
	if velocity.x == -SPEED:
		animation.play("walk")
		animation.flip_h = true
	if velocity.y == SPEED:
		animation.play("walk")
	if velocity.y == -SPEED:
		animation.play("walk")
	if velocity.x == 0 and velocity.y == 0:
		animation.play("stand")


func _physics_process(delta: float) -> void:
	
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	
	if direction_x:
		velocity.x = direction_x * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if direction_y:
		velocity.y = direction_y * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)
		
		
	animation_player()

	move_and_slide()
