extends Node2D

@onready var card_spawn: Marker2D = $"card spawn"
@onready var player: CharacterBody2D = $player
@onready var rabbit_card: Sprite2D = $"player/rabbit card"

@onready var health_display: AnimatedSprite2D = $"player/health display"

@onready var music: AudioStreamPlayer2D = $music

var mouse_pos: Vector2

var card_path = preload('res://card.tscn')
var current_card: Node2D = null

var rabbit_path = preload("res://rabbit.tscn")

var hp5 = false
var hp4 = false
var hp3 = false
var hp2 = false
var hp1 = false
var hp0 = false

var ghost_path = preload("res://ghost.tscn")

var ghost_spawn_counter: int = 0

@onready var ghost_spawner_1: Marker2D = $"ghost spawner1"
@onready var ghost_spawner_2: Marker2D = $"ghost spawner2"
@onready var ghost_spawner_3: Marker2D = $"ghost spawner3"
@onready var ghost_spawner_4: Marker2D = $"ghost spawner4"
@onready var ghost_spawner_5: Marker2D = $"ghost spawner5"
@onready var ghost_spawner_6: Marker2D = $"ghost spawner6"
@onready var ghost_spawner_7: Marker2D = $"ghost spawner7"
@onready var ghost_spawner_8: Marker2D = $"ghost spawner8"

var ghost1_spawned = false
var ghost2_spawned = false
var ghost3_spawned = false
var ghost4_spawned = false
var ghost5_spawned = false
var ghost6_spawned = false
var ghost7_spawned = false
var ghost8_spawned = false

@onready var score: Label = $player/score

func _ready() -> void:
	rabbit_card.visible = false

func _physics_process(_delta: float) -> void:
	mouse_pos = get_global_mouse_position()
	card_spawn.global_position = player.global_position
	
	if global.card_countdown < 200 and global.player_health > 0:
		global.card_countdown += 1
	
	if global.card_countdown >= 200 and not global.has_card:
		current_card = card_path.instantiate()
		get_parent().add_child(current_card)
		global.has_card = true
	
	if current_card:
		current_card.global_position = card_spawn.global_position
	
	if global.has_card and Input.is_action_pressed('shoot') and current_card:
		global.has_card = false
		global.card_countdown = 0
		current_card = null
	if global.summon_charge >= 3:
		rabbit_card.visible = true
	
	if global.summon_charge >= 3:
		if Input.is_action_just_pressed('summon'):
			var rabbit = rabbit_path.instantiate()
			get_parent().add_child(rabbit)
			rabbit.global_position = mouse_pos
			global.summon_charge = 0
			rabbit_card.visible = false
	
	if global.player_health == 5 and not hp5:
		health_display.play('5')
		hp5 = true
	elif global.player_health == 4 and not hp4:
		health_display.play('4')
		hp4 = true
	elif global.player_health == 3 and not hp3:
		health_display.play('3')
		hp3 = true
	elif global.player_health == 2 and not hp2:
		health_display.play('2')
		hp2 = true
	elif global.player_health == 1 and not hp1:
		health_display.play('1')
		hp1 = true
	elif global.player_health == 0 and not hp0:
		health_display.play('0')
		hp0 = true
		
	ghost_spawn_counter += 1
	if ghost_spawn_counter >= 300 and not ghost1_spawned:
		var ghost1 = ghost_path.instantiate()
		get_parent().add_child(ghost1)
		ghost1.global_position = ghost_spawner_1.global_position
		ghost1_spawned = true
		
	elif ghost_spawn_counter >= 450 and not ghost2_spawned:
		var ghost2 = ghost_path.instantiate()
		get_parent().add_child(ghost2)
		ghost2.global_position = ghost_spawner_2.global_position
		ghost2_spawned = true
		
	elif ghost_spawn_counter >= 600 and not ghost3_spawned:
		var ghost3 = ghost_path.instantiate()
		get_parent().add_child(ghost3)
		ghost3.global_position = ghost_spawner_3.global_position
		ghost3_spawned = true
		
	elif ghost_spawn_counter >= 750 and not ghost4_spawned:
		var ghost4 = ghost_path.instantiate()
		get_parent().add_child(ghost4)
		ghost4.global_position = ghost_spawner_4.global_position
		ghost4_spawned = true
		
	elif ghost_spawn_counter >= 900 and not ghost5_spawned:
		var ghost5 = ghost_path.instantiate()
		get_parent().add_child(ghost5)
		ghost5.global_position = ghost_spawner_5.global_position
		ghost5_spawned = true
		
	elif ghost_spawn_counter >= 1050 and not ghost6_spawned:
		var ghost6 = ghost_path.instantiate()
		get_parent().add_child(ghost6)
		ghost6.global_position = ghost_spawner_6.global_position
		ghost6_spawned = true
		
	elif ghost_spawn_counter >= 1200 and not ghost7_spawned:
		var ghost7 = ghost_path.instantiate()
		get_parent().add_child(ghost7)
		ghost7.global_position = ghost_spawner_7.global_position
		ghost7_spawned = true
		
	elif ghost_spawn_counter >= 1350 and not ghost8_spawned:
		var ghost8 = ghost_path.instantiate()
		get_parent().add_child(ghost8)
		ghost8.global_position = ghost_spawner_8.global_position
		ghost8_spawned = true

		ghost_spawn_counter = 0
		ghost1_spawned = false
		ghost2_spawned = false
		ghost3_spawned = false
		ghost4_spawned = false
		ghost5_spawned = false
		ghost6_spawned = false
		ghost7_spawned = false
		ghost8_spawned = false
	
	score.text = str(global.enemies_killed)
	
	if global.player_is_dead:
		global.player_is_dead = false
	
func _on_health_display_animation_finished() -> void:
	if health_display.animation == '5' or health_display.animation == '4' or health_display.animation == '3' or \
	health_display.animation == '2' or health_display.animation == '1':
		global.can_take_damage = true

func _on_music_finished() -> void:
	music.play()
