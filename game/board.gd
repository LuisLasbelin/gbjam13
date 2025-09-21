extends Node2D


var route1 = [
	# Low channel
	Vector2(72, 104),
	Vector2(88, 104),
	Vector2(104, 104),
	Vector2(120, 104),
	# Middle channel
	Vector2(120, 88),
	Vector2(104, 88),
	Vector2(88, 88),
	Vector2(72, 88),
	# Bridge
	Vector2(56, 88),
	Vector2(40, 88),
	Vector2(24, 88),
	# Low channel
	Vector2(24, 104),
	Vector2(40, 104),
]

var route2 = [
	# Low channel
	Vector2(72, 74),
	Vector2(88, 74),
	Vector2(104, 74),
	Vector2(120, 74),
	# Middle channel
	Vector2(120, 88),
	Vector2(104, 88),
	Vector2(88, 88),
	Vector2(72, 88),
	# Bridge
	Vector2(56, 88),
	Vector2(40, 88),
	Vector2(24, 88),
	# Low channel
	Vector2(24, 74),
	Vector2(40, 74),
]

var tiles = [
	{
		"name": "Garden",
		"atlas_coords": Vector2i(0,0)
	},
	{
		"name": "Star",
		"atlas_coords": Vector2i(1,0)
	},
	{
		"name": "Door",
		"atlas_coords": Vector2i(2,0)
	},
	{
		"name": "Pond",
		"atlas_coords": Vector2i(3,0)
	}
]

@onready var pawn1 = $Player1Pawn
@onready var pawn2 = $Player2Pawn
var pawn1_tile = 0
var pawn2_tile = 0


func get_tile_data(pawn_position: Vector2):
	var tile_coords = %Tiles.get_cell_atlas_coords(%Tiles.local_to_map(pawn_position))
	if tile_coords is Vector2i: 
		for t in tiles:
			if tile_coords == t.atlas_coords:
				return t
	return false


func advance_pawn(pawn_id : int):
	if pawn_id == 1:
		pawn1_tile += 1
		pawn1.position = route1[pawn1_tile]
		$Move.play()
		return get_tile_data(route1[pawn1_tile])
	if pawn_id == 2:
		pawn2_tile += 1
		pawn2.position = route2[pawn2_tile]
		$Move.play()
		return get_tile_data(route2[pawn2_tile])
	return false
