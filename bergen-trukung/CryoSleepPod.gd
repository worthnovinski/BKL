class_name CryosleepPod
extends NPC

signal cryosleep_activated

@export var weapons_vault: NPC


func _ready() -> void:
	npc_name = "EOIN"
	dialogue_tree = {
		"start": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "This is your cryosleep pod, you can use it to freeze yourself and go into the future, but right now you should speak to the people here, at least learn a little about their problems, even if you don’t solve them.",
			"choices": []
		},
		"pod_unlocked": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "Do you want to go into the future? Remember, this cannot be undone. Make sure you’ve done everything you want to do.",
			"choices": [
				{
					"label": "Freeze yourself",
					"next": "freeze_confirm"
				},
				{
					"label": "Stay a little longer",
					"next": ""
				}
			]
		},
		"freeze_confirm": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["entered_cryosleep"],
			"text": "Initiating cryosleep sequence. See you in the next era, Arthur.",
			"choices": []
		}
	}


func refresh_vault_state() -> void:
	if _is_pod_unlocked():
		dialogue_tree["start"] = dialogue_tree["pod_unlocked"]


func _is_pod_unlocked() -> bool:
	if flags.get("cryosleep_unlocked", false):
		return true

	var vault := _find_vault()
	if vault != null and vault.flags.get("cryosleep_unlocked", false):
		return true

	return false


func _find_vault() -> NPC:
	if weapons_vault != null:
		return weapons_vault
	for node in get_tree().root.find_children("*", "WeaponsVault", true, false):
		if node is NPC:
			weapons_vault = node
			return weapons_vault
	return null
