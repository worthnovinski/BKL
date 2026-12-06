class_name NPC
extends StaticBody2D

@export var npc_name: String = "Tivin"
@export var default_portrait: Texture2D
## Map expression keys (e.g., "happy", "confused") to Texture2D files in the Inspector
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
		"text": "Ai dew nawt no wir yew er frem, bet ai kin til yir not frem hir, bet yul hahv tew tret mi thet our tikimp izint, or wozint, olweyz laik this. Mether necher hez not bin kaind, end our neberz letli hevent bin ither, swewpin in tew etek es et our loest mont. ",
		"choices": [
			{ "label": "Continue", "next": "How_Help" }
		]
	},
	"How_Help": {
		"text": "Wut brins yew hir? Ai wed ofer yew hilp or e mil, bet our ground hezint givin inef tew shir.",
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
					["hilp"],
					["tew", "hilp"],
					["ofer", "hilp"],
					["hir", "tew", "hilp"],
					["aim", "hir", "tew", "hilp"],
					["tew", "ofer", "hilp"],
					["aim", "hir", "tew", "ofer", "hilp"],
					["aim", "hir", "tew", "hilp", "yew"],
					["tew", "hilp", "yew"],
					["hilp", "yew"]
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
				"label": "Tell him how you plan to help them",
				"action": "build_statement",
				"expected": [
					# Farming / Predewser path
					["ground"],
					["necher"],
					["mether", "necher"],
					["yir", "ground"],
					# Defense / Faitgaid path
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
		"text": "If yir so shir, yew ken tel tew our predewser. Lit mi no if yew wont tew tel egen",
		"set_flags": ["quest_talk_to_predewser"],
		"choices": []
	},
	"Help_Fight": {
		"text": "If yir so shir, yew ken tel tew our faitgaid. Lit mi no if yew wont tew tel egen",
		"set_flags": ["quest_talk_to_faitgaid"],
		"choices": []
	},

	# --- REPEAT VISIT NODES ---
	"repeat_start": {
		"text": "Hi Arthur, initheang tew esk mi?",
		"choices": [
			{
				"label": "[Construct a statement]",
				"action": "build_statement",
				"expected": [
					# Ask where the predewser / faitgaid is
					["wir", "iz", "tha", "predewser"],
					["wir", "iz", "predewser"],
					["wir", "iz", "yir", "predewser"],
					["wir", "iz", "tha", "faitgaid"],
					["wir", "iz", "faitgaid"],
					["wir", "iz", "yir", "faitgaid"],
					# Or bring up the other problem (ground/necher or neberz/etek)
					["ground"],
					["necher"],
					["mether", "necher"],
					["yir", "ground"],
					["neberz"],
					["yir", "neberz"],
					["etek"],
					["yir", "etek"]
				],
				"next_on_success": "route_repeat_question",
				"next_on_fail": "Teve_Confused_Repeat"
			},
			{
				"label": "Leave",
				"next": ""
			}
		]
	},
	"Where_Predewser_Reply": {
		"text": "Our predewser iz Jin, shi tandz tew tha wet ev Maik.",
		"choices": [
			{ "label": "Continue", "next": "repeat_start" }
		]
	},
	"Where_Faitgaid_Reply": {
		"text": "Our faitgaid iz Maik, hi tandz tew tha it ev Jin.",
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

	# --- CONFUSED NODES ---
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
			# Swap "start" so all future visits open on the repeat-visit prompt
			dialogue_tree["start"] = dialogue_tree["repeat_start"]
			
			if submitted_words in [["neberz"], ["yir", "neberz"], ["etek"], ["yir", "etek"]]:
				return "Help_Fight"
			return "Help_Plant"

		"route_repeat_question":
			if submitted_words in [["wir", "iz", "tha", "predewser"], ["wir", "iz", "predewser"], ["wir", "iz", "yir", "predewser"]]:
				return "Where_Predewser_Reply"
			elif submitted_words in [["wir", "iz", "tha", "faitgaid"], ["wir", "iz", "faitgaid"], ["wir", "iz", "yir", "faitgaid"]]:
				return "Where_Faitgaid_Reply"
			elif submitted_words in [["neberz"], ["yir", "neberz"], ["etek"], ["yir", "etek"]]:
				return "Help_Fight"
			elif submitted_words in [["ground"], ["necher"], ["mether", "necher"], ["yir", "ground"]]:
				return "Help_Plant"

	return "Teve_Confused_3"


func get_portrait(key: String) -> Texture2D:
	if portraits.has(key) and portraits[key] != null:
		return portraits[key]
	return default_portrait
