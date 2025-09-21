extends Node2D


var turn = 1 # Turn for player 1 or 2 (bot by default)
var can_pass_turn := false
var can_roll := true
var player_coins = [0, 0, 0] # Save coins for table, player 1 and player 2
var menu_shown : bool = false
var menu_selected : int = 0
var small_menu_selected : int = 0


func _ready() -> void:
	start_turn(1)


func _process(delta: float) -> void:
	$Coin/Label.text = str(player_coins[turn])
	# Set Selected of MenuSelect
	var menu_elements = $Menu/MenuSelect.get_children()
	for i in range(menu_elements.size()):
		menu_elements[i].get_child(0).hide()
		if menu_selected == i:
			menu_elements[i].get_child(0).show()
	# Set Selected of SmallMenu
	var small_menu_elements = $BoardMenu/MenuSelect.get_children()
	for i in range(small_menu_elements.size()):
		small_menu_elements[i].get_child(0).hide()
		if small_menu_selected == i:
			small_menu_elements[i].get_child(0).show()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("A") and menu_shown == false:
		if can_pass_turn == true:
			if turn == 1: 
				start_turn(2)
				return
			if turn == 2: 
				start_turn(1)
				return
		if can_roll == true:
			%Dice.roll()
			$Result.hide()
			can_roll = false
	if event.is_action_pressed("B"):
		switch_menu()
	# menu controls
	if menu_shown == true:
		if event.is_action_pressed("Down"):
			var menu_elements = $Menu/MenuSelect.get_children()
			if menu_selected < menu_elements.size()-1: menu_selected += 1
			$ArrowsSound.play()
		if event.is_action_pressed("Up"):
			if menu_selected > 0: menu_selected -= 1
			$ArrowsSound.play()
	else:
		if event.is_action_pressed("Down"):
			var menu_elements = $BoardMenu/MenuSelect.get_children()
			if small_menu_selected < menu_elements.size()-1: small_menu_selected += 1
			$ArrowsSound.play()
		if event.is_action_pressed("Up"):
			if small_menu_selected > 0: small_menu_selected -= 1
			$ArrowsSound.play()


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
		await get_tree().create_timer(1.5).timeout
	can_pass_turn = true


func tile_reward(tile_data):
	if tile_data.name == "Garden":
		player_coins[turn] += 1


func start_turn(player: int):
	print("Player ", str(player), " plays")
	can_pass_turn = false
	turn = player
	$CurrentTile.text = ""
	can_roll = true
	if turn == 1:
		$Result.text = "Your turn"
		return
	if turn == 2:
		%Dice.roll()
		$Result.show()
		$Result.text = "Ea-nasir is playing..."
		return
