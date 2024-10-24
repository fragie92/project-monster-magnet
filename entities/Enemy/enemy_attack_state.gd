class_name EnemyAttack extends EnemyState

var animation_player : AnimationPlayer

func ready() -> void:
	
	animation_player = owner.animation_player

func enter() -> void:
	owner.velocity = Vector2.ZERO
	animation_player.stop()
	%StateLabel.text = "Attack" #debug
	
func exit(_next_state: MachineState) -> void:
	pass

func physics_update(_delta: float):
	
	if not animation_player.is_playing():
		animation_player.update_animation("melee_attack", owner.direction)

	
func update(_delta: float):
	
	if not owner.is_attackable:
		if not animation_player.is_playing():
			FSM.change_state_to(Chase)
