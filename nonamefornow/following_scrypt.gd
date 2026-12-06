extends Node2D

var following : bool = false
var run_speed = 25
var velocity = Vector2.ZERO
var player = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if following == true:
		velocity = position.direction_to(player.position) * run_speed
