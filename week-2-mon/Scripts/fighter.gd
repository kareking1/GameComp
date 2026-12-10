extends CharacterBody2D
class_name Fighter

enum State {IDLE, ATTACK, LUNGING}
@export var max_hp = 400
var current_hp = max_hp
@export var current_state = State.IDLE
var anim: AnimationTree
signal on_player_hit()

func take_damage(amount:int):
	current_hp -= amount
	if current_hp <= 0: queue_free()
