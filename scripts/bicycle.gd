extends Area2D

var is_broken
var trash_bin
var player_node
var produced_item
var player_in_range := false
var road_obstacle
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trash_bin = get_tree().root.get_node("Main/TrashBin4")
	produced_item = get_tree().root.get_node("Main/TrashBin4/ProducedItem")
	player_node = get_tree().root.get_node("Main/Player")
	road_obstacle = get_tree().root.get_node("Main/Obstacles/BackInvisibleWallRoad")
	is_broken = true
	update_state()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("drop_an_item") and produced_item != null and player_in_range and trash_bin.is_item_produced and is_broken:
		is_broken = false
		produced_item.queue_free()
		update_state()
		
	# Player can mount bike after it is fixed and is in range
	if not is_broken and player_in_range and Input.is_action_just_pressed("mount_bike"):
		player_node.bike_node = self # Store reference to the bike 
		player_node.enter_bike()
		hide() # Hide the bike
		
		road_obstacle.get_node("CollisionShape2D").disabled = true
		
		



func update_state():
	if not is_broken:
		$Sprite2D.texture = load("res://art/images/Quests/Bike.png")


func _on_body_entered(body: Node2D) -> void:
	if  body == player_node:
		player_in_range = true



func _on_body_exited(body: Node2D) -> void:
	if  body == player_node:
		player_in_range = false
