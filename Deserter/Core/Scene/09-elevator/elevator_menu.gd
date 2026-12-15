extends CanvasLayer

@onready var starting_point : int
@onready var state : int
@onready var choice : int
@onready var dataset : Array[Address]

@onready var q =$Question
@onready var qtext=$Question/Text
@onready var c : Array[Control] = [$Choice01,$Choice02,$Choice03,$Choice04,$Choice05]

@onready var anim : AnimationPlayer=get_parent().get_node("anim")
@onready var exit=$Door

var cancel : bool
var t : float
var player : CharacterBody3D

func _ready() -> void:
	refresh()
	set_process(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match state:
		#initialization state
		-1:
			#freeze player
			player=get_tree().get_first_node_in_group("Player")
			player.inputOff=true
			player.can_move=false
			state=0
		#the question box appears
		0:
			t=min(t+delta*4,1.0)
			q.scale.x=t
			if t==1.0:
				state=1
				t=0.0
		#the question is typed out
		1:
			t+=delta*4
			if t>0.1 or Input.is_action_pressed("gp_run"):
				t=max(t-0.1,0.0)
				qtext.visible_characters+=1
				if qtext.visible_ratio==1.0:
					t=0.0
					state=2
		#the choice boxes appear
		2:
			t=min(t+delta*4,1.0)
			for i in c.size(): c[i].scale.x=t
			if t==1.0:
				state=3
				t=0.0
		#Action! the intro is done and now it's active.
		3:
			if Input.is_action_just_pressed("gp_up"):
				choice=clamp(choice-1,0,4)
				update_draw()
			if Input.is_action_just_pressed("gp_down"):
				choice=clamp(choice+1,0,4)
				update_draw()
			var press = false
			if Input.is_action_just_pressed("gp_activate"):
				cancel=false
				press=true
			if Input.is_action_just_pressed("gp_run"):
				cancel=true
				press=true
			if press:
				state=4
				qtext.visible_characters=0
		#closes the windows the selection is now decided
		4:
			t=min(t+delta*4,1.0)
			q.scale.x=1.0-t
			for i in c.size(): c[i].scale.x=1.0-t
			if t==1.0:
				t=0.0
				state=5
		#activate the object linked to the selection
		5:
			player.inputOff=false
			player.can_move=true
			if !cancel: exchange()
			refresh()
			set_process(false)

func act():
	refresh()
	set_process(true)

func refresh():
	
	choice=starting_point
	update_draw()
	state=-1
	for i in c.size(): c[i].scale.x=0.0
	q.scale.x=0
	qtext.visible_characters=0
	t=0.0

func exchange():
	if choice!=starting_point and dataset[choice]!=null:
		exit.newPosition=dataset[choice].player_pos
		exit.newMap=dataset[choice].map_id
		exit.act(player)
		anim.play("ElevOpen")
		


func update_draw():
	for i in c.size(): c[i].modulate=Color.WHITE
	c[choice].modulate=Color.YELLOW
	pass


func _data_transfer(data : Array[Address], sp : int) -> void:
	starting_point=sp
	dataset=data
	pass # Replace with function body.
