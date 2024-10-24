class_name Entity
extends CharacterBody2D
var health : int #temporary

func sprite_flipped(dir : Vector2, sprite) -> void:
	#flips sprite to the movement direction.
	if dir.x < 0:
		sprite.flip_h = true
	elif dir.x > 0:
		sprite.flip_h = false


func take_damage(amount : int ) -> void:
	#temporary func. will be refactor
	self.health -= amount
	print(self.health)
	if self.health < 1:
		die()

func die() -> void:
	#will be refactor
	queue_free()
