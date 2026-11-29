extends Control

#variables
#enemy = [base_attack, base_health, base_armour]
const enemies = {
	"basic": [2, 5, 0],
	"heavy": [4, 10, 0],
	"HD LH": [6, 4, 0]
}

var player_attributes = {
	"attack": 0,
	"health": 0,
	"armour": 0
}

var enemy_attributes = {
	"type": "",
	"attack": 0,
	"health": 0,
	"armour": 0
}

#functions
func new_enemy():
	enemy_attributes["type"] = enemies.keys().pick_random()
	enemy_attributes["attack"] = enemies[enemy_attributes["type"]][0]
	enemy_attributes["health"] = enemies[enemy_attributes["type"]][1]
	enemy_attributes["armour"] = enemies[enemy_attributes["type"]][2]

func end_turn():
	#totals all attributes
	var attributes = $binary_container.apply_effects(player_attributes, enemy_attributes)
	player_attributes = attributes[0]
	enemy_attributes = attributes[1]
	
	#attacks
	player_attributes["health"] -= enemy_attributes["attack"] / player_attributes["armour"]
	enemy_attributes["health"] -= player_attributes["attack"] / enemy_attributes["armour"]
	
	if player_attributes["health"] <= 0:
		pass
	elif enemy_attributes["health"] <= 0:
		new_enemy()
