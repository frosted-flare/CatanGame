extends Node3D

var type = false
var players = []

func _ready():
	if multiplayer.is_server(): # Set type
		type = "Server"
		setup_server()
		var server_script = SERVER.new()
		$"../MultiplayerFunctions".add_child(server_script)
	else:
		type = "client"
		var client_script = CLIENT.new()
		$"../MultiplayerFunctions".add_child(client_script)
	$"../MultiplayerFunctions".get_child(0).name = "Script"

func setup_server(): # Sets up the server
	await get_tree().create_timer(1).timeout
	var peer_ids = multiplayer.get_peers() # Gets all the clients
	peer_ids.append(1) # Server needs to be added
	$"../TerrainGen".setup()
	
func spawn_players(center):
	var peer_ids = multiplayer.get_peers() # Gets all the clients
	peer_ids.append(multiplayer.get_unique_id())
	var amount_peers = peer_ids.size()
	for i in range(amount_peers): # Loops though each
		players.append(peer_ids[i]) # Adds each id to the player list
		
		var cam_pos = Vector3(0,0,0)
		if i == 1: # Gives each camera a positon
			cam_pos = center + Vector3(20,20,0)
		elif i == 2:
			cam_pos = center + Vector3(-20,20,0)
		elif i == 3:
			cam_pos = center + Vector3(0,20,2)
		else:
			cam_pos = center + Vector3(0,20,-20)
		$"../MultiplayerFunctions".get_child(0).create_player(peer_ids[i],cam_pos,center)
		
