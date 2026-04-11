extends CharacterBody2D


class_name Player

@export var gravity: float = 600.0
@export var jump_force: float = -400.0
@export var max_speed: float = 400.0
@export var roataion_speed: float = 2.0


func _physics_process(delta: float) -> void:
	# Apply gravity
	velocity.y += gravity * delta
	velocity.y = min(velocity.y, max_speed)
	
	# Check for jump input
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_force
		rotation = deg_to_rad(-30)
	
	# Move the player when falling
	move_and_slide()
	
	# Rotate the player
	rotate_player(delta)


func rotate_player(delta: float) -> void:
	if velocity.y > 0 and rotation < deg_to_rad(90):
		rotation += roataion_speed * delta
