class_name NPC
extends StaticBody2D

@export var npc_name: String = "Tivin"
@export var default_portrait: Texture2D
@export var portraits: Dictionary[String, Texture2D] = {}

var flags: Dictionary = {}

@export var dialogue_tree: Dictionary = {
	"start": {
		"text": "Hi trinjir, wochi kall yirsel?",
		"choices": [
			{ "label": "Continue", "next": "Nyland_1" }
		]
	},
	"Nyland_1": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "It seems that the local way of speaking has shifted a little bit! Some of these words may seem recognizable, but some you will have to figure out based on context. Regardless, we can assume that they are asking for your name.",
		"choices": [
			{ "label": "Say “Arthur”", "next": "npc_reply" }
		]
	},
	"npc_reply": {
		"text": "Nais tew michew, aim Tivin, or Tiv, if yewd laik.",
		"portrait": "shepherdhappy",
		"choices": [
			{ "label": "Continue", "next": "Nyland_2" }
		]
	},
	"Nyland_2": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"unlock_rules": ["drop_s_before_t", "ee_to_i"],
		"text": "The set of names Tiv and Tivin sound familiar, perhaps they correspond to the names Steve and Steven, which might imply a sound change rule dropping s before t, along with a sound change rule of the “ee” sound (as in meet) has moved closer to the “i” sound(as in mitt). You have unlocked 2 sound change rules! You can apply these to words whose meaning you do not know to try to reverse-engineer their meaning.",
		"choices": [
			{ "label": "Nod", "next": "Nodded" },
			{ "label": "[Attempt to greet back]", "next": "Greet_1" }
		]
	},
	"Nodded": {
		"text": "Ai dew nawt no wir yew er frem, bet ai kin til yir nawt frem hir, bet yul hev tew tret mi thet our tikimp izint, or wozint, ulwiz laik this. Mether necher hez nawt bin kaind, end our neberz letli hevent bin ither, swewpin in tew etek es et our loest mont. ",
		"choices": [
			{ "label": "Continue", "next": "How_Help" }
		]
	},
	"How_Help": {
		"text": "Wut brins yew hir? Ai wood ofer yew hil or e mil, bet our ground hezint givin inef tew shir.",
		"choices": [
			{ "label": "[Construct a response]", "next": "How_Help_Response" }
		]
	},
	"How_Help_Response": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "It seems he's asking what brings you to the village. Remember, your goal here is to assist the people, feel free to be honest about that.",
		"choices": [
			{
				"label": "[Construct a statement]",
				"action": "build_statement",
				"expected": [
					["hil"],
					["tew", "hil"],
					["ofer", "hil"],
					["hir", "tew", "hil"],
					["aim", "hir", "tew", "hil"],
					["tew", "ofer", "hil"],
					["aim", "hir", "tew", "ofer", "hil"],
					["aim", "hir", "tew", "hil", "yew"],
					["tew", "hil", "yew"],
					["hil", "yew"]
				],
				"next_on_success": "How_Help_Response_2",
				"next_on_fail": "Teve_Confused_2"
			}
		]
	},
	"How_Help_Response_2": {
		"text": "With wut?",
		"choices": [
			{
				"label": "[Tell him what you plan to help them with]",
				"action": "build_statement",
				"expected": [
					["ground"],
					["necher"],
					["mether", "necher"],
					["yir", "ground"],
					["neberz"],
					["yir", "neberz"],
					["etek"],
					["yir", "etek"]
				],
				"next_on_success": "route_help_topic",
				"next_on_fail": "Teve_Confused_3"
			}
		]
	},
	"Help_Plant": {
		"text": "If yir so shir, yew kin tel tew our predewser. Lit mi no if yew wont tew tel egen",
		"set_flags": ["quest_talk_to_predewser"],
		"choices": []
	},
	"Help_Fight": {
		"text": "If yir so shir, yew kin tel tew our faitgaid. Lit mi no if yew wont tew tel egen",
		"set_flags": ["quest_talk_to_faitgaid"],
		"choices": []
	},

	"repeat_start": {
		"text": "Hi Arthur, initheang tew esk mi?",
		"choices": [
			{
				"label": "[Construct a statement]",
				"action": "build_statement",
				"expected": [
					["wir", "iz", "tha", "predewser"],
					["wir", "iz", "predewser"],
					["wir", "iz", "yir", "predewser"],
					["wir", "iz", "tha", "faitgaid"],
					["wir", "iz", "faitgaid"],
					["wir", "iz", "yir", "faitgaid"],
					["ground"],
					["necher"],
					["mether", "necher"],
					["yir", "ground"],
					["neberz"],
					["yir", "neberz"],
					["etek"],
					["yir", "etek"],
					["wir", "or", "yir", "neberz", "from"],
					["wir", "or", "yir", "neberz", "frem"],
					["wir", "or", "yu", "frehm"],
					["wir", "or", "yu", "frem"],
					["wir", "or", "yu", "from"],
					["wir", "or", "yew", "frehm"],
					["wir", "or", "yew", "frem"],
					["wir", "or", "yew", "from"],
					["mehther", "necher"],
					["wochi", "dew"],
					["wochih", "dew"],
					["wut", "dew", "yew", "dew"],
					["wir", "tikimp"],
					["wir", "es", "tikimp"],
					["wir", "iz", "tikimp"],
					["wir", "yir", "tikimp"],
					["wir", "es", "yir", "tikimp"],
					["wir", "iz", "yir", "tikimp"],
					["wir", "tikimp", "et"],
					["wir", "es", "tikimp", "et"],
					["wir", "iz", "tikimp", "et"],
					["wir", "yir", "tikimp", "et"],
					["wir", "es", "yir", "tikimp", "et"],
					["wir", "iz", "yir", "tikimp", "et"],
					["wut", "tikimp"],
					["wut", "es", "tikimp"],
					["wut", "iz", "tikimp"],
					["wut", "yir", "tikimp"],
					["wut", "es", "yir", "tikimp"],
					["wut", "iz", "yir", "tikimp"],
					["wir", "mehther", "necher"],
					["wir", "mether", "necher"],
					["wir", "es", "mehther", "necher"],
					["wir", "iz", "mehther", "necher"],
					["wir", "es", "mether", "necher"],
					["wir", "iz", "mether", "necher"],
					["wir", "mehther", "necher", "et"],
					["wir", "mether", "necher", "et"],
					["wir", "es", "mehther", "necher", "et"],
					["wir", "iz", "mehther", "necher", "et"],
					["wir", "es", "mether", "necher", "et"],
					["wir", "iz", "mether", "necher", "et"],
					["wir", "faitgait"],
					["wir", "faitgaid"],
					["wir", "es", "faitgait"],
					["wir", "es", "faitgaid"],
					["wir", "iz", "faitgait"],
					["wir", "yir", "faitgait"],
					["wir", "es", "yir", "faitgait"],
					["wir", "es", "yir", "faitgaid"],
					["wir", "iz", "yir", "faitgait"],
					["wir", "faitgait", "et"],
					["wir", "faitgaid", "et"],
					["wir", "es", "faitgait", "et"],
					["wir", "es", "faitgaid", "et"],
					["wir", "iz", "faitgait", "et"],
					["wir", "iz", "faitgaid", "et"],
					["wir", "yir", "faitgait", "et"],
					["wir", "yir", "faitgaid", "et"],
					["wir", "es", "yir", "faitgait", "et"],
					["wir", "es", "yir", "faitgaid", "et"],
					["wir", "iz", "yir", "faitgait", "et"],
					["wir", "iz", "yir", "faitgaid", "et"],
					["wir", "predusser"],
					["wir", "predewser"],
					["wir", "es", "predusser"],
					["wir", "es", "predewser"],
					["wir", "iz", "predusser"],
					["wir", "yir", "predusser"],
					["wir", "es", "yir", "predusser"],
					["wir", "es", "yir", "predewser"],
					["wir", "iz", "yir", "predusser"],
					["wir", "predusser", "et"],
					["wir", "predewser", "et"],
					["wir", "es", "predusser", "et"],
					["wir", "es", "predewser", "et"],
					["wir", "iz", "predusser", "et"],
					["wir", "iz", "predewser", "et"],
					["wir", "yir", "predusser", "et"],
					["wir", "yir", "predewser", "et"],
					["wir", "es", "yir", "predusser", "et"],
					["wir", "es", "yir", "predewser", "et"],
					["wir", "iz", "yir", "predusser", "et"],
					["wir", "iz", "yir", "predewser", "et"],
					["wut", "faitgait"],
					["wut", "faitgaid"],
					["wut", "es", "faitgait"],
					["wut", "es", "faitgaid"],
					["wut", "iz", "faitgait"],
					["wut", "iz", "faitgaid"],
					["wut", "e", "faitgait"],
					["wut", "e", "faitgaid"],
					["wut", "es", "e", "faitgait"],
					["wut", "es", "e", "faitgaid"],
					["wut", "iz", "e", "faitgait"],
					["wut", "iz", "e", "faitgaid"],
					["wut", "predusser"],
					["wut", "predewser"],
					["wut", "es", "predusser"],
					["wut", "es", "predewser"],
					["wut", "iz", "predusser"],
					["wut", "iz", "predewser"],
					["wut", "e", "predusser"],
					["wut", "e", "predewser"],
					["wut", "es", "e", "predusser"],
					["wut", "es", "e", "predewser"],
					["wut", "iz", "e", "predusser"],
					["wut", "iz", "e", "predewser"]
				],
				"next_on_success": "route_repeat_question",
				"next_on_fail": "Teve_Confused_Repeat"
			},
			{
				"label": "Leave",
				"next": ""
			}
		]
	},	"Where_Neighbors_From_Reply": {
		"text": "Ai dew nawt no thet ine betir thin ai no wair wi or frem fawr inuf bek",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Where_You_From_Reply": {
		"text": "Aim from Big, this veri tikimp!",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Mother_Nature_Reply": {
		"text": "Wut ubout hir?",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"What_You_Do_Reply": {
		"text": "Ai hurd ship, tho ai alo hil mai waif with the tha plintz.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Where_Tikimp_Reply": {
		"text": "Mai frind, yir in it!",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"What_Tikimp_Reply": {
		"text": "This tikimp iz kald Big. Ai dew nawt no if it’s bikuz it hez ulwiz bin smawl end our foundirs hed e sins ev hyewmir, or mebi bikuz et hez ulwiz bin clos tew this big mountain.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Where_Mother_Nature_Reply": {
		"text": "Wut e funi theang tew esk, sheaz ul uround es!",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Where_Faitgaid_Reply": {
		"text": "Maik iz tew mai north end thin mai et.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Where_Predewser_Reply": {
		"text": "Jin iz tew mai north end thin mai wet.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"What_Faitgaid_Reply": {
		"text": "Yull hev tew esk Jin.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"What_Predewser_Reply": {
		"text": "Yull hev tew esk Maik.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},

	"Teve_Confused_Repeat": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "He doesn't know what that means!",
		"choices": [
			{ "label": "[Try again]", "next": "repeat_start" },
			{ "label": "Leave", "next": "" }
		]
	},

	"Greet_1": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "Put together a greeting using the words you've learned so far.",
		"choices": [
			{
				"label": "[Construct a statement]",
				"action": "build_statement",
				"expected": [
					["hi"],
					["hello"],
					["hi", "tivin"],
					["hello", "tivin"],
					["nais", "tew", "michew"],
					["hi", "nais", "tew", "michew"]
				],
				"next_on_success": "Nodded",
				"next_on_fail": "Teve_Confused"
			}
		]
	},

	"Teve_Confused": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "He doesn't know what that means!",
		"choices": [
			{ "label": "Nod", "next": "Nodded" },
			{ "label": "[Attempt to greet back]", "next": "Greet_1" }
		]
	},
	"Teve_Confused_2": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "He doesn't know what that means!",
		"choices": [
			{ "label": "[Try again]", "next": "How_Help_Response" },
			{ "label": "Leave", "next": "" }
		]
	},
	"Teve_Confused_3": {
		"speaker": "EOIN",
		"portrait": "guide",
		"log_lexicon": false,
		"text": "He doesn't know what that means!",
		"choices": [
			{ "label": "[Try again]", "next": "How_Help_Response_2" },
			{ "label": "Leave", "next": "" }
		]
	}
}


func resolve_dynamic_node(target_node: String, submitted_words: Array[String]) -> String:
	match target_node:
		"route_help_topic":
			dialogue_tree["start"] = dialogue_tree["repeat_start"]
			
			if submitted_words in [["neberz"], ["yir", "neberz"], ["etek"], ["yir", "etek"]]:
				return "Help_Fight"
			return "Help_Plant"

		"route_repeat_question":
			if submitted_words in [["wir", "or", "yir", "neberz", "from"], ["wir", "or", "yir", "neberz", "frem"]]:
				return "Where_Neighbors_From_Reply"
			elif submitted_words in [
				["wir", "or", "yu", "frehm"], ["wir", "or", "yu", "frem"], ["wir", "or", "yu", "from"],
				["wir", "or", "yew", "frehm"], ["wir", "or", "yew", "frem"], ["wir", "or", "yew", "from"]
			]:
				return "Where_You_From_Reply"
			elif submitted_words in [["mehther", "necher"], ["mether", "necher"]]:
				return "Mother_Nature_Reply"
			elif submitted_words in [["wochi", "dew"], ["wochih", "dew"], ["wut", "dew", "yew", "dew"]]:
				return "What_You_Do_Reply"
			elif submitted_words in [
				["wir", "tikimp"], ["wir", "es", "tikimp"], ["wir", "iz", "tikimp"],
				["wir", "yir", "tikimp"], ["wir", "es", "yir", "tikimp"], ["wir", "iz", "yir", "tikimp"],
				["wir", "tikimp", "et"], ["wir", "es", "tikimp", "et"], ["wir", "iz", "tikimp", "et"],
				["wir", "yir", "tikimp", "et"], ["wir", "es", "yir", "tikimp", "et"], ["wir", "iz", "yir", "tikimp", "et"]
			]:
				return "Where_Tikimp_Reply"
			elif submitted_words in [
				["wut", "tikimp"], ["wut", "es", "tikimp"], ["wut", "iz", "tikimp"],
				["wut", "yir", "tikimp"], ["wut", "es", "yir", "tikimp"], ["wut", "iz", "yir", "tikimp"]
			]:
				return "What_Tikimp_Reply"
			elif submitted_words in [
				["wir", "mehther", "necher"], ["wir", "mether", "necher"],
				["wir", "es", "mehther", "necher"], ["wir", "iz", "mehther", "necher"],
				["wir", "es", "mether", "necher"], ["wir", "iz", "mether", "necher"],
				["wir", "mehther", "necher", "et"], ["wir", "mether", "necher", "et"],
				["wir", "es", "mehther", "necher", "et"], ["wir", "iz", "mehther", "necher", "et"],
				["wir", "es", "mether", "necher", "et"], ["wir", "iz", "mether", "necher", "et"]
			]:
				return "Where_Mother_Nature_Reply"
			elif submitted_words in [
				["wir", "faitgait"], ["wir", "faitgaid"],
				["wir", "es", "faitgait"], ["wir", "es", "faitgaid"],
				["wir", "iz", "faitgait"], ["wir", "iz", "tha", "faitgaid"], ["wir", "iz", "faitgaid"],
				["wir", "yir", "faitgait"], ["wir", "yir", "faitgaid"],
				["wir", "es", "yir", "faitgait"], ["wir", "es", "yir", "faitgaid"],
				["wir", "iz", "yir", "faitgait"], ["wir", "iz", "yir", "faitgaid"],
				["wir", "faitgait", "et"], ["wir", "faitgaid", "et"],
				["wir", "es", "faitgait", "et"], ["wir", "es", "faitgaid", "et"],
				["wir", "iz", "faitgait", "et"], ["wir", "iz", "faitgaid", "et"],
				["wir", "yir", "faitgait", "et"], ["wir", "yir", "faitgaid", "et"],
				["wir", "es", "yir", "faitgait", "et"], ["wir", "es", "yir", "faitgaid", "et"],
				["wir", "iz", "yir", "faitgait", "et"], ["wir", "iz", "yir", "faitgaid", "et"]
			]:
				return "Where_Faitgaid_Reply"
			elif submitted_words in [
				["wir", "predusser"], ["wir", "predewser"],
				["wir", "es", "predusser"], ["wir", "es", "predewser"],
				["wir", "iz", "predusser"], ["wir", "iz", "tha", "predewser"], ["wir", "iz", "predewser"],
				["wir", "yir", "predusser"], ["wir", "yir", "predewser"],
				["wir", "es", "yir", "predusser"], ["wir", "es", "yir", "predewser"],
				["wir", "iz", "yir", "predusser"], ["wir", "iz", "yir", "predewser"],
				["wir", "predusser", "et"], ["wir", "predewser", "et"],
				["wir", "es", "predusser", "et"], ["wir", "es", "predewser", "et"],
				["wir", "iz", "predusser", "et"], ["wir", "iz", "predewser", "et"],
				["wir", "yir", "predusser", "et"], ["wir", "yir", "predewser", "et"],
				["wir", "es", "yir", "predusser", "et"], ["wir", "es", "yir", "predewser", "et"],
				["wir", "iz", "yir", "predusser", "et"], ["wir", "iz", "yir", "predewser", "et"]
			]:
				return "Where_Predewser_Reply"
			elif submitted_words in [
				["wut", "faitgait"], ["wut", "faitgaid"],
				["wut", "es", "faitgait"], ["wut", "es", "faitgaid"],
				["wut", "iz", "faitgait"], ["wut", "iz", "faitgaid"],
				["wut", "e", "faitgait"], ["wut", "e", "faitgaid"],
				["wut", "es", "e", "faitgait"], ["wut", "es", "e", "faitgaid"],
				["wut", "iz", "e", "faitgait"], ["wut", "iz", "e", "faitgaid"]
			]:
				return "What_Faitgaid_Reply"
			elif submitted_words in [
				["wut", "predusser"], ["wut", "predewser"],
				["wut", "es", "predusser"], ["wut", "es", "predewser"],
				["wut", "iz", "predusser"], ["wut", "iz", "predewser"],
				["wut", "e", "predusser"], ["wut", "e", "predewser"],
				["wut", "es", "e", "predusser"], ["wut", "es", "e", "predewser"],
				["wut", "iz", "e", "predusser"], ["wut", "iz", "e", "predewser"]
			]:
				return "What_Predewser_Reply"
			elif submitted_words in [["neberz"], ["yir", "neberz"], ["etek"], ["yir", "etek"]]:
				return "Help_Fight"
			elif submitted_words in [["ground"], ["necher"], ["mether", "necher"], ["yir", "ground"]]:
				return "Help_Plant"

	return "Teve_Confused_3"


func get_portrait(key: String) -> Texture2D:
	if portraits.has(key) and portraits[key] != null:
		return portraits[key]
	return default_portrait
