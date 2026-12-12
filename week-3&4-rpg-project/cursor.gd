extends CharacterBody2D

@export var cursor_speed : float
var current_node

func _physics_process(delta: float) -> void:
	var finalMovement: Vector2
	finalMovement = Vector2(Input.get_axis("move_left", "move_right") ,Input.get_axis("move_up", "move_down"))
	finalMovement = finalMovement.normalized()
	velocity = finalMovement * cursor_speed
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if current_node:
			print(current_node)
