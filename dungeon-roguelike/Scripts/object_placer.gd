extends Node3D
class_name ObjectPlacer

@export_group("References")
@export var player: Player
var camera: Camera3D
var viewport_container: SubViewportContainer

@export_group("Settings")
@export var height_offset: float = 0.0
@export var mouse_y_offset: float = 30.0


var current_object: Node3D
var current_slot : InventorySlotUI = null
var follow_mouse: bool = false
var can_place : bool = false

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
	current_object.set_preview(true)
	
	current_slot = slot
	follow_mouse = true
	
	current_object.placement_area.placement_valid_changed.connect(_on_placement_valid_changed)
	current_object.apply_shader()
	
func _on_placement_valid_changed(is_valid: bool) -> void:
	current_object.update_shader_color(is_valid)
	can_place = is_valid

func can_place_in_world() -> bool:
	if can_place and current_object != null and current_slot != null:
		return true
	
	return false

func place_in_world() -> void:
	var item : InventoryItem = current_slot.inventory.slots[current_slot.slot_index].item

	var placed_object : Variant = item.placeable_scene.instantiate()
	get_tree().current_scene.add_child(placed_object)

	placed_object.global_transform = current_object.global_transform

	current_slot.inventory.remove_item_from_slot(current_slot.slot_index, 1)
	current_object.set_preview(false)
	hide_outline()
	

func hide_outline() -> void:
	follow_mouse = false
	current_object.remove_shader()
	
	if current_object != null:
		current_object.queue_free()

	current_object = null
	current_slot = null
	
