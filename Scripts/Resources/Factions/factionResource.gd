class_name FactionResource
extends Resource


@export var faction_name: String = "Nome da Facção"
@export_group("Atributos (-5 a 5)")
@export_range(-5, 5) var guerra: int = 0
@export_range(-5, 5) var artes: int = 0
@export_range(-5, 5) var manha: int = 0
@export_range(100, 150) var troops: int = 125

var current_troops : int = troops


const MEDIEVAL_BAND_NAMES := [
	"Barbarians", "Ravens", "Vultures", "Skunks", "Wolves", "Falcons",
	"Avengers", "Knights", "Giants", "Thieves", "Assassins", "Corsairs",
	"Marauders", "Phantoms", "Specters", "Shadows", "Eagles", "Serpents",
	"Dragons", "Griffins", "Chimeras", "Titans", "Goblins", "Ogres",
	"Orcs", "Trolls", "Imps", "Demons", "Succubi", "Incubi", "Vampires",
	"Werewolves", "Liches", "Zombies", "Skeletons", "Gargoyles", "Beasts",
	"Fiends", "Hunters", "Warriors", "Guardians", "Renegades", "Exiles",
	"Outlaws", "Nomads", "Travelers", "Wanderers", "Pilgrims", "Crusaders",
	"Templars", "Paladins", "Archers", "Spearmen", "Swordsmen", "Sorcerers",
	"Mages", "Wizards", "Healers", "Priests", "Mystics", "Prophets",
	"Seers", "Scouts", "Trackers", "Rebels", "Revolters", "Liberators",
	"Defenders", "Protectors", "Avengers", "Vanguards", "Sentinels",
	"Brotherhood", "Sisterhood", "Covenant", "Legion", "Horde", "Clan",
	"Tribe", "Pack", "Cult", "Order", "Company", "Bandits", "Rogues",
	"Pillagers", "Ravagers", "Destroyers", "Annihilators", "Slayers",
	"Harbingers", "Reapers", "Whispers", "Silence", "Furies", "Heralds",
	"Ghosts", "Nightmares", "Spectres", "Wraiths"
]



# Tags para vincular eventos. Ex: ["guerreiros", "honrados", "brutos"]
@export var tags: Array[String]


func drawStats():
	randomize()
	guerra = randi_range(-5,5)
	artes = randi_range(-5,5)
	manha = randi_range(-5,5)
	troops = randi_range(100,150)
	current_troops = troops


func pick_random_name():
	if MEDIEVAL_BAND_NAMES.is_empty():
		return "N/A (lista vazia)"
	

	
	randomize()
	# Retorna o nome no índice sorteado
	faction_name = MEDIEVAL_BAND_NAMES.pick_random()
