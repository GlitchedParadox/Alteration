extends CharacterBody3D

var playing_yuki: bool = false

## Can we move around?
@export var can_move : bool = true
## Are we affected by gravity?
@export var has_gravity : bool = true
## Can we press to jump?
@export var can_jump : bool = true
## Can we hold to run?
@export var can_sprint : bool = false
## Can we press to enter freefly mode (noclip)?
@export var can_freefly : bool = false

@export_group("Speeds")
## Look around rotation speed.
@export var look_speed : float = 0.002
## Normal speed.
@export var base_speed : float = 7.0
## Speed of jump.
@export var jump_velocity : float = 4.5
## How fast do we run?
@export var sprint_speed : float = 10.0
## How fast do we freefly?
@export var freefly_speed : float = 25.0

@export_group("Input Actions")
## Name of Input Action to move Left.
@export var input_left : String = "left"
## Name of Input Action to move Right.
@export var input_right : String = "right"
## Name of Input Action to move Forward.
@export var input_forward : String = "forward"
## Name of Input Action to move Backward.
@export var input_back : String = "backward"
## Name of Input Action to Jump.
@export var input_jump : String = "ui_accept"
## Name of Input Action to Sprint.
@export var input_sprint : String = "sprint"
## Name of Input Action to toggle freefly mode.
@export var input_freefly : String = "freefly"

var mouse_captured : bool = false
var look_rotation : Vector2
var move_speed : float = 0.0
var freeflying : bool = false

## IMPORTANT REFERENCES
@onready var head: Node3D = $Head
@onready var collider: CollisionShape3D = $Collider

## E to Interact Script
@onready var interact_ray = $Head/cam_yuki/InteractRay
@onready var interact_label = $Head/cam_yuki/InteractPrompt

## View bobbing settings
@export var bob_freq: float = 2.0  # How fast the camera bobs
@export var bob_amp: float = 0.08  # How far up/down and side-to-side it moves
var t_bob: float = 0.0

@onready var camera = $Head/cam_yuki

func _ready() -> void:
	add_to_group("yuki")
	add_to_group("Yuki")
	if playing_yuki:
		check_input_mappings()
		look_rotation.y = rotation.y
		look_rotation.x = head.rotation.x

func _input(event: InputEvent) -> void:
	if Global.is_playing:
		# Mouse capturing
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			capture_mouse()
		if Input.is_key_pressed(KEY_ESCAPE):
			release_mouse()
	
	# Look around
	if mouse_captured and event is InputEventMouseMotion:
		rotate_look(event.relative)
	
	# Toggle freefly mode
	if can_freefly and Input.is_action_just_pressed(input_freefly):
		if not freeflying:
			enable_freefly()
		else:
			disable_freefly()

