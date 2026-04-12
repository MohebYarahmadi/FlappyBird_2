extends Node


signal on_game_started
signal on_player_collide


func emit_on_game_started() -> void:
	on_game_started.emit()


func emit_on_player_collide() -> void:
	on_player_collide.emit()
