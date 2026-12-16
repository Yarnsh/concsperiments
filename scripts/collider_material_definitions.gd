extends Node

const defaults = {
	"floor_angle": deg_to_rad(40),
	"landing_friction": 20.0,
	"bullet_hole": null,
	"hit_vfx": "res://vfx/concrete_hit_effect.tscn",
	"footstep_sfx": "res://sfx/concrete_footstep.wav",
	"slide_sfx": "res://sfx/concrete_slide.wav"
}

const defs = {
	"conc": {
		"floor_angle": deg_to_rad(40),
		"landing_friction": 20.0,
		"bullet_hole": "res://vfx/concrete_bullet_hole_decal.tscn",
		"hit_vfx": "res://vfx/concrete_hit_effect.tscn",
		"footstep_sfx": "res://sfx/concrete_footstep.wav"
	},
	"person": {
		"hit_vfx": "res://vfx/body_hit_effect.tscn"
	},
	"metal": {
		"floor_angle": deg_to_rad(40),
		"landing_friction": 20.0,
		"bullet_hole": "res://vfx/concrete_bullet_hole_decal.tscn",
		"hit_vfx": "res://vfx/metal_hit_effect.tscn",
		"footstep_sfx": "res://sfx/metal_hit.wav"
	},
	"hollowmetal": {
		"floor_angle": deg_to_rad(40),
		"landing_friction": 20.0,
		"bullet_hole": "res://vfx/concrete_bullet_hole_decal.tscn",
		"hit_vfx": "res://vfx/hollow_metal_hit_effect.tscn",
		"footstep_sfx": "res://sfx/hollow_metal_step.wav"
	},
	"stone": {
		"floor_angle": deg_to_rad(40),
		"landing_friction": 20.0,
		"bullet_hole": "res://vfx/concrete_bullet_hole_decal.tscn",
		"hit_vfx": "res://vfx/concrete_hit_effect.tscn",
		"footstep_sfx": "res://sfx/concrete_footstep.wav"
	},
	"wood": {
		"floor_angle": deg_to_rad(40),
		"bullet_hole": "res://vfx/wood_bullet_hole_decal.tscn",
		"hit_vfx": "res://vfx/wood_hit_effect.tscn",
		"footstep_sfx": "res://sfx/wood_footstep.wav"
	},
	"grass": {
		"floor_angle": deg_to_rad(40),
		"landing_friction": 30.0,
		"bullet_hole": null,
		"hit_vfx": "res://vfx/grass_hit_effect.tscn"
	},
	"glass": {
		"floor_angle": deg_to_rad(15),
		"landing_friction": 5.0,
		"bullet_hole": null,
		"hit_vfx": "res://vfx/glass_hit_effect.tscn"
	},
	"shiny": {
		"floor_angle": deg_to_rad(5),
		"landing_friction": 1.0,
		"footstep_sfx": "res://sfx/glass_footstep.wav"
	}
}
