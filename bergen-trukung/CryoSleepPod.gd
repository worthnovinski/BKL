class_name CryosleepPod
extends NPC

@export_file("*.tscn") var next_era_scene: String = "res://ironAge.tscn"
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
			"choices": [
				{
					"label": "Continue",
					"next": "trigger_scene_change"
				}
			]
		},
		"trigger_scene_change": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "",
			"choices": []
		}
	}


func refresh_vault_state() -> void:
	if _is_pod_unlocked():
		dialogue_tree["start"] = dialogue_tree["pod_unlocked"]


func set_flag(flag_name: String) -> void:
	flags[flag_name] = true
	if flag_name == "entered_cryosleep":
		_record_era_outcome()
		call_deferred("_go_to_next_era")


func _record_era_outcome() -> void:
	var solved_harvest := false
	var gave_guns := false

	for node in get_tree().root.find_children("*", "StaticBody2D", true, false):
		if node is Jin and node.flags.get("solved_jin_quest", false):
			solved_harvest = true
		elif node is Maik and node.flags.get("gave_weapons_to_maik", false):
			gave_guns = true

	if gave_guns:
		Lexicon.era1_outcome = "weapons"
	elif solved_harvest:
		Lexicon.era1_outcome = "harvest"
	else:
		Lexicon.era1_outcome = "none"


func _go_to_next_era() -> void:
	var dialogue_box := get_tree().root.find_child("DialogueBox", true, false)
	if dialogue_box != null and dialogue_box.has_signal("dialogue_finished"):
		await dialogue_box.dialogue_finished
	get_tree().change_scene_to_file(next_era_scene)


func _is_pod_unlocked() -> bool:
	if flags.get("cryosleep_unlocked", false):
		return true
	for node in get_tree().root.find_children("*", "StaticBody2D", true, false):
		if node is WeaponsVault and node.flags.get("cryosleep_unlocked", false):
			return true
	return false
