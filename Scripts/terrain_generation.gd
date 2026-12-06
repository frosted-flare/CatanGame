extends Node3D

# These are the only values that need to be used in this code.
@export var hex_side_length : float = 0
@export var hex_scene : PackedScene

# This needs to be changed to find the Global number of players: 
var number_of_players : int = 4

# Don't mess with these!
var three_to_four_player_array : Array = [[0, 1, 1, 1, 0], [0, 1, 1, 1, 1], [1, 1, 1, 1, 1], [0, 1, 1, 1, 1], [0, 1, 1, 1, 0]]
var five_to_six_player_array : Array = [[0, 1, 1, 1, 0, 0], [0, 1, 1, 1, 1, 0], [1, 1, 1, 1, 1, 0], [1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 0], [0, 1, 1, 1, 1, 0], [0, 1, 1, 1, 0, 0]]

var three_to_four_player_resources: Array = ["Fo", "Fo", "Fo", "Fo", "P", "P", "P", "P", "Fe", "Fe", "Fe", "Fe", "H", "H", "H" ,"M", "M", "M", "D"]
var five_to_six_player_resources : Array = ["Fo", "Fo", "Fo", "Fo", "Fo", "Fo", "P", "P", "P", "P", "P", "P", "Fe", "Fe", "Fe", "Fe", "Fe", "Fe", "H", "H", "H" , "H", "H", "M", "M", "M", "M", "M", "D", "D"]

var terrain_array : Array
var resource_array : Array
var hex_width : float = 0

# I think that these should be made Global. 
var vertex_array : Array = []
var edges_array : Array = []

func setup() -> void:
	hex_width = get_width(hex_side_length)
	create_terrain(number_of_players)
	vertex_array = remove_duplicates(vertex_array) # 
	edges_array = remove_duplicates(edges_array)
	distribute_resources()
	$"../MultiplayerControl".spawn_players(get_board_center())
	
func create_terrain(num_players): 

	if num_players > 4: 
		terrain_array = five_to_six_player_array 
		resource_array = five_to_six_player_resources
	else: 
		terrain_array = three_to_four_player_array
		resource_array = three_to_four_player_resources

	for i in range(terrain_array.size()):
		for j in range(terrain_array[0].size()):
			if terrain_array[i][j] == 1:
				var new_hex = hex_scene.instantiate()
			
				var center_x = j * hex_width
				if i % 2 == 1:
					center_x -= hex_width / 2.0
				
				var center_y = i * (hex_side_length * 1.5)
			
				compute_vertices(center_x, center_y)
				compute_edges(center_x, center_y)
				new_hex.add_to_group("Hexes")
				new_hex.global_position = Vector3(center_x, 2, center_y) 
				$"../Hexes".add_child(new_hex,true) # True has been added so all childs have different names

func compute_vertices(x, y): 
	for i in range(6): 
		var vertex_x = x + (hex_side_length * cos((PI / 180.0) * (60 * i - 30)))
		var vertex_y = y + (hex_side_length * sin((PI / 180.0) * (60 * i - 30)))
		vertex_array.append(Vector2(vertex_x, vertex_y))

func compute_edges(x, y):
	for i in range(6): 
		var vertex_x = x + (hex_side_length * (sqrt(3) / 2) * cos((PI / 180.0) * (60 * i)))
		var vertex_y = y + (hex_side_length * (sqrt(3) / 2) * sin((PI / 180.0) * (60 * i)))
		edges_array.append(Vector2(vertex_x, vertex_y))
	
func get_width(side_length : float) -> float: 
	return side_length * sqrt(3)

func remove_duplicates(list : Array) -> Array: 
	var running_list : Array = []
	for vector in list:
		if not vector in running_list: 
			running_list.append(vector)
	return running_list
	
func get_board_center():
	var center_coords = []
	for hex in get_tree().get_nodes_in_group("Hexes"): 
		center_coords.append(hex.global_position)
		 
	var sum := Vector3.ZERO
	for pos in center_coords:
		sum += pos
	
	return  sum / center_coords.size()
	
func remove_adjacent_vertices(vertex : Vector2, tolerance):
	vertex_array.erase(vertex)
	for i in range(vertex_array.size() - 1, -1, -1): 
		var target_vector = vertex_array[i]
		if absf(vertex.distance_to(target_vector) - hex_side_length) <= tolerance: 
			vertex_array.remove_at(i)

func distribute_resources():
	resource_array.shuffle()
	var hexes = get_tree().get_nodes_in_group("Hexes")
	for i in range(hexes.size()):
		var hex = hexes[i]
		hex.resource = resource_array[i]

func distribute_numbers(): 
	pass
	
