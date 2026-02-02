extends CharacterBody2D

var is_chasing = false
var target = null
var speed = 80

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var explosion_area: Area2D = $explosion_area

var despawn_counter = 0

func _on_detection_area_area_entered(area: Area2D) -> void:
	if not is_chasing:
		target = area
		is_chasing = true
		animated_sprite.play('running')

func _on_detection_area_area_exited(area: Area2D) -> void:
	if area == target:
		target = null
		is_chasing = false
		velocity = Vector2.ZERO

func _physics_process(_delta: float) -> void:
	if is_chasing and target:
		var direction = (target.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		if velocity.x < 0:
			animated_sprite.flip_h = true
		elif velocity.x > 0:
			animated_sprite.flip_h = false
			
	despawn_counter += 1
	if despawn_counter >= 400:
		queue_free()

func _on_explosion_area_area_entered(_area: Area2D) -> void:
	animated_sprite.play('explode')
	explosion_area.queue_free()

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == ('explode'):
		queue_free()
