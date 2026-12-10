extends PopupMenu
@onready var item_action_menu: ItemActionMenu = $".."

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			if item_action_menu.inventory_ui.hovered_item and item_action_menu.inventory_ui.hovered_item.inventory.slots[item_action_menu.inventory_ui.hovered_item.slot_index].item:
				item_action_menu.open_item_menu(item_action_menu.inventory_ui.hovered_item, item_action_menu.inventory_ui.hovered_item.inventory.slots[item_action_menu.inventory_ui.hovered_item.slot_index].item)
				print("E")
			else:
				hide()
			
			
func _ready() -> void:
	id_pressed.connect(_on_item_selected)

func _on_item_selected(id: int) -> void:
	item_action_menu.on_item_selected(id)
