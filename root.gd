extends Node2D

@onready var boid_manager : BoidManager = $BoidManager

func _ready() -> void:
	boid_manager.spawn_boids()

func _process(delta: float) -> void:
	boid_manager.update_velocity(delta)


