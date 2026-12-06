extends CharacterBody2D
var can_move : bool = true

func _physics_process(delta):
	
		var input_direction = Input.get_vector("ui_left","ui_right","ui_up", "ui_down")
		velocity = input_direction * 300
		move_and_slide()
	
