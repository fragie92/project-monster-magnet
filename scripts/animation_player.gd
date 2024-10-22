extends AnimationPlayer

func update_animation (animation : String, dir : Vector2) -> void:
	var direction : String
	var updated_anim : String
	if dir.x > 0.5:
		direction = "_right"
	elif dir.x < -0.5:
		direction = "_left"
	elif dir.x < 0.5 and dir.y > 0.5:
		direction = "_down"
	elif dir.x < 0.5 and dir.y < -0.5:
		direction = "_up"
		
	updated_anim = animation+direction
	play(updated_anim)
