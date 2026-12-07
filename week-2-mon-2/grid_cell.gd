extends Button

enum cell_state {UNFILLED, FILLED, CROSSED}
signal state_changed
var state = cell_state.UNFILLED



func _on_state_changed() -> void:
	#print(state)
	if state == cell_state.UNFILLED:
		self.modulate = Color.WHITE
		$cross.visible = false
	elif state == cell_state.FILLED:
		self.modulate = Color.BLACK
		$cross.visible = false
	elif state == cell_state.CROSSED:
		self.modulate = Color.WHITE
		$cross.visible = true


func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		match event.button_index:
			MOUSE_BUTTON_LEFT:
				if state == cell_state.UNFILLED or state == cell_state.CROSSED:
					state = cell_state.FILLED
					state_changed.emit()
				elif state == cell_state.FILLED:
					state = cell_state.UNFILLED
					state_changed.emit()
			MOUSE_BUTTON_RIGHT:
				state = cell_state.CROSSED
				state_changed.emit()
