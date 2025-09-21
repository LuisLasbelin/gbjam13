extends Node2D

@export var frame : int = 0
@onready var splash = $SplashArt

func _process(delta: float) -> void:
	splash.material.set("shader_parameter/fade", frame)
