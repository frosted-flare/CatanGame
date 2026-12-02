extends Node2D
class_name CLIENT

var playermodel = preload("res://Scenes/playermodel.tscn")
var spawn_path = get_parent().find_child("PlayerModels") 


@rpc("any_peer","call_local","reliable")
func create_player(owner_id,cam_position,center_of_rotation):
	var player = playermodel.instantiate()
	playermodel.owner_id = owner_id
	playermodel.cam_position = cam_position
	playermodel.center_of_rotation = center_of_rotation
	playermodel.setup()
	
