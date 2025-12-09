extends Control
@export var level_scene: PackedScene = load("res://level.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CenterContainer/VBoxContainer/score.text = "score: "+ str(Global.getPoints())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		Global.reset()
		get_tree().change_scene_to_packed(level_scene)
