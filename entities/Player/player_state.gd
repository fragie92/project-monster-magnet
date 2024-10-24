class_name PlayerState extends MachineState

var player : Player

func _ready():
	await owner.ready
	player = owner as Player
	assert(player != null, "The EnemyState state type must be used only in the enemy scene. It needs the owner to be a Enemy node.")
