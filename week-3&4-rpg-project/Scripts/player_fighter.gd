extends Fighter

func _on_death():
	get_node("/root/BattleScene").player_died.emit()
	print("Player DIed")
