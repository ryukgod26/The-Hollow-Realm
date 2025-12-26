class_name Player
extends CharacterBody2D

var cardinal_direction := Vector2.DOWN

var move_speed:float = 100

func _process(delta: float) -> void:
	var direction := Vector2.ZERO
	
	var direction_x := Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	var direction_y := Input.get_action_strength("move_up") - Input.get_action_strength("move_down")
	
	velocity = direction * move_speed

func _physics_process(delta: float) -> void:
	move_and_slide()
