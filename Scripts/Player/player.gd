class_name Player
extends CharacterBody2D

var cardinal_direction := Vector2.DOWN
 
var move_speed:float = 100

func _process(delta: float) -> void:
	var direction := Vector2.ZERO
	
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	
	velocity = direction * move_speed

func _physics_process(delta: float) -> void:
	move_and_slide()
