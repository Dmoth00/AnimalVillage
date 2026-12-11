extends CanvasLayer

@onready var state : int
@onready var c1 =$Choice01
@onready var c1text = $Choice01/Text
@onready var q =$Question
@onready var qtext=$Question/Text

var trade : int = 0

var cancel : bool
var t : float
var player : CharacterBody3D

func _ready() -> void:
	refresh()
	print("I die!")
	set_process(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match state:
		#initialization state
		-1:
			print("I live!")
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
			c1.scale.x=t
			if t==1.0:
				state=3
				t=0.0
				c1text.visible_ratio=1.0
		#Action! the intro is done and now it's active.
		3:
			if Input.is_action_just_pressed("gp_left"):
				if (gvars.bloodBag-float(trade)/10)>0: trade+=1
				update_text()

			if Input.is_action_just_pressed("gp_right"):
				if (gvars.bullets+trade)>0: trade-=1
				update_text()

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
				c1text.visible_characters=0
		#closes the windows the selection is now decided
		4:
			t=min(t+delta*4,1.0)
			q.scale.x=1.0-t
			c1.scale.x=1.0-t
			if t==1.0:
				t=0.0
				state=5
		#activate the object linked to the selection
		5:
			if !cancel: exchange()
			
			player.inputOff=false
			player.can_move=true
			
			refresh()
			set_process(false)

func act():
	refresh()
	set_process(true)

func refresh():
	
	trade=0
	state=-1
	c1.scale.x=0

	q.scale.x=0
	qtext.visible_characters=0
	c1text.visible_characters=0

	t=0.0
	
	update_text()

func exchange():
	gvars.bullets+=trade
	gvars.bloodBag-=float(trade)/10
	get_node("snd").play()
	pass

func update_text():
	c1text.text= str(trade)+" Bullets into "+str(trade*-0.1)+" Lts"
