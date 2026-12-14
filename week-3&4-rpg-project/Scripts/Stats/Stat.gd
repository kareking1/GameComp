class_name Stat

var name = "Sample"
var value = 1
var multiplier = 1
var modifier = 0 # +/- value

func _init(name: String = "Sample", value: float = 1, multiplier: float = 1, modifier: float = 1):
	self.name = name
	self.value = value
	self.multiplier = multiplier
	self.modifier = modifier

func get_dict():
	return {name: (value + modifier) * multiplier}
