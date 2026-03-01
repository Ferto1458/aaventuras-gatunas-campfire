extends Area2D
@onready var anim = $AnimatedSprite2D

func _ready() -> void:
	anim.play("apagado")

func _on_body_entered(body) -> void:
	if body is CharacterBody2D:
		anim.play("default")
		set_process(false)
		Global.checkpoint = global_position
