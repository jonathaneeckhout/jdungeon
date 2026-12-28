extends GutTest


func test_reads_the_value_of_an_option() -> void:
	assert_eq(CommandLine.find_option(["--address=a", "--port=1234"], "port", "9080"), "1234")


func test_uses_the_default_without_the_option() -> void:
	assert_eq(CommandLine.find_option(["--address=a"], "port", "9080"), "9080")
