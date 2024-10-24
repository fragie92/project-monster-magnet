class_name Walk extends PlayerState


func ready() -> void:
	pass

func enter() -> void:
	%"StateLabel".text = "Walk"

func exit(_next_state: MachineState) -> void:
	
	player.animation_player.stop()
	
func handle_input(_event: InputEvent):
	pass

func physics_update(_delta: float):
	player.move()
	player.handle_move_animation()
	#player.animation_player.update_animation("walk", player.direction)

	
func update(_delta: float):
	
	if player.direction == Vector2.ZERO:
		FSM.change_state_to(Idle)
	elif player.is_attacking:
		FSM.change_state_to(PlayerAttack)
	
