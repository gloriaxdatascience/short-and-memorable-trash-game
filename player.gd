extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var trash_bin
var ladder
var player_position
var upland

func _ready() -> void:
	#trash_bin = get_tree().root.get_node("Main/TrashBin")
	#ladder = get_tree().root.get_node("Main/InteractiveLadder")
	player_position = position
	upland = get_tree().root.get_node("Main/TrueUplandLayer")
	
func _physics_process(delta: float) -> void:
	
	if is_on_floor() or player_position.y:
		var horizontal_direction := Input.get_axis("ui_left", "ui_right")
		if horizontal_direction:
			velocity.x = horizontal_direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if ladder != null:
		if not ladder.is_broken and ladder.player_in_range:
			upland.collision_enabled = false
			
			var vertical_direction := Input.get_axis("ui_up", "ui_down")
			if vertical_direction:
				velocity.y = vertical_direction * SPEED
			else:
				velocity.y = move_toward(velocity.y, 0, SPEED)
		else:
			upland.collision_enabled = true
				
	move_and_slide()		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

func set_ladder(cur_ladder : Area2D):
	ladder = cur_ladder
