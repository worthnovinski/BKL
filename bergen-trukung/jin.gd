class_name Jin
extends NPC


func _ready() -> void:
	npc_name = "Jin"
	_build_tree()


func refresh_vault_state() -> void:
	_sync_marsi_flags()


func _sync_marsi_flags() -> void:
	for node in get_tree().root.find_children("*", "Marsi", true, false):
		if node is NPC:
			if node.flags.get("knows_about_peas", false):
				flags["knows_about_peas"] = true
			if node.flags.get("has_peas", false):
				flags["has_peas"] = true
			break


func _unlock_cryosleep_pod() -> void:
	for node in get_tree().root.find_children("*", "CryosleepPod", true, false):
		if node is NPC:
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
					"next_on_fail": "Jin_Confused"
				},
				{
					"label": "[Show Jin the peas]",
					"requires_flag": "has_peas",
					"next": "Show_Peas_Direct"
				},
				{
					"label": "Leave",
					"next": ""
				}
			]
		},

		"Jin_Confused": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "She doesn't seem to understand what you mean. Try phrasing it differently!",
			"choices": [
				{ "label": "[Try again]", "next": "start" }
			]
		},

		"Ask_Name_Reply": {
			"text": "Aim Jin! End yew?",
			"choices": [
				{ "label": "Say “Arthur”", "next": "Nice_To_Meet" }
			]
		},
		"Nice_To_Meet": {
			"text": "Nais tew michew Arthur.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"What_Are_You_Reply": {
			"text": "Aim tha predewser ev this tikimp.",
			"set_flags": ["knows_predewser"],
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["wut", "iz", "e", "predewser"],
						["wut", "iz", "predewser"],
						["wut", "dew", "yew", "dew"]
					],
					"next_on_success": "Explain_Predewser",
					"next_on_fail": "Jin_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"Explain_Predewser": {
			"text": "Ai hev e seksesful farm end ai gro much ev our tikimps fewd, sins main iz tha bigit, ai tich uther farmirz hou tew gro, tew.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Are_You_Predewser_Reply": {
			"text": "Aim tha predewser!",
			"set_flags": ["knows_predewser"],
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["wut", "iz", "e", "predewser"],
						["wut", "iz", "predewser"],
						["wut", "dew", "yew", "dew"]
					],
					"next_on_success": "Explain_Predewser_Alt",
					"next_on_fail": "Jin_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"Explain_Predewser_Alt": {
			"text": "Ai hev e farm end ai gro much ev our tikimps fewd, sins main iz tha bigit, ai tich ather farmirz hou tew gro, tew.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Are_You_Faitgaid_Reply": {
			"text": "No, Maik iz. hi tandz tew tha wet ev mi.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"Faitgaid_Only_Reply": {
			"text": "Or yew ahskin if aim tha faitgaid? No, yur lookin for Maik. hi tandz tew tha wet ev mi.",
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
			"text": "Yes, aim tha predewser ev this tikimp.",
			"set_flags": ["knows_predewser"],
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Here_To_Help_Reply": {
			"text": "Tiv tol mi yew mait look fur mi. Ai dunno hou yew plin tew fiks this fur es, but aim ulirs. Ich yir wi plint tha saim theangz et tha saim sizunz. Wi hev dun this sins bifer mi grimpawps ded wuz predewser. End oolusudin the crawps gro pyewni, ulredi wilt, or nawt et ul.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"What_Plant_Reply": {
			"text": "Ai plint mostli potitoz end corn. Thoz crawps fid mot ev our tikimp. Ai onli no e fyew hew plint uther crawps.",
			"set_flags": ["asked_what_she_plants"],
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["hew", "plint", "uther", "crawps"],
						["hew", "plint"],
						["hew"],
						["hew", "plint", "crawps"],
						["wut", "uther", "crawps"],
						["wut", "uther"],
						["wut", "uther", "farmirz"],
						["uther", "farmirz"]
					],
					"next_on_success": "route_main",
					"next_on_fail": "Jin_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"Who_Plants_Other": {
			"text": "Motli jut Marsi, shi tarted plintin sum smawl theangz efter shi hed hir firt kid. Shi sed it wuz isyir fur hir bebeaz tew chew.",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Continue", "next": "EOIN_Marsi_Hint" }
			]
		},
		"Who_Plants_Crops": {
			"text": "Ai dew! End sum utherz.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["hew", "plint", "uther", "crawps"],
						["hew", "plint"],
						["hew"],
						["wut", "uther", "crawps"],
						["wut", "uther"]
					],
					"next_on_success": "route_main",
					"next_on_fail": "Jin_Confused"
				},
				{ "label": "Continue", "next": "start" }
			]
		},
		"What_Other_Crops": {
			"text": "Wel, Marsi tarted plintin sum smawl theangz efter shi hed hir firt kid. Shi sed it wuz isyir fur hir bebeaz tew chew.",
			"set_flags": ["knows_marsi"],
			"choices": [
				{ "label": "Continue", "next": "EOIN_Marsi_Hint" }
			]
		},

		"EOIN_Marsi_Hint": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "It seems that their harvests may be failing because they have forgotten the practice of crop rotation. You should see if you can find Marsi and see if what she is planting could be an alternative to the corn and whatever else they are planting each year.",
			"choices": []
		},
		"Where_Marsi_Reply": {
			"text": "Tew tha wet end then tha south ev mi. Shi olweyz iz with hir kidz.",
			"choices": []
		},

		"Oh_How_Reply": {
			"text": "O? Hou?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": _get_how_to_fix_statements(),
					"next_on_success": "Ask_Have_What_To_Plant",
					"next_on_fail": "Jin_Confused"
				},
				{
					"label": "[Show Jin the peas]",
					"requires_flag": "has_peas",
					"next": "Show_Peas_Direct"
				}
			]
		},

		"Ask_Have_What_To_Plant": {
			"text": "Dew yew hev wut wunt es tew plint?",
			"choices": [
				{
					"label": "Yes [Show Jin the peas]",
					"requires_flag": "has_peas",
					"next": "Show_Peas_Direct"
				},
				{
					"label": "No [Describe the peas]",
					"next": "Describe_Peas_Color"
				}
			]
		},

		"Talked_To_Marsi_Reply": {
			"text": "Good fur yew. Ai hop shi hilt yew.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["no"],
						["no", "shi", "did", "nawt"],
						["yes"],
						["yes", "shi", "did"]
					],
					"next_on_success": "route_marsi_helped",
					"next_on_fail": "Jin_Confused"
				}
			]
		},
		"Marsi_Did_Not_Help": {
			"text": "Aim sawri tew hir thet.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},
		"Marsi_Did_Help": {
			"text": "O? Dew yew no hou yew plin tew hil es nou?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["no"],
						["no", "shi", "did", "nawt"],
						["yes"],
						["yes", "shi", "did"]
					],
					"next_on_success": "route_know_how_now",
					"next_on_fail": "Jin_Confused"
				},
				{
					"label": "[Show Jin the peas]",
					"requires_flag": "has_peas",
					"next": "Show_Peas_Direct"				}
			]
		},

		"Look_At_What_Reply": {
			"text": "Wut dew yew wunt mi tew look et?",
			"choices": [
				{
					"label": "[Show Jin the peas]",
					"requires_flag": "has_peas",
					"next": "Show_Peas_Direct"
				},
				{
					"label": "Continue",
					"hide_if_flag": "has_peas",
					"next": "EOIN_Nothing_To_Show"
				}
			]
		},
		"EOIN_Nothing_To_Show": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "You have nothing to show her.",
			"choices": [
				{ "label": "Continue", "next": "start" }
			]
		},

		"Show_Peas_Direct": {
			"text": "Wut or thiz? Did Marsi giv them tew yew?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["yes"],
						["shi", "did"],
						["frem", "hir"],
						["frem", "marsi"],
						["marsi"]
					],
					"next_on_success": "Show_Peas_Named_Prompt",
					"next_on_fail": "Jin_Confused"
				}
			]
		},
		"Show_Peas_Named_Prompt": {
			"text": "So thiz or wut sheaz bin plintin. Wut or thiz kul?",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Name_Peas" }
			]
		},

		"Describe_Peas_Color": {
			"text": "Wut culir iz this plint?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": _get_pea_color_statements(),
					"next_on_success": "Describe_Peas_Shape",
					"next_on_fail": "EOIN_Describe_Wrong_Color"
				}
			]
		},
		"EOIN_Describe_Wrong_Color": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "That is not accurate, remember you are trying to describe peas to her.",
			"choices": [
				{ "label": "[Try again]", "next": "Describe_Peas_Color" }
			]
		},

		"Describe_Peas_Shape": {
			"text": "Wut shayp iz this plint?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": _get_pea_shape_statements(),
					"next_on_success": "Describe_Peas_Size",
					"next_on_fail": "EOIN_Describe_Wrong_Shape"
				}
			]
		},
		"EOIN_Describe_Wrong_Shape": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "That is not accurate, remember you are trying to describe peas to her.",
			"choices": [
				{ "label": "[Try again]", "next": "Describe_Peas_Shape" }
			]
		},

		"Describe_Peas_Size": {
			"text": "Wut saiz iz this plint?",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["smawl"],
						["nawt", "big"],
						["nawt", "tha", "bigit"]
					],
					"next_on_success": "Describe_Peas_Named_Prompt",
					"next_on_fail": "EOIN_Describe_Wrong_Size"
				}
			]
		},
		"EOIN_Describe_Wrong_Size": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "That is not accurate, remember you are trying to describe peas to her.",
			"choices": [
				{ "label": "[Try again]", "next": "Describe_Peas_Size" }
			]
		},

		"Describe_Peas_Named_Prompt": {
			"text": "Mebi ai hev sin thiz bifir. Wut dew yew kul them?",
			"choices": [
				{ "label": "Continue", "next": "EOIN_Name_Peas" }
			]
		},

		"EOIN_Name_Peas": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"text": "It seems she’s asking what these are. Now, you could tell her what Marsi called them (local etymology), or you could tell her what they used to be called, in the way you pronounced it (borrowing), you can adapt it to the local phonology, as if they never lost the word (which would be spelled piz), or you can give it a new name altogether!",
			"choices": [
				{
					"label": "[Enter name for peas]",
					"action": "name_word",
					"definition": "peas",
					"next": "EOIN_Unlock_Cryosleep"
				}
			]
		},
		"EOIN_Unlock_Cryosleep": {
			"speaker": "EOIN",
			"portrait": "guide",
			"log_lexicon": false,
			"set_flags": ["solved_jin_quest", "cryosleep_unlocked"],
			"text": "This should help with their crop problems, I’m unlocking the cryosleep pod now.",
			"choices": []
		}
	}


