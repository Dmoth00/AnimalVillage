extends Node
@export var enter_list : Array[Node]
@export var exit_list : Array[Node]

@export var day_range_min : int =-1
@export var day_range_max : int =-1

func _ready() -> void: act()

func act():
	var mn=day_range_min
	var mx=day_range_max
	var d=gvars.day
	var do = false
	if mx<0: if mn<d: do=true
	else:
		if mn<d and d<mx: do=true
	
	if do:
		if exit_list.is_empty()==false: for a in exit_list: 
			a.queue_free()
	else:
		if enter_list.is_empty()==false: for a in enter_list:
			a.queue_free()
