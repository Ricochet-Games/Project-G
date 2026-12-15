extends PlaceableObject

@export var interactable : Interactable

func _ready() -> void:
	interactable.interacted.connect(interact)

func interact(player: Player) -> void:
	if player.inventory_ui.is_open:
		player.inventory_ui.close()
	else:
		player.inventory_ui.open_crafting_table()

func _enter_preview_state() -> void:
	interactable.monitoring = false
	interactable.monitorable = false

func _exit_preview_state() -> void:
	interactable.monitoring = true
	interactable.monitorable = true
