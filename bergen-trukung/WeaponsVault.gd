class_name WeaponsVault
extends NPC

@export var maik_npc: NPC


func _ready() -> void:
	npc_name = "EOIN"
	dialogue_tree = {
		"start": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "This is our weapons safe, the technology of humanity has reverted significantly, so these modern weapons are incredibly ahead of them. We should be fine in the unlikely event that locals are hostile.",
			"choices": []
		},
		"weapons_available": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "These are our weapons in case of an emergency. We can give some of them to Maik, but keep in mind that the introduction of such weaponry might have downstream consequences for their society. In case you don’t want to give them to him, I’ll unlock the cryosleep chamber so you can sleep into the next era.",
			"choices": [
				{
					"label": "Take weapons",
					"next": "took_weapons_confirm"
				},
				{
					"label": "Leave weapons",
					"next": "left_weapons_confirm"
				}
			]
		},
		"took_weapons_confirm": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["took_weapons"],
			"text": "You take the weapons from the safe. You can bring them to Maik now.",
			"choices": []
		},
		"left_weapons_confirm": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["cryosleep_unlocked"],
			"text": "You leave the weapons in the safe. The cryosleep chamber is now unlocked.",
			"choices": []
		}
	}


## Call this right before dialogue_box.start_dialogue(self) (or override your interact method)
func refresh_vault_state() -> void:
	if _has_unlocked_weapons():
		dialogue_tree["start"] = dialogue_tree["weapons_available"]


func _has_unlocked_weapons() -> bool:
	var maik := _find_maik()
	if maik == null:
		return false
	return maik.flags.get("eoin_weaponsmith_win", false)


func _find_maik() -> NPC:
	if maik_npc != null:
		return maik_npc
	# Automatically locate Maik if he is in the current scene tree
	for node in get_tree().root.find_children("*", "Maik", true, false):
		if node is NPC:
			maik_npc = node
			return maik_npc
	return null
