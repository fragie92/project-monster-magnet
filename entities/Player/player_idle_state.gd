class_name Idle extends PlayerState


func ready() -> void:
	print("IDLE")

func enter() -> void:
	pass
	
func exit(_next_state: MachineState) -> void:
	pass
	
func handle_input(_event: InputEvent):
	pass

func physics_update(_delta: float):
	pass
	
func update(_delta: float):
	pass
	
