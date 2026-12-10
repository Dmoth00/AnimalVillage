extends Node

# Declare global variables here.

#player vars
var blood : float
var bloodMax : float
var bloodBag : float
const chamber : int = 6
var gun : int = chamber
var bullets : int
var hatred : float
var pcontrol : bool

#data vars
var text_script : Dictionary
var kill_list : Array
var event_list : Array
var items : Array

var night : bool
var day :int

var map : String

#constants
const wigl=Vector3(0.01,0,0.01)
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

#debug
var debug_mode = false

#this will always happen at game start
func _ready():
	var_init()

#this initializes the game
func var_init():
	
	blood = 1.0
	bloodMax = 5.0
	bloodBag = 5.0
	gun = chamber
	bullets = 12
	hatred = 0.0
	pcontrol = true
	
	#text_script = load_data("res://data/script.json")
	kill_list = []
	event_list = []
	items=[]
	
	night=false
	day=0
	
	debug_mode=false
	pass

func reset():
	var_init()
	# warning-ignore:return_value_discarded
	get_tree().reload_current_scene()


#call on instancing new maps
func assign_id(obj : Node):
	var obj_list : Array = get_tree().get_nodes_in_group("Id")
	for i in len(obj_list):
		
		if obj_list[i].id.is_empty():
			var gen_id = obj.name+obj_list[i].name
			obj_list[i].set("id",gen_id)
		
		if kill_list.has(obj_list[i].id) or event_list.has(obj_list[i].id):
			obj_list[i].queue_free()


#check if the object should be dead
func check_id(obj : Node,id : String):
	if kill_list.has(id) or event_list.has(id):
		obj.queue_free()
		

func day_forward():
	if night:
		night=false
		day+=1
	else: night=true

func new_game():
	if blood<=0.0: blood = 1.0
	var n=load("uid://dv24knma3xncf")
	get_tree().change_scene_to_packed(n)

func top_off():
	if blood<bloodMax and bloodBag>0.0:
		var transfer=bloodMax-blood
		if transfer>bloodBag:
			blood+=bloodBag
			bloodBag=0
		else:
			blood+=transfer
			bloodBag-=transfer
		pass
