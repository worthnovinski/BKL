class_name Era2Statue
extends NPC


func _ready() -> void:
	npc_name = "Statue"
	
	match Lexicon.era1_outcome:
		"harvest":
			var evolved_peas := Lexicon.evolve_era_one_word(Lexicon.coined_peas_word)
			dialogue_tree = {
				"start": {
					"speaker": "EOIN",
					"portrait": "guide",
					"log_lexicon": false,
					"text": "While it’s not perfect, it’s clearly meant to be you. The iron statue holds an ear of corn in one hand and a pea in the other, it looks like a polished marble. The expression on its face is calm and warm. An inscription at the bottom reads:",
					"choices": [
						{ "label": "Read inscription", "next": "inscription" }
					]
				},
				"inscription": {
					"speaker": "Inscription",
					"log_lexicon": true,
					"text": "Sinshooris oonth fet, e trevlir nend Arthir did vizit Big win twuz onli e smawl tikim. Hi taw es tew shinj our plins ish yir, tew naw tiar thu urth, ndu did inrodews es tew %s." % evolved_peas,
					"choices": []
				}
			}
		"weapons":
			var evolved_guns := Lexicon.evolve_era_one_word(Lexicon.coined_guns_word)
			dialogue_tree = {
				"start": {
					"speaker": "EOIN",
					"portrait": "guide",
					"log_lexicon": false,
					"text": "While it’s not perfect, it’s clearly meant to be you. The iron statue holds a sword in one hand and what seems to be a rough approximation of a gun in the other. The expression on its face is stern and cold. An inscription at the bottom reads:",
					"choices": [
						{ "label": "Read inscription", "next": "inscription" }
					]
				},
				"inscription": {
					"speaker": "Inscription",
					"log_lexicon": true,
					"text": "Sinshooris oonth fet, e trevlir nend Arthir did vizit Big win twuz onli e smawl tikim. Hi gaiv es %s dnu taw es hou tew yewz them. Witha bet wefunz tew evir bi maid, wi did kawnkir our inimiz." % evolved_guns,
					"choices": []
				}
			}
		_:
			queue_free()
