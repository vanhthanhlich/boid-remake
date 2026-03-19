class_name Boid
extends Node2D

var velocity : Vector2 
var MAX_SPEED : float = 300
var speed : float
var viewport_size : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	viewport_size = get_viewport_rect().size

	velocity = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	speed = 300

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(position + velocity)
	position += velocity.normalized() * speed * delta

	if position.x > viewport_size.x:
		position.x = 0
	if position.x < 0:
		position.x = viewport_size.x

	if position.y > viewport_size.y:
		position.y = 0
	if position.y < 0:
		position.y = viewport_size.y




	
