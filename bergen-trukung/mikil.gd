class_name Maik
extends NPC


func _ready() -> void:
	npc_name = "Maik"
	dialogue_tree = {
		"start": {
			"text": "Hi.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						# Phase 1: Starters
						["hi"],
						["wochih", "kall", "yirsel"],
						["wochi", "kall", "yirsel"],
						["wochih", "kall", "yirselh"],
						["wut", "or", "yew"],
						["wut", "dew", "yew", "dew"],
						["or", "yew", "e", "predewser"],
						["or", "yew", "predewser"],
						["or", "yew", "e", "predusser"],
						["or", "yew", "predusser"],
						["or", "yew", "e", "faitgaid"],
						["or", "yew", "faitgaid"],
						["faitgaid"],
						["predewser"],
						["predusser"],
						# Phase 2: Unlocked once knows_faitgaid is true
						["wut", "iz", "e", "faitgaid"],
						["wut", "iz", "faitgaid"],
						["wut", "iz", "e", "faitgait"],
						["wut", "iz", "faitgait"],
						["aim", "hir", "tew", "hilp"],
						["aim", "hir", "tew", "ofer", "hilp"],
						# Phase 3: Unlocked once heard_welir is true
						["welir"],
						["wut", "welir"],
						["wut", "wuz", "welir"],
						["wut", "iz", "welir"],
						["wut", "e", "welir"],
						["wut", "wuz", "e", "welir"],
						["wut", "iz", "e", "welir"],
						["hew", "welir"],
						["hew", "wuz", "welir"],
						["hew", "iz", "welir"],
						["hew", "e", "welir"],
						["hew", "tha", "welir"],
						["hew", "yir", "welir"],
						["hew", "wuz", "e", "welir"],
						["hew", "wuz", "tha", "welir"],
						["hew", "wuz", "yir", "welir"],
						["hew", "iz", "e", "welir"],
						["hew", "iz", "tha", "welir"],
						["hew", "iz", "yir", "welir"]
					],
					"next_on_success": "route_main",
					"next_on_fail": "Maik_Confused"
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

		# --- STARTER 1: NAME ---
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

		# --- STARTER 2: WUT OR YEW / WUT DEW YEW DEW ---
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

		# --- STARTER 3: OR YEW (E) PREDEWSER ---
		"Are_You_Predewser_Reply": {
			"text": "No, Jin iz. Shi tandz tew tha wet ev mi.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		# --- STARTER 4: OR YEW (E) FAITGAID ---
		"Are_You_Faitgaid_Reply": {
			"text": "Yes, aim tha faitgaid ov this tikimp.",
			"set_flags": ["knows_faitgaid"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		# --- STARTER 5: FAITGAID? ---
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

		# --- STARTER 6: PREDEWSER? ---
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

		# --- PHASE 2: OFFER HELP ---
		"Here_To_Help_Reply": {
			"text": "Rili? Aim nawt shir hou yew plin tew, bet wi kood yewz ul tha hilp wi ken git. Our welir wuz dound lest wik, end hop hez bin hard sins.",
			"set_flags": ["heard_welir"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		# --- PHASE 3: WELIR & HOURD ---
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
		}

	}


func resolve_dynamic_node(target_node: String, submitted_words: Array[String]) -> String:
	match target_node:
		"route_main":
			# Phase 1: Always available starters
			if submitted_words in [["hi"], ["wochih", "kall", "yirsel"], ["wochi", "kall", "yirsel"], ["wochih", "kall", "yirselh"]]:
				return "Ask_Name_Reply"
			elif submitted_words == ["wut", "or", "yew"]:
				return "What_Are_You_Reply"
			elif submitted_words == ["wut", "dew", "yew", "dew"]:
				# If player already knows he is the faitgaid, explain what he does; otherwise introduce role first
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

			# Phase 2: Only valid once player knows he is the faitgaid
			if flags.get("knows_faitgaid", false):
				if submitted_words in [["wut", "iz", "e", "faitgaid"], ["wut", "iz", "faitgaid"], ["wut", "iz", "e", "faitgait"], ["wut", "iz", "faitgait"]]:
					return "Explain_Faitgaid"
				elif submitted_words in [["aim", "hir", "tew", "hilp"], ["aim", "hir", "tew", "ofer", "hilp"]]:
					return "Here_To_Help_Reply"

			# Phase 3: Only valid once player has heard the word "welir"
			if flags.get("heard_welir", false):
				if submitted_words in [
					["welir"],
					["wut", "welir"],
					["wut", "wuz", "welir"],
					["wut", "iz", "welir"],
					["wut", "e", "welir"],
					["wut", "wuz", "e", "welir"],
					["wut", "iz", "e", "welir"]
				]:
					return "What_Welir_Reply"
				elif submitted_words in [
					["hew", "welir"],
					["hew", "wuz", "welir"],
					["hew", "iz", "welir"],
					["hew", "e", "welir"],
					["hew", "tha", "welir"],
					["hew", "yir", "welir"],
					["hew", "wuz", "e", "welir"],
					["hew", "wuz", "tha", "welir"],
					["hew", "wuz", "yir", "welir"],
					["hew", "iz", "e", "welir"],
					["hew", "iz", "tha", "welir"],
					["hew", "iz", "yir", "welir"]
				]:
					return "Who_Welir_Reply"

	return "Maik_Confused"
