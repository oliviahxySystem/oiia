extends CharacterBody2D


const SPEED = 1000.0
const JUMP_VELOCITY = -1000.0

var respawn_point = Vector2(7,5)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity .y += 2000 * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		if direction == -1:
			$Icon.flip_h = false
		else:
			$Icon.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	if position.y > 2000:
		respawn()
		
func respawn():
	self.global_position = respawn_point + Vector2(-50, -300)

func die():
	respawn()
	
func checkpoint(new_location):
	respawn_point = new_location
