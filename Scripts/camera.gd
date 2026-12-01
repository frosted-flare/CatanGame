extends Camera3D

@export var owner_id = 0
@export var cam_offset_rotation = 0
@export var center_of_rotation = 0


func _enter_tree():
	print(owner_id,cam_offset_rotation)
	self.global_position = center_of_rotation + cam_offset_rotation.normalized() * 10
	self.look_at(center_of_rotation)
