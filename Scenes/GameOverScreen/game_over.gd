extends Control
var accepting_input: bool=false
func _ready():
	%ScoreLabel.text = WorldVariables.team_name + " " + str(WorldVariables.score)
	%ScoreLabel.add_theme_font_size_override("font_size", 72)
	await get_tree().create_timer(0.3).timeout
	accepting_input = true

	
	load_leaderboard()
const SAVE_PATH = "user://leaderboard.json"

func save_score():
	var entries = load_all_scores()
	entries.append({
		"team": WorldVariables.team_name,
		"score": WorldVariables.score
	})
	# sort descending
	entries.sort_custom(func(a, b): return a["score"] > b["score"])
	# keep top 10
	if entries.size() > 10:
		entries = entries.slice(0, 10)
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(entries))

func load_all_scores() -> Array:
	if not FileAccess.file_exists(SAVE_PATH):
		return []
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	return JSON.parse_string(file.get_as_text())

func load_leaderboard():
	save_score()
	var entries = load_all_scores()
	
	for entry in entries:
		var row = Label.new()
		row.text = "%-20s %s" % [entry["team"], entry["score"]]
		row.add_theme_font_size_override("font_size", 24)
		%LeaderboardList.add_child(row)
func _process(_delta) -> void:
	if Input.is_action_pressed("body_action") and accepting_input:
		WorldVariables.score=0
		playervariables.health=5
		get_tree().change_scene_to_file("res://Scenes/World/World.tscn") 	
	elif Input.is_action_pressed("mind_action") and accepting_input:
		WorldVariables.score=0
		playervariables.health=5
		get_tree().change_scene_to_file("res://Scenes/StartScreen/StartScreen.tscn") 	
