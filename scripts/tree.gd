extends Node2D

@export var number_of_scene: int
var trash_bins: Array[Node] = []
var bin_ratios: Dictionary = {}
var total_capacity := 0

var random_number

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	random_number = randi_range(1, 2)
	load_texture_by_type()
	
	$Sprite_Grass.modulate.a = 0
	
	#get_tree().root.get_node("Main/TrashBin%d" % number_of_scene).
	
	for child in get_tree().root.get_node("Main").get_children():
		if child.name.begins_with("TrashBin%d" % number_of_scene):
			trash_bins.append(child)
			child.connect("fill_updated", Callable(self, "update_state"))
			total_capacity += child.capacity
	
	#trash_bin.connect("fill_updated", Callable(self, "update_state"))
	
func load_texture_by_type():
	var path_base
	var path_grass
	
	if random_number == 1:
		path_base = "res://art/images/Trees/LargeDeadTree.png"
		path_grass = "res://art/images/Trees/LargeAliveTree.png"
	else:
		self.position = self.position + Vector2(0, 22)
		path_base = "res://art/images/Trees/SmallDeadTree.png"
		path_grass = "res://art/images/Trees/SmallLiveTree.png"
	
	$Sprite_Base.texture = load(path_base)
	$Sprite_Grass.texture = load(path_grass)

#func update_state(ratio, scene):
	#print(scene)
	#if number_of_scene == scene:
		#$Sprite_Grass.modulate.a = ratio
		
func update_state(ratio, scene, sender):
	if scene != number_of_scene:
		return

	bin_ratios[sender] = ratio

	var total_filled := 0.0

	for bin in trash_bins:
		var filled = bin_ratios.get(bin, 0.0) * bin.capacity
		total_filled += filled
		

	var fill_ratio: float
	if total_capacity > 0:
		fill_ratio = total_filled / total_capacity
	else:
		fill_ratio = 0.0

	$Sprite_Grass.modulate.a = fill_ratio
