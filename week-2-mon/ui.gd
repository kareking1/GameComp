extends Control



func _on_round_manager_on_score_changed() -> void:
	$P1Score.text = str($"../RoundManager".p1_rounds)
	$P2Score.text = str($"../RoundManager".p2_rounds)
