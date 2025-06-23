extends StaticBody2D

var trash_bin

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite_Grass.modulate.a = 0
	trash_bin = get_tree().root.get_node("Main/TrashBin")
	trash_bin.connect("fill_updated", Callable(self, "update_state"))

func update_state(ratio, scene):
	print(ratio)
	$Sprite_Grass.modulate.a = ratio
