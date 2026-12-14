extends Fighter

func _ready():
	super()
	team = TeamType.PLAYER

func _on_death():
	get_node("/root/BattleScene").player_died.emit()
