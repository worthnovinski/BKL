class_name Marsi
extends NPC


func _ready() -> void:
	npc_name = "Marsi"
	_build_tree()


func refresh_vault_state() -> void:
	for node in get_tree().root.find_children("*", "StaticBody2D", true, false):
		if node is Jin and node.flags.get("knows_marsi", false):
			flags["knows_marsi"] = true
			break


func _build_tree() -> void:
	dialogue_tree = {
		"start": {
			"text": "Hullo!",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": _get_all_start_statements(),
					"next_on_success": "route_main",
					"next_on_fail": "Marsi_Confused"
				},
				{
					"label": "Leave",
					"next": ""
				}
			]
		},

		"Marsi_Confused": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "She doesn't know what that means!",
			"choices": [
				{ "label": "[Try again]", "next": "start" }
			]
		},

		"Starter_Hi": {
			"text": "Hi thair, hev wi met? Ai dunno yer naim",
			"choices": [
				{ "label": "Say “Arthur”", "next": "Hi_Arthur" },
				{ "label": "No", "next": "Hi_No" }
			]
		},
		"Hi_Arthur": {
			"text": "Ah, wel aim Marsi! Nais tew michew, Arthur!",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"Hi_No": {
			"text": "Ah, wel aim Marsi! Wut iz yur naim?",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Say “Arthur”", "next": "Hi_No_Arthur" }
			]
		},
		"Hi_No_Arthur": {
			"text": "Nais tew michew, Arthur!",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Starter_Are_You_Marsi": {
			"text": "Aim Marsi! Or yew lookin fur mi?",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Nod", "next": "Marsi_Nod" },
				{ "label": "Shake head", "next": "Marsi_Shake" }
			]
		},
		"Marsi_Nod": {
			"text": "Wut fur?",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"Marsi_Shake": {
			"text": "Oke",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Ask_Name_Reply": {
			"text": "Aim Marsi! End yew?",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Say “Arthur”", "next": "Nice_To_Meet" }
			]
		},
		"Nice_To_Meet": {
			"text": "Nais tew michew, Arthur!",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"What_Are_You_Reply": {
			"text": "Aim Marsi! Ai just tend tew mi kidz end mi litl gardun.",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Garden_Reply": {
			"text": "Ai dew gro theangz, tho aim no farmir or predewser laik Jin. Mi gardun duzent hev potitos or corn, si tew smawl.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": _get_what_grows_statements(),
					"next_on_success": "Bebisnaks_Reply",
					"next_on_fail": "Marsi_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"Bebisnaks_Reply": {
			"text": "Mai mether yut tew gro them, tho ai fergawt wut shi wood kall them. Ai kall them bebisnaks, bikez ai tarted tew gro them win mai firt kid wuz born.",
			"set_flags": ["knows_bebisnaks"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Describe_Bebisnaks": {
			"text": "Thay or not big end lumpi laik potitos, nor nero end laird laik corn. Thay or e bit laik tha parts of e kawb, bet mur round. Thay or not thet culir ither.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["wut", "culir", "or", "thay"],
						["wut", "culir"]
					],
					"next_on_success": "Bebisnaks_Color",
					"next_on_fail": "Marsi_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"Bebisnaks_Color": {
			"text": "Thay or tha culir ev gres, or tha clothz ev tha corn.",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Guess_Veg" }
			]
		},
		"EOIN_Guess_Veg": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "The vegetable she is describing seems familiar, what do you think it might be?",
			"choices": [
				{ "label": "Peas", "next": "EOIN_Peas_Describe_Win" },
				{ "label": "Carrots", "next": "EOIN_Guess_Wrong" },
				{ "label": "Tomatoes", "next": "EOIN_Guess_Wrong" }
			]
		},
		"EOIN_Guess_Wrong": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "Are you sure? [try again]",
			"choices": [
				{ "label": "Peas", "next": "EOIN_Peas_Describe_Win" },
				{ "label": "Carrots", "next": "EOIN_Guess_Wrong" },
				{ "label": "Tomatoes", "next": "EOIN_Guess_Wrong" }
			]
		},
		"EOIN_Peas_Describe_Win": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["knows_about_peas"],
			"text": "That sounds about right! Peas enrich soil, so they might be able to fix their harvest problem by alternating planting peas and their other major crops! You should tell Jin this.",
			"choices": []
		},

		"Have_What": {
			"text": "Hev wut?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [["bebisnaks"]],
					"next_on_success": "Yes_Sure",
					"next_on_fail": "Marsi_Confused"
				}
			]
		},
		"Yes_Sure": {
			"text": "Yes, shur!",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Peas_Give_Win" }
			]
		},
		"EOIN_Peas_Give_Win": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["knows_about_peas", "has_peas"],
			"text": "These look like peas! Peas enrich soil, so they might be able to fix their harvest problem by alternating planting peas and their other major crops! You should tell Jin this.",
			"choices": []
		}
	}


