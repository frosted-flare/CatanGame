extends Camera3D

@export var owner_id = 0
@export var cam_offset_rotation = 0
@export var center_of_rotation = 0


func _ready():
	if owner_id == multiplayer.get_unique_id():
		set_multiplayer_authority(owner_id)
		self.current = true
	else:
		self.current = false
	
	self.global_position = Vector3(deg_to_rad((2*cos(cam_offset_rotation))),2,deg_to_rad((2*sin(cam_offset_rotation))))
	self.look_at(center_of_rotation)
	
