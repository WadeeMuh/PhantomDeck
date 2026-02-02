extends CharacterBody2D

var health = 3
var speed = 70
var player = null

func _on_hitbox_area_entered(_area: Area2D) -> void:
	health -= 1

func _process(_delta: float) -> void:
	if health <= 0:
		global.summon_charge += 1
		global.enemies_killed += 1
		queue_free()
	
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()

func _on_detection_area_body_entered(body: Node2D) -> void:
	player = body

func _on_detection_area_body_exited(body: Node2D) -> void:
	if body == player:
		player = null
		velocity = Vector2.ZERO

func _on_rabbit_explosion_area_area_entered(_area: Area2D) -> void:
	global.summon_charge += 1
	global.enemies_killed += 1
	queue_free()
