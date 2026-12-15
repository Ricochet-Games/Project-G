
extends Node3D
class_name PlaceableObject

var is_preview: bool = false

@onready var mesh: MeshInstance3D = $MeshInstance3D

var material: ShaderMaterial


func apply_shader() -> void:
	material = ShaderMaterial.new()
	material.shader = preload("res://Shaders/placement_preview.gdshader")
	mesh.material_override = material


func remove_shader() -> void:
	mesh.material_override = null
	material = null


func update_shader_color(is_valid: bool) -> void:
	material.set_shader_parameter("is_valid", is_valid)

func set_preview(value: bool) -> void:
	is_preview = value

	if is_preview:
		_enter_preview_state()
	else:
		_exit_preview_state()


func _enter_preview_state() -> void:
	apply_shader()


func _exit_preview_state() -> void:
	remove_shader()
