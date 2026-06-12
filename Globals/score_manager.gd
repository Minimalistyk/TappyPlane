extends Node

const SCORES_PATH: String = "user://tappyscore.res"

func _ready() -> void:
	load_hish_score()

var high_score: int = 0:
	get:
		return high_score
	set(value):
		if value > high_score:
			high_score = value
			save_high_score()

func save_high_score() -> void:
	var hsr: HighScoreResource = HighScoreResource.new()
	hsr.high_score = high_score
	ResourceSaver.save(hsr, SCORES_PATH)

func load_hish_score() -> void:
	if ResourceLoader.exists(SCORES_PATH):
		var hsr: HighScoreResource = load(SCORES_PATH)
		if hsr: 
			high_score = hsr.high_score
