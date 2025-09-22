extends Node2D


@onready var gameboard = preload("res://game/table.tscn")


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("A") and self.visible:
		$".".hide()
		$"../StartScreen".hide()
		var board_instance = gameboard.instantiate()
		get_parent().add_child(board_instance)
