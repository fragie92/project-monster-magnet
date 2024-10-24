class_name Player extends Entity

@export var animation_player : AnimationPlayer ##Required to play player animations!

@onready var ability_manager = $AbilityManager
@onready var sprite = $Sprite2D
@onready var fsm = $FiniteStateMachine

const SPEED := 300.0

var direction : Vector2
var last_direction : String = "_right"
var is_attacking : bool

func _ready():
	assert(animation_player, "AnimationPlayer not assigned!! Check PLAYER inspector")
	health = 100

func _unhandled_input(event) -> void:
	direction = Input.get_vector("left", "right", "forward", "backward")
	
	if event.is_action_pressed("melee_attack"):
		is_attacking = true
	
func _physics_process(_delta) -> void:
	pass


func handle_move_animation() -> void:
	animation_player.play("walk")
	if direction.x > 0:
		sprite.flip_h = false
	if direction.x < 0:
		sprite.flip_h = true

func handle_idle_animation() -> void:
	animation_player.play("idle")
	if direction.x > 0:
		sprite.flip_h = false
		print(sprite.flip_h)
	if direction.x < 0:
		sprite.flip_h = true
		print(sprite.flip_h)
		
func play_animation (animation : String) -> void:
	var _current_direction : String
	
	if direction.x > 0:
		_current_direction = "_right"
	elif direction.x < 0:
		_current_direction = "_left"
	elif direction.y > 0:
		_current_direction = "_down"
	elif direction.y < 0:
		_current_direction = "_up"
	else: #(Vector2.ZERO
		_current_direction = last_direction
		
	last_direction = _current_direction
	animation_player.play(animation+_current_direction)

	
func move() -> void:
	velocity.x = direction.x * SPEED
	velocity.y = direction.y * SPEED	
	move_and_slide()
	
func stop() -> void:
	velocity = Vector2.ZERO
	
