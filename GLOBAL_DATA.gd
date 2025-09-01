extends Node

var _is_game_started = false;
const GRAVITY = 800;
var score = 0;

signal scoreChange

func increaseScore(amount) -> void:
	score+=amount
	scoreChange.emit()
