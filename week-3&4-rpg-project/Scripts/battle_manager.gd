extends Node
class_name BattleManager

signal enemy_died
signal player_died
#Should rework this to be more sophisticated
var number_of_enemies: int
var countdown_reload: bool = false
var countdown_time: float = 6.0
var countdown: float = 0.0
var current_fighter: Fighter = null
var turn_manager = TurnManager.new()
@export var victory_panel: Panel

func _ready():
	player_died.connect(_on_player_died)
	enemy_died.connect(_on_enemy_died)
	number_of_enemies = filter_fighters_by_team(get_targets(), Fighter.TeamType.ENEMY).count()
	turn_manager.configure(self, get_targets())
	#Pick first fighter for first turn of battle
	current_fighter = turn_manager.get_next_fighter()
	turn_manager.change_turn_state.emit(turn_manager.current_state, TurnManager.TurnStates.MID_TURN)
	turn_manager.current_state = TurnManager.TurnStates.MID_TURN

func _process(delta: float) -> void:
	if countdown_reload:
		countdown += delta
		if countdown >= countdown_time:
			countdown = 0
			number_of_enemies = 0
			get_tree().reload_current_scene()
		return

func _on_player_died():
	countdown_reload = true
	#need a line here that will pause all actors and abilities in queue to pause the battle

func _on_enemy_died():
	number_of_enemies -= 1
	turn_manager.update_fighter_list(get_targets())
	if number_of_enemies <= 0:
		victory_panel.visible = true
		countdown_reload = true
		#need a line here that will pause all actors and abilities in queue to pause the battle

func get_targets():
	return get_node("Fighters").get_children()

func filter_fighters_by_team(fighters: Array, team: Fighter.TeamType):
	var return_array = []
	for fighter: Fighter in fighters:
		if fighter.team == team: return_array.append(fighter)
	return return_array

func 

static func path_to_battle_manager():
	return "/root/BattleScene"
