class_name EffectQueue

var queued_items: Array[EffectQueueItem] = []

func add_item(state: TurnManager.TurnStates, ability: Ability):
	queued_items.append(EffectQueueItem.new(state, ability))

func remove_item(state: TurnManager.TurnStates, ability: Ability):
	for item: EffectQueueItem in queued_items:
		if item.state == state and item.ability == ability:
			queued_items.remove_at(queued_items.find(item))

func fetch_abilities_based_on_state(state: TurnManager.TurnStates):
	var return_array = []
	for item: EffectQueueItem in queued_items:
		if item.state == state: return_array.append(item)
	return return_array
