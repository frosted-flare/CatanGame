extends Node3D

@export var center_of_rotation = Vector3(0,0,0)
@export var cam_position = Vector3(0,0,0)
@export var owner_id = 0
var locked = true

func _enter_tree():
	print(owner_id,": owner_id",multiplayer.get_unique_id(),": client id")
	set_multiplayer_authority(owner_id)
func _ready():
	if is_multiplayer_authority():
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # Locks mouse
		if owner_id == multiplayer.get_unique_id():
			$Camera3D.current = true
			$MeshInstance3D.visible = false # Makes the players camera active
		else:
			$Camera3D.current = false
		
		self.global_position = cam_position
		$Camera3D.look_at(center_of_rotation)
	
func _physics_process(delta: float):
	if is_multiplayer_authority():
		if Input.is_action_just_pressed("Lock"):
			locked = not locked
			if locked == true:
				self.global_position = cam_position
		
		if locked == false:
			if Input.is_action_pressed("Left"):
				self.global_position -= 10 * delta * -global_transform.basis.z
			elif Input.is_action_pressed("Right"):
				self.global_position += 10 * delta * -global_transform.basis.z
			if Input.is_action_pressed("Forward"):
				self.global_position -= 10 * delta * global_transform.basis.x
			elif Input.is_action_pressed("Back"):
				self.global_position += 10 * delta * global_transform.basis.x
				
func _input(event: InputEvent) -> void: # Makes the camera look at the mouse
	if is_multiplayer_authority():
		if event is InputEventMouseMotion:
			$".".rotation.y -= event.relative.x / 1000 
			$Camera3D.rotation.x -= event.relative.y / 1000 
			$Camera3D.rotation.x = clamp($Camera3D.rotation.x,-1.1,1.5)
