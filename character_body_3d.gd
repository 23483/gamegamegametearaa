extends CharacterBody3D

@onready var spin: CharacterBody3D = $CharacterBody3D
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var spiny = Vector3(1, 0, 0)
var spiny2 = Vector3(-1, 0, 0)
func _physics_process(delta: float) -> void:
	

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		print("jump")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "w", "s")
	var direction := (transform.basis * Vector3(0, input_dir.x, input_dir.y)).normalized()
	if direction:
		velocity.z = direction.z * SPEED
		velocity.x = direction.x * SPEED
		print(direction)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	if input_dir.x == 1:
		rotation.y += -delta
	if input_dir.x == -1:
		rotation.y += delta
	move_and_slide()