func resolve_dynamic_node(target_node: String, submitted_words: Array[String]) -> String:
	match target_node:
		"route_main":
			if submitted_words in [["hi"], ["wochih", "kall", "yirselh"], ["wochi", "kall", "yirsel"]]:
				return "Ask_Name_Reply"
			elif submitted_words in [["wut", "or", "yew"], ["wut", "dew", "yew", "dew", "hir"]]:
				return "What_Are_You_Reply"
			elif submitted_words in [["or", "yew", "e", "predewser"], ["or", "yew", "predewser"]]:
				return "Are_You_Predewser_Reply"
			elif submitted_words in [["or", "yew", "e", "faitgaid"], ["or", "yew", "faitgaid"]]:
				return "Are_You_Faitgaid_Reply"
			elif submitted_words == ["faitgaid"]:
				return "Faitgaid_Only_Reply"
			elif submitted_words == ["predewser"]:
				return "Predewser_Only_Reply"

			if flags.get("knows_predewser", false):
				if submitted_words in [["wut", "iz", "e", "predewser"], ["wut", "iz", "predewser"], ["wut", "dew", "yew", "dew"]]:
					return "Explain_Predewser"
				elif submitted_words in [["aim", "hir", "tew", "hil"], ["aim", "hir", "tew", "ofer", "hil"]]:
					return "Here_To_Help_Reply"
				elif submitted_words in [["wut", "dew", "yew", "plint", "ich", "yir"], ["wut", "dew", "yew", "plint"], ["wut", "dew", "yew", "gro"]]:
					return "What_Plant_Reply"

			if flags.get("asked_what_she_plants", false):
				if submitted_words in [["hew", "plint", "uther", "crawps"], ["hew", "plint"], ["hew"]]:
					return "Who_Plants_Other"
				elif submitted_words == ["hew", "plint", "crawps"]:
					return "Who_Plants_Crops"
				elif submitted_words in [["wut", "uther", "crawps"], ["wut", "uther"]]:
					return "What_Other_Crops"

			if flags.get("knows_marsi", false):
				if submitted_words in [["wer", "iz", "marsi"], ["wir", "iz", "marsi"]]:
					return "Where_Marsi_Reply"

			if flags.get("knows_about_peas", false) or flags.get("has_peas", false):
				if submitted_words in _get_oh_how_statements():
					return "Oh_How_Reply"
				elif submitted_words in _get_how_to_fix_statements():
					return "Ask_Have_What_To_Plant"
				elif submitted_words in _get_talked_to_marsi_statements():
					return "Talked_To_Marsi_Reply"
				elif submitted_words in _get_look_at_statements():
					if flags.get("has_peas", false):
						return "Look_At_What_Reply"
					return "EOIN_Nothing_To_Show"

		"route_marsi_helped":
			if submitted_words in [["no"], ["no", "shi", "did", "nawt"]]:
				return "Marsi_Did_Not_Help"
			elif submitted_words in [["yes"], ["yes", "shi", "did"]]:
				return "Marsi_Did_Help"

		"route_know_how_now":
			if submitted_words in [["no"], ["no", "shi", "did", "nawt"]]:
				return "Marsi_Did_Not_Help"
			elif submitted_words in [["yes"], ["yes", "shi", "did"]]:
				return "Oh_How_Reply"

	return "Jin_Confused"


