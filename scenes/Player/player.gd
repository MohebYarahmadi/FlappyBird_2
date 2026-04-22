extends CharacterBody2D


class_name Player

@export var gravity: float = 600.0
@export var jump_force: float = -400.0
@export var max_speed: float = 400.0
@export var roataion_speed: float = 2.0

var _is_started: bool = false
var _should_process_input: bool = true


func _physics_process(delta: float) -> void:
	# Check for jump input
	if Input.is_action_just_pressed("ui_accept") and _should_process_input == true:
		velocity.y = jump_force
		rotation = deg_to_rad(-30)
		if not _is_started:
			_is_started = true
			SignalHub.emit_on_game_started()
		
	if not _is_started:
		return
		
	# Apply gravity
	velocity.y += gravity * delta
	velocity.y = min(velocity.y, max_speed)
	
	
	# Move the player when falling
	move_and_slide()	# Internal Function to move the body based on Velocity
	
	# Rotate the player
	rotate_player(delta)


func rotate_player(delta: float) -> void:
	if velocity.y > 0 and rotation < deg_to_rad(90):
		rotation += roataion_speed * delta


func stop_movement() -> void:
	_should_process_input = false


func stop_gravity() -> void:
	gravity = 0
	velocity = Vector2.ZERO
