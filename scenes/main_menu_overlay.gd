extends CanvasLayer

@onready var credits_scene = get_tree().root.get_node("Main/CreditsScene")

func _process(delta: float) -> void:
	if Input.is_action_pressed("escape_to_menu"):
		self.visible = true
		Inventory.game_is_paused = true

func _on_button_pressed() -> void:
	credits_scene.visible = true

func _on_button_2_pressed() -> void:
	Inventory.game_is_paused = false
	print(self)
	self.visible = false

func _on_button_3_pressed() -> void:
	get_tree().quit()
