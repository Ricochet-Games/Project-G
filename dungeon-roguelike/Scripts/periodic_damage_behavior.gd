extends StatusEffectBehavior
class_name PeriodicDamageBehavior

@export var damage_per_tick: float = 1.0


func on_tick(target: Node, instance: StatusEffectInstance) -> void:
	print("Buring damage")
	## something something if target has method .take damage 
