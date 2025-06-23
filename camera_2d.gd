extends Camera2D

@export var follow_speed = 5.0
@export var offset_ahead = 100.0

var player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_parent()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		global_position = global_position.lerp(player.global_position, follow_speed * delta)
