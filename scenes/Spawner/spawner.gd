extends Node2D


class_name Spawner


const OBSTACLE = preload("uid://cv151j15yijxu")

@onready var timer: Timer = $Timer


func create_obstacle() -> void:
	var obs = OBSTACLE.instantiate()
	obs.SignalHub.on_player_collide.connect(plane_crashed)
	
	var viewport: Rect2 = get_viewport_rect()
	obs.position.x = viewport.end.x + 150
	
	var half: float = viewport.size.y / 2
	obs.position.y = randf_range(half + 130, half - 130)
	
	add_child(obs)


func _on_timer_timeout() -> void:
	create_obstacle()


func plane_crashed() -> void:
	pass
