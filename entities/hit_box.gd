extends Area2D


func _on_body_entered(body : Entity):
	if body.has_method("take_damage"):
		body.take_damage(10)
