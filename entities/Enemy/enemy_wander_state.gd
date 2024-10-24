class_name Wander extends EnemyState

@export var wander_speed : float = 50.0 # the speed of enemy while wander
@export var max_distance_to_spawn : int = 250 # max distance between enemy and of its spawn

var animation_player : AnimationPlayer
var wander_time : float # gets random value in randomize_wander() func.
var idle_time : float # gets random value in randomize_wander() func.
var wander_direction : Vector2 # gets random value in randomize_wander() func.




func ready() -> void:
	
	animation_player = owner.animation_player
	#set enemy current position to spawn_position
	#if you do this in enemy script, it always be 0,0
	owner.spawn_position = owner.position

func enter() -> void:
	# checks between enemy pos to spawn pos. and teleport enemy back to spawn
	if owner.position.distance_to(owner.spawn_position) > max_distance_to_spawn:
		owner.position = owner.spawn_position
		
	%StateLabel.text = "Wander"
	
	randomize_wander()

func exit(_next_state: MachineState) -> void:
	pass

func physics_update(delta: float):
	#switch between wander and idle behaviour
	if wander_time > 0: #wander 
		wander_time -= delta # basic timer for wander duration
		owner.velocity = wander_direction * wander_speed # wander movement
		animation_player.update_animation("walk", wander_direction)
		owner.move_and_slide()
		
	elif wander_time < 0 and idle_time > 0: #idle
		idle_time -= delta #basic timer for idle duration
		owner.velocity = Vector2.ZERO
		animation_player.update_animation("idle", wander_direction)
	else:
		#randomize timers after they reach to 0, also for new direction
		randomize_wander()
	
func update(_delta: float):
	pass

	
func randomize_wander() -> void:
	# assign random numbers to timers and direction.
	# to make enemy's more natural
	wander_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	owner.direction = wander_direction # update enemy direction in enemy.gd for flip sprites
	wander_time = randf_range(1, 2)
	idle_time = randf_range(2, 4)


func _on_detection_range_body_entered(body : Player):
	#signal for change wander_state to chase_state
	#signal come from PerceptionRange
	owner.target = body	
	FSM.change_state_to(Chase)
	
