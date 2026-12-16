extends Node
class_name Fighter

enum TeamType { PLAYER, ENEMY, ANY }

@export var HealthBar: ProgressBar
@export var NameNode: RichTextLabel
@export var fighter_name: String = "Name"
var team: TeamType = TeamType.ENEMY
@export var stats: Statsheet = preload("res://Scripts/Stats/player_statsheet.tres")
var ability_list: Array[Ability]
signal take_damage(damage: Damage)
signal death()

func _ready():
	take_damage.connect(_on_take_damage)
	death.connect(_on_death)
	for stat: Stat in stats.get_all_stats():
		stat.reset_current_value()
	HealthBar.max_value = stats.health.get_total_value()
	HealthBar.value = stats.health.current_value
	NameNode.text = fighter_name

func _on_take_damage(damage: Damage):
	if damage.type == Damage.DAMAGE_TYPES.PHYSICAL:
		var armor_factor = damage.amount/stats.armor.current_value
		var armor_reduction = damage.amount * (1.0 - armor_factor/100.0)
		stats.health.add(-(damage.amount - armor_reduction))
	elif damage.type == Damage.DAMAGE_TYPES.MAGICAL:
		var armor_factor = damage.amount/stats.magic_armor.current_value
		var armor_reduction = damage.amount * (1.0 - armor_factor/100.0)
		stats.health.add(-(damage.amount - armor_reduction))
	else:
		stats.health.add(-damage.amount)
	HealthBar.value = stats.health.current_value
	if stats.health.current_value <= 0:
		death.emit()
		queue_free()

func _on_death():
	get_node(BattleManager.path_to_battle_manager()).enemy_died.emit()
