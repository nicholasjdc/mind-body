extends Node
const SAVE_PATH = "user://save.json"

func save(team_name: String, score: int):
	var data = {
		"team_name": team_name,
		"score": score
	}
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))

func load_save() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	return JSON.parse_string(file.get_as_text())
