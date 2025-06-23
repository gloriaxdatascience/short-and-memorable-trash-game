extends Area2D

var is_broken
var trash_bin_1
var trash_bin_2
var player_node
var produced_item_1
var produced_item_2

var player_in_range := false
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trash_bin_1 = get_tree().root.get_node("Main/TrashBin3_1")
	trash_bin_2 = get_tree().root.get_node("Main/TrashBin3_2")
	produced_item_1 = get_tree().root.get_node("Main/TrashBin3_1/ProducedItem")
	produced_item_2 = get_tree().root.get_node("Main/TrashBin3_2/ProducedItem")
	player_node = get_tree().root.get_node("Main/Player")
	is_broken = true
	update_state()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("drop_an_item") and player_in_range:
		if trash_bin_1.is_item_produced and is_broken and produced_item_1 != null:
			produced_item_1.queue_free()
		if trash_bin_2.is_item_produced and is_broken and produced_item_2 != null:
			produced_item_2.queue_free()
		if trash_bin_1.is_item_produced and trash_bin_2.is_item_produced:
			is_broken = false
			update_state()

		
	

func update_state():
	if not is_broken:
		$Sprite2D.texture = load("res://art/images/Quests/Bridge.png")
		$InteractionZone.set_deferred("disabled", true)
		$StaticBody2D/Roadblock.set_deferred("disabled", true)
		$StaticBody2D/TraverseZone.set_deferred("disabled", false)


func _on_body_entered(body: Node2D) -> void:
	if  body == player_node:
		player_in_range = true



func _on_body_exited(body: Node2D) -> void:
	if  body == player_node:
		player_in_range = false
