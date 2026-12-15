extends Node3D
class_name ObjectPlacer

@export var player: Player
@export var height_offset: float = 0.0
@export var mouse_y_offset: float = 30.0

var camera: Camera3D
var viewport_container: SubViewportContainer

var follow_mouse: bool = false
var current_object: Node3D
var current_slot : InventorySlotUI = null

func _ready() -> void:
	camera = player.camera
	viewport_container = camera.get_parent().get_parent().get_parent()

func _process(_delta: float) -> void:
	if follow_mouse:
		move_to_mouse_position()
		
func move_to_mouse_position() -> void:
	var mouse_pos := viewport_container.get_local_mouse_position()
	mouse_pos /= viewport_container.stretch_shrink

	# Offset mouse position in screen space
	mouse_pos.y += mouse_y_offset

	var ray_origin := camera.project_ray_origin(mouse_pos)
	var ray_direction := camera.project_ray_normal(mouse_pos)

	var ground := Plane(Vector3.UP, 0.0)
	var intersection: Variant = ground.intersects_ray(ray_origin, ray_direction)

	if intersection:
		global_position = intersection + Vector3.UP * height_offset

func start_placement(slot : InventorySlotUI) -> void:
	
	var obj : PackedScene = slot.inventory.slots[slot.slot_index].item.placeable_scene
	
	if obj == null:
		print("YO! There is no scene attached to this object, #itcantbeplaced")
		return
	
	current_object = obj.instantiate()
	add_child(current_object)
	
	current_slot = slot
	follow_mouse = true
	
#	current_object.body_entered.connect(_on_body_entered)


func place_in_world() -> void:
	if current_object == null or current_slot == null:
		return

	var item = current_slot.inventory.slots[current_slot.slot_index].item

	var placed_object = item.placeable_scene.instantiate()
	get_tree().current_scene.add_child(placed_object)

	placed_object.global_transform = current_object.global_transform

	current_slot.inventory.remove_item_from_slot(
		current_slot.slot_index,
		1
	)
	hide_outline()

func hide_outline() -> void:
	follow_mouse = false

	if current_object != null:
		current_object.queue_free()

	current_object = null
	current_slot = null
	
	
	
func _on_body_entered(body: Node3D) -> void:
	pass
