extends Area2D
class_name pac_node
@export var dialogue : Array[String]
@export var unlocked = true
@export var flag : String
@export var flag_dialogue : Array[String]
var interactions_exhausted = false

func _ready() -> void:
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
