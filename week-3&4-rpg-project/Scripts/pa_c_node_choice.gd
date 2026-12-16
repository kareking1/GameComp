extends pac_node
class_name pac_node_choice
var dialogue_finished = false
var choice_made = false
@export var choices : Dictionary
@export var choice_dialogue : Dictionary

func on_dialogue_ended():
	if self is pac_node_choice and not choice_made:
		dialogue_box.add_buttons(choices, flag)
		dialogue_box.choice_made.connect(on_choice_made)
		
func on_choice_made(choice: int):
	choice_made = true
	Flags.dict.set(flag, true)
	var arr : Array[String]
	arr.append(choice_dialogue.get(choice))
	dialogue_box.dialogue_started.emit(arr)
	dialogue_box.choice_made.disconnect(on_choice_made)
