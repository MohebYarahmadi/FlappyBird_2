extends Node2D


@export var move_speed: float = 150.0


func _process(delta: float) -> void:
	# We use process because the parent node is Node2D and nothing to do
	# with the physics
	position.x -= move_speed * delta


func _ready() -> void:
	SignalHub.on_player_collide.connect(plane_crashed)


func _on_top_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	SignalHub.emit_on_player_collide()
	print('Top Collision')


func _on_bottom_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	SignalHub.emit_on_player_collide()
	print("Bottom Collision")


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
