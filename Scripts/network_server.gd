extends Node2D
class_name SERVER

var playermodel
var root_node
var spawn_path

func _ready():
	playermodel = preload("res://Scenes/playermodel.tscn")
	root_node = get_parent().owner # somehow this works 
	spawn_path = root_node.find_child("PlayerModels")

@rpc("any_peer","call_local","reliable")
func create_player(owner_id,cam_position,center_of_rotation):
	for client in multiplayer.get_peers():
		create_player.rpc_id(client,owner_id,cam_position,center_of_rotation)
		
	var player = playermodel.instantiate()
	player.owner_id = owner_id
	player.cam_position = cam_position
	player.center_of_rotation = center_of_rotation
	spawn_path.add_child(player,true)
	player.setup()
