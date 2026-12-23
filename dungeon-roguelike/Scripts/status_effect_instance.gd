extends RefCounted
class_name StatusEffectInstance

var effect_data: StatusEffectData
var source: Node
var current_stacks: int = 1
var remaining_duration: float = 0.0
var tick_timer: float = 0.0

func _init(data: StatusEffectData = null, effect_source: Node = null) -> void:
	effect_data = data
	source = effect_source

	if effect_data != null:
		current_stacks = 1
		remaining_duration = effect_data.duration
		tick_timer = effect_data.tick_interval

func is_permanent() -> bool:
	return effect_data != null and effect_data.duration < 0.0

func get_id() -> StringName:
	if effect_data == null:
		return &""
	return effect_data.id
