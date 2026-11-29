extends Control

#variables
@export var bit_1: NodePath
@export var bit_2: NodePath
@export var bit_3: NodePath
@export var bit_4: NodePath
@export var bit_5: NodePath
@export var bit_6: NodePath
@export var bit_7: NodePath
@export var bit_8: NodePath

@onready var binary_number = "00000000"
@onready var denary_integer

#[min value, max value, percentage chance]
const grid_attributes = {
	"attack": [1, 5, 30],
	"health": [1, 5, 30],
	"armour": [1, 5, 25],
	"multiply all": [1, 3, 15],
}
var grid_spaces = [
	["null", 0],
	["null", 0],
	["null", 0],
	["null", 0],
	["null", 0],
	["null", 0],
	["null", 0],
	["null", 0]
]

#functions
func set_binary_number():
	denary_integer = randi_range(1, 255)
	binary_number = String.num_int64(denary_integer, 2)
	
func shift_binary_number(amount, direction):
	var _binary_int: int = binary_number.bin_to_int()
	if direction == "left":
		_binary_int <<= amount
	elif direction == "right":
		_binary_int >>= amount
	binary_number = String.num_int64(_binary_int, 2)

func display_binary_number():
	get_node(bit_1).text = binary_number[0]
	get_node(bit_2).text = binary_number[1]
	get_node(bit_3).text = binary_number[2]
	get_node(bit_4).text = binary_number[3]
	get_node(bit_5).text = binary_number[4]
	get_node(bit_6).text = binary_number[5]
	get_node(bit_7).text = binary_number[6]
	get_node(bit_8).text = binary_number[7]

func assign_grid_attributes(minimum, maximum):
	var chosen_bits = []
	grid_spaces = [
		["null", 0],
		["null", 0],
		["null", 0],
		["null", 0],
		["null", 0],
		["null", 0],
		["null", 0],
		["null", 0]
	]
	
	for i in range(randi_range(minimum, maximum)):
		chosen_bits.append(randi_range(1, 8))
	
	#replaces all duplicates
	for i in range(len(chosen_bits)):
		for j in range(len(chosen_bits)):
			if (chosen_bits[i] == chosen_bits[j]) and (i != j):
				while chosen_bits[j] == chosen_bits[i]:
					chosen_bits[j] = randi_range(1, 8)
	
	#set grid space to random key + random value in range specified by dictionary
	for bit in chosen_bits:
		var random_effect = grid_attributes.keys().pick_random()
		grid_spaces[bit-1] = [random_effect, randi_range(grid_attributes[random_effect][0], grid_attributes[random_effect][1])]

func apply_effects(player_attributes, enemy_attributes):
	for i in range(len(grid_spaces)):
		if grid_spaces[i][0] != "null":
			if grid_spaces[i][0] == "multiply all":
				if binary_number[i] == 1:
					for attribute in player_attributes:
						player_attributes[attribute] *= grid_spaces[i][1]
				else:
					for attribute in enemy_attributes:
						enemy_attributes[attribute] *= grid_spaces[i][1]
			elif binary_number[i] == 1:
				player_attributes[grid_spaces[i][0]] += grid_spaces[i][1]
			else:
				enemy_attributes[grid_spaces[i][0]] += grid_spaces[i][1]
			var combined_attributes = [player_attributes, enemy_attributes]
			return combined_attributes