func set_flag(flag_name: String) -> void:
	flags[flag_name] = true
	if flag_name == "cryosleep_unlocked":
		_unlock_cryosleep_pod()


func _get_all_start_statements() -> Array:
	var list: Array = [
		["hi"], ["wochih", "kall", "yirselh"], ["wochi", "kall", "yirsel"],
		["wut", "or", "yew"], ["wut", "dew", "yew", "dew", "hir"],
		["or", "yew", "e", "predewser"], ["or", "yew", "predewser"],
		["or", "yew", "e", "faitgaid"], ["or", "yew", "faitgaid"],
		["faitgaid"], ["predewser"],
		["wut", "iz", "e", "predewser"], ["wut", "iz", "predewser"], ["wut", "dew", "yew", "dew"],
		["aim", "hir", "tew", "hil"], ["aim", "hir", "tew", "ofer", "hil"],
		["wut", "dew", "yew", "plint", "ich", "yir"], ["wut", "dew", "yew", "plint"],
		["hew", "plint", "uther", "crawps"], ["hew", "plint"], ["hew"],
		["hew", "plint", "crawps"], ["wut", "uther", "crawps"], ["wut", "uther"],
		["wer", "iz", "marsi"], ["wir", "iz", "marsi"]
	]
	list.append_array(_get_oh_how_statements())
	list.append_array(_get_how_to_fix_statements())
	list.append_array(_get_talked_to_marsi_statements())
	list.append_array(_get_look_at_statements())
	return list


