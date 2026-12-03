extends Control
class_name ItemSlotContextMenu
@export var item_popup: PopupMenu
@onready var inventory: Control = $"../.."

var selected_item: InventoryItem

func open_item_menu(item: InventoryItem) -> void:
	selected_item = item

	item_popup.clear()

	for action in item.actions:
		item_popup.add_item(
			InventoryItem.ItemAction.keys()[action],
			action
		)
	
	item_popup.position = get_global_mouse_position()
	item_popup.popup()

func close_item_menu() -> void:
	item_popup.hide()
