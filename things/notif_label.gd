extends Label

const lifetime = 2000
var target_text = ""
var start_time = 0
var par = null

func set_notif(t, p):
	target_text = t
	par = p
	start_time = Time.get_ticks_msec()

func _process(delta: float) -> void:
	var ol = text.length()
	text = target_text.substr(0, (Time.get_ticks_msec() - start_time) / 10)
	if par != null and ol != text.length():
		par.text_type_effect()
	if Time.get_ticks_msec() - start_time > lifetime:
		queue_free()
