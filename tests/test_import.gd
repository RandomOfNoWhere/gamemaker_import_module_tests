extends AutoworkTest

func test_service_rejects_an_unknown_id() -> void:
	var service = ClassDB.instantiate("ProjectImportService")
	assert_not_null(service, "ProjectImportService is registered in an editor build")
	var err: String = service.import_project("not-a-real-importer", "/tmp", "/tmp")
	assert_string_contains(err, "Unknown project import id")
	service.free()

func test_import_gamemaker() -> void:
	var service = ClassDB.instantiate("ProjectImportService")
	var source := ProjectSettings.globalize_path("res://tests/fixtures/gamemaker")
	assert_true(service.recognizes_path("gamemaker", source))
	assert_false(service.recognizes_path("gamemaker", "/tmp/e2b-not-a-project"))
	var dest := ProjectSettings.globalize_path("user://e2b_gamemaker_%d" % Time.get_ticks_msec())
	DirAccess.make_dir_recursive_absolute(dest)
	var err: String = service.import_project("gamemaker", source, dest)
	assert_eq(err, "")
	var project := dest.path_join("project.godot")
	assert_file_exists(project)
	var text := FileAccess.get_file_as_string(project)
	assert_string_contains(text, "config_version=5")
	assert_string_contains(text, "Tiny GameMaker")
	service.free()

