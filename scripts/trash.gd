extends Area2D

@export var trash_type := "default"
@export var trash_versions := 1
@export var duration := 0.2
@onready var sprite = $Sprite2D
@onready var main_scene = get_tree().root.get_node("Main")

var player_in_range := false
var player_node
var is_carried := false
var random_number

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	random_number = randi_range(1, trash_versions)
	load_texture_by_type()
	player_node = Inventory.player_node
	
func load_texture_by_type():
	var path = "res://art/images/Trash/%s%d.png" % [trash_type, random_number]
	#var path = "res://assets/trash/bio_other2.png"
	sprite.texture = load(path)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("pick_an_item") and not is_carried and Inventory.item_can_be_picked():
		Inventory.pick_item(self)
		is_carried = true
		
func _on_body_entered(body: Node2D) -> void:
	if body == player_node:
		player_in_range = true

func _on_body_exited(body: Node2D) -> void:
	if body == player_node:
		player_in_range = false

func throw(from: Vector2, to: Vector2) -> void:
	global_position = from
	var mid_point = (from + to) / 2
	mid_point.y -= 25
	
	## in-bwetween animation, to move global position value from 1 to 2
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", mid_point, duration / 2)
	tween.tween_property(self, "global_position", to, duration / 2)
