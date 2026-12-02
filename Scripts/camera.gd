extends Node3D

@export var owner_id = 0
@export var center_of_rotation = Vector3(0,0,0)
@export var cam_position = Vector3(0,0,0)


func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if owner_id == multiplayer.get_unique_id():
		set_multiplayer_authority(owner_id)
		$Camera3D.current = true
		$MeshInstance3D.visible = false
	else:
		$Camera3D.current = false
	
	self.global_position = cam_position
	$Camera3D.look_at(center_of_rotation)
	
	
func _input(event: InputEvent) -> void: 
	if event is InputEventMouseMotion:
		$".".rotation.y -= event.relative.x / 1000 
		$Camera3D.rotation.x -= event.relative.y / 1000 
		$Camera3D.rotation.x = clamp($Camera3D.rotation.x,-1.1,1.5)
