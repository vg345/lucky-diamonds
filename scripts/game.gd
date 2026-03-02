extends Node2D

@onready var cell_side = (%gridMarker2.global_position.x - %gridMarker1.global_position.x) / 24.0
@onready var collection_length = int(%collMarker2.global_position.x - %collMarker1.global_position.x)
@onready var collection_height = int(%collMarker2.global_position.y - %collMarker1.global_position.y)

var item = preload("res://scenes/item.tscn")

func init_grid():
	global.grid.resize(8)
	for i in range(8):
		global.grid[i] = [0,0,0,0,0,0,0,0]

# incomplete
func spawn():
	global.spawns -= 1
	var new_item = item.instantiate()
	var random = randi() % 8 + 6 # randi_range was not working
	var new_index = random
	var found = false
	var x: int
	var y: int
	while !found:
		x = randi() % 8 
		y = randi() % 8
		if global.grid[x][y] == 0:
			found = true
	new_item.global_position.x = (x - 4) * cell_side + 11.11
	new_item.global_position.y = (y - 4) * cell_side + 11.11
	new_item.get_child(new_index).visible = true
	new_item.coordinates = Vector2(x, y)
	global.grid[x][y] = new_index
	%items.add_child(new_item)

func animate_on_spawn(node:Node, index:int):
	node.get_child(index)

func collect_diamond():
	for child in %items.get_children():
		if global.grid[child.coordinates.x][child.coordinates.y] == 2:
			child.queue_free()
	var new_diamond = item.instantiate()
	new_diamond.get_child(2).visible = true
	new_diamond.global_position.x = %collMarker1.global_position.x + randi() % collection_length
	new_diamond.global_position.y = %collMarker1.global_position.y + randi() % collection_height
	%diamonds.add_child(new_diamond)
	if %diamonds.get_child_count() >= 2:
		%win.visible = true


func merge(num):
	global.spawns += 1
	var rand = randi()
	var is_suit = rand % 100 <= 10
	var suit = rand % 4 
	var new_index = num
	
	if is_suit:
		new_index = suit + 2 
		
	else:
		while (new_index == num):
			var random = randi() % 8 + 6 # randi_range was not working
			new_index = random
	
	for child in %items.get_children():
		if child.coordinates == global.chosen1:
			global.grid[global.chosen1.x][global.chosen1.y] = 0
			child.queue_free()
		if child.coordinates == global.chosen2:
			global.grid[global.chosen2.x][global.chosen2.y] = new_index
			child.queue_free()
	var merge_result = item.instantiate()
	merge_result.get_child(new_index).visible = true
	merge_result.global_position.x = (global.chosen2.x - 4) * cell_side + 11.11
	merge_result.global_position.y = (global.chosen2.y - 4) * cell_side + 11.11
	merge_result.coordinates = global.chosen2
	%items.add_child(merge_result)
	
	if new_index == 2:
		collect_diamond()


func _ready():
	init_grid()
	global.spawns = 15
	global.grid_mark = %gridMarker1.global_position
	global.grid[0][0] = 1

func _process(_delta):
	if global.chosen1 != Vector2(0, 0) and global.chosen2 != Vector2(0, 0):
		if global.chosen1 != global.chosen2:
			var one = global.chosen1
			var two = global.chosen2
			var current_item = global.grid[one.x][one.y]
			if current_item == global.grid[two.x][two.y]:
				if current_item >= 6:
					merge(current_item)
				global.chosen1 = Vector2(0, 0)
				global.chosen2 = Vector2(0, 0)
	if global.spawns == 0:
		var enough_diamonds = %diamonds.get_child_count() >= 2
		var merges = 0
		var new_array = []
		for i in range(8):
			new_array.append_array(global.grid[i])
		new_array.sort()
		for i in range(63):
			if new_array[i] == new_array[i+1] and new_array[i] >= 6:
				merges += 1
		if !enough_diamonds and merges == 0:
			%win.visible = true
			$win/Label.text = "DEFEAT!!"
			
		


func _on_replay_pressed() -> void:
	get_tree().reload_current_scene()
