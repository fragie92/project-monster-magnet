class_name Player extends Entity

@onready var player_animations := $AnimatedSprite2D
@onready var ability_manager = $AbilityManager

const SPEED := 300.0

enum States {IDLE, RUNNING, ATTACKING}
var state : States
var player_direction : Vector2
var is_attacking := false


func _physics_process(_delta) -> void:

	player_direction = Input.get_vector("left", "right", "forward", "backward")
	set_state()

	match state:
		States.IDLE:
			stop()
			player_animations.play("idle")
		States.RUNNING:
			move(player_direction)
			sprite_flipped(player_direction, player_animations)
			player_animations.play("run")
		States.ATTACKING:
			is_attacking = true
			stop()
			player_animations.play("basic_attack_horizontal")
			

	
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
		
		
	elif player_direction != Vector2.ZERO and not is_attacking:
		state = States.RUNNING
		
	elif player_direction == Vector2.ZERO and not is_attacking:
		state = States.IDLE
	
func move(direction: Vector2) -> void:
	velocity.x = direction.x * SPEED
	velocity.y = direction.y * SPEED	
	move_and_slide()
	
func stop() -> void:
	velocity = Vector2.ZERO
	
func _on_animated_sprite_2d_animation_finished():
	is_attacking = false
