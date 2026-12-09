class_name Maik
extends NPC


func _ready() -> void:
	npc_name = "Maik"
	_build_tree()


func refresh_vault_state() -> void:
	for node in get_tree().root.find_children("*", "StaticBody2D", true, false):
		if node is WeaponsVault and node.flags.get("took_weapons", false):
			flags["has_weapons"] = true
			break


func _unlock_cryosleep_pod() -> void:
	for node in get_tree().root.find_children("*", "StaticBody2D", true, false):
		if node is CryosleepPod:
			node.flags["cryosleep_unlocked"] = true
			break


func _build_tree() -> void:
	dialogue_tree = {
		"start": {
			"text": "Hi.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": _get_all_start_statements(),
					"next_on_success": "route_main",
					"next_on_fail": "Maik_Confused"
				},
				{
					"label": "[Show Maik the weapons]",
					"requires_flag": "has_weapons",
					"next": "Show_Weapons_Reply"
				},
				{
					"label": "Leave",
					"next": ""
				}
			]
		},

		"Maik_Confused": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "He doesn't seem to understand what you mean. Try phrasing it differently!",
			"choices": [
				{ "label": "[Try again]", "next": "start" }
			]
		},

		"Ask_Name_Reply": {
			"text": "Aim Maik! End yew?",
			"choices": [
				{ "label": "Say “Arthur”", "next": "Nice_To_Meet" }
			]
		},
		"Nice_To_Meet": {
			"text": "Sa plezyer, dew yew nid initheang?",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"What_Are_You_Reply": {
			"text": "Aim tha faitgaid ov this tikimp.",
			"set_flags": ["knows_faitgaid"],
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["wut", "iz", "e", "faitgaid"],
						["wut", "iz", "faitgaid"],
						["wut", "iz", "e", "faitgait"],
						["wut", "iz", "faitgait"],
						["wut", "dew", "yew", "dew"]
					],
					"next_on_success": "Explain_Faitgaid",
					"next_on_fail": "Maik_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"Explain_Faitgaid": {
			"text": "Ai trin tha faitirz ev this tikimp, end ai lid them tew difind es. Bet risintli it hez bin hard.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Are_You_Predewser_Reply": {
			"text": "No, Jin iz. Shi tandz tew tha wet ev mi.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Are_You_Faitgaid_Reply": {
			"text": "Yes, aim tha faitgaid ov this tikimp.",
			"set_flags": ["knows_faitgaid"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Faitgaid_Only_Reply": {
			"text": "Or yew ahskin if aim tha faitgaid?",
			"choices": [
				{ "label": "Nod", "next": "Faitgaid_Nod" },
				{ "label": "Shake head", "next": "Faitgaid_Shake" }
			]
		},
		"Faitgaid_Shake": {
			"text": "Oke",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"Faitgaid_Nod": {
			"text": "Yes, aim tha faitgaid ov this tikimp.",
			"set_flags": ["knows_faitgaid"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Predewser_Only_Reply": {
			"text": "Or yew ahskin if aim tha predewser?",
			"choices": [
				{ "label": "Nod", "next": "Predewser_Nod" },
				{ "label": "Shake head", "next": "Predewser_Shake" }
			]
		},
		"Predewser_Shake": {
			"text": "Oke",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"Predewser_Nod": {
			"text": "No, Jin iz. Shi tandz tew tha wet ev mi.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Here_To_Help_Reply": {
			"text": "Rili? Aim nawt shir hou yew plin tew, bet wi kood yewz ul tha hil wi kin git. Our welir wuz dound lest wik, end hop hez bin hard sins.",
			"set_flags": ["heard_welir"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"What_Welir_Reply": {
			"text": "Thet iz, or wuz, tha pirsun hew med tha spirz end grannaivz fer our faitirz. Hiz naim wuz Hourd, end nun no hou tew wirk metul laik him.",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Hourd_Quiz" }
			]
		},
		"Who_Welir_Reply": {
			"text": "Hourd med tha spirz end grannaivz fer our faitirz. Nun no hou tew wirk metul laik him.",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Hourd_Quiz" }
			]
		},

		"EOIN_Hourd_Quiz": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "It seems that this village has lost an important tradesman from a recent attack. What do you think that Hourd used to do?",
			"choices": [
				{ "label": "Weaponsmith", "next": "EOIN_Weaponsmith_Win" },
				{ "label": "Cook", "next": "EOIN_Weaponsmith_Wrong" },
				{ "label": "Doctor", "next": "EOIN_Weaponsmith_Wrong" }
			]
		},
		"EOIN_Weaponsmith_Wrong": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "Are you sure? [try again]",
			"choices": [
				{ "label": "Weaponsmith", "next": "EOIN_Weaponsmith_Win" },
				{ "label": "Cook", "next": "EOIN_Weaponsmith_Wrong" },
				{ "label": "Doctor", "next": "EOIN_Weaponsmith_Wrong" }
			]
		},
		"EOIN_Weaponsmith_Win": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["eoin_weaponsmith_win"],
			"text": "That sounds about right! I’m not sure if I necessarily recommend it, but you could go back to the cave and get them some guns. No promises how giving them advanced weaponry will affect their future, though.",
			"choices": []
		},
		"Oh_Weapons_Prompt": {
			"text": "O?",
			"choices": [
				{
					"label": "[Show Maik the weapons]",
					"requires_flag": "has_weapons",
					"next": "Show_Weapons_Reply"
				},
				{
					"label": "Leave",
					"next": ""
				}
			]
		},

		"Show_Weapons_Reply": {
			"text": "Wou! Ai hev nevir sin sumtheang laik thiz bifir. Or yew shir thet thiz wil hil es gint our neberz?",
			"choices": [
				{
					"label": "[Nod]",
					"next": "Weapons_Nod"
				},
				{
					"label": "[Shake Head]",
					"next": "Weapons_Shake"
				}
			]
		},

		"Weapons_Nod": {
			"text": "This iz good newz! Kin yew sho mi hou tew yewz them?",
			"choices": [
				{
					"label": "[Show him how to use them]",
					"next": "Teach_Weapons_Time_Skip"
				},
				{
					"label": "[Don’t]",
					"next": "Dont_Teach_Weapons"
				}
			]
		},

		"Teach_Weapons_Time_Skip": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "Minutes later.",
			"choices": [
				{ "label": "Continue", "next": "Maik_Weapons_Thanks" }
			]
		},
		"Maik_Weapons_Thanks": {
			"text": "Think yew vairi much! With thiz, our neberz will bi et our mirsi! Wut or thiz kul?",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Name_Weapons" }
			]
		},
		"EOIN_Name_Weapons": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "It seems he’s asking what these are called. Now, you could tell him what they used to be called, in the way you pronounced it (borrowing, such as gun), you can adapt it to the local phonology, as if they never lost the word (which would be spelled gin), or you can give it a new name altogether! Hit O to open the Orthography to know how your spelling of the word will be perceived by them.",
			"choices": [
				{
					"label": "[Enter name for guns]",
					"action": "name_word",
					"definition": "gun",
					"next": "EOIN_Weapons_Given_End"
				}
			]
		},
		"EOIN_Weapons_Given_End": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["gave_weapons_to_maik", "cryosleep_unlocked"],
			"text": "I hope this was the right move, we should probably freeze now to see how it plays out.",
			"choices": []
		},

		"Dont_Teach_Weapons": {
			"text": "O, oke.",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Dont_Teach_End" }
			]
		},
		"EOIN_Dont_Teach_End": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["kept_weapons", "cryosleep_unlocked"],
			"text": "They won’t be able to use the weapons if you don’t show them. If you don’t want to give them the weapons, you can go back to the pod and just go to the next era.",
			"choices": []
		},

		"Weapons_Shake": {
			"text": "O, oke.",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Shake_Weapons_End" }
			]
		},
		"EOIN_Shake_Weapons_End": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["kept_weapons", "cryosleep_unlocked"],
			"text": "If you don’t want to give him the weapons, you can go back to the pod",
			"choices": []
		}
	}