func _get_oh_how_statements() -> Array:
	return [
		["ai", "kin", "hil"], ["ai", "kin", "hil", "yew"], ["ai", "kin", "hil", "yir"],
		["ai", "kin", "hil", "yir", "tikimp"], ["ai", "kin", "hil", "yew", "yir"],
		["ai", "kin", "hil", "yew", "yir", "tikimp"], ["ai", "kin", "fiks"],
		["ai", "no", "hou", "hilp"], ["ai", "no", "hou", "tew", "hilp"],
		["ai", "no", "hou", "hilp", "yer"], ["ai", "no", "hou", "hilp", "ground"],
		["ai", "no", "hou", "hilp", "yew"], ["ai", "no", "hou", "hilp", "yer", "ground"],
		["ai", "no", "hou", "tew", "hilp", "yer"], ["ai", "no", "hou", "tew", "hilp", "ground"],
		["ai", "no", "hou", "tew", "hilp", "yew"], ["ai", "no", "hou", "tew", "hilp", "yer", "ground"],
		["ai", "no", "hou", "hil"], ["ai", "no", "hou", "tew", "hil"],
		["ai", "no", "hou", "hil", "yer"], ["ai", "no", "hou", "hil", "ground"],
		["ai", "no", "hou", "hil", "yew"], ["ai", "no", "hou", "hil", "yer", "ground"],
		["ai", "no", "hou", "tew", "hil", "yer"], ["ai", "no", "hou", "tew", "hil", "ground"],
		["ai", "no", "hou", "tew", "hil", "yew"], ["ai", "no", "hou", "tew", "hil", "yer", "ground"],
		["ai", "no", "hou", "fiks"], ["ai", "no", "hou", "tew", "fiks"],
		["ai", "no", "hou", "hil", "fiks"], ["ai", "no", "hou", "tew", "hil", "fiks"],
		["ai", "no", "hou", "fiks", "yer"], ["ai", "no", "hou", "fiks", "ground"],
		["ai", "no", "hou", "fiks", "yer", "ground"], ["ai", "no", "hou", "tew", "fiks", "yer"],
		["ai", "no", "hou", "tew", "fiks", "ground"], ["ai", "no", "hou", "tew", "fiks", "yer", "ground"],
		["ai", "no", "hou", "hil", "fiks", "yer"], ["ai", "no", "hou", "hil", "fiks", "ground"],
		["ai", "no", "hou", "hil", "fiks", "yer", "ground"], ["ai", "no", "hou", "tew", "hil", "fiks", "yer"],
		["ai", "no", "hou", "tew", "hil", "fiks", "ground"], ["ai", "no", "hou", "tew", "hil", "fiks", "yer", "ground"],
		["hil", "yew"], ["hil", "yew", "ul"]
	]

