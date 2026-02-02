extends CharacterBody2D

var can_move = true
var idle_var = 's'
var moving = false
var speed = 100

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var enemies_in_hitbox: int = 0

var death_animation_played: bool = false

func _process(_delta: float) -> void:
	if global.player_health <= 0 and not death_animation_played:
		animated_sprite.play('death')
		death_animation_played = true
	
	if enemies_in_hitbox >= 1:
		if global.can_take_damage:
			global.player_health -= 1
			global.can_take_damage = false
	
	if can_move and global.player_health > 0:
		
		velocity = Vector2.ZERO
		
		if Input.is_action_pressed('move_up'):
			velocity.y = - speed
			idle_var = 'w'
		if Input.is_action_pressed('move_down'):
			velocity.y = speed
			idle_var = 's'
		if Input.is_action_pressed('move_left'):
			velocity.x = - speed
			idle_var = 'a'
		if Input.is_action_pressed('move_right'):
			velocity.x = speed
			idle_var = 'd'
		
		if velocity.x != 0 and velocity.y != 0:
			velocity = velocity.normalized() * speed
		
		moving = velocity != Vector2.ZERO
		
		move_and_slide()
	
	if not moving and global.player_health > 0:
		if idle_var == 'w':
			animated_sprite.play("idle_up")
			animated_sprite.flip_h = false
		if idle_var == 'a':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = true
		if idle_var == 's':
			animated_sprite.play("idle_down")
			animated_sprite.flip_h = false
		if idle_var == 'd':
			animated_sprite.play("idle_side")
			animated_sprite.flip_h = false
	else:
		if velocity.x < 0 and global.player_health > 0:
			animated_sprite.play("move_side")
			animated_sprite.flip_h = true
		elif velocity.x > 0 and global.player_health > 0:
			animated_sprite.play("move_side")
			animated_sprite.flip_h = false
		elif velocity.y < 0 and global.player_health > 0:
			animated_sprite.play("move_up")
			animated_sprite.flip_h = false
		elif velocity.y > 0 and global.player_health > 0:
			animated_sprite.play("move_down")
			animated_sprite.flip_h = false

func _on_hitbox_area_entered(_area: Area2D) -> void:
	enemies_in_hitbox += 1

func _on_hitbox_area_exited(_area: Area2D) -> void:
	enemies_in_hitbox -= 1

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == 'death':
		global.player_is_dead = true
		TransitionScene.transition()
		await TransitionScene._on_transition_finished
		get_tree().change_scene_to_file("res://main_menu.tscn")