func resolve_dynamic_node(target_node: String, submitted_words: Array[String]) -> String:
	match target_node:
		"route_main":
			if submitted_words in [["hi"], ["wochih", "kall", "yirsel"], ["wochi", "kall", "yirsel"], ["wochih", "kall", "yirselh"]]:
				return "Ask_Name_Reply"
			elif submitted_words == ["wut", "or", "yew"]:
				return "What_Are_You_Reply"
			elif submitted_words == ["wut", "dew", "yew", "dew"]:
				if flags.get("knows_faitgaid", false):
					return "Explain_Faitgaid"
				return "What_Are_You_Reply"
			elif submitted_words in [["or", "yew", "e", "predewser"], ["or", "yew", "predewser"], ["or", "yew", "e", "predusser"], ["or", "yew", "predusser"]]:
				return "Are_You_Predewser_Reply"
			elif submitted_words in [["or", "yew", "e", "faitgaid"], ["or", "yew", "faitgaid"]]:
				return "Are_You_Faitgaid_Reply"
			elif submitted_words == ["faitgaid"]:
				return "Faitgaid_Only_Reply"
			elif submitted_words in [["predewser"], ["predusser"]]:
				return "Predewser_Only_Reply"

			if flags.get("knows_faitgaid", false):
				if submitted_words in [["wut", "iz", "e", "faitgaid"], ["wut", "iz", "faitgaid"], ["wut", "iz", "e", "faitgait"], ["wut", "iz", "faitgait"]]:
					return "Explain_Faitgaid"
				elif submitted_words in [["aim", "hir", "tew", "hil"], ["aim", "hir", "tew", "ofer", "hil"]]:
					return "Here_To_Help_Reply"

			if flags.get("heard_welir", false):
				if submitted_words in _get_what_welir_statements():
					return "What_Welir_Reply"
				elif submitted_words in _get_who_welir_statements():
					return "Who_Welir_Reply"

			if flags.get("has_weapons", false):
				if submitted_words in _get_weapons_offer_statements():
					return "Oh_Weapons_Prompt"

	return "Maik_Confused"


