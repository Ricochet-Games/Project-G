extends Control

@export var hover_name: Label
@export var item_slot_context_menu: ItemSlotContextMenu

func _process(_delta: float) -> void:
	global_position = get_global_mouse_position()

func show_hover_name() -> void:
	hover_name.show()

func hide_hover_name() -> void:
	hover_name.hide()

func set_hover_name(item_name: String) -> void:
	hover_name.text = item_name
