extends CharacterBody2D


const speed = 300.0
const JUMP_VELOCITY = -400.0
var dir: Vector2

func _physics_process(delta: float) -> void:
	## Add the gravity.
	#if not is_on_floor():
	#	velocity += get_gravity() * delta
	#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	#	velocity.y = JUMP_VELOCITY
	#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
	#	velocity.x = direction * SPEED
	#else:
	#	velocity.x = move_toward(velocity.x, 0, SPEED)
	velocity = dir * speed
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	dir.x = Input.get_axis("left", "right")
	dir.y = Input.get_axis("up", "down")
	dir = dir.normalized()
