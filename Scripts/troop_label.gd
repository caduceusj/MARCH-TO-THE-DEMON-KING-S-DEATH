extends Label

var resourceMirror : Resource
var bandName : String 
var stats: String

func _ready() -> void:
	update_text()
	pass # Replace with function body.

func update_text():
	text = resourceMirror.faction_name +" : "+ "W "+str(resourceMirror.guerra)+ ", A "+str(resourceMirror.artes)+", M "+str(resourceMirror.manha) + "\n"+ "Army : "+str(resourceMirror.current_troops)
