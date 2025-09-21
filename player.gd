extends CharacterBody2D

@export var speed := 100

var direction := Vector2.ZERO

var current_skin : String = GameSettings.skin_name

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
	var anim_sprite: AnimatedSprite2D
	
	if current_skin == "male":
		anim_sprite = $male
		$female.visible = false
	else:
		anim_sprite = $female 
		$male.visible = false
	#anim_sprite.visible = false
	
	if abs(dir.x) > abs(dir.y):
		anim_sprite.play(current_skin + "_right" if dir.x > 0 else current_skin + "_left")
	elif dir == Vector2.ZERO:
		anim_sprite.play(current_skin + "_idle")
	else:
		anim_sprite.play(current_skin + "_down" if dir.y > 0 else current_skin + "_up")

#func _on_airplane_body_entered(body: Node2D) -> void:
	#if body.name == "Player":  # або перевір на тип
		#print("Гравець зіткнувся з літаком!")
		## Наприклад, сцена програшу:
		#get_tree().change_scene_to_file("res://YouLost.tscn")
		
@onready var pause_menu = $PauseMenu

#func _input(event):
	#if event.is_action_pressed("ui_cancel"):  # За замовчуванням — Esc
		#toggle_pause()
#
#func toggle_pause():
	##get_tree().paused = not get_tree().paused
	##pause_menu.visible = get_tree().paused
	
