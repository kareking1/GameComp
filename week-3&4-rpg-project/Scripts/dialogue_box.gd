extends CanvasLayer

var in_dialogue = false
var current_line = 0
var current_arr : Array[String]
var typing_speed: float = 30
var typing_time: float

signal dialogue_started(text: Array[String])
signal dialogue_ended()

func _ready() -> void:
	$Panel.visible = false


func _on_dialogue_started(text: Array[String]) -> void:
	$Panel.visible = true
	current_arr = text
	display_text(text[current_line])
	in_dialogue = true

func _input(event: InputEvent) -> void:
	if not in_dialogue or current_arr.is_empty():
		return
	if event.is_action_pressed("interact") and in_dialogue and current_arr:
		if current_line < current_arr.size() - 1:
			current_line += 1
			display_text(current_arr[current_line])
		else:
			
			end_dialogue()
			
func end_dialogue():
	current_line = 0
	$Panel.visible = false
	in_dialogue = false
	dialogue_ended.emit()
	
func display_text(text: String):
	$Panel/RichTextLabel.text = text
	$Panel/RichTextLabel.visible_characters = 0
	typing_time = 0
	while $Panel/RichTextLabel.visible_characters < $Panel/RichTextLabel.get_total_character_count():
		typing_time += get_process_delta_time()
		$Panel/RichTextLabel.visible_characters = typing_speed * typing_time as int
		await get_tree().process_frame
