extends PopupMenu
@onready var item_slot_context_menu: ItemSlotContextMenu = $".."

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if item_slot_context_menu.inventory.hovered_item and item_slot_context_menu.inventory.hovered_item.inventory.slots[item_slot_context_menu.inventory.hovered_item.slot_index].item:
				item_slot_context_menu.open_item_menu(item_slot_context_menu.inventory.hovered_item.inventory.slots[item_slot_context_menu.inventory.hovered_item.slot_index].item)
				print("E")
			else:
				hide()
			
			
func _ready() -> void:
	id_pressed.connect(_on_item_selected)

func _on_item_selected(id: int) -> void:
	match id:
		InventoryItem.ItemAction.PLACE:
			print("PLACE")
		InventoryItem.ItemAction.USE:
			print("USE")
		InventoryItem.ItemAction.DROP:
			print("DROP")
		InventoryItem.ItemAction.THROW:
			print("THROW")
		InventoryItem.ItemAction.EQUIP:
			print("EQUIP")
		InventoryItem.ItemAction.INSPECT:
			print("INSPECT")
