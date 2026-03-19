class_name BoidManager
extends Node2D

@export var boid_number : int = 20
@onready var boid_scene = preload("res://boid.tscn")
var boid_array : Array[Boid]

var COHESION_SCALE : float = 2.5
var SEPARATION_SCALE : float = 3
var ALIGNMENT_SCALE : float = 2

var viewport_size : Vector2

func _ready() -> void:
	viewport_size = get_viewport_rect().size

func spawn_boids() -> void:
	for i in range(0, boid_number) :
		var boid = boid_scene.instantiate() as Boid
		boid.position = Vector2(
			randf_range(0, viewport_size.x), 
			randf_range(0, viewport_size.y))
		
		boid_array.append(boid)
		get_parent().add_child(boid)

func update_velocity(delta: float) -> void:
	
	for i in range(boid_number):
		var v : Vector2 = Vector2.ZERO
		v += alignment_rule(boid_array[i])
		v += cohesion_rule(boid_array[i])
		v += separation_rule(boid_array[i])

		boid_array[i].velocity = lerp(boid_array[i].velocity, v, delta)
		# boid_array[i].velocity += v
		boid_array[i].velocity = boid_array[i].velocity.normalized()



func alignment_rule(b : Boid) -> Vector2:
	var v : Vector2 = Vector2.ZERO

	for boid in boid_array:
		if boid == b:
			continue
		v += boid.velocity

	v /= boid_number - 1
	return (v - b.velocity).normalized() * ALIGNMENT_SCALE


func separation_rule(b : Boid) -> Vector2:
	var v : Vector2 = Vector2.ZERO

	for boid in boid_array:
		if boid == b or b.position.distance_to(boid.position) > 100:
			continue
		v += (b.position - boid.position).normalized() * (100 - b.position.distance_to(boid.position))
	
	return v.normalized() * SEPARATION_SCALE 

func cohesion_rule(b : Boid) -> Vector2:
	var v : Vector2 = Vector2.ZERO

	for boid in boid_array:
		v += boid.position
	
	v /= (boid_number)
	return (v - b.position).normalized()  * COHESION_SCALE


func _on_cohesion_slider_value_changed(value: float) -> void:
	COHESION_SCALE = value	

func _on_aligment_slider_value_changed(value: float) -> void:
	ALIGNMENT_SCALE = value

func _on_separation_slider_value_changed(value: float) -> void:
	SEPARATION_SCALE = value
