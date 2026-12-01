extends Node2D

@rpc("any_peer","call_remote","reliable")
func send_message(message): # Client --> Server
	
	if not multiplayer.is_server(): # Only clients can send messages
		return
		
	var sender_id = multiplayer.get_remote_sender_id()
	
	print("Message from peer",sender_id,": ",message)
	
	
@rpc("authority","call_local","reliable")
func receive_message(sender_id,message): # Client --> Server
	print("Peer",sender_id,"says:",message)
	var text_message = Label.new()
	text_message.text = (str(sender_id) + str(message))
	$"../Panel/VBoxContainer".add_child(text_message)

func _on_send_button_pressed() -> void:
	send_message.rpc_id(1,str($"../Panel/TextEdit".text))
