extends CharacterBody2D

@export var speed: float = 100.0
var swing_speed: float = -300.0
@onready var Player = $"../Player"
@onready var Hammer = $"Hammer"
var hammer_distance: float = 80

func _init() -> void:
	add_to_group("enemy")

func _physics_process(delta: float) -> void:
	if Player:
		$CollisionShape2D.look_at(Player.global_position)
		$Sprite2D.look_at(Player.global_position)
		
		var direction = (Player.global_position - position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		Hammer.position = direction * hammer_distance
		
		if Hammer.global_position.x - global_position.x > 0:
			Hammer.flip_h = true
		else:
			Hammer.flip_h = false
	
	# Hammer animation
	
	Hammer.global_rotation_degrees += swing_speed * delta
	if Hammer.rotation_degrees < -50:
		swing_speed = 300
	elif Hammer.rotation_degrees > 50:
		swing_speed = -300




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == $"../Player":
		body.call_deferred("queue_free")
		get_tree().call_deferred("reload_current_scene")
