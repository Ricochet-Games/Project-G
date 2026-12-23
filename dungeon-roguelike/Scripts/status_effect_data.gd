extends Resource
class_name StatusEffectData

enum StackPolicy {
	REFRESH,
	ADD,
	REPLACE,
	IGNORE,
}

@export_group("Identity")
@export var id: StringName
@export var display_name: String = ""
@export_multiline var description: String = ""

@export_group("Duration")
@export var duration: float = 5.0
@export_range(0.0, 3600.0, 0.05) var tick_interval: float = 1.0

@export_group("Stacking")
@export var max_stacks: int = 1
@export var stack_policy: StackPolicy = StackPolicy.REFRESH
@export var refresh_duration_when_stacking: bool = true

@export_group("Behaviors")
@export var behaviors: Array[StatusEffectBehavior] = []


func is_valid() -> bool:
	return not id.is_empty() and duration >= -1.0 and max_stacks >= 1 and tick_interval >= 0.0
