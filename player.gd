extends CharacterBody2D

@export var SPEED = 500
signal laser(pos)

func _process(_delta: float) -> void:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_down", "ui_up")
	var direction_x = direction.x
	velocity.x = direction_x*SPEED
	move_and_slide()
	
	if Input.is_action_just_pressed("shoot"):
		laser.emit($Marker2D.global_position)
	
	
