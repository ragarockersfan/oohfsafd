class_name ITEM
extends Area3D

#for øyeblikket funker den ikke som forventet
var playerModel 

var canPickUp
var isPickedUp: bool = false

var pickUpLocation
var pickUpLocation2

var rng = RandomNumberGenerator.new()

var currInventorySlot





func _ready() -> void:
	playerModel = $"../../PLAYER"
	canPickUp = false
	pickUpLocation = $"../../Camera3D/PickUpLocation"
	pickUpLocation2 = $"../../Camera3D/PickUpLocation2"
	currInventorySlot = 0
	
func _pickUp():
	
	
	if(isPickedUp and Input.is_action_just_pressed("dropItem")):
		_drop()
		canPickUp = true
		
	elif(canPickUp and Input.is_action_just_pressed("pickUp")):
		
		isPickedUp = true
		canPickUp = false
		

func _physics_process(_delta: float) -> void:
	_pickUp()
	if(isPickedUp):
		
		self.position.x = pickUpLocation.position.x
		self.position.y = pickUpLocation.position.y
		self.position.z = pickUpLocation.position.z
		currInventorySlot = 2
		
			
			
	print(position)
		
	
	
	
	
func _drop():
	isPickedUp = false
	canPickUp = true
	position = playerModel.position
	currInventorySlot -= 1
	
	


func _on_body_entered(_body: Node3D) -> void:
	canPickUp = true
	



func _on_body_exited(_body: Node3D) -> void:
	canPickUp = false
