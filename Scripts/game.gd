extends Node

var guerra: int = 0
var artes: int = 0
var manha: int = 0


var active_factions : Array[FactionResource] = []

@export var non_conflict_events: Array[EventResource]
@export var all_possible_events : Array[EventResource]
@export var conflict_events : Array[EventResource]

@onready var encounter = load("res://Cenas/Encounter.tscn")
@onready var troopLabel = load("res://Cenas/troopLabel.tscn")
@onready var playerLabel = $Panels/UI_Panel/FeedbackLabel


func _process(delta: float) -> void:
	playerLabel.text = "Hero: "+   "W "+str(guerra)+ ", A "+str(artes)+", M "+str(manha)


func _on_event_timer_timeout():
	trigger_random_event()
	for faction in active_factions:
		$Panels/UI_Panel/Scroller/TroopsContainer.get_child(active_factions.find(faction)).update_text()
		if(faction.current_troops <= 0):
			$Panels/UI_Panel/Scroller/TroopsContainer.get_child(active_factions.find(faction)).queue_free()
			active_factions.remove_at(active_factions.find(faction))
func trigger_random_event():
	if(active_factions.size() <= 2):
		var random_event = non_conflict_events.pick_random()
		show_event_popup(random_event)
	elif(active_factions.size() <= 8):
		var random_event = all_possible_events.pick_random()
		print("Tipo de Evento: "+ str(random_event.event_type))
		show_event_popup(random_event)
	else:
		var random_event = conflict_events.pick_random()
		print("Tipo de Evento: "+ str(random_event.event_type))
		show_event_popup(random_event)


func compareValues(faction : FactionResource):
	var playerValues = Vector3(guerra, artes, manha)
	var factionValues = Vector3(faction.guerra, faction.artes, faction.manha)
	var evasion = floor((playerValues - factionValues).length())
	print(faction.faction_name + ": "+ str(str(faction.current_troops)+"/"+str(faction.troops)))
	faction.current_troops -=evasion
	$Panels/UI_Panel/Scroller/TroopsContainer.get_child(active_factions.find(faction)).update_text()
	if(faction.current_troops <= 0):
		$Panels/UI_Panel/Scroller/TroopsContainer.get_child(active_factions.find(faction)).queue_free()
		active_factions.remove_at(active_factions.find(faction))
	

func show_event_popup(event_data: EventResource):
	var encounter_instance = encounter.instantiate()
	if($Encounters.get_child_count() == 0):
		encounter_instance.position = Vector2(16,16)
	elif($Encounters.get_child(0).position == Vector2(136,192)):
		encounter_instance.position = Vector2(16,16)
	else:
		encounter_instance.position = Vector2(136,192)
	encounter_instance.resourceAux = event_data
	encounter_instance.name = "Encounter"
	get_node("Encounters").add_child(encounter_instance)

# Exemplo de como você adicionaria uma facção
func add_faction(faction_to_add: FactionResource):
	var labelInstance = troopLabel.instantiate()
	var new_faction_instance = FactionResource.new()
	new_faction_instance.drawStats()
	new_faction_instance.resource_name = faction_to_add.faction_name
	active_factions.append(new_faction_instance)
	labelInstance.resourceMirror = new_faction_instance
	labelInstance.resourceMirror.faction_name = faction_to_add.faction_name
	$Panels/UI_Panel/Scroller/TroopsContainer.add_child(labelInstance)
	print(faction_to_add.faction_name, " se juntou à marcha!")


func _on_month_timer_timeout() -> void:
	for x in active_factions:
		compareValues(x)