func _physics_process(delta: float) -> void:
	if playing_yuki and Global.is_playing:
		# If freeflying, handle freefly and nothing else
		if can_freefly and freeflying:
			var input_dir := Input.get_vector(input_left, input_right, input_forward, input_back)
			var motion := (head.global_basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
			motion *= freefly_speed * delta
			move_and_collide(motion)
			return
		
		# Apply gravity to velocity
		if has_gravity:
			if not is_on_floor():
				velocity += get_gravity() * delta

		# Apply jumping
		if can_jump:
			if Input.is_action_just_pressed(input_jump) and is_on_floor():
				velocity.y = jump_velocity

		# Modify speed based on sprinting
		if YukiClipboard.isactivelyusingiceskating:
			move_speed = 25
		elif can_sprint and Input.is_action_pressed(input_sprint):
			move_speed = sprint_speed
		else:
			move_speed = base_speed

		# Apply desired movement to velocity
		if can_move:
			var input_dir := Input.get_vector(input_left, input_right, input_forward, input_back)
			var move_dir := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
			if YukiClipboard.isactivelyusingiceskating:
				if move_dir:
					velocity.x = move_toward(velocity.x, move_dir.x * move_speed, 5.0 * delta)
					velocity.z = move_toward(velocity.z, move_dir.z * move_speed, 5.0 * delta)
				else: #tweak 1.2 for more slide
					velocity.x = move_toward(velocity.x, 0.0, 1.2 * delta)
					velocity.z = move_toward(velocity.z, 0.0, 1.2 * delta)
			else:
				if move_dir:
					velocity.x = move_dir.x * move_speed
					velocity.z = move_dir.z * move_speed
				elif Vector2(velocity.x , velocity.z).length() > base_speed + 0.2:
					velocity.x = move_toward(velocity.x, 0.0, 10.0 * delta)
					velocity.z = move_toward(velocity.z, 0.0, 10.0 * delta)
				else:
					velocity.x = move_toward(velocity.x, 0, move_speed)
					velocity.z = move_toward(velocity.z, 0, move_speed)
		else:
			velocity.x = 0
			velocity.y = 0
		
		# Use velocity to actually move
		move_and_slide()
		
		t_bob += delta * velocity.length() * float(is_on_floor())
		camera.transform.origin = _headbob(t_bob)

func _headbob(time: float) -> Vector3:
	var pos := Vector3.ZERO
	pos.y = sin(time * bob_freq) * bob_amp
	pos.x = cos(time * bob_freq / 2.0) * bob_amp
	return pos

## Rotate us to look around.
## Base of controller rotates around y (left/right). Head rotates around x (up/down).
## Modifies look_rotation based on rot_input, then resets basis and rotates by look_rotation.
func rotate_look(rot_input : Vector2):
	if playing_yuki and Global.is_playing:
		look_rotation.x -= rot_input.y * look_speed
		look_rotation.x = clamp(look_rotation.x, deg_to_rad(-85), deg_to_rad(85))
		look_rotation.y -= rot_input.x * look_speed
		transform.basis = Basis()
		rotate_y(look_rotation.y)
		head.transform.basis = Basis()
		head.rotate_x(look_rotation.x)


func enable_freefly():
	collider.disabled = true
	freeflying = true
	velocity = Vector3.ZERO

func disable_freefly():
	collider.disabled = false
	freeflying = false


func capture_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	mouse_captured = true


func release_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	mouse_captured = false


## Checks if some Input Actions haven't been created.
## Disables functionality accordingly.
func check_input_mappings():
	if can_move and not InputMap.has_action(input_left):
		push_error("Movement disabled. No InputAction found for input_left: " + input_left)
		can_move = false
	if can_move and not InputMap.has_action(input_right):
		push_error("Movement disabled. No InputAction found for input_right: " + input_right)
		can_move = false
	if can_move and not InputMap.has_action(input_forward):
		push_error("Movement disabled. No InputAction found for input_forward: " + input_forward)
		can_move = false
	if can_move and not InputMap.has_action(input_back):
		push_error("Movement disabled. No InputAction found for input_back: " + input_back)
		can_move = false
	if can_jump and not InputMap.has_action(input_jump):
		push_error("Jumping disabled. No InputAction found for input_jump: " + input_jump)
		can_jump = false
	if can_sprint and not InputMap.has_action(input_sprint):
		push_error("Sprinting disabled. No InputAction found for input_sprint: " + input_sprint)
		can_sprint = false
	if can_freefly and not InputMap.has_action(input_freefly):
		push_error("Freefly disabled. No InputAction found for input_freefly: " + input_freefly)
		can_freefly = false

func _process(delta: float) -> void:
	if not playing_yuki:
		return
	
	var target = interact_ray.get_collider()
	var can_interact = target != null and target.has_method("interact")
	
	# Shows "[E] Interact" inside your SubViewport HUD only when aiming at an object
	interact_label.visible = can_interact
	
	# Triggers interact()
	if can_interact and Input.is_action_just_pressed("interact"):
		target.interact(self)
