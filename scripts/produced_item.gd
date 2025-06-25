extends Area2D

var number_of_scene

@onready var sprite = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	number_of_scene = get_parent().number_of_scene
	load_texture_by_type()

func load_texture_by_type():
	var path = "res://art/images/ProducedItems/Item%d.svg" % number_of_scene
	#var path = "res://assets/trash/bio_other2.png"
	sprite.texture = load(path)
