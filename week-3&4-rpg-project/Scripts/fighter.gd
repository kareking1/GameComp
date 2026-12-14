extends Node
class_name Fighter

enum TeamType { PLAYER, ENEMY, ANY }

@export var max_health: float = 400
@export var armor: int = 5
@export var strength: int = 16
@export var magic: int = 3
@export var magic_armor: int = 2
@export var speed: int = 5
@export var HealthBar: ProgressBar
@export var NameNode: RichTextLabel
@export var fighter_name: String = "Name"
@export var test = 3.0
var test2 = 0.0
var current_health: float = max_health
var team = TeamType.ENEMY
signal take_damage(damage: Damage)
signal death()

func _ready():
	take_damage.connect(_on_take_damage)
	death.connect(_on_death)
	HealthBar.max_value = max_health
	HealthBar.value = current_health
	NameNode.text = fighter_name

func _process(delta: float) -> void:
	test2 += delta
	if test2 >= test:
		take_damage.emit(Damage.new(180))
		test2 = 0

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
	HealthBar.value = current_health
	if current_health <= 0:
		death.emit()
		queue_free()

func _on_death():
	get_node("/root/BattleScene").enemy_died.emit()
