extends Area2D


@onready var gunshot_sound: AudioStreamPlayer2D = $"Gunshot Sound"

# Gun aiming at mouse location
func _physics_process(delta):
	var mouse_pos = get_global_mouse_position()
	look_at(mouse_pos)

# Gun shooting when left click
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			gunshot_sound.play()
			shoot()

# Shooting bullets
func shoot():
	const BULLET = preload("res://Scenes/bullet.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %ShootingPoint.global_position
	new_bullet.global_rotation = %ShootingPoint.global_rotation
	%ShootingPoint.add_child(new_bullet)
