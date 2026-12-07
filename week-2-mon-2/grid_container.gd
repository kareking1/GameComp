extends GridContainer

@export var grid: GridContainer
var rows
var total_cells
var json_path = "res://patterns/patterns.json"
var data
var cell = load("res://grid_cell.tscn")

func load_json():
	var file = FileAccess.open(json_path, FileAccess.READ)
	var text = file.get_as_text()
	file.close()
	var json = JSON.new()
	var error: Error = json.parse(text)
	if error == OK:
		return json.data

func _ready() -> void:
	total_cells = grid.get_child_count()
	rows = total_cells / columns
	#print("total rows ", rows)
	#print_pattern()
	data = load_json()
	columns = data.columns
	for n in data.rows * data.columns:
		var instance = cell.instantiate()
		add_child(instance)
		instance.state = int(data.pattern[n])
		instance.state_changed.emit()
	print(data.rows)
		
func print_pattern(): #for testing
	var pattern = ""
	for cell in grid.get_children():
		pattern += str(cell.state)
	print(pattern)

func _input(event: InputEvent) -> void: # for testing
	if event.is_action_pressed("test"):
		print(" \n")
		print_pattern()
