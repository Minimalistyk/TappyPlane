extends CharacterBody2D
class_name Tappy

@onready var tappy_as_2d: AnimatedSprite2D = %TappyAS2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var _gravity: float = ProjectSettings.get("physics/2d/default_gravity")

var _has_jumped: bool = false
const JUMP_FORCE: float = -350.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	fly(delta)
	move_and_slide()
	
	if is_on_ceiling() or is_on_floor():
		die()
	
	
func fly(delta: float) -> void:
	velocity.y += _gravity * delta
	if _has_jumped:
		velocity.y = JUMP_FORCE
		_has_jumped = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("power"):
		animation_player.play("thrust")
		_has_jumped = true

func die() -> void:
	SignalHub.emit_on_plane_died()
	get_tree().paused = true
