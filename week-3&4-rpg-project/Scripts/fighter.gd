extends Node

@export var max_health: float = 400
@export var armor: int = 8
@export var strength: int = 16
@export var magic: int = 3
@export var magic_armor: int = 2
@export var speed: int = 5
var current_health: float = max_health
signal take_damage(damage: Damage)
signal death()

func _ready():
	take_damage.connect(_on_take_damage)

func _on_take_damage(damage: Damage):
	if damage.type == Damage.DAMAGE_TYPES.PHYSICAL:
		var armor_factor = damage.amount/armor
		var armor_reduction = damage.amount * (1.0 - armor_factor/100.0)
		current_health -= (damage.amount - armor_reduction)
	elif damage.type == Damage.DAMAGE_TYPES.MAGICAL:
		var armor_factor = damage.amount/magic_armor
		var armor_reduction = damage.amount * (1.0 - armor_factor/100.0)
		current_health -= (damage.amount - armor_reduction)
	else:
		current_health -= damage.amount
	if current_health <= 0:
		death.emit()
		queue_free()
