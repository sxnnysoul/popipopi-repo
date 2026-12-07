extends Node2D

@export var EnemyScene : PackedScene
@onready var Player = $"../Player"


func _on_timer_timeout() -> void:
	var enemy = EnemyScene.instantiate()
	enemy.global_position = Vector2(randi_range(0, 1200), randi_range(0, 1200))
	while enemy.global_position.distance_to(Player.global_position) < 300:
		enemy.global_position = Vector2(randi_range(0, 1200), randi_range(0, 1200))
	add_sibling(enemy)
	
