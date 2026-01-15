extends Node
class_name HealthComp

@export var parent: CharacterBody2D

func takeDamage():
	pass
	
func addHealth():
	pass
	
func _ready() -> void:
	if !parent:
		print("No characterBody2d selected.")
