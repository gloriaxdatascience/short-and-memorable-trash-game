extends CanvasLayer

#var item_bar
@onready var slots: Array = [
	$Slots/Slot1,
	$Slots/Slot2,
	$Slots/Slot3,
	$Slots/Slot4
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_slots()
	Inventory.connect("inventory_updated", Callable(self, "update_slots"))

func update_slots():
	var current_items = Inventory.items
	var max_items = Inventory.max_items
	
	for i in range(slots.size()):
		var slot = slots[i]
		slot.custom_minimum_size = Vector2(60, 60)
		
		if i < current_items.size():
			#show item icon
			var current_item = current_items[i]
			slot.set_overlay_texture(current_item.get_node("Sprite2D").texture)

		elif i < max_items:
			#slot is available but empty
			slot.set_overlay_texture(null)

		else:
			#slot is unavailable
			slot.set_overlay_texture(preload("res://icons/crossed_overlay.svg"))
