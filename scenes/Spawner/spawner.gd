extends Node2D


class_name Spawner


const OBSTACLE = preload("uid://cv151j15yijxu")

@onready var timer: Timer = $Timer


func create_obstacle() -> void:
	var obs = OBSTACLE.instantiate()
	
	var viewport: Rect2 = get_viewport_rect()
	obs.position.x = viewport.end.x + 150
	
	var half: float = viewport.size.y / 2
	obs.position.y = randf_range(half + 130, half - 130)
	
	add_child(obs)
	

func destroy_obstacle() -> void:
	pass


func _on_timer_timeout() -> void:
	create_obstacle()
