extends StateNode

@export var player : Player
@export var animated_sprite_2d : AnimatedSprite2D
var direction : Vector2
var speed: int = 50

#Do action
func _on_process(_delta : float) -> void:
	pass

#Take Input and do action
func _on_physics_process(_delta : float) -> void:
		
	direction = GameInputEvents.movement_input()
	
	if direction == Vector2.UP:
		animated_sprite_2d.play("walk_back")
	elif direction == Vector2.RIGHT:
		animated_sprite_2d.play("walk_right")
	elif direction == Vector2.LEFT:
		animated_sprite_2d.play("walk_left")
	elif direction == Vector2.DOWN:
		animated_sprite_2d.play("walk_front")
	
	if direction != Vector2.ZERO:
		player.player_direction = direction
	
	player.velocity = direction * speed
	player.move_and_slide()
		


#
func _on_unhandled_input(_event: InputEvent) -> void:
	pass

#
func _on_next_transitions() -> void:
	if !GameInputEvents.is_movement_input():
		transition.emit("Idle")

#initial state
func _on_enter() -> void:
	pass

#finish state
func _on_exit() -> void:
	animated_sprite_2d.stop()
