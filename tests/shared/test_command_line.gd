extends GutTest


func test_reads_the_value_of_an_option() -> void:
	assert_eq(CommandLine.find_option(["--address=a", "--port=1234"], "port", "9080"), "1234")


func test_uses_the_default_without_the_option() -> void:
	assert_eq(CommandLine.find_option(["--address=a"], "port", "9080"), "9080")


func test_finds_an_option_without_a_value() -> void:
	assert_true(CommandLine.contains_option(["--port=1", "--dev-login"], "dev-login"))
	assert_false(CommandLine.contains_option(["--port=1", "--dev-login-x"], "dev-login"))


func test_reads_options_from_the_address_of_a_page() -> void:
	var arguments: PackedStringArray = CommandLine.read_page_options("?delay=150&address=a%2Eb&x")
	assert_eq(CommandLine.find_option(arguments, "delay", "0"), "150")
	assert_eq(CommandLine.find_option(arguments, "address", ""), "a.b")
	assert_true(CommandLine.contains_option(arguments, "x"))


func test_an_address_without_options_gives_none() -> void:
	assert_eq(CommandLine.read_page_options("").size(), 0)
	assert_eq(CommandLine.read_page_options("?").size(), 0)
