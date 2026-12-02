extends Node3D

var type = false
var players = []
var playermodel = preload("res://Scenes/playermodel.tscn")
@export var cameras : Node

func _ready():
	if multiplayer.is_server(): # Set type
		type = "Server"
		setup_server()
	else:
		type = "client"
	

func setup_server(): # Sets up the server
	await get_tree().create_timer(1).timeout
	var peer_ids = multiplayer.get_peers() # Gets all the clients
	peer_ids.append(1) # Server needs to be added
	var amount_peers = peer_ids.size()
	
	for i in range(amount_peers): # Loops though each
		players.append(peer_ids[i]) # Adds each id to the player list
		var playermodel = playermodel.instantiate() # Creates a camera
		playermodel.owner_id = peer_ids[i]
		playermodel.center_of_rotation = $"../Map/Table".global_position
		if i == 1: # Gives each camera a positon
			playermodel.cam_position = Vector3(20,20,0)
		elif i == 2:
			playermodel.cam_position = Vector3(-20,20,0)
		elif i == 3:
			playermodel.cam_position = Vector3(0,20,2)
		else:
			playermodel.cam_position = Vector3(0,20,-20)
			
		cameras.add_child(playermodel,true)
		await get_tree().create_timer(1).timeout
		$"../TerrainGen".setup()
