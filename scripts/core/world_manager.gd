extends Node3D

func _ready() -> void:
	# Aggiunge il modulo del cielo e dell'illuminazione
	var sky_setup := SkySetup.new()
	add_child(sky_setup)

	# Telecamera temporanea puntata verso il tramonto
	var cam := Camera3D.new()
	cam.position = Vector3(0.0, 3.0, 0.0)
	cam.rotation_degrees = Vector3(4.0, 215.0, 0.0)
	add_child(cam)
