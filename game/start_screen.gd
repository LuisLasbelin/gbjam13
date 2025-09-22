extends Node2D

@export var frame : int = 0
@onready var splash = $SplashArt

func _process(delta: float) -> void:
	splash.material.set("shader_parameter/fade", frame)


func _ready() -> void:
	$"../AnimatedSprite2D".animation_finished.connect(play_splash)


func play_splash():
	$"../AnimatedSprite2D".hide()
	$"../AnimationPlayer".play("start screen")
