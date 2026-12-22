extends Control

@export var bullet_image : PackedScene

@onready var bullet_parent = $MarginContainer/VBoxContainer

func set_image(bi):
	if bi != bullet_image:
		for c in bullet_parent.get_children():
			bullet_parent.remove_child(c)
	bullet_image = bi

func set_ammo_count(count):
	var diff = count - bullet_parent.get_child_count()
	while diff != 0:
		if diff > 0:
			bullet_parent.add_child(bullet_image.instantiate())
			diff -= 1
		elif diff < 0:
			var c = bullet_parent.get_child(0)
			bullet_parent.remove_child(c)
			c.queue_free()
			diff += 1
