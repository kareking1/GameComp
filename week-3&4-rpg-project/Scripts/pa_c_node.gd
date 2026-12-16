extends Area2D
class_name pac_node
@export var dialogue : Array[String]
@export var unlocked = true
@export var flag : String
@export var flag_dialogue : Array[String]
var interactions_exhausted = false
var dialogue_box

func _ready() -> void:
	dialogue_box = get_node("/root/Node2D/CanvasLayer")
	toggle_node(!unlocked)

func _on_body_entered(body: Node2D) -> void:
	body.current_node = self
	body.modulate = Color.BLACK



func _on_body_exited(body: Node2D) -> void:
	body.current_node = null
	body.modulate = Color.WHITE
	
func toggle_node(disable: bool):
	if disable:
		$CollisionShape2D.disabled = true
		modulate = Color.DARK_GRAY
	else:
		unlocked = true
		$CollisionShape2D.disabled = false
		modulate = Color.WHITE
		
func start_dialogue():
	if Flags.dict.get(flag) == 0 or flag == "":
		dialogue_box.dialogue_started.emit(dialogue)
	elif Flags.dict.get(flag) == 1 and flag != "":
		dialogue_box.dialogue_started.emit(flag_dialogue)
	if not dialogue_box.dialogue_ended.is_connected(on_dialogue_ended):
		dialogue_box.dialogue_ended.connect(on_dialogue_ended)
	
func on_dialogue_ended():
	interactions_exhausted = true
	dialogue_box.dialogue_ended.disconnect(on_dialogue_ended)
