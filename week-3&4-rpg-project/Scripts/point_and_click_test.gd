extends Node2D

@export var locked_node : Area2D
@export var tracked_nodes : Array[Area2D]
@export var choice_node : Area2D
	
func _ready() -> void:
	$CanvasLayer.dialogue_ended.connect(on_dialogue_ended)

func on_dialogue_ended():
	await get_tree().process_frame
	if not locked_node.unlocked:
		await get_tree().process_frame
		var talked_to_both = true
		for node in tracked_nodes:
			if node.interactions_exhausted == true:
				continue
			else:
				talked_to_both = false
				return
		if talked_to_both:
			locked_node.toggle_node(false)
	else:
		if locked_node.interactions_exhausted:
			Flags.dict.set("talked_to_locked_node", 1)
