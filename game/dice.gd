extends Node2D


@onready var dice_rolling_scene : PackedScene = preload("res://game/dice_rolling.tscn")
@onready var dice_result_scene : PackedScene = preload("res://game/dice_result.tscn")
var rolling : bool = false
var last_roll : int = 0


func roll(dice : int = 3):
	if rolling: return
	clear_dice()
	rolling = true # Block rolling to avoid double rolls
	var dice_array = []
	last_roll = -1
	for d in range(dice):
		var drs = dice_rolling_scene.instantiate()
		drs.position = Vector2(randi_range(0, 55), -16)
		drs.linear_velocity = Vector2(randi_range(32,64), 0)
		drs.gravity_scale = 0.25
		get_parent().add_child(drs)
		dice_array.append(drs)
	get_tree().create_timer(2.25).timeout.connect(dice_result)


func dice_result():
	var children = get_parent().get_children()
	last_roll = 0
	for child in children:
		if child.is_in_group("Roll"):
			var pos = child.position
			child.queue_free()
			var res = dice_result_scene.instantiate()
			res.position = pos
			var number = round(randf())
			if number == 0: res.frame = randi_range(3,5)
			if number != 0: res.frame = randi_range(0,2)
			last_roll += number
			get_parent().add_child(res)
	# If the total result is 0, will activate the special event
	# TODO: special event with 0 roll
	print("Roll result: ", last_roll)
	# Reset the rolling system and call the roll_finished on manager
	rolling = false
	get_parent().roll_finished(last_roll)


func clear_dice():
	var children = get_parent().get_children()
	for child in children:
		if child.is_in_group("Roll"):
			child.queue_free()
