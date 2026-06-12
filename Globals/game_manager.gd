extends Node

const MAIN = preload("uid://b2ostb8mb7kw7")
const GAME = preload("uid://dip62esvk4nl1")

func _ready() -> void:
	get_tree().paused = false

func load_main_scene() -> void:
	get_tree().change_scene_to_packed(MAIN)

func load_game_scene() -> void:
	get_tree().change_scene_to_packed(GAME)
