
extends CharacterBody2D


var SPEED = 500.0
const JUMP_VELOCITY = -700.0
var GRAV = 1200
var RUN = false


func _physics_process(delta: float) -> void:
	
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() :
		velocity.y = JUMP_VELOCITY
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	"""
	if Input.is_key_pressed(KEY_CTRL) and is_on_floor():
		RUN = true
		SPEED = 800
	else:
		RUN = false
		SPEED = 400
		
	if Input.is_key_pressed(KEY_CTRL) and not is_on_floor() and RUN== false:
		GRAV =5500
		velocity.y = GRAV
		print("slam")
	else:
		GRAV = 1200
		velocity.y += GRAV * delta
	"""
	if Input.is_key_pressed(KEY_CTRL)and is_on_floor():
		RUN = true
		SPEED=800
	else: 
		if RUN==true:
			pass
		else:
			GRAV =5500
			velocity.y = GRAV
			print("slam")
	if is_on_floor():
		print("piso")
	else:
		print("aire")
	move_and_slide()
