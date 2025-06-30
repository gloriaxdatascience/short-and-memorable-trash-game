extends Area2D

signal fill_updated(fill_ratio, number_of_scene, sender: Node)

const TRASH_POS_Y = 250

@export var number_of_scene: int
@export var bin_type = "default"
# it's kind of hard to balance accepting 1 or 2 types of trash based on name, so just list them as an array, okay?
@export var accept_types: Array[String]
@export var throw_range := 100
@export var capacity := 4
var items: Array[Area2D] = []
var current_items := 0
var player_in_range := false
var player_node
var is_item_produced := false

@onready var sprite = $Sprite2D
@onready var produced_item = $ProducedItem


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_texture_by_type()
	player_node = get_tree().root.get_node("Main/Player")
	switch_hint()
	$HintCloud.material = $HintCloud.material.duplicate()
	#produced_item.set_deferred("monitoring", false)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("drop_an_item") and player_in_range:
		Inventory.put_items_in_trash(self)
		if get_fill_ratio() == 1:
			$CollisionShape2D.set_deferred("disabled", true)
			produced_item.visible = true
			#produced_item.set_deferred("monitoring", true)
			self.remove_child(produced_item)
			player_node.add_child(produced_item)
			produced_item.position = Vector2(0, -35)
			is_item_produced = true
			current_items = 0
			switch_hint()
			
		

func load_texture_by_type():
	var path = "res://art/images/Bins/%s.png" % bin_type
	sprite.texture = load(path)

func get_fill_ratio():
	return clamp(float(current_items) / float(capacity), 0.0, 1.0)

func update_fill_dependents():
	var fill_ratio = get_fill_ratio()
	emit_signal("fill_updated", fill_ratio, number_of_scene, self)
	$HintCloud.material.set_shader_parameter("fill_progress", fill_ratio)

## function used when throwing items out of a bin
func empty_out() -> void:
	for i in range(current_items):
		var trash_piece = items[i]
		
		# calculate positions for trash pieces to end up
		var origin = global_position
		var offset = (throw_range * i / max(1, current_items - 1)) - (throw_range / 2)
		var end_point = Vector2(origin.x + offset, TRASH_POS_Y)
		
		Inventory.main_scene.add_child(trash_piece)
		trash_piece.throw(origin, end_point)
	# reset trash bin to empty
	items.clear()
	current_items = 0
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true # Replace with function body.
		Inventory.set_trash_bin(self)
		if not is_item_produced:
			switch_hint()

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false # Replace with function body.
		if Inventory.trash_bin == self:
			Inventory.set_trash_bin(null)
		if not is_item_produced:
			switch_hint()
		
func switch_hint():
	$HintCloud.visible = not $HintCloud.visible
	if not is_item_produced:
		$ProducedItem.visible = not $ProducedItem.visible
