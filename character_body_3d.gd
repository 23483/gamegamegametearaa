extends CharacterBody3D

@onready var spin: MeshInstance3D = $MeshInstance3D
var SPEED = 25.0
const JUMP_VELOCITY = 20
var spiny = Vector3(1, 0, 0)
var spiny2 = Vector3(-1, 0, 0)

var dash = true
var time = 0
func _physics_process(delta: float) -> void:
	

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * 2.5

	if is_on_floor() and time > 1.2:
		dash = true
		time = 0
	
	if not dash:
		time += delta
	if time > 0.2:
		SPEED = 25
	if Input.is_action_just_pressed("esc"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	
	if Input.is_action_just_pressed("sadh") and dash:
		SPEED = 100
		dash = false

		
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		print("jump")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.z = direction.z * SPEED
		velocity.x = direction.x * SPEED
		#print("x")
		#print(input_dir.x)
		#print("y")
		#print(input_dir.y)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	if input_dir.x == 1:
		spin.rotation_degrees.y = 90
	else: if input_dir.x == -1:
		spin.rotation_degrees.y = 270
	else: if input_dir.y == 1:
		spin.rotation_degrees.y = 0
	else: if input_dir.y == -1:
		spin.rotation_degrees.y = 180
	else: if input_dir.y > 0.7 and input_dir.x > 0.7:
		spin.rotation_degrees.y = 45
	else: if input_dir.y > 0.7 and input_dir.x < -0.7:
		spin.rotation_degrees.y = 315
	else: if input_dir.y < -0.7 and input_dir.x > 0.7:
		spin.rotation_degrees.y = 135
	else: if input_dir.y < -0.7 and input_dir.x < -0.7:
		spin.rotation_degrees.y = 225
	else:
		spin.rotation_degrees.y -= 1
		spin.rotation_degrees.y += 1
	move_and_slide()
