extends Node

signal enemy_died
signal player_died
#Should rework this to be more sophisticated
var number_of_enemies
var countdown_reload = false
var countdown_time = 6.0
var countdown = 0.0
@export var victory_panel: Panel

func _ready():
	player_died.connect(_on_player_died)
	enemy_died.connect(_on_enemy_died)
	number_of_enemies = get_node("Fighters").get_child_count() - 1 #-1 cause of player
	#Should rework

func _process(delta: float) -> void:
	if countdown_reload:
		countdown += delta
		if countdown >= countdown_time:
			countdown = 0
			get_tree().reload_current_scene()
			

func _on_player_died():
	countdown_reload = true

func _on_enemy_died():
	number_of_enemies -= 1
	if number_of_enemies <= 0:
		victory_panel.visible = true
		countdown_reload = true
