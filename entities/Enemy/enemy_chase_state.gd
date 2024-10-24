class_name Chase extends EnemyState

@export var max_distance_to_target : int = 500 # treshold for distance

var animation_player : AnimationPlayer
var direction : Vector2
var target : Player

func ready() -> void:
	animation_player = owner.animation_player
	
func enter() -> void:
	target = owner.target
	%StateLabel.text = "Chase"

func exit(_next_state: MachineState) -> void:
	target = null
	
func physics_update(_delta: float):
		owner.velocity = owner.direction * owner.move_speed
		owner.move_and_slide()
		animation_player.update_animation("walk", owner.direction)


func update(_delta: float):
	#checks the distance between enemy to player
	#if distance greater than max, stop chasing switch back to wander state
	if owner.distance_between_target() > max_distance_to_target:
		FSM.change_state_to(Wander)
	if owner.is_attackable:
		FSM.change_state_to(EnemyAttack)
	
