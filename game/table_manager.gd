extends Node2D


var turn = 1 # Turn for player 1 or 2 (bot by default)
var can_pass_turn = false


func _ready() -> void:
	start_turn(1)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("A"):
		if can_pass_turn == true:
			if turn == 1: 
				start_turn(2) 
				return
			if turn == 2: 
				start_turn(1) 
				return 
		if %Dice.rolling == false:
			%Dice.roll()
			$AButton.hide()
			$Result.hide()


func roll_finished(result):
	$Result.text = "Result: " + str(result)
	$Result.show()
	for r in range(result):
		var tile_pressed = %Board.advance_pawn(turn) # Advance the current player pawn
		if tile_pressed is not bool:
			$CurrentTile.text = tile_pressed.name
			await get_tree().create_timer(1).timeout
			# Wait one second to move another
	can_pass_turn = true


func start_turn(player: int):
	print("Player ", str(player), " plays")
	can_pass_turn = false
	turn = player
	if turn == 1:
		$AButton.show()
		$Result.hide()
		return
	if turn == 2:
		%Dice.roll()
		$Result.show()
		$Result.text = "Baal is rolling..."
		return
