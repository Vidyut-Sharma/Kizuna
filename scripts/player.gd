extends CharacterBody2D
@export var speed: float = 100.0
@export var direction = 0

func _ready():
	$Camera2D2.screen_shake(1,999999.0)
func _physics_process(delta):
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()
	
	if velocity.x != 0 :
		$AnimatedSprite2D.play("side")
	else:
		$AnimatedSprite2D.play("front")
		
	if velocity.y < 0 :
		$AnimatedSprite2D.play("back")
		
	#flip h
	if direction.x < 0 :
		$AnimatedSprite2D.flip_h = true
	elif direction.x > 0 :
		$AnimatedSprite2D.flip_h = false

	

	
