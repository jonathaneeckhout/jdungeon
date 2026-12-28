extends GutTest
## Checks that client and server never use each other's files, and that shared uses
## neither. It finds paths, uids and class names. It does not find paths that are put
## together while the game runs.

const FORBIDDEN_FOLDERS: Dictionary[String, Array] = {
	"res://client/": ["res://server/", "res://tests/"],
	"res://server/": ["res://client/", "res://tests/"],
	"res://shared/": ["res://client/", "res://server/", "res://tests/"],
}
const CHECKED_EXTENSIONS: Array[String] = ["gd", "tscn", "tres", "gdshader", "gdshaderinc"]


func test_no_folder_uses_a_forbidden_folder() -> void:
	var class_paths: Dictionary[String, String] = _get_class_paths()
	var checked: int = 0
	for folder: String in FORBIDDEN_FOLDERS:
		for path: String in _find_files(folder):
			checked += 1
			var text: String = FileAccess.get_file_as_string(path)
			for used: String in _find_forbidden(path, text, class_paths):
				fail_test("%s uses %s" % [path, used])
	assert_gt(checked, 0, "files were checked")


func test_finds_paths() -> void:
	_assert_forbidden("res://client/a.gd", 'load("res://server/main.gd")', "res://server/main.gd")
	_assert_forbidden("res://server/a.gd", 'load("res://client/main.gd")', "res://client/main.gd")
	_assert_forbidden("res://shared/a.gd", 'load("res://client/main.gd")', "res://client/main.gd")


func test_finds_relative_paths() -> void:
	_assert_forbidden("res://client/a/b.gd", 'load("../../server/main.gd")', "res://server/main.gd")


func test_finds_uids() -> void:
	var uid: String = ResourceUID.path_to_uid("res://server/main.gd")
	assert_string_starts_with(uid, "uid://")
	_assert_forbidden("res://client/a.gd", 'load("%s")' % uid, "res://server/main.gd")


func test_finds_class_names() -> void:
	var class_paths: Dictionary[String, String] = {"Loot": "res://server/loot/loot.gd"}
	assert_eq(
		_find_forbidden("res://client/a.gd", "var loot: Loot", class_paths),
		["res://server/loot/loot.gd"] as Array[String]
	)
	assert_eq(
		_find_forbidden("res://client/a.gd", "var loot: LootPanel", class_paths),
		[] as Array[String]
	)


func test_allows_shared_and_comments() -> void:
	var text: String = 'load("res://shared/a.gd")\n\t# See res://server/main.gd\n'
	assert_eq(_find_forbidden("res://client/a.gd", text, {}), [] as Array[String])


func _assert_forbidden(path: String, text: String, expected: String) -> void:
	assert_eq(_find_forbidden(path, text, {}), [expected] as Array[String])


## Returns the forbidden files that the text of the file at [param path] refers to.
func _find_forbidden(
	path: String, text: String, class_paths: Dictionary[String, String]
) -> Array[String]:
	var used: Array[String] = []
	if path.get_extension() == "gd":
		text = _remove_comment_lines(text)

	for found: RegExMatch in RegEx.create_from_string("res://[^\"'\\s]*").search_all(text):
		used.append(found.get_string())
	for found: RegExMatch in RegEx.create_from_string("[\"'](\\.\\.?/[^\"']*)").search_all(text):
		used.append(path.get_base_dir().path_join(found.get_string(1)).simplify_path())
	for found: RegExMatch in RegEx.create_from_string("uid://\\w+").search_all(text):
		var id: int = ResourceUID.text_to_id(found.get_string())
		if ResourceUID.has_id(id):
			used.append(ResourceUID.get_id_path(id))
	if path.get_extension() == "gd":
		for found: RegExMatch in RegEx.create_from_string("\\b[A-Za-z_]\\w*\\b").search_all(text):
			if class_paths.has(found.get_string()):
				used.append(class_paths[found.get_string()])

	var forbidden: Array[String] = []
	for folder: String in FORBIDDEN_FOLDERS:
		if not path.begins_with(folder):
			continue
		for used_path: String in used:
			for forbidden_folder: String in FORBIDDEN_FOLDERS[folder]:
				if used_path.begins_with(forbidden_folder) and used_path not in forbidden:
					forbidden.append(used_path)
	return forbidden


func _remove_comment_lines(text: String) -> String:
	var lines: PackedStringArray = []
	for line: String in text.split("\n"):
		if not line.strip_edges().begins_with("#"):
			lines.append(line)
	return "\n".join(lines)


func _get_class_paths() -> Dictionary[String, String]:
	var class_paths: Dictionary[String, String] = {}
	for entry: Dictionary in ProjectSettings.get_global_class_list():
		class_paths[str(entry["class"])] = str(entry["path"])
	return class_paths


func _find_files(folder: String) -> Array[String]:
	var files: Array[String] = []
	for file: String in DirAccess.get_files_at(folder):
		if file.get_extension() in CHECKED_EXTENSIONS:
			files.append(folder.path_join(file))
	for child: String in DirAccess.get_directories_at(folder):
		files.append_array(_find_files(folder.path_join(child)))
	return files
