extends GutTest


func test_reads_the_value_of_an_option() -> void:
	assert_eq(CommandLine.find_option(["--address=a", "--port=1234"], "port", "9080"), "1234")


func test_uses_the_default_without_the_option() -> void:
	assert_eq(CommandLine.find_option(["--address=a"], "port", "9080"), "9080")


func test_finds_an_option_without_a_value() -> void:
	assert_true(CommandLine.contains_option(["--port=1", "--dev-login"], "dev-login"))
	assert_false(CommandLine.contains_option(["--port=1", "--dev-login-x"], "dev-login"))
