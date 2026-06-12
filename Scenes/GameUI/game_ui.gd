extends Control
class_name GameUI

@onready var game_over_label: Label = $MarginContainer/GameOverLabel
@onready var press_space_label: Label = $MarginContainer/PressSpaceLabel
@onready var game_over_audio: AudioStreamPlayer = $GameOverAudio
@onready var play_again_timer: Timer = $PlayAgain
@onready var score_label: Label = $MarginContainer/ScoreLabel
@onready var score_point: AudioStreamPlayer = $ScorePoint

var _points: int = 0

func _ready() -> void:
	SignalHub.on_plane_died.connect(on_plane_died)
	SignalHub.on_score_point.connect(update_score)
	score_label.text = str(_points)

func on_plane_died() -> void:
	game_over_label.show()
	game_over_audio.play()
	play_again_timer.start()
	ScoreManager.high_score = _points

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("power") and press_space_label.visible:
		get_tree().paused = false
		get_tree().reload_current_scene()
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_main_scene()

func update_score() -> void:
	_points+=1
	score_label.text = str(_points)
	score_point.play()

func _on_play_again_timeout() -> void:
	game_over_label.hide()
	press_space_label.show()
