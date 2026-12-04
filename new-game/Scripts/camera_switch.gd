extends Area3D



var cameraList : Array[Node3D]
var currentCamera : int
var MainCamera
var GetCamera 

var t = 0.0 #kanskje jeg bruker denne senere

var campos0
var campos1
var campos2

var player : PLAYER

var isMovingR
var isMovingL


func _ready() -> void:
	
	MainCamera = $"../../Camera3D"
	
	player = $"../../PLAYER"
	
	campos0 = $"../campos0"
	campos1 = $"../campos1"
	campos2 = $"../campos2"
	cameraList = [campos0, campos1, campos2]
	
	if(campos0 == null):
		print("cam-pos-0 does not exist")
		return
		
	else:
		campos0.position = $"../campos0".position
	
	campos1.position = $"../campos1".position
	campos2.position = $"../campos2".position
	
	
	MainCamera.position = campos0.position

	currentCamera = 0
	
func _process(_delta: float) -> void:
	if(player.moveDirection.x >= 0.01):
		isMovingR = true
	else:
		isMovingR = false
	if(player.moveDirection.x <= -0.01):
		isMovingL = true
	else:
		isMovingL = false
		
			
			
		

func incCurrentCamera():
	MainCamera.position = cameraList[currentCamera].position





func _on_body_entered(_body: Node3D):
	
	
	if(isMovingR):
		if(currentCamera <= cameraList.size()-1):
			
			print("Can Change! ")
			
			currentCamera += 1
				
			incCurrentCamera()
			
	elif(isMovingL):
		if(currentCamera >= 0):
			
			currentCamera -= 1	
			
			incCurrentCamera()
	else:
		print("ERROR - Cannot Change Camera")
		
		
	
		
	
