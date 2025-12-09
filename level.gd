extends Node2D

var LASERSCENE = load("res://laser.tscn")
var METEORSCENE = load("res://oponent.tscn")


func _on_player_laser(pos: Variant) -> void:
	var laser = LASERSCENE.instantiate()
	$lasers.add_child(laser)
	laser.position = pos
	





func _on_meteor_timer_timeout() -> void:
	var meteor = METEORSCENE.instantiate()
	$Oponents.add_child(meteor)
	
	
