extends Node

@onready var pipes_holder: Node = $PipesHolder
@onready var upper_spawn: Marker2D = $UpperSpawn
@onready var lower_spawn: Marker2D = $LowerSpawn
@onready var spawn_timer: Timer = $SpawnTimer

const PIPES = preload("uid://dq0f476q5hwcr")

func _ready() -> void:
	spawn_pipes()

func spawn_pipes() -> void:
	var new_pipe: Pipes = PIPES.instantiate()
	new_pipe.position = Vector2(upper_spawn.position.x,randf_range(lower_spawn.position.y, upper_spawn.position.y))
	pipes_holder.add_child(new_pipe)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		GameManager.load_main_scene()

func _on_spawn_timer_timeout() -> void:
	spawn_pipes()
