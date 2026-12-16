class_name EffectQueueItem
var state: TurnManager.TurnStates
var ability: Ability

func _init(state: TurnManager.TurnStates, ability: Ability):
	self.state = state
	self.ability = ability
