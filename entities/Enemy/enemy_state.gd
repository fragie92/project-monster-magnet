class_name EnemyState extends MachineState

var enemy : Enemy

func _ready():
	await owner.ready
	enemy = owner as Enemy
	assert(enemy != null, "The EnemyState state type must be used only in the enemy scene. It needs the owner to be a Enemy node.")
