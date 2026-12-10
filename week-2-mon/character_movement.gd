extends Node2D
var move_speed = 0
var current_direction = 0
@export var player_char: CharacterBody2D
var is_moving = false

func _physics_process(delta: float) -> void:
	if current_direction != 0:
		player_char.velocity.x = current_direction * move_speed
		player_char.move_and_slide()

func _input(event: InputEvent) -> void:
	if (Input.is_action_just_pressed("move_left") or Input.is_action_just_pressed("move_right")) and !is_moving:
		#print("move")
		lunge()
	if Input.is_action_just_pressed("attack"):
		var anim_player:AnimationPlayer = player_char.get_node("AnimationPlayer")
		anim_player.play("attack")

func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
	
func lunge():
	var direction = Input.get_axis("move_left","move_right")
	current_direction = direction
	move_speed = 200
	is_moving = true
	await wait(0.2)
	current_direction = 0
	move_speed = 0
	is_moving = false
