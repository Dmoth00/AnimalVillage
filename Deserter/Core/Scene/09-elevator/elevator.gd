extends Area3D



signal menu_data

@export var texts : Array[String] = ["This elevator has no buttons at all.", "...And Yet..."]
#this is a dummy variable but else the system doesn't work, gomen
var talking = false

@export_enum("GF","B1","B2","B3","B4") var starting_point : int
@export var dataset : Array[Address]

func act(player : CharacterBody3D) -> void:
	player.ltgt=NewFunc.flat(global_position-player.global_position).normalized()
	menu_data.emit(dataset, starting_point)
	get_tree().get_first_node_in_group("TXT").act(texts,self,$Elevator_Menu)


func close():
	var anim=$anim
	anim.play("ElevClose")
