extends CharacterBody2D

@export var speed := 100

var direction := Vector2.ZERO

func _physics_process(delta):
	direction = Vector2.ZERO

	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_right"):
		direction.x += 1

	direction = direction.normalized()
	velocity = direction * speed
	move_and_slide()

	_play_animation(direction)

func _play_animation(dir: Vector2):
	var anim_sprite = $AnimatedSprite2D

	if dir == Vector2.ZERO:
		anim_sprite.stop()
		return

	if abs(dir.x) > abs(dir.y):
		anim_sprite.play("right" if dir.x > 0 else "left")
	else:
		anim_sprite.play("down" if dir.y > 0 else "up")
