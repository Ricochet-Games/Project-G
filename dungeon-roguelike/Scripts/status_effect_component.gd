extends Node
class_name StatusEffectComponent

signal effect_applied(instance: StatusEffectInstance)
signal effect_updated(instance: StatusEffectInstance)
signal effect_removed(effect_id: StringName)
signal effects_cleared

@export var affected_entity: Node

var _active_effects: Dictionary = {}


func _ready() -> void:
	if affected_entity == null:
		affected_entity = get_parent()

func _process(delta: float) -> void:
	if delta <= 0.0:
		return

	# Duplicate so that I can remove values from the original while looping over it and not breaking things
	var instances: Array = _active_effects.values().duplicate()

	for instance: StatusEffectInstance in instances:
		if not _active_effects.has(instance.get_id()):
			continue

		_update_instance(instance, delta)

func _update_instance(instance: StatusEffectInstance, delta: float) -> void:
	var data: StatusEffectData = instance.effect_data
	if data == null:
		remove_effect(instance.get_id())
		return

	# Advance periodic ticks
	if data.tick_interval > 0.0:
		instance.tick_timer -= delta

		while instance.tick_timer <= 0.0:
			if not _active_effects.has(instance.get_id()):
				return

			for behavior: StatusEffectBehavior in data.behaviors:
				if behavior != null:
					behavior.on_tick(affected_entity, instance)

			instance.tick_timer += data.tick_interval

			# Incase behavior removes effect
			if not _active_effects.has(instance.get_id()):
				return

	if not instance.is_permanent():
		instance.remaining_duration -= delta

		if instance.remaining_duration <= 0.0:
			remove_effect(instance.get_id())

func remove_effect(effect_id: StringName) -> bool:
	if not _active_effects.has(effect_id):
		return false

	var instance: StatusEffectInstance = _active_effects[effect_id]
	_active_effects.erase(effect_id)

	if instance.effect_data != null:
		for behavior: StatusEffectBehavior in instance.effect_data.behaviors:
			if behavior != null:
				behavior.on_removed(affected_entity, instance)

	effect_removed.emit(effect_id)
	return true

func apply_multiple_effect(effect_data: StatusEffectData, amount: int, source: Node = null) -> Array[StatusEffectInstance]:
	var instances: Array[StatusEffectInstance] = []

	if amount <= 0:
		return instances

	for i in range(amount):
		var instance := apply_effect(effect_data, source)

		if instance != null:
			instances.append(instance)

	return instances

func apply_effect(effect_data: StatusEffectData, source: Node = null) -> StatusEffectInstance:
	if effect_data == null or not effect_data.is_valid():
		return null

	if affected_entity == null:
		return null

	if _active_effects.has(effect_data.id):
		return handle_existing_effect(effect_data, source)

	var instance := StatusEffectInstance.new(effect_data, source)
	_active_effects[effect_data.id] = instance

	for behavior: StatusEffectBehavior in effect_data.behaviors:
		if behavior != null:
			behavior.on_applied(affected_entity, instance)

	effect_applied.emit(instance)
	print("applied")
	return instance


func handle_existing_effect(effect_data: StatusEffectData, source: Node) -> StatusEffectInstance:
	var instance: StatusEffectInstance = _active_effects[effect_data.id]

	match effect_data.stack_policy:
		StatusEffectData.StackPolicy.IGNORE:
			return instance

		StatusEffectData.StackPolicy.REPLACE:
			remove_effect(effect_data.id)
			return apply_effect(effect_data, source)

		StatusEffectData.StackPolicy.REFRESH:
			if effect_data.refresh_duration_when_stacking:
				instance.remaining_duration = effect_data.duration
				
		StatusEffectData.StackPolicy.ADD:
			print("added")
			var previous_stacks: int = instance.current_stacks
			var new_stacks: int = previous_stacks + 1
			
			if new_stacks > effect_data.max_stacks:
				instance.current_stacks = effect_data.max_stacks
				for behavior: StatusEffectBehavior in effect_data.behaviors:
					if behavior != null:
						behavior.on_exceeding_max_stacks(affected_entity, instance)
			else:
				instance.current_stacks = new_stacks

			if effect_data.refresh_duration_when_stacking:
				instance.remaining_duration = effect_data.duration

			if instance.current_stacks != previous_stacks:
				for behavior: StatusEffectBehavior in effect_data.behaviors:
					if behavior != null:
						behavior.on_stacks_changed(affected_entity, instance, previous_stacks)

	instance.source = source
	effect_updated.emit(instance)
	return instance


func remove_all_effects() -> void:
	var effect_ids: Array = _active_effects.keys()

	for effect_id: StringName in effect_ids:
		remove_effect(effect_id)

	effects_cleared.emit()

func has_effect(effect_id: StringName) -> bool:
	return _active_effects.has(effect_id)

func get_effect(effect_id: StringName) -> StatusEffectInstance:
	return _active_effects.get(effect_id) as StatusEffectInstance

func get_active_effects() -> Array[StatusEffectInstance]:
	var result: Array[StatusEffectInstance] = []

	for value: Variant in _active_effects.values():
		result.append(value as StatusEffectInstance)

	return result
