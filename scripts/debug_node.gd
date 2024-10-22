extends Control

@onready var direction_label = $DirectionLabel

func debug_direction(dir: Vector2):
	
	if dir.x > 0.5 and (dir.y < 0.5 and dir.y > -0.5):
		direction_label.text = "E"
	elif dir.x < -0.5 and (dir.y < 0.5 and dir.y > -0.5):
		direction_label.text = "W"
	elif dir.y > 0.5 and (dir.x < 0.5 and dir.x > -0.5):
		direction_label.text = "S"
	elif dir.y < -0.5 and (dir.x < 0.5 and dir.x > -0.5):
		direction_label.text = "N"


func _process(_delta):
	debug_direction(owner.direction)
