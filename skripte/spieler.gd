extends CharacterBody2D
@export var speed = 200

func get_input():
	var input_direction = Input.get_vector("links", "rechts", "oben", "unten")
	velocity = input_direction * speed

	if input_direction.x < 0:
		$Sprite2D.flip_h = true
	elif input_direction.x > 0:
		$Sprite2D.flip_h = false

func _physics_process(delta):
	get_input()
	move_and_slide()
