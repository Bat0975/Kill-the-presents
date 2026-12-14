
extends CharacterBody2D
var leben1= 100
@onready var ziel: CharacterBody2D = $"../spieler"
@onready var geschenk_bar: TextureProgressBar = $"../labels buttons usw/Geschenk bar"


var speed = 150
var kann_schaden_machen = true	

func _physics_process(delta: float) -> void:
	var direction=(ziel.position-position).normalized()
	velocity = direction*speed
	if direction.x < 0:
		$AnimatedSprite2D.flip_h = true
	elif direction.x > 0:
		$AnimatedSprite2D.flip_h = false
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "Munition":
		_hit()
		leben1 -= Global.schaden
	if leben1 <= 0:
		queue_free()
		Global.geschenke_killed += 1

func _hit():
	$AnimatedSprite2D.play("Hit")

func cooldown_starten():
	kann_schaden_machen = false
	$Cooldown.start()
func _on_cooldown_timeout() -> void:
	kann_schaden_machen = true
func _process(delta):
	geschenk_bar.value = Global.geschenke_killed
