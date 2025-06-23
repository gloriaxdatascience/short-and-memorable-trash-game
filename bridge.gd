extends Area2D

var is_broken
var trash_bin
var player_node
var produced_item
var player_in_range := false
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trash_bin = get_tree().root.get_node("Main/TrashBin3")
	produced_item = get_tree().root.get_node("Main/TrashBin3/ProducedItem")
	player_node = get_tree().root.get_node("Main/Player")
	is_broken = true
	update_state()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("drop_an_item") and produced_item != null and player_in_range and trash_bin.is_item_produced and is_broken:
		is_broken = false
		produced_item.queue_free()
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
