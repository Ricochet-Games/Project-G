extends Resource

class_name InventoryItem

@export_group("Identity")
@export var name: String = ""
@export_multiline var description: String = ""
@export var texture: Texture2D
@export var max_stack_size : int = 10


@export var actions: Array[ItemAction]
@export var placeable_scene: PackedScene

## Maybe fold place and throw into use rather than also having consume, eat, drink, etc
## if item name is "throwing dagger" use is pretty straight forward
enum ItemAction {
	USE,
	PLACE,
	DROP,
	THROW,
	EQUIP,
	INSPECT
}
