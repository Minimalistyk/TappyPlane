extends Node

signal on_plane_died
signal on_score_point

func emit_on_plane_died() -> void:
	on_plane_died.emit()
func emit_on_score_point() -> void:
	on_score_point.emit()
