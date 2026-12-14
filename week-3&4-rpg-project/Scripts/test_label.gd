extends Label

func _process(delta: float) -> void:
	text = "Locked node flag: " + str(Flags.dict.get("talked_to_locked_node"))
