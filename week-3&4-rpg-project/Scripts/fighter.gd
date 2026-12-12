extends Node

@export var max_health: int = 400
@export var armor: int = 8
@export var strength: int = 16
@export var magic: int = 3
@export var magic_armor: int = 2
@export var speed: int = 5
var current_health: int = max_health
signal take_damage(amount: int)
signal death()

func _ready():
	take_damage.connect(_on_take_damage)

func _on_take_damage(amount: int):
	var armor_factor = amount/armor
	var armor_reduction = amount * (armor_factor/100.0)
	current_health -= (amount - armor_reduction)
	if current_health <= 0:
		death.emit()
		queue_free()
