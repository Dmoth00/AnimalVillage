extends Area3D
@export var debugWarp : Address
@export var normalWarp : Address

var newPosition : Vector3
var newMap : String
@export var sound : AudioStream
@export var playBefore : bool = false
@export var timeToWarp = 0.75
@export var timeToFade = 0.25
@export var makePlayerFaceBack : bool = false
@export var skipPlayerAnimation : bool = false

@onready var cam : Node3D
var p

func act(player : CharacterBody3D):
	if gvars.debug_mode:
		newMap=debugWarp.map_id
		newPosition=debugWarp.player_pos
	else:
		newMap=normalWarp.map_id
		newPosition=normalWarp.player_pos
	
	p=player
	#stop the player
	if !skipPlayerAnimation: p.anim.play("CharAnim_Lever",0.25,3)
	p.state=2
	p.can_move=false
	#make them invulnerable
	p.col.set_deferred("disabled",true)
	p.vul_timer.start(timeToWarp+1.5)
	#fade out the camera
	cam=get_tree().get_first_node_in_group("Camera")
	cam.fade_out(timeToFade)
	get_node("t").start(timeToWarp)
	#play noise
	if playBefore: doorSound()

func _on_t() -> void:
	if newMap.is_empty()==false:
		var g=get_tree().get_first_node_in_group("GM")
		var keep=get_tree().get_first_node_in_group("Keep")
		g.remove_child(keep)
		for i in g.get_children(): i.queue_free()
		g.add_child(keep)
		var new=load(newMap).instantiate()
		g.add_child(new)
		get_tree().get_first_node_in_group("Camera").kill_list(new)
	p.transform.origin=newPosition
	p.anim.play("CharAnim_Stand")
	p.can_move=true
	if makePlayerFaceBack:
		p.ltgt=Vector3.BACK
		p.ldir=Vector3.BACK*0.9
	cam.global_position=p.global_position
	cam.fade_in(0.5)
	
	#play the door's sound
	if playBefore==false: doorSound()

func doorSound():
	if sound:
		var snd=p.get_node("SFX")
		snd.stream = sound
		snd.play()
