extends Node

signal inventory_updated

var main_scene
var player_node
var trash_bin = null
var game_is_paused = true

@export var max_items := 1

var items: Array[Area2D] = []

func _ready() -> void:
	main_scene = get_tree().get_current_scene()
	player_node = get_tree().root.get_node("Main/Player")
	
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("drop_an_item"):
		Inventory.drop_item()

func item_can_be_picked():
	return items.size() < max_items
	
func pick_item(item: Area2D):
	if item_can_be_picked():
		items.append(item)
		main_scene.remove_child(item)
		player_node.add_child(item)
		item.position = Vector2(0, items.size() * -35)
		emit_signal("inventory_updated")


func drop_item():
	if items.size() > 0 and trash_bin == null:
		var trash_node = items.back()
		trash_node.is_carried = false
		player_node.remove_child(trash_node)
		main_scene.add_child(trash_node)
		trash_node.position = player_node.position + Vector2(0, 9)
		items.erase(trash_node)
		emit_signal("inventory_updated")
			
#put one item	
func put_items_in_trash(bin):
	if items.size() > 0 and bin == trash_bin:
		var trash_node = items.back()
		trash_bin.current_items += 1
		trash_bin.items.append(trash_node)
		items.erase(trash_node)
		trash_node.is_carried = false
		player_node.remove_child(trash_node)
		#if trash_node.trash_type.substr(0, 3) == trash_bin.bin_type.substr(0, 3):
		if trash_node.trash_type.substr(0, 3) in trash_bin.accept_types:
			#trash_node.queue_free()
			emit_signal("inventory_updated")
		else:
			trash_bin.empty_out()
			print(trash_bin.items)
		trash_bin.update_fill_dependents()
			
func set_trash_bin(bin: Area2D):
	trash_bin = bin

func set_max_items(value: int):
	max_items = value
	emit_signal("inventory_updated")

#put all items
#func put_items_in_trash():
	#if items.size() > 0 and trash_bin != null:
		#var is_accepted = true
		#for i in range(items.size()):
			#if items[i].trash_type.substr(0, 3) != trash_bin.bin_type.substr(0, 3):
				#is_accepted = false
		#if is_accepted:
			#for i in range(items.size()):
				#var trash_node = items[i]
				#trash_node.queue_free()
			#items.clear()
			#emit_signal("inventory_updated")
			#print("All good!!!")
		#else:
			#print("Wrong type of trash!!!")
		
		
