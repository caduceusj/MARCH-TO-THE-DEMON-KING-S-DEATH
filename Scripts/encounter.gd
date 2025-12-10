extends Panel

@onready var opt1 : Button = $Option1
@onready var opt2 : Button = $Option2
@onready var label : Label = $Label


var target : String = ""

var game : Control
var choices: Array[ChoiceResource] 
var resourceAux : EventResource = load("res://Scripts/Resources/Encounters/group.tres")

var eventType
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	eventType = resourceAux.event_type
	print(eventType)
	game = get_parent().get_parent()
	set_label()
	pass # Replace with function body.

func set_label():
	choices = resourceAux.get("choices")
	if eventType == 1 :  #SE O EVENTO FOR CONFLITO
		resourceAux.choose_two_factions(game.active_factions)
		label.text = resourceAux.choices[0].Faction.faction_name + " is fighting with " + resourceAux.choices[1].Faction.faction_name
	if(resourceAux.isFaction):
		resourceAux.choices[1].Faction.pick_random_name()
		label.text = resourceAux.choices[1].Faction.faction_name + " would like to join your crusade"
	elif(eventType == 2):
		label.text = resourceAux.event_text
	opt1.text = choices[0].text
	opt2.text = choices[1].text
		

func _on_timer_timeout() -> void:
	if(resourceAux.isFaction):
		_on_option_1_button_down()
	if eventType == 1:
		print("CONFLITO")
		var faction_unfavored =game.active_factions[game.active_factions.find(resourceAux.choices[1].Faction)]
		faction_unfavored.current_troops -= 20
		if(faction_unfavored.current_troops <=0):
			game.active_factions.remove_at(game.active_factions.find(resourceAux.choices[1].Faction))
		faction_unfavored = game.active_factions[game.active_factions.find(resourceAux.choices[0].Faction)]
		faction_unfavored.current_troops -= 20
		if(faction_unfavored.current_troops <=0):
			game.active_factions.remove_at(game.active_factions.find(resourceAux.choices[0].Faction))
		pass
	else:
		randomize()
		var random : int
		random = randi_range(0,1)
		game.guerra += choices[random].guerra_change
		game.artes += choices[random].artes_change
		game.manha += choices[random].manha_change

func _on_option_1_button_down() -> void:
	if(resourceAux.isFaction):
		pass
	elif eventType == 1:
		var faction_favored =  game.active_factions[game.active_factions.find(resourceAux.choices[0].Faction)]
		faction_favored.current_troops += 20
		if(faction_favored.current_troops > faction_favored.troops):
			faction_favored.current_troops = faction_favored.troops
		
		var faction_unfavored =  game.active_factions[game.active_factions.find(resourceAux.choices[1].Faction)]
		faction_unfavored.current_troops -= 20
		if(faction_unfavored.current_troops <=0):
			game.active_factions.remove_at(game.active_factions.find(resourceAux.choices[1].Faction))
		
		
		pass # Replace with function body.
	else:
		game.guerra += choices[0].guerra_change
		game.artes += choices[0].artes_change
		game.manha += choices[0].manha_change
	queue_free()


func _on_option_2_button_down() -> void:
	if(resourceAux.isFaction):
		game.add_faction(choices[1].Faction)
	elif eventType == 1:
		var faction_favored = game.active_factions[game.active_factions.find(resourceAux.choices[1].Faction)]
		faction_favored.current_troops += 20
		if(faction_favored.current_troops > faction_favored.troops):
			faction_favored.current_troops = faction_favored.troops
		
		var faction_unfavored =  game.active_factions[game.active_factions.find(resourceAux.choices[0].Faction)]
		faction_unfavored.current_troops -= 20
		if(faction_unfavored.current_troops <=0):
			game.active_factions.remove_at(game.active_factions.find(resourceAux.choices[0].Faction))
		

	else:
		game.guerra += choices[0].guerra_change
		game.artes += choices[0].artes_change
		game.manha += choices[0].manha_change
		pass
	queue_free()
