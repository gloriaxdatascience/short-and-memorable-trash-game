extends TileMapLayer

@export var number_of_scene := 1
#var trash_bin
var trash_bins: Array[Node] = []
var bin_ratios: Dictionary = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 1
	#trash_bin = get_tree().root.get_node("Main/TrashBin%d" % number_of_scene)
	#trash_bin.connect("fill_updated", Callable(self, "update_state"))
	
	for child in get_tree().root.get_node("Main").get_children():
		if child.name.begins_with("TrashBin%d" % number_of_scene):
			trash_bins.append(child)
			child.connect("fill_updated", Callable(self, "update_state"))

#func update_state(ratio, scene):
	#if number_of_scene == scene:
		#modulate.a = 1 - ratio

func update_state(ratio, scene, sender):
	if scene != number_of_scene:
		return

	
	bin_ratios[sender] = ratio

	var total_filled := 0.0
	var total_capacity := 0.0

	for bin in trash_bins:
		var filled = bin_ratios.get(bin, 0.0) * bin.capacity
		total_filled += filled
		total_capacity += bin.capacity

	var fill_ratio: float
	if total_capacity > 0:
		fill_ratio = total_filled / total_capacity
	else:
		fill_ratio = 0.0
		
	print(ratio)

	modulate.a = 1 - fill_ratio
