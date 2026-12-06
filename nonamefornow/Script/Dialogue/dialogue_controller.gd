class_name DialogueController
extends Node

var current_dialogue : Dialogue

@onready var dialogue_screen : Panel = $"../CanvasLayer/Dialoguescreen"
@onready var npc_name_text : Label = $"../CanvasLayer/Dialoguescreen/Dialoguepanel/NPCNAME"
@onready var npc_icon : TextureRect = $"../CanvasLayer/Dialoguescreen/Dialoguepanel/NPCICON"
@onready var dialogue_text : Label = $"../CanvasLayer/Dialoguescreen/Dialoguepanel/Dialogue"
@onready var TESTDIALOGUE : Dialogue = preload("res://NPC_Dialogue/first_talk.tres")
@onready var player : CharacterBody2D = $"../Player"
var visible_chars : float
var current_line : int




func _ready() -> void:
		close_screen()
		set_dialogue(TESTDIALOGUE)
		
	

func set_dialogue (dialogue : Dialogue):

	current_dialogue = dialogue
	dialogue_screen.visible = true
	#npc_name_text.text = dialogue.npc_name_text
	npc_icon.texture = dialogue.npc_icon
	
	current_line = 0
	_set_line(dialogue.lines[0])
	 
	#TODO: disable player movement
	
	

func _process(delta: float) -> void:
	visible_chars += 30 * delta
	dialogue_text.visible_characters = int(visible_chars)
	
	if not current_dialogue:
		return
	if Input.is_action_just_pressed("interact"):
		if len(current_dialogue.lines) == current_line + 1:
			close_screen()
		else:
			current_line += 1
			#give player item
			_set_line(current_dialogue.lines[current_line])
	
func _set_line(line : String):
	visible_chars = 0
	dialogue_text.visible_characters = 0
	dialogue_text.text = line
	


func close_screen():
	dialogue_screen.visible = false
	current_dialogue = null
	
	#TODO: enable player movement
