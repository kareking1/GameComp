class_name Ability

enum TargetType { SINGLE, DOUBLE, ALLTEAM, ALL, NONE }

var name: String = "Sample"
var target_type: TargetType = TargetType.SINGLE
var used_stats: Array[Stat] = [preload("res://Scripts/Stats/strength.tres")]
var coefficient: float = 1.0
var team_type: Fighter.TeamType = Fighter.TeamType.ENEMY
var delayed_turn_state_execution: TurnManager.TurnStates = TurnManager.TurnStates.NULL
var number_of_turns_active = 0 # Any number higher than 0 gets added to the effect queue, Useful for poison

func _init(name: String = "Sample", 
			target_type: TargetType = TargetType.SINGLE, 
			used_stats: Array[Stat] = [preload("res://Scripts/Stats/strength.tres")], 
			coefficient: float = 1.0, 
			team_type: Fighter.TeamType = Fighter.TeamType.ENEMY, 
			state_exec: TurnManager.TurnStates = TurnManager.TurnStates.NULL, 
			num_turns: int = 0):
	self.name = name
	self.target_type = target_type
	self.used_stats = used_stats.duplicate(true)
	self.coefficient = coefficient
	self.team_type = team_type
	self.delayed_turn_state_execution = state_exec
	self.number_of_turns_active = num_turns

func execute(damage: Damage = null, target: Fighter = null, source: Fighter = null):
	if damage == null and target == null and source == null: return #Maybe should throw an error
	DamageScript.action(damage, target, source)

func return_delayed_execution_state():
	return delayed_turn_state_execution

func _to_string() -> String:
	return name +  ", target_t: " + str(target_type) + ", used_stats: " + str(used_stats) + ", coef: " + str(coefficient) + "team_t: " + str(team_type)
