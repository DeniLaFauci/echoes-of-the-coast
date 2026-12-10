class_name SkySetup
extends Node3D

# Configura sole, cielo fisico e illuminazione globale all'avvio
func _ready() -> void:
	_create_sun()
	_create_environment()

func _create_sun() -> void:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	# Inclinazione bassa sull'orizzonte per la luce calda da tramonto
	sun.rotation_degrees = Vector3(-4.0, 35.0, 0.0)
	sun.light_color = Color(1.0, 0.85, 0.68)
	sun.light_energy = 1.6
	# Attiva ombre morbide e realistiche
	sun.shadow_enabled = true
	sun.shadow_blur = 1.5
	add_child(sun)

func _create_environment() -> void:
	var world_env := WorldEnvironment.new()
	var env := Environment.new()
	var sky := Sky.new()
	var sky_mat := PhysicalSkyMaterial.new()

	# Parametri atmosferici fisici per un tramonto costiero
	sky_mat.turbidity = 6.0				# Atmosfera più limpida per vedere il disco solare
	sky_mat.sun_disk_scale = 1.5		# Disco solare bem definito
	sky_mat.rayleigh_coefficient = 3.0
	sky_mat.mie_coefficient = 0.005

	sky.sky_material = sky_mat
	env.background_mode = Environment.BG_SKY
	env.sky = sky

	# ACES Tonemapping: evita bianchi bruciati e migliora i contrasti
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	env.tonemap_exposure = 1.05

	# Illuminazione globale in tempo reale (SDFGI)
	env.sdfgi_enabled = true
	env.sdfgi_use_occlusion = true

	# Nebbia volumetrica 3D per profondità atmosferica
	env.volumetric_fog_enabled = true
	env.volumetric_fog_density = 0.002
	env.volumetric_fog_albedo = Color(1.0, 0.88, 0.75)

	# Bloom leggero per il bagliore del sole
	env.glow_enabled = true
	env.glow_intensity = 0.4
	env.glow_bloom = 0.15

	world_env.environment = env
	add_child(world_env)
