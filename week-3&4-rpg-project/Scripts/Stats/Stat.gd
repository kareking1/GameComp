extends Resource
class_name Stat

@export var name = "Sample"
@export var _base_value: float = 1.0
@export var current_value: float = 1.0
var _multiplier: float = 1.0
var _overall_multiplier: float = 1.0
var _modifier: float = 0.0 # +/- value

func get_dict():
	return {name: current_value}

func reset_current_value():
	current_value = get_total_value()

var base_value: float:
	get:
		return _base_value
	set(value):
		var product = current_value/get_total_value()
		_base_value += value
		current_value = get_total_value() * product

var multiplier: float:
	get:
		return _overall_multiplier
	set(value):
		var product = current_value/get_total_value()
		_overall_multiplier += value
		current_value = get_total_value() * product

var overall_multiplier: float:
	get:
		return _multiplier
	set(value):
		var product = current_value/get_total_value()
		_multiplier += value
		current_value = get_total_value() * product

var modifier: float:
	get:
		return _modifier
	set(value):
		var product = current_value/get_total_value()
		_modifier += value
		current_value = get_total_value() * product

## Adds the amount respecting the total value (including modifiers and multipliers) as maximum
## [param amount] Amount to add, should be also used for substractions
func add(amount):
	current_value += amount if current_value + amount <= get_total_value() else get_total_value()
## Multiplies the amount respecting the total value (including modifiers and multipliers) as maximum
## [param amount] Amount to multiply, should be also used for divisions
func multiply(amount):
	current_value *= amount if current_value * amount <= get_total_value() else get_total_value()

func get_total_value():
	return ((base_value + modifier) * multiplier) * overall_multiplier

func _to_string() -> String:
	return name + ", value: " + str(current_value) + ", base value: " + str(base_value) + ", mult: " + str(multiplier) + ", mult2: " + str(overall_multiplier) + ", mod: " + str(modifier)
