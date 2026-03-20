extends Control
const ADJECTIVES = ["FIERCE", "COSMIC", "IRON", "SHADOW", "THUNDER"]
const NOUNS = ["COBRA", "PHOENIX", "WOLF", "TITAN", "GHOST"]

const VISIBLE_COUNT = 5  # must be odd
const MID = VISIBLE_COUNT / 2  # index of selected item

var adj_index: int = 0
var noun_index: int = 0
@onready var adj_labels: Array = $CanvasLayer/HBox/AdjectiveColumn.get_children()
@onready var noun_labels: Array = $CanvasLayer/HBox/NounColumn.get_children()
@onready var adj_column = $CanvasLayer/HBox/AdjectiveColumn
@onready var noun_column = $CanvasLayer/HBox/NounColumn
var input_cooldown: float = 0.0
const INPUT_DELAY: float = 0.2
var accepting_input: bool=false
func _ready() -> void:
	for i in VISIBLE_COUNT:
		var adj_label = Label.new()
		adj_label.add_theme_font_size_override("font_size", 200)
		adj_column.add_child(adj_label)
		adj_labels.append(adj_label)

		var noun_label = Label.new()
		noun_label.add_theme_font_size_override("font_size", 200)
		noun_column.add_child(noun_label)
		noun_labels.append(noun_label)
	$CanvasLayer/PreviewLabel.text = ADJECTIVES[adj_index] + " " + NOUNS[noun_index]

	refresh_column(adj_labels, ADJECTIVES, adj_index)
	refresh_column(noun_labels, NOUNS, noun_index)
	await get_tree().create_timer(0.3).timeout
	accepting_input = true

func refresh_column(labels: Array, words: Array, current_index: int):
	for i in VISIBLE_COUNT:
		var offset = i - MID
		var word_index = posmod(current_index + offset, words.size())
		labels[i].text = words[word_index]
		# scale and alpha based on distance from center
		var distance = abs(offset)
		labels[i].modulate.a = 1.0 - (distance * 0.3)
		labels[i].scale = Vector2.ONE * (1.0 - distance * 0.15)

func _process(delta):
	input_cooldown -= delta
	if input_cooldown > 0.0:
		return

	var left_y = Input.get_axis("character_up", "character_down")
	var right_y = Input.get_axis("camera_up", "camera_down")

	var moved = false
	if abs(left_y) > 0.5:
		adj_index = posmod(adj_index + sign(left_y), ADJECTIVES.size())
		moved = true
	if abs(right_y) > 0.5:
		noun_index = posmod(noun_index + sign(right_y), NOUNS.size())
		moved = true

	if moved:
		input_cooldown = INPUT_DELAY
		refresh_column(adj_labels, ADJECTIVES, adj_index)
		refresh_column(noun_labels, NOUNS, noun_index)
		$CanvasLayer/PreviewLabel.text = ADJECTIVES[adj_index] + " " + NOUNS[noun_index]
	if Input.is_action_pressed("body_action") or Input.is_action_pressed("mind_action"):
		if accepting_input:
			var team_name: String =ADJECTIVES[adj_index] + " " + NOUNS[noun_index]
			WorldVariables.set_team_name(team_name)
			print(WorldVariables.team_name)
			get_tree().change_scene_to_file("res://Scenes/World/World.tscn") 	
