extends Node2D
class_name Pipes

const SCROLL_SPEED: float = -120.0
@onready var laser: Area2D = $Laser

func _ready() -> void:
	SignalHub.on_plane_died.connect(on_plane_died)

func _physics_process(delta: float) -> void:
	position.x += SCROLL_SPEED * delta

func on_plane_died() -> void:
	disconnect_laser()

func disconnect_laser() -> void:
	if laser.body_exited.is_connected(_on_laser_body_exited):
		laser.body_exited.disconnect(_on_laser_body_exited)

func _on_screen_notifier_screen_exited() -> void:
	queue_free()

func _on_laser_body_exited(body: Node2D) -> void:
	if body is Tappy:
		disconnect_laser()
		SignalHub.emit_on_score_point()

func _on_body_entered(body: Node2D) -> void:
	if body is Tappy:
		body.die()
