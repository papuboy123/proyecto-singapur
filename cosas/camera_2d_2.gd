	if Input.is_key_pressed(KEY_CTRL) and is_on_floor():
		RUN = true
		SPEED = 800
	else:
		RUN = false
		SPEED = 400
		
	if Input.is_key_pressed(KEY_CTRL) and not is_on_floor():
		if  RUN:
			pass
		else:
			GRAV =5500
			velocity.y = GRAV
			print("slam")
			pass
	else:
		GRAV = 1200
		velocity.y += GRAV * delta
