extends CanvasLayer


static var img = "res://icon.svg"
func _ready() -> void:
	setScore()
	

func setScore():
	$MarginContainer/Label.text = str(Global.getPoints())
	
func setHealth():
	if Global.getHealth() <= 0:
		get_tree().change_scene_to_file("res://game_over.tscn")
	
	for i in $MarginContainer2/HBoxContainer.get_children():
		i.queue_free()
	
	for i in Global.getHealth():
		var text_rect = TextureRect.new()
		text_rect.texture = load(img)
		$MarginContainer2/HBoxContainer.add_child(text_rect)
		text_rect.expand_mode = TextureRect.EXPAND_FIT_WIDTH
