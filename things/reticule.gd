extends Control

@onready var dist_label = $Distance

func set_info(position, distance):
	if distance < 0.0:
		dist_label.text = "---.-"
	else:
		dist_label.text = "%3.1f" % distance
	
	global_position = Globals.global_viewport.get_camera_3d().unproject_position(position)