func set_flag(flag_name: String) -> void:
	flags[flag_name] = true
	if flag_name == "cryosleep_unlocked":
		_unlock_cryosleep_pod()


func _get_all_start_statements() -> Array:
	var list: Array = [
		["hi"], ["wochih", "kall", "yirsel"], ["wochi", "kall", "yirsel"], ["wochih", "kall", "yirselh"],
		["wut", "or", "yew"], ["wut", "dew", "yew", "dew"],
		["or", "yew", "e", "predewser"], ["or", "yew", "predewser"],
		["or", "yew", "e", "predusser"], ["or", "yew", "predusser"],
		["or", "yew", "e", "faitgaid"], ["or", "yew", "faitgaid"],
		["faitgaid"], ["predewser"], ["predusser"],
		["wut", "iz", "e", "faitgaid"], ["wut", "iz", "faitgaid"],
		["wut", "iz", "e", "faitgait"], ["wut", "iz", "faitgait"],
		["aim", "hir", "tew", "hil"], ["aim", "hir", "tew", "ofer", "hil"]
	]
	list.append_array(_get_what_welir_statements())
	list.append_array(_get_who_welir_statements())
	list.append_array(_get_weapons_offer_statements())
	return list


func _get_what_welir_statements() -> Array:
	return [
		["welir"], ["wut", "welir"], ["wut", "wuz", "welir"], ["wut", "iz", "welir"],
		["wut", "e", "welir"], ["wut", "wuz", "e", "welir"], ["wut", "iz", "e", "welir"]
	]


