class_name EventResource
extends Resource

enum EventType { ENCONTRO, CONFLITO, PERIGO }

@export var event_text: String = "Um evento acontece..."
@export var event_type: EventType = EventType.ENCONTRO
@export var isFaction : bool = false
@export var image: Texture2D

@export var choices: Array[ChoiceResource]
@export var required_faction_tags: Array[String]


func choose_two_factions(factions : Array[FactionResource]):
	var shuffle_factions : Array[FactionResource] = factions.duplicate()
	shuffle_factions.shuffle()
	var faction1 = factions.pick_random()
	shuffle_factions.remove_at(shuffle_factions.find(faction1))
	print(shuffle_factions)
	var faction2 = factions.pick_random()
	choices[0].Faction = faction1
	choices[0].text = "Se aliar com " + faction1.faction_name 
	choices[1].Faction = faction2
	choices[1].text = "Se aliar com " + faction2.faction_name 
	
	
	
