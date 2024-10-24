class_name Enemy extends Entity

@export var animation_player : AnimationPlayer

@export var move_speed : float = 100

var target : Player #auto assign from Wander State if player touch DetectionRange
var spawn_position : Vector2 #auto assign from Wander State when read
var direction : Vector2
var is_attackable : bool = false

func _ready():
	assert (animation_player, "AnimationPlayer not Assigned! Check 'Enemy' inspector")
	health = 50
	
func _process(_delta):
		#update direction
		if target:
			direction = position.direction_to(target.position)

func _physics_process(_delta):
	pass
	
	
func distance_between_target() -> float:
	var distance : float
	distance = position.distance_to(target.position)
	return distance
