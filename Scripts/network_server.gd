extends Node2D
class_name SERVER

var playermodel
var root_node
var spawn_path

var hex_scene = preload("res://Meshs/Hexagonal_Prism_Scene.tscn")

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

@rpc("any_peer","call_local","reliable")
func create_hex(center_x,center_y):
	for client in multiplayer.get_peers():
		create_hex.rpc_id(client,center_x,center_y)
		
	var new_hex = hex_scene.instantiate()
	new_hex.add_to_group("Hexes")
	root_node.find_child("Hexes").add_child(new_hex,true) # True has been added so all childs have different names
	new_hex.global_position = Vector3(center_x, 2, center_y) 

@rpc("any_peer","call_local","reliable")
func update_hex(path,resource):
	for client in multiplayer.get_peers():
		update_hex.rpc_id(client,path,resource)
	var hex = get_node(path)
	hex.find_child("Information").find_child("Number").text = "0"
	hex.find_child("Information").find_child("Resource").text = resource
	
	
