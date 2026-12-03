extends Control

const max_messages = 10
@export var notif_prefab : PackedScene
@onready var vbox = $MarginContainer/VBoxContainer

func notify(msg):
	var n = notif_prefab.instantiate()
	vbox.add_child(n)
	n.set_notif(msg)
	
	if vbox.get_child_count() > max_messages:
		vbox.get_child(0).queue_free()
