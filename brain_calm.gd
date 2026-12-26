extends Node

@onready var npc = $"../.."
@onready var brain = $".."

func damage_reaction(info):
	var source = info.get("source")
	if source != null:
		if source in Globals.actors:
			if source.team == npc.team:
				npc.gun_ready = false
				npc.attack_target = null
				npc.set_target_plan(npc.move_to_random, 5, 60)
				brain.state = brain.PANIC
				npc.speed_input = 2
				npc.play_bark(brain.barks.get("friendly_fire"))
			else:
				npc.gun_ready = true
				npc.attack_target = source
				npc.set_target_plan(npc.fire_at_target, 30, brain.fire_burst_frames)
				npc.speed_input = 1
				brain.state = brain.AGGRESSIVE
				npc.play_bark(brain.barks.get("pain"))

func noise_reaction(info):
	if info.get("source") == npc.body:
		return
	if info.get("type") == "bullet_impact":
		npc.set_target_plan(npc.stop, 0)
		npc.play_bark(brain.barks.get("confused"))
	else:
		npc.gun_ready = true
		brain.state = brain.SEARCHING
		npc.play_bark(brain.barks.get("search"))
		npc.speed_input = 0

func plan_done(plan):
	if plan == npc.follow_path:
		brain.path_next_node()
	elif plan == npc.reload:
		brain.path_next_node()

func process():
	var target = npc.find_visible_target()
	if target != null:
		npc.play_bark(brain.barks.get("enemy_found"))
		brain.state = brain.AGGRESSIVE
		npc.gun_ready = true
		npc.attack_target = target
		npc.set_plan_immediately(npc.stop)
		npc.set_target_plan(npc.fire_at_target, 120, brain.fire_burst_frames)
	elif npc.get_ammo_current() != npc.get_ammo_max():
		npc.set_target_plan(npc.reload, 0)
