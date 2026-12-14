extends Node

var node_creation_parent = null
var schaden=50
var geschenke_killed = 0
var speed_spieler = 350
var schwierigkeitstufe = 1


func instance_node(node, location, parent):
	var node_instance = node.instantiate()
	parent.add_child(node_instance)
	node_instance.global_position = location
	return node_instance
