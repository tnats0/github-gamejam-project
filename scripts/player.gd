extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -400.0

var GRAVITY = 9.8

const WALL_GRAVITY:float = 7.5

const WALL_BACK_PUSH_FORCE:float = 100.0

var wall_contact_coyote:float = 0.0
const WALL_CONTACT_COYOTE_TIME:float = 0.5

var wall_jump_lock:float = 0.0
const WALL_JUMP_LOCK_TIME:float = 0.5

var look_dir_x:int = 1

@export var health = 100
var doubleJumpReady = false


@onready var hareket: AnimatedSprite2D = $Hareket
@onready var cam: Camera2D = $Camera2D


func _ready():
	pass
	
func disableCamera():

	if $Camera2D.enabled:
		
		$"../Camera2D".enabled = true
		$Camera2D.enabled = false
	
	else:
		
		$"../Camera2D".enabled = false
		$Camera2D.enabled = true


func jump():
	
	if is_on_floor() or wall_contact_coyote > 0.0:
		
		if Input.is_action_just_pressed("Jump"):
			velocity.y = JUMP_VELOCITY
			doubleJumpReady = true
			
			if wall_contact_coyote > 0.0:
				
				velocity.x = -look_dir_x * WALL_BACK_PUSH_FORCE
				
				wall_jump_lock = WALL_JUMP_LOCK_TIME
				
				
	elif Input.is_action_just_pressed("Jump") and doubleJumpReady and not is_on_floor():
		velocity.y = JUMP_VELOCITY
		doubleJumpReady = false

	elif is_on_floor():
		doubleJumpReady = false

func _physics_process(delta: float) -> void:
	
	if not is_on_floor() and velocity.y > 0 and is_on_wall() and velocity.x == 0:

		doubleJumpReady = true

		look_dir_x = sign(velocity.x)

		wall_contact_coyote = WALL_CONTACT_COYOTE_TIME

		velocity.y = WALL_GRAVITY
		
	else:

		wall_contact_coyote -= delta

		velocity += get_gravity() * delta	
		
	jump()
	
	var direction := Input.get_axis("Left", "Right")
	
	if direction != 0:
		velocity.x = direction * SPEED
		hareket.flip_h = direction < 0
		hareket.play("Walk")

	else:
		
		velocity.x = move_toward(velocity.x, 0.0, SPEED)
		hareket.play("Idle")

	move_and_slide()



func _input(event: InputEvent) -> void:
	
	if event.is_action_pressed("camera"):
		
		disableCamera()	
