class_name Idle extends PlayerState


func ready() -> void:
	pass
	
func enter() -> void:
	%StateLabel.text = "Idle"
	owner.stop()
	owner.handle_idle_animation()
	
func exit(_next_state: MachineState) -> void:
	pass
	
func handle_input(_event: InputEvent):
	pass


func physics_update(_delta: float):
	pass
	
func update(_delta: float):
	if owner.direction != Vector2.ZERO:
		FSM.change_state_to(Walk)
	elif owner.is_attacking:
		FSM.change_state_to(PlayerAttack)
	
