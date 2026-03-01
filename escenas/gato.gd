extends CharacterBody2D
@onready var anim = $AnimatedSprite2D
const SPEED = 200.0
const JUMP_VELOCITY = -400.0
var checkpoint = Vector2.ZERO
func _physics_process(delta: float) -> void:
	if not is_inside_tree():
		return
	
	var direction := Input.get_axis("ui_lef", "ui_rigt")
	
	if direction:
		velocity.x = direction * SPEED
		anim.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	
	# Gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# animaciones
	if Input.is_action_just_pressed("ui_raton"):
		get_tree().reload_current_scene()
	
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim.play("Salto")
	elif velocity.y > 0 and not is_on_floor():
		anim.play("caida")
	elif not is_on_floor():
		pass
	elif direction:
		anim.play("movimiento")
	else:
		anim.play("new_animation")
	
	if is_inside_tree():
		move_and_slide()

func _ready() -> void:
	if Global.checkpoint != Vector2.ZERO:
		global_position = Global.checkpoint
