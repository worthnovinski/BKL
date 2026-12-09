extends Node

signal lexicon_updated
signal history_updated

var dialogue_history: Array[Dictionary] = []


func log_dialogue_line(speaker: String, text: String, is_tivan: bool = true) -> void:
	dialogue_history.append({
		"speaker": speaker,
		"text": text,
		"is_tivan": is_tivan
	})
	history_updated.emit()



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
	"yir" : "you're or your",
	"hir" : "here or hear or hir",
	"yewl" : "you'll",
	"hev": "have",
	"tret" : "trust",
	"mi" : "me",
	"thet" : "that",
	"our" : "our",
	"tikimp" : "settlement",
	"izint" : "isn't",
	"wozint" : "wasn't",
	"ulwiz" : "always",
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
	"yul":"you'll",
	"wood" : "would or wood",
	"wut" : "what",
	"ground" : "ground",
	"givin" : "given",
	"hil" : "help",
	"thi" : "they",
	"ded" : "dad",
	"sheaz" : "she has",
	"plint" : "plant",
	"plintin" : "planting",
	"thear" : "they are",
	"thir" : "there",
	"intrutin" : "interesting",
	"sumtheang" : "something",
	"ez" : "as",
	"thiz" : "these",
	"so" : "so",
	"good" : "good",
	"hop" : "hope",
	"hilt" : "helped",
	"O" : "oh",
	"nou" : "now",
	"mur" : "more",
	"nero" : "narrow",
	"hou" : "how",
	"Jin" : "The Predewser of the village",
	"them" : "them",
	"hew" : "who",
	"Marsi" : "An old woman who does her own personal gardening",
	"gro" : "grow",
	"bebisnaks" : "a plant marsi grows for her children",
	"kid" : "kid",
	"win" : "when or win",
	"wuz" : "was",
	"sum" : "some or sum",
	"sin" : "seen",
	"kood" : "could",
	"med" : "made",
	"yewz" : "use",
	"sho" : "show",
	"tarted" : "started",
	
	
	
	
}

var discovered_words: Dictionary = {}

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
	"faitirz" : true,
	"izint" : true,
	"this" : true,
	"wood" : true,
	"wut" : true,
	"givin" : true,
	"ulwiz" : true,
	"sheaz" : true,
	"plintin" : true,
	"sumtheang" : true,
	"ez" : true,
	"so" : true,
	"good" : true,
	"hop" : true,
	"hilt" : true,
	"O" : true,
	"nou" : true,
	"mur" : true,
	"narrow" : true,
	"hou" : true,
	"yewt" : true,
	"them" : true,
	"hew" : true,
	"gro" : true,
	"bebisnaks" : true,
	"kid" : true,
	"win" : true,
	"wuz" : true,
	"sum" : true,
	"kood" : true,
	"yewz" : true,
	"sho" : true,

	
}

func record_sentence(sentence: String) -> void:
	var regex := RegEx.new()
	regex.compile("[A-Za-z'-]+")
	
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
	
	if etymology_data.has(key):
		var word_rules: Array = etymology_data[key].get("rules", [])
		for rule_id in word_rules:
			unlock_rule(rule_id)
			
	lexicon_updated.emit()

signal rules_updated

var all_rules: Dictionary = {
	"drop_s_before_t": {
		"name": "s-drop before t",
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
	"ay_to_e": {
		"name": "Vowel shift: 'ay' -> 'e', or 'i' before n" ,
		"description": "The 'ay' sound (as in say) shifted toward 'e' (as in set)"
	},
	"uh_to_e": {
		"name": "Vowel shift: 'uh' -> 'e'",
		"description": "The 'uh' sound, or schwa (as in mutt) shifted toward 'e' (as in met)"
	},
	"ah_to_e": {
		"name": "Vowel shift: 'ah' -> 'e'",
		"description": "The 'ah' sound (as in apple) shifted toward 'e' (as in met)"
	},
	
}

var unlocked_rules: Array[String] = []

func get_word_banks() -> Dictionary:
	var known_bank: Dictionary = {}
	var unknown_bank: Dictionary = {}
	
	for word_id in discovered_words:
		if known_words.has(word_id):
			known_bank[word_id] = word_id 
		else:
			unknown_bank[word_id] = word_id 
			
	return {
		"known": known_bank,
		"unknown": unknown_bank
	}


var etymology_data: Dictionary = {
	"trinjir": {
		"english": "stranger",
		"rules": ["drop_s_before_t", "ay_to_e"],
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
		"english": "yourself",
		"rules": ["drop_consonant_after_l"]
	},
	"hi": {
		"english": "hey",
		"rules": ["ay_to_e"]
	},
	"shir": {
		"english": "share",
		"rules": ["ay_to_e"]
	},
	"ulwiz": {
		"english": "always",
		"rules": ["ay_to_e"]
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
		"english": "east",
		"rules": ["ee_to_i", "drop_s_before_t"]
	},
	"tandz": {
		"english": "stands",
		"rules": ["drop_s_before_t"]
	},
	"letli":{
		"english": "lately",
		"rules": ["ay_to_e","ee_to_i"]
		
	},
	"etek":{
		"english": "attack",
		"rules": ["uh_to_e", "ah_to_e"]
		
	},
	"hevent":{
		"english": "haven't",
		"rules": ["ah_to_e"]
		
	},
	"intrutin":{
		"english": "interesting",
		"rules": ["drop_s_before_t"]
		
	},
	"thiz":{
		"english": "these",
		"rules": ["ee_to_i"]
		
	},"yewt":{
		"english": "used",
		"rules": ["drop_s_before_t"]
		
	},"med":{
		"english": "made",
		"rules": ["ay_to_e"]
		
	},"kin":{
		"english": "can",
		"rules": ["ay_to_e"]
		
	}, "et":{
		"english": "at",
		"rules": ["ah_to_e"]
		
	}, "tarted":{
		"english": "started",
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

var era1_outcome: String = "none" # "harvest", "weapons", or "none"
var coined_peas_word: String = "piz"
var coined_guns_word: String = "gen"



func evolve_era_one_word(raw_word: String) -> String:
	var w := raw_word.strip_edges().to_lower()
	if w.is_empty():
		return w

	if w.ends_with("k") or w.ends_with("t") or w.ends_with("p"):
		w = w.substr(0, w.length() - 1)

	w = w.replace("p", "f")

	w = w.replace("ch", "sh")

	w = w.replace("ti", "sha")

	return w



func _generate_partial_preview(word: String, selected_rules: Array[String]) -> String:
	var temp := word
	if selected_rules.has("drop_s_before_t"):
		temp = temp.replace("t", "st")
	if selected_rules.has("ee_to_i"):
		temp = temp.replace("i", "ee")
	if selected_rules.has("drop_consonant_after_l") and temp.ends_with("l"):
		temp = temp + "f or " + temp + "p or " + temp + "t"
	if selected_rules.has("ay_to_e"):
		temp = temp.replace("i", "ey")
	if selected_rules.has("uh_to_e"):
		temp = temp.replace("e", "u")
	if selected_rules.has("ah_to_e"):
		temp = temp.replace("e", "a")
		
	

	
	return temp
