extends TileMapLayer

var trash_bin

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 1
	trash_bin = get_tree().root.get_node("Main/TrashBin1")
	trash_bin.connect("fill_updated", Callable(self, "update_state"))

func update_state(ratio, scene):
	print(ratio)
	modulate.a = 1 - ratio
