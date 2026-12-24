extends Resource
class_name StatusEffectBehavior
## I dont *love* this but it might just be the best way to do it
## this paired with checks in scripts
## maybe a generalized stats page that this talks to 


func on_applied(_target: Node, _instance: StatusEffectInstance) -> void:
	pass

func on_tick(_target: Node, _instance: StatusEffectInstance) -> void:
	pass

func on_stacks_changed(_target: Node, _instance: StatusEffectInstance, _previous_stacks: int) -> void:
	pass

func on_exceeding_max_stacks(_target: Node, _instance: StatusEffectInstance) -> void:
	pass

func on_removed(_target: Node, _instance: StatusEffectInstance) -> void:
	pass
