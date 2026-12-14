extends Node
class_name Ability

enum TargetType { SINGLE, DOUBLE, ALLTEAM, ALL, NONE }
var target_type: TargetType = TargetType.SINGLE
var used_stats = [Strength.new()]
var coefficient: float = 1.0
var team_type: Fighter.TeamType = Fighter.TeamType.ENEMY
