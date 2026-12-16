class_name TurnManager

enum TurnStates { BATTLE_START, PRE_TURN, MID_TURN, AFTER_TURN, ROUND_RESTART, ACTION, NULL }

var battle_manager: Node
var fighters = []
var fighters_acted = []
var current_state: TurnStates = TurnStates.BATTLE_START
signal change_turn_state(previous_state: TurnStates, new_state: TurnStates)
var turn_state_changed = false


func configure(manager: Node, all_fighters: Array):
	battle_manager = manager
	fighters = all_fighters.duplicate(true)	

func update_fighter_list(all_fighters: Array):
	fighters = all_fighters.duplicate(true)
	#Need to check for removed fighters
	for fighter in fighters_acted:
		if not fighters.has(fighter):
			fighters_acted.remove_at(fighters_acted.find(fighter))

func get_next_fighter():
	if fighters_acted.size() >= fighters.size():
		fighters_acted.clear()
		change_turn_state.emit(current_state, TurnStates.ROUND_RESTART)
		current_state = TurnStates.ROUND_RESTART
	var fastest_fighter = null
	change_turn_state.emit(current_state, TurnStates.PRE_TURN)
	current_state = TurnStates.PRE_TURN
	for fighter in fighters:
		if fastest_fighter == null and not fighters_acted.has(fighter):
			fastest_fighter = fighter
			continue
		if not fighters_acted.has(fighter) and fighter.speed > fastest_fighter.speed:
			fastest_fighter = fighter
	fighters_acted.append(fastest_fighter)
	return fastest_fighter
