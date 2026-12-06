class_name Marsi
extends NPC


func _ready() -> void:
	npc_name = "Old Lady"
	dialogue_tree = {
		"start": {
			"text": "Hi!",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						# Phase 1: Starters
						["hi"],
						["helo"],
						["or", "yew", "marsi"],
						# Phase 2: Unlocked once knows_marsi is true
						["jin", "tol", "mi", "yew", "plint", "theangz"],
						["jin", "tol", "mi", "yew", "plint"],
						["jin", "tol", "mi", "yew", "gro", "theangz"],
						["jin", "tol", "mi", "yew", "gro"],
						["tha", "predewser", "tol", "mi", "yew", "gro", "theangz"],
						["tha", "predewser", "tol", "mi", "yew", "gro"],
						["predewser", "tol", "mi", "yew", "gro", "theangz"],
						["predewser", "tol", "mi", "yew", "gro"],
						["tha", "predewser", "tol", "mi", "yew", "plint", "theangz"],
						["tha", "predewser", "tol", "mi", "yew", "plint"],
						["predewser", "tol", "mi", "yew", "plint", "theangz"],
						["predewser", "tol", "mi", "yew", "plint"],
						["dew", "yew", "plint", "theangz"],
						["dew", "yew", "plint"],
						["yew", "plint", "theangz"],
						["yew", "plint"],
						["dew", "yew", "gro", "theangz"],
						["dew", "yew", "gro"],
						["yew", "gro", "theangz"],
						["yew", "gro"],
						# Phase 3: Unlocked once knows_bebisnaks is true
						["wut", "or", "bebisnaks", "laik"],
						["wut", "or", "bebisnaks"],
						["wut", "dew", "bebisnaks", "look", "laik"],
						["kin", "ai", "hev", "sum"],
						["kin", "ai", "hev"]
					],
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

		# --- STARTER 1: HI ---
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

		# --- STARTER 2: OR YEW MARSI? ---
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

		# --- PHASE 2: WHAT SHE PLANTS ---
		"Garden_Reply": {
			"text": "Ai dew gro theangz, tho aim no farmir or predewser laik Jin. Mi gardun duzent hev potitos or corn, si tew smawl.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["wut", "duz", "it", "gro"],
						["wut", "duz", "gro"],
						["wut", "dew", "yew", "gro"],
						["wut", "dew", "yew", "plint"],
						["wut", "duz", "it", "plint"],
						["wut", "duz", "plint"]
					],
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

		# --- PHASE 3A: DESCRIBE BEBISNAKS ---
		"Describe_Bebisnaks": {
			"text": "Thay or not big end lumpi laik potitos, nor thin end laird laik corn. Thay or e bit laik tha parts of e kawb, bet roundir. Thay or not thet culir ither.",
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
			"text": "That sounds about right! Peas enrich soil, so they might be able to fix their harvest problem by alternating planting peas and their other major crops! You should tell Jin this.",
			"choices": []
		},

		# --- PHASE 3B: KIN AI HEV (SUM)? ---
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
			"text": "These look like peas! Peas enrich soil, so they might be able to fix their harvest problem by alternating planting peas and their other major crops! You should tell Jin this.",
			"choices": []
		}
	}


func resolve_dynamic_node(target_node: String, submitted_words: Array[String]) -> String:
	match target_node:
		"route_main":
			# Phase 1: Always available starters
			if submitted_words in [["hi"], ["helo"]]:
				return "Starter_Hi"
			elif submitted_words == ["or", "yew", "marsi"]:
				return "Starter_Are_You_Marsi"

			# Phase 2: Only valid once player knows this is Marsi
			if flags.get("knows_marsi", false):
				if submitted_words in [
					["jin", "tol", "mi", "yew", "plint", "theangz"],
					["jin", "tol", "mi", "yew", "plint"],
					["jin", "tol", "mi", "yew", "gro", "theangz"],
					["jin", "tol", "mi", "yew", "gro"],
					["tha", "predewser", "tol", "mi", "yew", "gro", "theangz"],
					["tha", "predewser", "tol", "mi", "yew", "gro"],
					["predewser", "tol", "mi", "yew", "gro", "theangz"],
					["predewser", "tol", "mi", "yew", "gro"],
					["tha", "predewser", "tol", "mi", "yew", "plint", "theangz"],
					["tha", "predewser", "tol", "mi", "yew", "plint"],
					["predewser", "tol", "mi", "yew", "plint", "theangz"],
					["predewser", "tol", "mi", "yew", "plint"],
					["dew", "yew", "plint", "theangz"],
					["dew", "yew", "plint"],
					["yew", "plint", "theangz"],
					["yew", "plint"],
					["dew", "yew", "gro", "theangz"],
					["dew", "yew", "gro"],
					["yew", "gro", "theangz"],
					["yew", "gro"]
				]:
					return "Garden_Reply"

			# Phase 3: Only valid once player knows about bebisnaks
			if flags.get("knows_bebisnaks", false):
				if submitted_words in [
					["wut", "or", "bebisnaks", "laik"],
					["wut", "or", "bebisnaks"],
					["wut", "dew", "bebisnaks", "look", "laik"]
				]:
					return "Describe_Bebisnaks"
				elif submitted_words in [
					["kin", "ai", "hev", "sum"],
					["kin", "ai", "hev"]
				]:
					return "Have_What"

	return "Marsi_Confused"
