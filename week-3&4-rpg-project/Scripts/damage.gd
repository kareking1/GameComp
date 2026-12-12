class_name Damage

enum DAMAGE_TYPES {PHYSICAL, MAGICAL, TRUE}
var amount: float
var type

func _init(amount: float = 15.0, type = DAMAGE_TYPES.PHYSICAL):
	self.amount = amount
	self.type = type
