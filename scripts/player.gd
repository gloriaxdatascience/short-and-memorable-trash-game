extends CharacterBody2D
const WALK_SPEED = 200
const BIKE_SPEED = 400
const JUMP_VELOCITY = -200.0
var trash_bin
var ladder
var player_position
var upland
var SPEED = WALK_SPEED

@onready var sprite_on_foot = $sprite_on_foot
@onready var sprite_on_bike = $sprite_on_bike

var on_bike = false
var bike_node = null
var holding_item = false

var can_get_off_bike = false

func _ready() -> void:
	#trash_bin = get_tree().root.get_node("Main/TrashBin")
	#ladder = get_tree().root.get_node("Main/InteractiveLadder")
	player_position = position
	upland = get_tree().root.get_node("Main/TrueUplandLayer")
	
func _physics_process(delta: float) -> void:
	if Inventory.game_is_paused: return
	
	update_animation()
	if velocity.x < 0:
		sprite_on_foot.flip_h = false
		sprite_on_bike.flip_h = false
	elif velocity.x > 0:
		sprite_on_foot.flip_h = true
		sprite_on_bike.flip_h = true
		
	#if Input.is_action_just_pressed("escape_to_menu"):
		#get_tree().quit()
	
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
		if not ladder.is_broken and ladder.player_in_range and not on_bike:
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
	
	if on_bike and Input.is_action_just_pressed("exit_bike") and can_get_off_bike and is_on_floor():
		exit_bike()
	if Input.is_action_just_released("mount_bike"):
		can_get_off_bike = true
		
	

func set_ladder(cur_ladder : Area2D):
	ladder = cur_ladder

func enter_bike():
	on_bike = true
	SPEED = BIKE_SPEED
	can_get_off_bike = false # To not get straight off

func exit_bike():
	on_bike = false
	SPEED = WALK_SPEED
	# This places the bike to where the player left it
	if bike_node:
		var offset = Vector2(0, 8) # Place the bike down on the ground and not in the air
		bike_node.global_position = global_position + offset
		bike_node.show()
		bike_node = null # Remove the player-bike link

func update_animation():
	if on_bike:
		sprite_on_foot.hide()
		sprite_on_bike.show()
		if velocity.length() > 10:
			sprite_on_bike.play("bikeRide")
		else:
			sprite_on_bike.play("bikeIdle")
	else:
		sprite_on_foot.show()
		sprite_on_bike.hide()
		if holding_item:
			if velocity.length() > 10:
				sprite_on_foot.play("holdWalk")
			else:
				sprite_on_foot.play("holdIdle")
		else:
			if velocity.length() > 10:
				sprite_on_foot.play("walk")
			else:
				sprite_on_foot.play("idle")
