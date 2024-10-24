class_name PlayerAttack extends PlayerState


func ready() -> void:
	pass

func enter() -> void:
	%"StateLabel".text = "Attack"
	player.play_animation("melee_attack")
	
func exit(_next_state: MachineState) -> void:
	player.is_attacking = false
	
func handle_input(_event: InputEvent):
	pass

func physics_update(_delta: float):
	pass
	
func update(_delta: float):
	
	if not player.animation_player.is_playing():
		if player.direction != Vector2.ZERO:
			FSM.change_state_to(Walk)
		else:
			FSM.change_state_to(Idle)

	
