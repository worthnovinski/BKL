extends Node

signal lexicon_updated

# Master dictionary of all words in your game world (lowercase keys)
var master_dictionary: Dictionary = {
	"hello": "hello",
	"arthur": "A name. My name, to be exact.",
	"hi": "hey",
	"trinjir": "stranger",
	"wochi": "what do you",
	"kall": "call",
	"yirsel": "yourself",
	"nais": "nice", 
	"tew" : "to",
	"michew" : "meet you",
	"aim" : "I'm",
	"tivin" : "The name of a farmer you met.",
	"or" : "or",
	"tiv" : "See Tivin",
	"if" : "if",
	"yewd" : "you'd",
	"laik" : "like",
	"ai" : "I",
	"dew" : "do",
	"nawt" : "not",
	"no" : "know or no",
	"wir" : "where",
	"yew" : "you",
	"er" : "are",
	"frem" : "from",
	"bet" : "but",
	"kin" : "can",
	"til" : "tell",
	"yir" : "you're",
	"hir" : "here",
	"yewl" : "you'll",
	"hev": "have",
	"tret" : "trust",
	"mi" : "me",
	"thet" : "that",
	"our" : "our",
	"tikimp" : "settlement",
	"izint" : "isn't",
	"wozint" : "wasn't",
	"olweyz" : "always",
	"this" : "this",
	"mether" : "mother",
	"necher" : "nature",
	"hez" : "has",
	"bin" : "been",
	"kaind" : "kind",
	"end" : "and",
	"neberz" : "neighbors",
	"letli": "lately",
	"hevent": "haven't",
	"ither" : "either",
	"swewpin": "swooping",
	"in": "in",
	"etek" : "attack",
	"es" : "us",
	"et" : "at",
	"loest" : "lowest",
	"mont" : "moment",
	"ofer" : "offer",
	"shir" : "share",
	"ev" : "of",
	"iz" : "is",
	"it" : "east",
	"tha" : "the",
	"yes" : "yes",
	"tandz" : "stands",
	"faitirz" : "fighters",
	"sa" : "it is a",
	"trin" : "train",
	
	
}

# Arthur's discovered words: { "word": "definition or ???" }
var discovered_words: Dictionary = {}

# Words Arthur already understands at the start of the game
var known_words: Dictionary = {
	"hello": true,
	"arthur": true,
	"kall": true,
	"tew": true,
	"nais": true,
	"aim": true,
	"tivin": true,
	"or": true,
	"tiv": true,
	"if": true,
	"yewd": true,
	"laik": true,
	"ai" : true,
	"dew" : true,
	"nawt" : true,
	"no" : true,
	"wir" : true,
	"yew" : true,
	"er" : true,
	"frem" : true,
	"bet" : true,
	"kin" : true,
	"til" : true,
	"yir" : true,
	"hir" : true,
	"yul" : true,
	"hev": true,
	"mi" : true,
	"thet" : true,
	"our" : true,
	"hez" : true,
	"bin" : true,
	"kaind" : true,
	"end" : true,
	"neberz" : true,
	"in": true,
	"es": true,
	"ground": true,
	"ofer": true,
	"iz": true,
	"tha": true,
	"yes": true,
	"faitirz" : true
	
	

	
}

func record_sentence(sentence: String) -> void:
	var regex := RegEx.new()
	regex.compile("[A-Za-z'-]+") # Extracts words while ignoring punctuation
	
	var changed := false
	for match_result in regex.search_all(sentence):
		var raw_word: String = match_result.get_string()
		var key: String = raw_word.to_lower()
		
		if not discovered_words.has(key):
			discovered_words[key] = get_definition(key)
			changed = true
			
	if changed:
		lexicon_updated.emit()

func get_definition(word: String) -> String:
	var key := word.to_lower()
	if known_words.has(key) and master_dictionary.has(key):
		return master_dictionary[key]
	return "???"

func learn_word(word: String) -> void:
	var key := word.to_lower()
	known_words[key] = true
	discovered_words[key] = get_definition(key)
	
	# Automatically unlock any sound-change rules associated with this word
	if etymology_data.has(key):
		var word_rules: Array = etymology_data[key].get("rules", [])
		for rule_id in word_rules:
			unlock_rule(rule_id)
			
	lexicon_updated.emit()

signal rules_updated

