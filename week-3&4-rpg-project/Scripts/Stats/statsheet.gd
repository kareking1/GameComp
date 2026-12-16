# For this, we can assume that the var 'owner' will lead to the fighter it is attached to
extends Resource
class_name Statsheet

@export var health: Stat = preload("res://Scripts/Stats/health.tres")
@export var armor: Stat = preload("res://Scripts/Stats/armor.tres")
@export var magic_armor: Stat = preload("res://Scripts/Stats/magic_armor.tres")
@export var strength: Stat = preload("res://Scripts/Stats/strength.tres")
@export var magicity: Stat = preload("res://Scripts/Stats/magicity.tres")
@export var speed: Stat = preload("res://Scripts/Stats/speed.tres")

func get_all_stats():
	return [health, armor, magic_armor, strength, magicity, speed]
