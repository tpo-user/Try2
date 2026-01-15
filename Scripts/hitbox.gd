extends Area2D

func on_body_entered(body):
	print("Triggered Area2d: " + str(body))

func _ready():
	var hitbox = $"."
	hitbox.connect("body_entered", on_body_entered)
