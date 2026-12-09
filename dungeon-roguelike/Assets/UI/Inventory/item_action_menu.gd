extends Control
class_name ItemActionMenu
@export var item_popup: PopupMenu
@onready var inventory: Control = $"../.."

var selected_item: InventoryItem
var selected_slot: InventorySlotUI

func open_item_menu(slot: InventorySlotUI, item: InventoryItem) -> void:
	selected_slot = slot
	selected_item = item

	item_popup.clear()

	var sorted_actions = item.actions.duplicate()
	sorted_actions.sort()

	for action in sorted_actions:
		item_popup.add_item(
			InventoryItem.ItemAction.keys()[action],
			action
		)
	item_popup.position = get_global_mouse_position()
	item_popup.popup()

func close_item_menu() -> void:
	item_popup.hide()

func on_item_selected(id: int) -> void:
	match id:
		InventoryItem.ItemAction.PLACE:
			print("PLACE")
		InventoryItem.ItemAction.USE:
			print("USE")
		InventoryItem.ItemAction.DROP:
			print("DROP")
			inventory.spawn_dropped_item(selected_item, selected_slot.inventory.slots[selected_slot.slot_index].amount)
			selected_slot.inventory.clear_slot(selected_slot.slot_index)

		InventoryItem.ItemAction.THROW:
			print("THROW")
		InventoryItem.ItemAction.EQUIP:
			print("EQUIP")
		InventoryItem.ItemAction.INSPECT:
			print("INSPECT")
