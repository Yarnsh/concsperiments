extends Control

@onready var dist_label = $Distance

func set_info(pos, distance):
	if distance < 0.0:
		dist_label.text = "---.-M"
	else:
		dist_label.text = "%3.1fM" % distance
	
	global_position = Globals.global_viewport.get_camera_3d().unproject_position(pos)
