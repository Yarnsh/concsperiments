extends BoneAttachment3D

@onready var character = $"../.."
const target_name = "mixamorig_RightHand"

@onready var palm = $PalmOffset
var gun = null

@export var spread = 0.08

func _ready() -> void:
	bone_name = target_name
	
	character.input.action_pressed.connect(action_pressed)
	gun = get_child(0).get_child(0)
	if gun != null:
		gun.enable_npc_mode(character)
		call_deferred("add_exceptions")

func add_exceptions():
	gun.add_exceptions(character.model.colliders.get_all_colliders())

func pickup_gun(pickup):
	var g = pickup.prefab.instantiate()
	palm.add_child(g)
	if pickup.ammo >= 0:
		g.ammo = pickup.ammo
	g.enable_npc_mode()
	gun = g
	add_exceptions()
	return true

func drop_gun():
	if gun != null:
		var drop = gun.pickup_prefab.instantiate()
		get_owner().add_child(drop)
		drop.ammo = gun.ammo
		drop.global_transform = character.global_transform
		drop.linear_velocity = global_basis.z * -3.0
		gun.hide()
		gun.queue_free()
		gun = null

func action_pressed(action):
	if action == "Fire":
		fire()
	elif action == "Reload":
		gun.reload()

func get_ammo_current():
	if gun != null:
		return gun.ammo
	return -1
func get_ammo_max():
	if gun != null:
		return gun.max_ammo
	return -1

func fire():
	gun.shooter.rotation = Vector3.ZERO
	if character.aim_target != null:
		gun.shooter.look_at(character.aim_target)
	gun.fire(character.aim_target, spread)
