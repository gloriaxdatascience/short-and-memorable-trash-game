extends Control

@onready var base_texture = $BaseTexture
@onready var overlay_texture = $OverlayTexture

func set_base_texture(texture):
	base_texture.texture = texture
	
func set_overlay_texture(texture):
	overlay_texture.texture = texture
