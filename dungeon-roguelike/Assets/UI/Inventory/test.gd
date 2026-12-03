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
			
			
			
			#get_viewport().set_input_as_handled()
