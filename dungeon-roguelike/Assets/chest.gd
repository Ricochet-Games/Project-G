extends Node3D
@onready var inventory: Inventory = $Inventory

@export var interactable : Interactable

func _ready() -> void:
	interactable.interacted.connect(interact)

func interact(player: Player) -> void:
	if player.inventory_ui.is_open:
		player.inventory_ui.close()
	else:
		player.inventory_ui.open_chest(inventory)
