extends Area3D
class_name PlacementArea

signal placement_valid_changed(is_valid: bool)

@export var overlapping_objects: Array[Node] = []


func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func is_valid() -> bool:
	return overlapping_objects.is_empty()


func _on_area_entered(area: Area3D) -> void:
	_add_obstruction(area)


func _on_area_exited(area: Area3D) -> void:
	_remove_obstruction(area)


func _on_body_entered(body: Node3D) -> void:
	_add_obstruction(body)


func _on_body_exited(body: Node3D) -> void:
	_remove_obstruction(body)


func _add_obstruction(object: Node) -> void:
	if not overlapping_objects.has(object):
		overlapping_objects.append(object)
		placement_valid_changed.emit(false)


func _remove_obstruction(object: Node) -> void:
	overlapping_objects.erase(object)
	placement_valid_changed.emit(is_valid())
