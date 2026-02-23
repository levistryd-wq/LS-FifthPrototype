extends Node2D

@export var ball_scene: PackedScene
@export var spawn_position: Marker2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_position = $Marker2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_spawn_timer_timeout():
	var ball = ball_scene.instantiate()
	ball.global_position = spawn_position.global_position
	get_tree().current_scene.add_child(ball)
