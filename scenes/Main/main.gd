extends Node2D

@onready var spawner: Spawner = $Spawner


func _enter_tree() -> void:
	SignalHub.on_game_started.connect(game_started)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_started() -> void:
	spawner.timer.start()
