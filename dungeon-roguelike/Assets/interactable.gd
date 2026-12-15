extends Area3D
class_name Interactable

signal interacted(source: Node3D)

func interact(player: Player) -> void:
	interacted.emit(player)
