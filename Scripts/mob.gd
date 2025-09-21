extends CharacterBody2D

var health = 3
signal mob_died

@onready var player = get_node("/root/Game/Player")
# Animation of the enemy
func _ready():
	%Slime.play_walk()

# Enemy moving to player
func _physics_process(delta):
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * 400
	move_and_slide()

# When enemy takes damage
func take_damage():
	health -= 1
	%Slime.play_hurt()
	
	# Death of enemy
	if health == 0:
		Global.add_score(1)
		queue_free()
		
		# Enemy after death animation
		const SMOKE_EXPLOSION = preload("res://smoke_explosion/smoke_explosion.tscn")
		var smoke = SMOKE_EXPLOSION.instantiate()
		get_parent().add_child(smoke)
		smoke.global_position = global_position
