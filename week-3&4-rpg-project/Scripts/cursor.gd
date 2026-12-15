extends CharacterBody2D

@export var cursor_speed : float
var current_node
var dialogue_box
var can_interact = true

func _ready() -> void:
	dialogue_box = get_node("/root/Node2D/CanvasLayer")
	dialogue_box.dialogue_ended.connect(on_dialogue_ended)
	#print(dialogue_box)
	#print("Flag ", Flags.dict.get("talked_to_both"))

func _physics_process(delta: float) -> void:
	var finalMovement: Vector2
	finalMovement = Vector2(Input.get_axis("move_left", "move_right") ,Input.get_axis("move_up", "move_down"))
	finalMovement = finalMovement.normalized()
	velocity = finalMovement * cursor_speed
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and can_interact:
		if current_node:
			#print(current_node.dialogue)
			if Flags.dict.get(current_node.flag) == false or current_node.flag == "":
				dialogue_box.dialogue_started.emit(current_node.dialogue)
			elif Flags.dict.get(current_node.flag) and current_node.flag != "":
				dialogue_box.dialogue_started.emit(current_node.flag_dialogue)
			can_interact = false
			set_physics_process(false)
			
func on_dialogue_ended():
	if not current_node is pac_node_choice:
		current_node.interactions_exhausted = true
		set_physics_process(true)
		await get_tree().process_frame
		can_interact = true
	elif current_node is pac_node_choice:
		print("Hello")
		dialogue_box.add_buttons(current_node.choices, current_node.flag)
