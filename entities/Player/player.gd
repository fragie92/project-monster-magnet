class_name Player extends Entity

@export var animation_player : AnimationPlayer ##Required to play player animations!

@onready var ability_manager = $AbilityManager

const SPEED := 300.0

enum States {IDLE, RUNNING, ATTACKING}
var state : States
var direction : Vector2
var is_attacking := false

func _ready():
	assert(animation_player, "AnimationPlayer not assigned!! Check PLAYER inspector")


func _physics_process(_delta) -> void:

	direction = Input.get_vector("left", "right", "forward", "backward")
	set_state()

	match state:
		States.IDLE:
			stop()
			animation_player.update_animation("idle", direction)
		States.RUNNING:
			move(direction)
			#sprite_flipped(direction, animation_player)
			animation_player.update_animation("walk", direction)
		States.ATTACKING:
			is_attacking = true
			stop()
			animation_player.update_animation("melee_attack", direction)
			

	
func set_state() -> void:
	if Input.is_action_just_pressed("basic_attack"):
		state = States.ATTACKING

	elif Input.is_action_just_pressed("ability_1"):
		state = States.ATTACKING
		ability_manager.use_ability(ability_manager.abilities[0])	
		
	elif Input.is_action_just_pressed("ability_2"):
		state = States.ATTACKING
		
	elif Input.is_action_just_pressed("ability_3"):
		state = States.ATTACKING
		
	elif Input.is_action_just_pressed("ability_4"):
		state = States.ATTACKING
		
		
	elif direction != Vector2.ZERO and not is_attacking:
		state = States.RUNNING
		
	elif direction == Vector2.ZERO and not is_attacking:
		state = States.IDLE
	
func move(dir: Vector2) -> void:
	velocity.x = dir.x * SPEED
	velocity.y = dir.y * SPEED	
	move_and_slide()
	
func stop() -> void:
	velocity = Vector2.ZERO
	
