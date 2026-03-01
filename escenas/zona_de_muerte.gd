extends Area2D
@onready var timer = $Timer

func _on_body_entered(body):
	Engine.time_scale = 0.5
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().call_deferred("reload_current_scene")
