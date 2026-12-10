extends Control

const max_messages = 10
@export var notif_prefab : PackedScene
@onready var vbox = $MarginContainer/VBoxContainer
@onready var typing_sfx = $TextIncoming

func notify(msg):
	var n = notif_prefab.instantiate()
	vbox.add_child(n)
	n.set_notif(msg, self)
	
	if vbox.get_child_count() > max_messages:
		vbox.get_child(0).queue_free()

func text_type_effect():
	if !typing_sfx.playing:
		typing_sfx.play()
