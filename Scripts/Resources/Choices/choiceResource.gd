# choice_resource.gd
# Define uma única opção dentro de um evento e suas consequências.
class_name ChoiceResource
extends Resource

@export var Faction : FactionResource



@export var text: String = "Fazer algo."
@export_group("Mudanças nos Atributos do Jogador")
@export var guerra_change: int = 0
@export var artes_change: int = 0
@export var manha_change: int = 0
# Você pode adicionar outras consequências aqui, como perda de guerreiros.
@export var warriors_change_percentage: float = 0.0