func _get_who_welir_statements() -> Array:
	return [
		["hew", "welir"], ["hew", "wuz", "welir"], ["hew", "iz", "welir"],
		["hew", "e", "welir"], ["hew", "tha", "welir"], ["hew", "yir", "welir"],
		["hew", "wuz", "e", "welir"], ["hew", "wuz", "tha", "welir"], ["hew", "wuz", "yir", "welir"],
		["hew", "iz", "e", "welir"], ["hew", "iz", "tha", "welir"], ["hew", "iz", "yir", "welir"]
	]


func _get_weapons_offer_statements() -> Array:
	return [
		["fur"], ["fur", "yew"], ["hir"],
		["look"], ["hir", "look"],
		["look", "et"], ["hir", "look", "et"],
		["look", "et", "this"], ["hir", "look", "et", "this"],
		["look", "et", "thiz"], ["hir", "look", "et", "thiz"],
		["ai", "kin", "hil"], ["ai", "kin", "hil", "yew"], ["ai", "kin", "hil", "yir"],
		["ai", "kin", "hil", "yir", "tikimp"], ["ai", "kin", "hil", "yew", "yir"],
		["ai", "kin", "hil", "yew", "yir", "tikimp"],
		["ai", "kin", "hil"], ["ai", "kin", "hil", "yew"], ["ai", "kin", "hil", "yir"],
		["ai", "kin", "hil", "yir", "tikimp"], ["ai", "kin", "hil", "yew", "yir"],
		["ai", "kin", "hil", "yew", "yir", "tikimp"],
		["ai", "kin", "fiks"],
		["ai", "no", "hou", "hil"], ["ai", "no", "hou", "tew", "hil"],
		["ai", "no", "hou", "hil", "yer"], ["ai", "no", "hou", "hil", "neberz"],
		["ai", "no", "hou", "hil", "yew"], ["ai", "no", "hou", "hil", "yer", "neberz"],
		["ai", "no", "hou", "tew", "hil", "yer"], ["ai", "no", "hou", "tew", "hil", "neberz"],
		["ai", "no", "hou", "tew", "hil", "yew"], ["ai", "no", "hou", "tew", "hil", "yer", "neberz"],
		["ai", "no", "hou", "hil"], ["ai", "no", "hou", "tew", "hil"],
		["ai", "no", "hou", "hil", "yer"], ["ai", "no", "hou", "hil", "neberz"],
		["ai", "no", "hou", "hil", "yew"], ["ai", "no", "hou", "hil", "yer", "neberz"],
		["ai", "no", "hou", "tew", "hil", "yer"], ["ai", "no", "hou", "tew", "hil", "neberz"],
		["ai", "no", "hou", "tew", "hil", "yew"], ["ai", "no", "hou", "tew", "hil", "yer", "neberz"],
		["ai", "no", "hou", "fiks"], ["ai", "no", "hou", "tew", "fiks"],
		["ai", "no", "hou", "hil", "fiks"], ["ai", "no", "hou", "tew", "hil", "fiks"],
		["ai", "no", "hou", "fiks", "yer"], ["ai", "no", "hou", "fiks", "neberz"],
		["ai", "no", "hou", "fiks", "yer", "neberz"], ["ai", "no", "hou", "tew", "fiks", "yer"],
		["ai", "no", "hou", "tew", "fiks", "neberz"], ["ai", "no", "hou", "tew", "fiks", "yer", "neberz"],
		["ai", "no", "hou", "hil", "fiks", "yer"], ["ai", "no", "hou", "hil", "fiks", "neberz"],
		["ai", "no", "hou", "hil", "fiks", "yer", "neberz"], ["ai", "no", "hou", "tew", "hil", "fiks", "yer"],
		["ai", "no", "hou", "tew", "hil", "fiks", "neberz"], ["ai", "no", "hou", "tew", "hil", "fiks", "yer", "neberz"],
		["hil", "yew"], ["hil", "yew", "ul"], ["hil", "yew", "etek"], ["hil", "yew", "ul", "etek"],
		["hil", "yew"], ["hil", "yew", "ul"], ["hil", "yew", "etek"], ["hil", "yew", "ul", "etek"],
		["etek"], ["hir", "etek"], ["fur", "etek"], ["hir", "fur", "etek"]
	]
