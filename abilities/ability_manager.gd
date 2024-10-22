extends Node2D

@export var abilities : Array[PackedScene]







func use_ability(ability : PackedScene):
	var projectile = ability.instantiate()
	get_tree().current_scene.call_deferred("add_child", projectile)
	projectile.position = global_position
	
