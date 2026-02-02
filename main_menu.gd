extends Control

@onready var music: AudioStreamPlayer2D = $music

func _on_play_button_pressed() -> void:
	TransitionScene.transition()
	await TransitionScene._on_transition_finished
	get_tree().change_scene_to_file("res://game.tscn")
	global.has_card = false
	global.card_countdown = 200
	global.summon_charge = 0
	global.player_health = 6
	global.can_take_damage = true
	global.player_is_dead = false
	global.enemies_killed = 0

func _on_quit_button_pressed() -> void:
	TransitionScene.transition()
	await TransitionScene._on_transition_finished
	get_tree().quit()

func _on_music_finished() -> void:
	music.play()
