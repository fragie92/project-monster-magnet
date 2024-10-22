extends Area2D

@onready var collision_shape := $CollisionShape2D
@export var detection_range : float # using for detect enemy in range


func _ready():
	collision_shape.shape.radius = detection_range
	
