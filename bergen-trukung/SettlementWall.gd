class_name SettlementWall
extends NPC


func _ready() -> void:
	npc_name = "EOIN"
	dialogue_tree = {
		"start": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "It seems like they have put up walls to defend against outsiders. This is the end of the demo, good job on getting this far!",
			"choices": []
		}
	}
