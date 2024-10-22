extends Area2D

@export var speed : float = 500

var is_usable : bool = true

var direction : Vector2 = Vector2.RIGHT:
	set(value):
		direction = value
		rotation = direction.angle()

func _ready():
	direction = (get_global_mouse_position() - global_position).normalized()
	
func _physics_process(delta):
	global_position += direction * speed * delta
	
func play(animation_name: String):
	$AnimatedSprite2D.play(animation_name)


func _on_screen_exited():
	queue_free()


func _on_body_entered(body):
	## refactor later !!!
	body.take_damage()
	$AnimatedSprite2D.play("hit")
	speed = 0
	await(get_tree().create_timer(.5).timeout) ##refactor
	queue_free()
