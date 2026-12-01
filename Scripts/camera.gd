extends Node3D

@export var owner_id = 0
@export var center_of_rotation = Vector3(0,0,0)
@export var cam_position = Vector3(0,0,0)


func _ready():
	if owner_id == multiplayer.get_unique_id():
		set_multiplayer_authority(owner_id)
		$Camera3D.current = true
	else:
		$Camera3D.current = false
	
	self.global_position = cam_position
	$Camera3D.look_at(center_of_rotation)
	
