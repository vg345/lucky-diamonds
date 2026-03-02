extends Node2D

@export var coordinates: Vector2
@export var spawner: bool
var clicked
var hover
var first_time = true

func _on_area_2d_mouse_entered() -> void:
	%hover.visible = true
	hover = true
	

func _on_area_2d_mouse_exited() -> void:
	%hover.visible = false
	hover = false

func _process(_delta):
	if global_position.x >= 850 and first_time:  # from end of grid coordinates because importing markers why?
		$AnimationPlayer.play("idle")
		first_time = false
	if !spawner and first_time:
		$AnimationPlayer.play("spawn")
		first_time = false
	
	if spawner:
		%spawns_left.text = str(global.spawns)
		
	if (global.chosen1 == coordinates or global.chosen2 == coordinates) and coordinates != Vector2(0,0):
		%chosen.visible = true
	if (global.chosen1 != coordinates and global.chosen2 != coordinates):
		%chosen.visible = false
	if Input.is_action_just_pressed("choose") and hover:
		if self.is_in_group("spawner") and global.spawns > 0 :
			get_tree().root.get_child(1).spawn()
		else:
			if global.chosen1 == Vector2(0, 0):
				global.chosen1 = coordinates
			elif global.chosen2 == Vector2(0, 0):
				global.chosen2 = coordinates
			else:
				global.chosen2 = Vector2(0,0)
				global.chosen1 = coordinates
