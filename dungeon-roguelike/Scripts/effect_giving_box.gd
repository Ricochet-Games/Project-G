extends Area3D


var damage : float 
@export var meshes: Array[MeshInstance3D]
@export var effect: StatusEffectData

func _on_body_entered(body: Variant)  -> void:
	if body is Player:
		body.status_component.apply_effect(effect, self)


func enable_hitbox() -> void:
	for mesh in meshes:
		mesh.visible = true
	monitoring = true

func disable_hitbox() -> void:
	for mesh in meshes:
		mesh.visible = false
	monitoring = false
	
