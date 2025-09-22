extends Node2D


var turn = 1 # Turn for player 1 or 2 (bot by default)
var can_pass_turn := false
var can_roll := true
var player_coins = [0, 0, 0] # Save coins for table, player 1 and player 2
var menu_shown : bool = false
var menu_selected : int = 0
var menu_elements = []
var small_menu_selected : int = 0
var small_menu_elements = []


func _ready() -> void:
	start_turn(1)
	menu_elements = $Menu/MenuSelect.get_children()
	small_menu_elements = $BoardMenu/MenuSelect.get_children()


func _process(delta: float) -> void:
	$Coin/Label.text = str(player_coins[turn])
	# Set Selected of MenuSelect
	for i in range(menu_elements.size()):
		menu_elements[i].get_child(0).hide()
		if menu_selected == i:
			menu_elements[i].get_child(0).show()
	# Set Selected of SmallMenu
	for i in range(small_menu_elements.size()):
		small_menu_elements[i].get_child(0).hide()
		if small_menu_selected == i:
			small_menu_elements[i].get_child(0).show()
	# Change small menu text
	if can_pass_turn == true:
		$BoardMenu/MenuSelect/Roll.text = "Pass"
	else:
		$BoardMenu/MenuSelect/Roll.text = "Roll"


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("B") and $BoardMenu.visible:
		switch_menu()
	# menu controls
	if menu_shown == true:
		if event.is_action_pressed("Down"):
			if menu_selected < menu_elements.size()-1: menu_selected += 1
			$ArrowsSound.play()
		if event.is_action_pressed("Up"):
			if menu_selected > 0: menu_selected -= 1
			$ArrowsSound.play()
	else:
		if event.is_action_pressed("Down"):
			if small_menu_selected < menu_elements.size(): small_menu_selected += 1
			$ArrowsSound.play()
		if event.is_action_pressed("Up"):
			if small_menu_selected > 0: small_menu_selected -= 1
			$ArrowsSound.play()
		if event.is_action_pressed("A") and $BoardMenu.visible:
			if small_menu_selected == 0: 
				if can_pass_turn == false and can_roll == true:
					%Dice.roll(self)
					$Result.hide()
					can_roll = false
				if can_pass_turn == true:
					start_turn(2)


func switch_menu():
	menu_shown = !menu_shown
	if menu_shown == true:
		$Menu/AnimationPlayer.play("Show_menu")
	else:
		$Menu/AnimationPlayer.play_backwards("Show_menu")


func roll_finished(result):
	# Show result of the roll?
	#$Result.text = "Result: " + str(result)
	$Result.show()
	for r in range(result):
		var tile_pressed = %Board.advance_pawn(turn) # Advance the current player pawn
		if tile_pressed is not bool:
			$CurrentTile.text = tile_pressed.name
			tile_reward(tile_pressed)
		# Wait one second to move another
		await get_tree().create_timer(1).timeout
	can_pass_turn = true
	if turn == 2: start_turn(1)


func tile_reward(tile_data):
	if tile_data.name == "Garden":
		player_coins[turn] += 1


func start_turn(player: int = -1):
	can_pass_turn = false
	if player < 0:
		if turn == 1: player = 2
		if turn == 2: player = 1
	turn = player
	$CurrentTile.text = ""
	can_roll = true
	print("Player ", str(player), " plays")
	if turn == 1:
		$Result.text = "Your turn"
		$BoardMenu.show()
		$RivalDice.hide()
		return
	if turn == 2:
		$RivalDice.show()
		%RivalDice.roll(self)
		$Result.show()
		$Result.text = "Ea-nasir is playing..."
		$BoardMenu.hide()
		return
