extends CharacterBody2D

var is_thrown = false
var is_seeking_mouse = true
var throw_speed = 220
var rotation_speed = 10
var card_number: int
var mouse_pos: Vector2

var card_break: int = 0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

@onready var hurtbox: Area2D = $hurtbox

func _ready() -> void:
	card_number = randi_range(0, 51)
	animated_sprite.frame = card_number

func _physics_process(_delta: float) -> void:
	mouse_pos = get_global_mouse_position()
	
	if not is_thrown:
		look_at(mouse_pos)
		
		if Input.is_action_just_pressed("shoot"):
			throw_card()
	else:
		if is_seeking_mouse:
			look_at(mouse_pos)
			var to_mouse = mouse_pos - global_position
			if to_mouse.length() < 10:
				is_seeking_mouse = false
				throw_speed += 300
			else:
				velocity = to_mouse.normalized() * throw_speed
		else:
			velocity = velocity.normalized() * throw_speed
		
		move_and_slide()
	
	if card_break >= 10 or global.player_health <= 0:
		queue_free()

func throw_card():
	is_thrown = true
	is_seeking_mouse = true
	hurtbox.set_collision_layer_value(1, true)
	hurtbox.set_collision_mask_value(1, true)
	global.has_card = false
	global.card_countdown = 0
	var to_mouse = mouse_pos - global_position
	velocity = to_mouse.normalized() * throw_speed

func _on_hurtbox_area_entered(_area: Area2D) -> void:
	card_break += 1
