extends Node3D

var type = false
var players = []
var cam_scene = preload("res://Scenes/camera.tscn")
@export var cameras : Node

func _ready():
	if multiplayer.is_server(): # Set type
		type = "Server"
		setup_server()
	else:
		type = "client"
	

func setup_server(): # Sets up the server
	await get_tree().create_timer(5.0).timeout
	var peer_ids = multiplayer.get_peers() # Gets all the clients
	peer_ids.append(1) # Server needs to be added
	var amount_peers = peer_ids.size()
	
	for i in range(amount_peers): # Loops though each
		players.append(peer_ids[i]) # Adds each id to the player list
		var player_cam = cam_scene.instantiate() # Creates a camera
		player_cam.owner_id = peer_ids[i]
		player_cam.center_of_rotation = $"../Map/Table".global_position
		if i == 1:
			player_cam.cam_position = Vector3(2,2,0)
		elif i == 2:
			player_cam.cam_position = Vector3(-2,2,0)
		elif i == 3:
			player_cam.cam_position = Vector3(0,2,2)
		else:
			player_cam.cam_position = Vector3(0,2,-2)
			
		cameras.add_child(player_cam,true)





@rpc("any_peer","call_remote","reliable")
func send_message_to_server(message): # Client --> Server
		
	var sender_id = multiplayer.get_remote_sender_id()
	
	print("Message from peer",sender_id,": ",message)
	add_message(sender_id,message)
	
@rpc("any_peer","call_remote","reliable")
func send_message_to_client(message): # Client --> Server

	var sender_id = multiplayer.get_remote_sender_id()
	
	print("Message from peer",sender_id,": ",message)
	add_message(sender_id,message)

func _on_send_button_pressed() -> void:
	if multiplayer.is_server():
		send_message_to_client.rpc(str($"../Panel/TextEdit".text))
	else:
		send_message_to_server.rpc_id(1,str($"../Panel/TextEdit".text))
		
	add_message(multiplayer.get_unique_id(),str($"../Panel/TextEdit".text))
	$"../Panel/TextEdit".text = ""
		
func add_message(sender_id,message):
	var text_message = Label.new()
	text_message.text = "Player " +  (str(sender_id) + " : " + str(message))
	$"../Panel/VBoxContainer".add_child(text_message)
