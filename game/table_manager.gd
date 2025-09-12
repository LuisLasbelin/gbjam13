extends Node2D


func _ready() -> void:
	$Result.hide()
	$AButton.show()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("A"):
		%Dice.roll()
		$AButton.hide()
		$Result.hide()


func roll_finished(result):
	$Result.text = "Result: " + str(result)
	$Result.show()
