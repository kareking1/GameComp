extends CharacterBody2D

@export var cursor_speed : float

func _physics_process(delta: float) -> void:
	var finalMovement: Vector2
	finalMovement = Vector2(Input.get_axis("move_left", "move_right") ,Input.get_axis("move_up", "move_down"))
	finalMovement = finalMovement.normalized()
	velocity = finalMovement * cursor_speed
	print(finalMovement)
	move_and_slide()
