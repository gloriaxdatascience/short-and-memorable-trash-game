extends Node2D

@export var number_of_scene: int
var trash_bin
var random_number

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	random_number = randi_range(1, 2)
	load_texture_by_type()
	
	$Sprite_Grass.modulate.a = 0
	trash_bin = get_tree().root.get_node("Main/TrashBin%d" % number_of_scene)
	trash_bin.connect("fill_updated", Callable(self, "update_state"))
	
func load_texture_by_type():
	var path_base
	var path_grass
	
	if random_number == 1:
		path_base = "res://assets/trees/LargeDeadTree.png"
		path_grass = "res://assets/trees/LargeAliveTree.png"
	else:
		self.position = self.position + Vector2(0, 22)
		path_base = "res://assets/trees/SmallDeadTree.png"
		path_grass = "res://assets/trees/SmallLiveTree.png"
	
	$Sprite_Base.texture = load(path_base)
	$Sprite_Grass.texture = load(path_grass)

func update_state(ratio, scene):
	#print(scene)
	if number_of_scene == scene:
		$Sprite_Grass.modulate.a = ratio
	
