extends Node

var score = 0
var health = 3


func getHealth():
	return health
	
func setHealth():
	health-=1
	

func addPoint():
	score+=1

func getPoints():
	return score


func reset():
	score = 0
	health = 3
