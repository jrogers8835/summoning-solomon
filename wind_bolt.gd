extends CharacterBody2D

@onready var timer = $Timer

var SPEED = 200

var leftFacing : bool
var spawnPos : Vector2

func _ready():
	global_position = spawnPos+Vector2(10*(-1 if leftFacing else 1),0)
	$AnimatedSprite2D.flip_h=leftFacing
	
func _physics_process(delta: float) -> void:
	velocity = Vector2(-SPEED if leftFacing else SPEED,0)
	var collision = move_and_collide(velocity*delta)
	if collision:
		var collider = collision.get_collider()
		if collider.name!="Player":
			collider.hit()
			queue_free()

func _on_Timer_timeout():
	queue_free()
