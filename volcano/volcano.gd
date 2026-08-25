extends StaticBody2D


@onready var marker_2d: Marker2D = $Marker2D

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event: InputEventMouseButton = event
		if mouse_event.pressed && mouse_event.button_index == MOUSE_BUTTON_LEFT:
			spawn_rock()

func spawn_rock():
	var rock_scene: PackedScene = preload("res://volcano/rock.tscn")
	var rock_instance: RigidBody2D = rock_scene.instantiate()
	rock_instance.position = marker_2d.position
	var impulse_vector := Vector2(
		randf_range(200.0, 450.0),
		randf_range(-200.0, -450.0),
	)
	var impulse_direction: int = [1, -1].pick_random()
	impulse_vector.x *= impulse_direction
	rock_instance.apply_impulse(impulse_vector)
	rock_instance.apply_torque_impulse(450.0)
	add_child(rock_instance)
