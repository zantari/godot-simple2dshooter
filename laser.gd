extends Area2D

@export var SPEED = 500



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += -SPEED * delta


func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Oponent"):
		Global.addPoint()
		print(str(Global.score))
		get_tree().call_group('ui', 'setScore')
		body.queue_free()
		queue_free()
		
	
