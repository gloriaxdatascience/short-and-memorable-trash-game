extends TileMapLayer

@export var number_of_scene := 1
var trash_bin

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 1
	trash_bin = get_tree().root.get_node("Main/TrashBin%d" % number_of_scene)
	trash_bin.connect("fill_updated", Callable(self, "update_state"))

func update_state(ratio, scene):
	if number_of_scene == scene:
		modulate.a = 1 - ratio