func resolve_dynamic_node(target_node: String, submitted_words: Array[String]) -> String:
	match target_node:
		"route_main":
			if submitted_words in [["hi"], ["helo"], ["hello"], ["nais", "tew", "michew"], ["hi", "nais", "tew", "michew"]]:
				return "Starter_Hi"
			elif submitted_words in [["or", "yew", "marsi"], ["marsi"]]:
				return "Starter_Are_You_Marsi"
			elif submitted_words in [
				["wochi", "kall", "yirsel"], ["wochih", "kall", "yirsel"],
				["wochih", "kall", "yirselh"], ["wochi", "kall", "yirselh"],
				["wut", "iz", "yur", "naim"], ["wut", "iz", "yer", "naim"]
			]:
				return "Ask_Name_Reply"
			elif submitted_words in [
				["wut", "or", "yew"], ["wut", "dew", "yew", "dew"], ["wut", "dew", "yew", "dew", "hir"]
			]:
				return "What_Are_You_Reply"

			if flags.get("knows_marsi", false):
				if submitted_words in _get_garden_statements() or submitted_words in _get_what_grows_statements():
					return "Garden_Reply"

			if flags.get("knows_bebisnaks", false):
				if submitted_words in _get_bebisnaks_describe_statements():
					return "Describe_Bebisnaks"
				elif submitted_words in [["kin", "ai", "hev", "sum"], ["kin", "ai", "hev"]]:
					return "Have_What"

	return "Marsi_Confused"


func _get_all_start_statements() -> Array:
	var list: Array = [
		["hi"], ["helo"], ["hello"], ["nais", "tew", "michew"], ["hi", "nais", "tew", "michew"],
		["or", "yew", "marsi"], ["marsi"],
		["wochi", "kall", "yirsel"], ["wochih", "kall", "yirsel"],
		["wochih", "kall", "yirselh"], ["wochi", "kall", "yirselh"],
		["wut", "iz", "yur", "naim"], ["wut", "iz", "yer", "naim"],
		["wut", "or", "yew"], ["wut", "dew", "yew", "dew"], ["wut", "dew", "yew", "dew", "hir"],
		["kin", "ai", "hev", "sum"], ["kin", "ai", "hev"]
	]
	list.append_array(_get_garden_statements())
	list.append_array(_get_what_grows_statements())
	list.append_array(_get_bebisnaks_describe_statements())
	return list


func _get_garden_statements() -> Array:
	return [
		["jin", "tol", "mi", "yew", "plint", "theangz"], ["jin", "tol", "mi", "yew", "plint"],
		["jin", "tol", "mi", "yew", "gro", "theangz"], ["jin", "tol", "mi", "yew", "gro"],
		["tha", "predewser", "tol", "mi", "yew", "gro", "theangz"], ["tha", "predewser", "tol", "mi", "yew", "gro"],
		["predewser", "tol", "mi", "yew", "gro", "theangz"], ["predewser", "tol", "mi", "yew", "gro"],
		["tha", "predewser", "tol", "mi", "yew", "plint", "theangz"], ["tha", "predewser", "tol", "mi", "yew", "plint"],
		["predewser", "tol", "mi", "yew", "plint", "theangz"], ["predewser", "tol", "mi", "yew", "plint"],
		["dew", "yew", "plint", "theangz"], ["dew", "yew", "plint"],
		["yew", "plint", "theangz"], ["yew", "plint"],
		["dew", "yew", "gro", "theangz"], ["dew", "yew", "gro"],
		["yew", "gro", "theangz"], ["yew", "gro"]
	]


func _get_what_grows_statements() -> Array:
	return [
		["wut", "duz", "it", "gro"], ["wut", "duz", "gro"],
		["wut", "dew", "yew", "gro"], ["wut", "dew", "yew", "gro", "theangz"],
		["wut", "dew", "yew", "plint"], ["wut", "dew", "yew", "plint", "theangz"],
		["wut", "duz", "it", "plint"], ["wut", "duz", "plint"]
	]


func _get_bebisnaks_describe_statements() -> Array:
	return [
		["wut", "or", "bebisnaks", "laik"],
		["wut", "or", "bebisnaks"],
		["wut", "dew", "bebisnaks", "look", "laik"]
	]
