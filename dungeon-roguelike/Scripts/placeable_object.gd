extends Node3D
class_name PlaceableObject

var is_preview: bool = false


func set_preview(value: bool) -> void:
	is_preview = value

	if is_preview:
		_enter_preview_state()
	else:
		_exit_preview_state()


func _enter_preview_state() -> void:
	pass


func _exit_preview_state() -> void:
	pass