func _get_how_to_fix_statements() -> Array:
	return [
		["yew", "plint", "thiz"], ["yew", "nid", "plint", "thiz"],
		["yew", "tew", "plint", "thiz"], ["yew", "nid", "tew", "plint", "thiz"],
		["yew", "plint", "this"], ["yew", "nid", "plint", "this"],
		["yew", "tew", "plint", "this"], ["yew", "nid", "tew", "plint", "this"],
		["thiz"], ["with", "thiz"], ["this"], ["with", "this"],
		["plint", "bebisnaks"], ["wut", "marsi", "plint"], ["with", "wut", "marsi", "plint"]
	]


func _get_talked_to_marsi_statements() -> Array:
	return [
		["ai", "tol", "tew", "marsi"], ["ai", "tok", "tew", "marsi"],
		["mi", "end", "marsi", "tol"], ["mi", "end", "marsi", "tok"]
	]


func _get_look_at_statements() -> Array:
	return [
		["fur"], ["fur", "yew"], ["hir"], ["look"], ["hir", "look"],
		["look", "et"], ["hir", "look", "et"],
		["look", "et", "this"], ["hir", "look", "et", "this"],
		["look", "et", "thiz"], ["hir", "look", "et", "thiz"]
	]


func _get_pea_color_statements() -> Array:
	return [
		["plint"], ["culir", "ev", "plint"], ["plint", "culir"], ["culir", "ev", "plint", "culir"],
		["gres"], ["culir", "ev", "gres"], ["gres", "culir"], ["culir", "ev", "gres", "culir"],
		["corn", "clawth"], ["culir", "ev", "corn", "clawth"],
		["corn", "clawth", "culir"], ["culir", "ev", "corn", "clawth", "culir"],
		["clawth", "corn"], ["clawth", "frem", "corn"], ["clawth", "ev", "corn"],
		["culir", "ev", "clawth", "frem", "corn"], ["culir", "ev", "clawth", "ev", "corn"],
		["clawth", "frem", "corn", "culir"], ["clawth", "ev", "corn", "culir"],
		["culir", "ev", "clawth", "frem", "corn", "culir"], ["culir", "ev", "clawth", "ev", "corn", "culir"],
		["ground"], ["culir", "ev", "ground"], ["ground", "culir"], ["culir", "ev", "ground", "culir"],
		["necher"], ["mether", "necher"], ["culir", "ev", "necher"], ["culir", "ev", "mether", "necher"],
		["necher", "culir"], ["mether", "necher", "culir"],
		["culir", "ev", "necher", "culir"], ["culir", "ev", "mether", "necher", "culir"]
	]


func _get_pea_shape_statements() -> Array:
	return [
		["round"], ["mur", "round"], ["round", "shayp"], ["mur", "round", "shayp"],
		["shayp", "ev", "round"], ["shayp", "ev", "mur", "round"],
		["shayp", "ev", "round", "shayp"], ["shayp", "ev", "mur", "round", "shayp"],
		["nawt", "nero"], ["nawt", "lawng"]
	]
