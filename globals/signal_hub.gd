extends Node


signal on_game_started


func emit_on_game_started() -> void:
	on_game_started.emit()
