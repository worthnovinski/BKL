class_name Jin
extends NPC


func _ready() -> void:
	npc_name = "Jin"
	dialogue_tree = {
		"start": {
			"text": "Hi.",
			"choices": [
				{
					"label": "[Construct a statement]",
					"action": "build_statement",
					"expected": [
						["hi"],
						["wochih", "kall", "yirselh"],
						["wochi", "kall", "yirsel"],
						["wut", "or", "yew"],
						["wut", "dew", "yew", "dew", "hir"],
						["or", "yew", "e", "predewser"],
						["or", "yew", "predewser"],
						["or", "yew", "e", "faitgaid"],
						["or", "yew", "faitgaid"],
						["faitgaid"],
						["predewser"],
						["wut", "iz", "e", "predewser"],
						["wut", "iz", "predewser"],
						["wut", "dew", "yew", "dew"],
						["aim", "hir", "tew", "hil"],
						["aim", "hir", "tew", "ofer", "hil"],
						["wut", "dew", "yew", "plint", "ich", "yir"],
						["wut", "dew", "yew", "plint"],
						["hew", "plint", "uther", "crawps"],
						["hew", "plint"],
						["hew"],
						["hew", "plint", "crawps"],
						["wut", "uther", "crawps"],
						["wut", "uther"],
						["wer", "iz", "marsi"],
						["wir", "iz", "marsi"]
					],
					"next_on_success": "route_main",
					"next_on_fail": "Jin_Confused"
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
			"text": "Aim tha predewser ov this tikimp.",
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
			"text": "Yes, aim tha predewser ov this tikimp.",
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
						["wut", "uther"]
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
				elif submitted_words in [["wut", "dew", "yew", "plint", "ich", "yir"], ["wut", "dew", "yew", "plint"]]:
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

	return "Jin_Confused"
