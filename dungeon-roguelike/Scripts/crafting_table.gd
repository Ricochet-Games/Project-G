extends Node3D

@export var interactable : Interactable

func _ready() -> void:
	interactable.interacted.connect(interact)

func interact(player: Player) -> void:
	if player.inventory_ui.is_open:
		player.inventory_ui.close()
	else:
		player.inventory_ui.open_crafting_table()
