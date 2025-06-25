extends CanvasLayer

@onready var main_scene = get_tree().root.get_node("Main/MainMenu")

func _on_button_2_pressed() -> void:
	self.visible = false
	main_scene.visible = true
