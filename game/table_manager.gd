extends Node2D


var turn = 1 # Turn for player 1 or 2 (bot by default)
var can_pass_turn = false
var player_coins = [0, 0, 0] # Save coins for table, player 1 and player 2


func _ready() -> void:
	start_turn(1)


func _process(delta: float) -> void:
	$Coin/Label.text = str(player_coins[turn])


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("A"):
		if can_pass_turn == true:
			$AButton/Accept.play()
			if turn == 1: 
				start_turn(2) 
				return
			if turn == 2: 
				start_turn(1) 
				return 
		if %Dice.rolling == false:
			$AButton/Accept.play()
			%Dice.roll()
			$AButton.hide()
			$BButton.hide()
			$Result.hide()


func roll_finished(result):
	# Show result of the roll?
	#$Result.text = "Result: " + str(result)
	$Result.show()
	for r in range(result):
		var tile_pressed = %Board.advance_pawn(turn) # Advance the current player pawn
		if tile_pressed is not bool:
			$CurrentTile.text = tile_pressed.name
			tile_reward(tile_pressed)
			await get_tree().create_timer(1.5).timeout
			# Wait one second to move another
	can_pass_turn = true


func tile_reward(tile_data):
	if tile_data.name == "Garden":
		player_coins[turn] += 1


func start_turn(player: int):
	print("Player ", str(player), " plays")
	can_pass_turn = false
	turn = player
	$CurrentTile.text = ""
	if turn == 1:
		$AButton.show()
		$BButton.show()
		$Result.text = "Your turn"
		return
	if turn == 2:
		%Dice.roll()
		$Result.show()
		$Result.text = "Ea-nasir is playing..."
		return
