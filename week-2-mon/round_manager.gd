extends Node

var p1_rounds = 0
var p2_rounds = 0
@export var p1 : CharacterBody2D
@export var p2 : CharacterBody2D
signal on_score_changed

func p1_add_point():
	p1_rounds += 1
	on_score_changed.emit()
	
func p2_add_point():
	p2_rounds += 1
	on_score_changed.emit()
