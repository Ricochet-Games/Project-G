extends Resource

class_name InventoryItem

@export var name: String = ""
@export var texture: Texture2D
@export var max_stack_size : int = 10
@export var actions: Array[ItemAction]


enum ItemAction {
	USE,
	PLACE,
	DROP,
	THROW,
	EQUIP,
	INSPECT
}
