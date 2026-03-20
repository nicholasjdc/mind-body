class_name WorldVariabls extends Node
var score: int
signal score_change(old_score:int, new_score:int)
var team_name: String
func increase_score(amt: int):
	var old_score: int=score
	score+=1
	score_change.emit(old_score, score)
func set_team_name(name: String):
	team_name=name
