extends CharacterBody2D

@onready var main = get_tree().get_root().get_node("Town 2")
@onready var wind_bolt = load("res://wind_bolt.tscn")

const SPEED = 200.0
const JUMP_VELOCITY = -400.0

var _is_on_floor = true
var _is_attacking = false

func _physics_process(delta: float) -> void:
	if not GlobalData._is_game_started:
		return
	#var _is_kicking = $CollisionShape2D/AnimatedSprite2D.animation.ends_with("kick") and _is_attacking
	if not is_on_floor():
		velocity.y += GlobalData.GRAVITY*delta
		if velocity.y > 0 and not _is_attacking:
			$CollisionShape2D/AnimatedSprite2D.play("player_fall")
		if Input.is_action_just_pressed("kick") and not _is_attacking:
			_is_attacking = true
			$CollisionShape2D/AnimatedSprite2D.play("player_flying_kick")
			shoot($CollisionShape2D/AnimatedSprite2D.flip_h==true)
	else:
		_is_on_floor=true
		if Input.is_action_pressed("moveRight") and not _is_attacking:
			velocity.x=SPEED
			$CollisionShape2D/AnimatedSprite2D.play("player_walk")
			$CollisionShape2D/AnimatedSprite2D.flip_h=false
		elif Input.is_action_pressed("moveLeft") and not _is_attacking:
			velocity.x=SPEED*-1
			$CollisionShape2D/AnimatedSprite2D.play("player_walk")
			$CollisionShape2D/AnimatedSprite2D.flip_h=true
		elif Input.is_action_pressed("crouch"):
			velocity.x=0
			if not _is_attacking:
				if Input.is_action_just_pressed("kick"):
					_is_attacking = true
					$CollisionShape2D/AnimatedSprite2D.play("player_crouch_kick")
					shoot($CollisionShape2D/AnimatedSprite2D.flip_h==true)
				else:
					$CollisionShape2D/AnimatedSprite2D.play("player_crouch")
		else :
			velocity.x=0
			if not _is_attacking:
				if Input.is_action_just_pressed("kick"):
					_is_attacking = true
					$CollisionShape2D/AnimatedSprite2D.play("player_kick")
					shoot($CollisionShape2D/AnimatedSprite2D.flip_h==true)
				elif Input.is_action_just_pressed("punch"):
					_is_attacking = true
					$CollisionShape2D/AnimatedSprite2D.play("player_punch")
					shoot($CollisionShape2D/AnimatedSprite2D.flip_h==true)
				else:
					$CollisionShape2D/AnimatedSprite2D.play("player_idle")
		
		
	if Input.is_action_just_pressed("jump") and _is_on_floor and not _is_attacking:
		$CollisionShape2D/AnimatedSprite2D.play("player_jump")
		velocity.y=JUMP_VELOCITY
		_is_on_floor=false
		
	move_and_slide()

func _on_AnimatedSprite2D_animation_finished():
	if $CollisionShape2D/AnimatedSprite2D.animation.ends_with("kick") or $CollisionShape2D/AnimatedSprite2D.animation.ends_with("punch"):
		_is_attacking=false;
		
func shoot(isLeftFacing):
	await get_tree().create_timer(0.5).timeout
	var bolt = wind_bolt.instantiate()
	bolt.leftFacing=isLeftFacing
	bolt.spawnPos=$CollisionShape2D/AnimatedSprite2D.global_position
	main.add_child.call_deferred(bolt)
