extends AbilityScripts
class_name DamageScript

static func action(damage: Damage = null, target: Fighter = null, source: Fighter = null):
	target.take_damage.emit(damage)
