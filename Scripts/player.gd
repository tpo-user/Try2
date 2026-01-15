extends CharacterBody2D

var direction: Vector2
var normalizedDirection: Vector2

@export var sprintSpeed = 100
@export var playerAccel = 40
@export var playerFriction = 35
@export var playerMaxSpeed = 250

func getPlayerInputDirection():
	return Vector2(
		Input.get_action_strength("Right") - Input.get_action_strength("Left"),
	 	Input.get_action_strength("Down") - Input.get_action_strength("Up")
	)

func _process(_delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	direction = getPlayerInputDirection()
	normalizedDirection = getPlayerInputDirection().normalized()

	#Basic Player movement
	if Input.is_action_pressed("Sprint"):
		if direction != Vector2.ZERO:
			velocity = lerp(velocity, normalizedDirection * sprintSpeed, playerAccel * delta)
		else:
			velocity = lerp(normalizedDirection, Vector2.ZERO, playerFriction * delta)
	else:
		if direction != Vector2.ZERO:
			velocity = lerp(velocity, normalizedDirection * playerMaxSpeed, playerAccel * delta)
		else:
			velocity = lerp(normalizedDirection, Vector2.ZERO, playerFriction * delta)
	
	
	
	move_and_slide()
