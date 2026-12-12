extends Area2D

@export var dialogue : Array[String]


func _on_body_entered(body: Node2D) -> void:
	body.current_node = self




func _on_body_exited(body: Node2D) -> void:
	body.current_node = null
