extends Node2D

@export var mob_scene: PackedScene

func start_game():
	$HUD._close_dialog_box()
	GlobalData._is_game_started=true



func _on_mob_timer_timeout() -> void:

	var mob = mob_scene.instantiate()
	
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	mob.global_position = mob_spawn_location.position + Vector2(0,-10)

	mob.velocity = Vector2(-100,0)
	
	add_child(mob)
