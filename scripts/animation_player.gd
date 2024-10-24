extends AnimationPlayer

var last_dir : String ="_right"
var current_dir : String


func update_animation (animation : String, dir : Vector2) -> void:
	var updated_anim : String

	if dir.x > 0.5:
		current_dir = "_right"
		last_dir = current_dir
	elif dir.x < -0.5:
		current_dir = "_left"
		last_dir = current_dir
		
	elif dir.x < 0.5 and dir.y > 0.5:
		current_dir = "_down"
		last_dir = current_dir
		
	elif dir.x < 0.5 and dir.y < -0.5:
		current_dir = "_up"
		last_dir = current_dir
		
	elif dir == Vector2.ZERO:
		current_dir = last_dir
		
	updated_anim = animation+current_dir
	play(updated_anim)
