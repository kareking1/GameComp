extends Fighter

func _ready():
	super()
	team = TeamType.PLAYER

func _on_death():
	get_node(BattleManager.path_to_battle_manager()).player_died.emit()
