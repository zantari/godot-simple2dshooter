extends CharacterBody2D

var randSpeed
var randRotation
var direction_y



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rng = RandomNumberGenerator.new()
	var width = get_viewport().get_visible_rect().size[0]
	
	var random_x = rng.randi_range(5, width-5)
	var y = -1
	
	
	position = Vector2(random_x, y)
	
	randSpeed = rng.randi_range(700, 300)
	randRotation = rng.randi_range(40, 100)
	velocity = Vector2(0, randSpeed)
	

func _physics_process(delta: float) -> void:
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		var collision = get_slide_collision(0)
		var collider = collision.get_collider()
		
		if collider is CharacterBody2D:
			Global.setHealth()
			get_tree().call_group('ui', 'setHealth')
			if(Global.getHealth()<=0):
				queue_free()
				collider.queue_free()
			queue_free()
		

func _process(delta: float) -> void:

	rotation_degrees += randRotation*delta
