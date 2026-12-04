class_name  PLAYER
extends RigidBody3D

var walkSpeed = 60.5
var input_l_r : float
var input_f_b : float
static var moveDirection



func _ready() -> void:
	pass
	
	

func _physics_process(_delta: float) -> void:
	
	
	input_f_b = Input.get_axis("WalkForward", "WalkBack")
	input_l_r = Input.get_axis("WalkLeft", "WalkRight")

	moveDirection = Vector3(input_l_r, 0, input_f_b).normalized()
	
	apply_force(moveDirection * walkSpeed)
	
	
	
	

func _process(_delta: float) -> void:
	pass
	


			
	
	
