extends Node2D
@onready var healthbar: TextureProgressBar = $spieler/Healthbar
var überlebenszeit = 0.0
@onready var hitbox = $spieler/Hitbox
@onready var time: Label = $"labels buttons usw/Time"

var gegner_1= preload("res://szenen/gegner1.tscn")
var gegner_2= preload("res://szenen/gegner2.tscn")
var gegner_3=preload("res://szenen/gegner3.tscn")

var leben_spieler = 100
var kann_schaden_nehmen = true
var upgrade_aktiv = false
func _ready():
	Global.node_creation_parent = self
	Global.geschenke_killed = 0
	Global.schaden = 50
	leben_spieler = 100
func _exit_tree():
	Global.node_creation_parent = null
func _on_enemy_spawn_timeout() -> void:
	var gegner_position = Vector2(randf_range(-500,500),randf_range(-270,270))
	while gegner_position.x > -480 and gegner_position.x < 480 and gegner_position.y > -260 and gegner_position.y < 260:
		gegner_position = Vector2(randf_range(-500,500), randf_range(-270,270))
	var gegner
	var stufe = Global.schwierigkeitstufe
	if stufe < 3:
		gegner = gegner_1
	elif stufe < 6:
		gegner = gegner_1 if randf() < 0.7 else gegner_2
	elif stufe < 9:
		var zufall = randf()
		if zufall < 0.5:
			gegner = gegner_1
		elif zufall < 0.75:
			gegner = gegner_2
		else:
			gegner = gegner_3
	else:
		var zufall = randf()
		if zufall < 0.4:
			gegner = gegner_1
		elif zufall < 0.65:
			gegner = gegner_2
		elif zufall < 0.85:
			gegner = gegner_3

	Global.instance_node(gegner, gegner_position, self)
func _process(delta):
	var bodies = hitbox.get_overlapping_bodies()
	for body in bodies:
		if body.is_in_group("gegner") and body.kann_schaden_machen:
			body.cooldown_starten()
			schaden_nehmen(5)
			if leben_spieler<= 0:
				return
	
	if Global.geschenke_killed >= 50 and upgrade_aktiv == false:
		upgrade_aktiv = true
		upgrade_1()
		
		
	überlebenszeit += delta
	var minuten = int(überlebenszeit) / 60
	var sekunden = int(überlebenszeit) % 60
	time.text = "Time: %02d:%02d" % [minuten, sekunden]
	schwierigkeit_pruefen()
func schaden_nehmen(schaden):
	healthbar.value -= schaden
	leben_spieler -= schaden
	print("Leben: ", leben_spieler)
	if leben_spieler <= 0:
		get_tree().change_scene_to_file("res://szenen/game_over.tscn")
func upgrade_1():
	get_tree().paused= true
	$"CanvasLayer2/upgrade 1/heilen".show()
	$"CanvasLayer2/upgrade 1/speed".show()
	$"CanvasLayer2/upgrade 1/schaden".show()
func _on_heilen_pressed() -> void:
	$"CanvasLayer2/upgrade 1/heilen".hide()
	$"CanvasLayer2/upgrade 1/speed".hide()
	$"CanvasLayer2/upgrade 1/schaden".hide()
	leben_spieler += 20
	print("leben: " + str(leben_spieler))
	healthbar.value += 20
	get_tree().paused = false
	Global.geschenke_killed =0
	upgrade_aktiv = false
func _on_speed_pressed() -> void:
	$"CanvasLayer2/upgrade 1/heilen".hide()
	$"CanvasLayer2/upgrade 1/speed".hide()
	$"CanvasLayer2/upgrade 1/schaden".hide()
	Global.speed_spieler += 40
	print("speed:" + str(Global.speed_spieler))
	get_tree().paused = false
	Global.geschenke_killed = 0
	upgrade_aktiv = false
func _on_schaden_pressed() -> void: 

	$"CanvasLayer2/upgrade 1/heilen".hide()
	$"CanvasLayer2/upgrade 1/speed".hide()
	$"CanvasLayer2/upgrade 1/schaden".hide()
	Global.schaden += 20
	print("schaden: " + str(Global.schaden))
	get_tree().paused = false
	Global.geschenke_killed = 0
	upgrade_aktiv = false
func schwierigkeit_pruefen():
	var neue_stufe = min(11, int(überlebenszeit / 30) + 1)
	if neue_stufe != Global.schwierigkeitstufe:
		Global.schwierigkeitstufe = neue_stufe
		print("Schwierigkeitsstufe: ", neue_stufe)
		$"Enemy spawn".spawnrate_anpassen()
		schwierigkeit_anzeigen()
func schwierigkeit_anzeigen():
	$"labels buttons usw/Schwierigkeit".text = "Difficulty " + str(Global.schwierigkeitstufe)
	$"labels buttons usw/Schwierigkeit".show()
	await get_tree().create_timer(1.0).timeout
	$"labels buttons usw/Schwierigkeit".hide()
