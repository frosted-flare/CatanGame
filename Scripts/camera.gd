extends Node3D

@export var center_of_rotation = Vector3(0,0,0)
@export var cam_position = Vector3(0,0,0)
@export var owner_id = 0
var locked = true
	
func setup():
	set_multiplayer_authority(owner_id)
		
	if is_multiplayer_authority():
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # Locks mouse
		if owner_id == multiplayer.get_unique_id():
			$Camera3D.current = true
			$MeshInstance3D.visible = false # Makes the players camera active
		else:
			$Camera3D.current = false
		
		self.global_position = cam_position
		$Camera3D.look_at(center_of_rotation)
	
func _physics_process(delta: float):
	if is_multiplayer_authority():
		if Input.is_action_just_pressed("Lock"):
			locked = not locked
			if locked == true:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # Locks mouse
				cam_position.y = 20
				self.global_position = cam_position
				$Camera3D.look_at(center_of_rotation)
				$Camera3D/CanvasLayer/Panel/ColorRect.visible = true
				print($Camera3D/CanvasLayer/Panel/ColorRect.visible)
			else:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE # Unlocks mouse
				self.global_position = center_of_rotation + Vector3(0,20,0)
				$".".global_rotation.y = 0
				$Camera3D.rotation_degrees = Vector3(-45,180,0)
				$Camera3D/CanvasLayer/Panel/ColorRect.visible = false
				print($Camera3D/CanvasLayer/Panel/ColorRect.visible)

		if locked == false:
			if Input.is_action_pressed("Left"):
				self.global_position += Vector3(10,0,0) * delta 
			elif Input.is_action_pressed("Right"):
				self.global_position += Vector3(-10,0,0) * delta 
			if Input.is_action_pressed("Forward"):
				self.global_position += Vector3(0,0,10) * delta 
			elif Input.is_action_pressed("Back"):
				self.global_position += Vector3(0,0,-10) * delta 
				
func _input(event: InputEvent) -> void: # Makes the camera look at the mouse
	if is_multiplayer_authority() and event is InputEventMouseMotion and locked == true:
			$".".global_rotation.y -= event.relative.x / 1000 
			$Camera3D.rotation.x -= event.relative.y / 1000 
			$Camera3D.rotation.x = clamp($Camera3D.rotation.x,-1.1,1.5)
			
	elif is_multiplayer_authority() and event is InputEventMouseButton and event.is_pressed() and locked == false:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			var zoom_tween = create_tween()
			zoom_tween.tween_property($".","position:y",$".".position.y-5,0.25)
			zoom_tween.play()
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			var zoom_tween = create_tween()
			zoom_tween.tween_property($".","position:y",$".".position.y+5,0.25)
			zoom_tween.play()
		
