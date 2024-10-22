class_name HurtBox extends Area2D

enum TYPE {PLAYER, ENEMY}
@export var test : TYPE

func take_damage():
	print("damage applied!")
