extends Node2D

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
