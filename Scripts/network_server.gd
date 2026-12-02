extends Node2D
class_name SERVER

@rpc("any_peer","call_local","reliable")
func create_player(owner_id,cam_position,center_of_rotation):
	for client in multiplayer.get_peers():
		create_player.rpc_id(client,owner_id,cam_position,center_of_rotation)
		