# All sound change rules in the game
var all_rules: Dictionary = {
	"drop_s_before_t": {
		"name": "Initial s-drop before t",
		"description": "s is dropped before t (st -> t, e.g., Tiv -> Steve)"
	},
	"ee_to_i": {
		"name": "Vowel shift: 'ee' -> 'i'",
		"description": "The 'ee' sound (as in meet) shifted toward 'i' (as in mitt)"
	},
	"drop_consonant_after_l": {
		"name": "Final consonant drop after l",
		"description": "Consonants following an l are drop, self -> sel"
	},
	"ay_to_i": {
		"name": "Vowel shift: 'ay' -> 'i'",
		"description": "The 'ay' sound (as in say) shifted toward 'i' (as in sit)"
	},
	"uh_to_e": {
		"name": "Vowel shift: 'uh' -> 'e'",
		"description": "The 'uh' sound, or schwa (as in sun) shifted toward 'e' (as in when)"
	},
	
}

# Rules Arthur has unlocked so far
var unlocked_rules: Array[String] = []

func get_word_banks() -> Dictionary:
	var known_bank: Dictionary = {}
	var unknown_bank: Dictionary = {}
	
	for word_id in discovered_words:
		if known_words.has(word_id):
			known_bank[word_id] = word_id # Or master_dictionary.get(word_id, word_id) if you want translations on the chip
		else:
			unknown_bank[word_id] = word_id # Displays the phonetic word (e.g., "trinjir") on the chip
			
	return {
		"known": known_bank,
		"unknown": unknown_bank
	}


# Maps local unknown words to their English root & applicable sound-change rule IDs
var etymology_data: Dictionary = {
	"trinjir": {
		"english": "stranger",
		"rules": ["drop_s_before_t", "ay_to_i"],
		"hint": "Starts with 'tr-' where English often has 'str-'."
	},
	
	"tivin": {
		"english": "steven",
		"rules": ["drop_s_before_t", "ee_to_i"]
	},
	"tiv": {
		"english": "steve",
		"rules": ["drop_s_before_t", "ee_to_i"]
	},
	"mi": {
		"english": "me",
		"rules": ["ee_to_i"]
	},
	"hir": {
		"english": "here",
		"rules": ["ee_to_i"]
	},
	"tret": {
		"english": "trust",
		"rules": ["drop_s_before_t","uh_to_e"]
	},
	"michew": {
		"english": "meet you",
		"rules": ["ee_to_i"]
	},
	"yirsel": {
		"english": "meet you",
		"rules": ["drop_consonant_after_l"]
	},
	"hi": {
		"english": "hey",
		"rules": ["ay_to_i"]
	},
	"shir": {
		"english": "share",
		"rules": ["ay_to_i"]
	},
	"es": {
		"english": "us",
		"rules": ["uh_to_e"]
	},
	"bet": {
		"english": "but",
		"rules": ["uh_to_e"]
	},
	"ev": {
		"english": "of",
		"rules": ["uh_to_e"]
	},
	"it": {
		"english": "of",
		"rules": ["ee_to_i", "drop_s_before_t"]
	},
	"tandz": {
		"english": "stands",
		"rules": ["drop_s_before_t"]
	},
}

func unlock_rule(rule_id: String) -> void:
	if all_rules.has(rule_id) and not unlocked_rules.has(rule_id):
		unlocked_rules.append(rule_id)
		rules_updated.emit()

func try_decode_word(word: String, selected_rules: Array[String]) -> Dictionary:
	var key := word.to_lower()
	if not etymology_data.has(key):
		return { "success": false, "preview": word }
	
	var data: Dictionary = etymology_data[key]
	var required: Array = data["rules"]
	
	# Succeed if at least one selected rule belongs to this word's rules
	# (and no unrelated/wrong rules are selected)
	var has_at_least_one_correct := false
	var has_wrong_rule := false
	
	for r in selected_rules:
		if required.has(r):
			has_at_least_one_correct = true
		else:
			has_wrong_rule = true
	
	if has_at_least_one_correct and not has_wrong_rule:
		var newly_unlocked: Array[String] = []
		for rule_id in required:
			if not unlocked_rules.has(rule_id):
				unlock_rule(rule_id)
				newly_unlocked.append(rule_id)
				
		learn_word(key)
		return {
			"success": true,
			"preview": data["english"],
			"newly_unlocked_rules": newly_unlocked
		}
	
	var preview := _generate_partial_preview(key, selected_rules)
	return { "success": false, "preview": preview }

func _generate_partial_preview(word: String, selected_rules: Array[String]) -> String:
	var temp := word
	if selected_rules.has("drop_s_before_t") and temp.begins_with("t"):
		temp = "st" + temp.substr(1)
	if selected_rules.has("ee_to_i"):
		temp = temp.replace("i", "ee").replace("i", "ee")
	if selected_rules.has("drop_consonant_after_l") and temp.ends_with("l"):
		temp = temp + 'f'
	if selected_rules.has("ay_to_i"):
		temp = temp.replace("i", "ay").replace("i", "ay")
	if selected_rules.has("uh_to_e"):
		temp = temp.replace("e", "u").replace("e", "u")

	
	return temp
