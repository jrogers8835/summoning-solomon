extends CharacterBody2D

@export var SPEED = 100

func _ready():
	$AnimatedSprite2D.play()
	

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GlobalData.GRAVITY*delta
	else:
		velocity.x = -SPEED
	move_and_slide()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func hit():
	GlobalData.increaseScore(1)
	queue_free()
