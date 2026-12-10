extends Control
class_name ItemActionMenu
@export var item_popup: PopupMenu
@onready var inventory_ui: Control = $"../.."

var selected_item: InventoryItem
var selected_slot: InventorySlotUI

func open_item_menu(slot: InventorySlotUI, item: InventoryItem) -> void:
	selected_slot = slot
	selected_item = item

	item_popup.clear()

	var sorted_actions = item.actions.duplicate()
	sorted_actions.sort()

	for action in sorted_actions:
		var action_name = InventoryItem.ItemAction.keys()[action]
		
		if action == InventoryItem.ItemAction.EQUIP:
			if inventory_ui.inventory_state != inventory_ui.InventoryState.MAIN:
				continue
			
			
			
			if slot.inventory == inventory_ui.equipment_inv:
				if !inventory_ui.inv.can_add_item(selected_item, selected_slot.inventory.slots[selected_slot.slot_index].amount):
					continue
				action_name = "UNEQUIP"
			else:
				var new_slots: Array[EquipmentSlotUI] = inventory_ui.find_typed_slots(
				selected_slot.inventory.slots[selected_slot.slot_index].item.equipment_data.equipment_type
				)
				var found_empty_slot := false
				
				for new_slot in new_slots:
					if !new_slot.has_item():
						found_empty_slot = true
				if !found_empty_slot:
					continue
				action_name = "EQUIP" 
				
		item_popup.add_item(action_name, action)
		

		
		
	item_popup.position = get_global_mouse_position()
	item_popup.popup()

func close_item_menu() -> void:
	item_popup.hide()

func on_item_selected(id: int) -> void:
	match id:
		InventoryItem.ItemAction.PLACE:
			inventory_ui.show_object_placer(selected_slot)
			print("PLACE")
			
		InventoryItem.ItemAction.USE:
			print("USE")
			selected_slot.inventory.remove_item_from_slot(selected_slot.slot_index, 1)
			
		InventoryItem.ItemAction.DROP:
			print("DROP")
			inventory_ui.spawn_dropped_item(selected_item, selected_slot.inventory.slots[selected_slot.slot_index].amount)
			selected_slot.inventory.clear_slot(selected_slot.slot_index)
		
		InventoryItem.ItemAction.EQUIP:
			if selected_slot.inventory == inventory_ui.inv: ## if NOT equipped
				if selected_item is InventoryEquipment:
					var new_slots : Array[EquipmentSlotUI] = inventory_ui.find_typed_slots(selected_slot.inventory.slots[selected_slot.slot_index].item.equipment_data.equipment_type)
					for slot in new_slots:
						if !slot.has_item():
							inventory_ui.equipment_inv.set_item_at_slot(slot.slot_index, selected_slot.inventory.slots[selected_slot.slot_index].item, selected_slot.inventory.slots[selected_slot.slot_index].amount)
							selected_slot.inventory.clear_slot(selected_slot.slot_index)
							break
			elif selected_slot.inventory == inventory_ui.equipment_inv: ## if equipped
				selected_slot.inventory.clear_slot(selected_slot.slot_index)
				inventory_ui.inv.insert(selected_item, 1)
		
		InventoryItem.ItemAction.INSPECT:
			print("INSPECT")
