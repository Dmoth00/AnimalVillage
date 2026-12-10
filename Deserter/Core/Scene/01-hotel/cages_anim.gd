extends AnimationPlayer
@export var id : String = "HotelCages"

func _ready() -> void:
	if gvars.event_list.has(id): play("up")
	else: play("down")

func act(): play("raise")
