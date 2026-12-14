extends Area3D

@export var texts : Array[String] = ["This elevator has no buttons at all.", "...And Yet..."]
#this is a dummy variable but else the system doesn't work, gomen
var talking = false

@export var react : Node

func act(player : CharacterBody3D) -> void:
	player.ltgt=NewFunc.flat(global_position-player.global_position).normalized()
	get_tree().get_first_node_in_group("TXT").act(texts,self,react)
	pass

func close():
	var anim=$anim
	anim.play("ElevClose")
