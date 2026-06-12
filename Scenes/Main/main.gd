extends Control

@onready var score: Label = $MC/Score

func _ready() -> void:
	get_tree().paused = false
	score.text = str(ScoreManager.high_score)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("power"):
		GameManager.load_game_scene()
