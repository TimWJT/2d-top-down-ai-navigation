extends CharacterBody2D

const speed = 100  # Movement speed of the agent
@export var player: CharacterBody2D  # Reference to the player
@onready var nav_agent := $NavigationAgent2D as NavigationAgent2D  # Navigation agent

func _ready() -> void:
	# It's generally safer to set the target after the physics frame has settled.
	# This ensures the navigation map is ready.
	call_deferred("set_initial_target")

func set_initial_target():
	# Wait for the physics server to be ready before querying it.
	await get_tree().physics_frame
	if player:
		nav_agent.target_position = player.global_position

func _physics_process(delta: float) -> void:
	if player:
		# Continuously update the target's position for the agent to follow.
		nav_agent.target_position = player.global_position
	
	if nav_agent.is_navigation_finished():
		# Agent has reached the target or cannot find a path.
		velocity = Vector2.ZERO
		return

	# Get the next position on the path and move toward it
	var current_agent_position = global_position
	var next_path_position = nav_agent.get_next_path_position()

	velocity = current_agent_position.direction_to(next_path_position).normalized() * speed
	move_and_slide()

func _on_timer_timeout() -> void:
	print("=================================================")
	print("Player position: ", player.global_position)
	print("Agent target position: ", nav_agent.target_position)
	print("Is navigation finished?: ", nav_agent.is_navigation_finished())
	print("Velocity: ", velocity)
