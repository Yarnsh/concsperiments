extends Label

const lifetime = 2000
var target_text = ""
var start_time = 0

func set_notif(t):
	target_text = t
	start_time = Time.get_ticks_msec()

func _process(delta: float) -> void:
	text = target_text.substr(0, (Time.get_ticks_msec() - start_time) / 10)
	if Time.get_ticks_msec() - start_time > lifetime:
		queue_free()
