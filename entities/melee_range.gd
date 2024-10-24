extends Area2D

@onready var collision_shape := $CollisionShape2D
@export var melee_range : float = 45.0 # using for detect enemy in range


func _ready():
	collision_shape.shape.radius = melee_range



func _on_body_entered(_body : Player):
	owner.is_attackable = true
	

func _on_body_exited(_body : Player):
	if owner:
		owner.is_attackable = false
