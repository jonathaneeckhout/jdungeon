class_name CommandLine
extends RefCounted
## Reads options such as [code]--port=9080[/code] or [code]--dev-login[/code], given after
## [code]--[/code] when starting the game.
##
## A browser has no command line. There, the options are in the address of the page, such as
## [code]?delay=150&port=9080[/code]. This works in debug builds only, so that nobody can
## send a player a link that connects the real game to another server.


static func get_option(option: String, default: String) -> String:
	return find_option(_get_arguments(), option, default)


## Returns whether an option without a value was given.
static func has_option(option: String) -> bool:
	return contains_option(_get_arguments(), option)


static func find_option(arguments: PackedStringArray, option: String, default: String) -> String:
	var prefix: String = "--%s=" % option
	for argument: String in arguments:
		if argument.begins_with(prefix):
			return argument.trim_prefix(prefix)
	return default


static func contains_option(arguments: PackedStringArray, option: String) -> bool:
	return "--%s" % option in arguments


## Turns the part of a page address from the question mark on into options as on the command
## line.
static func read_page_options(query: String) -> PackedStringArray:
	var arguments: PackedStringArray = []
	for option: String in query.trim_prefix("?").split("&", false):
		arguments.append("--%s" % option.uri_decode())
	return arguments


static func _get_arguments() -> PackedStringArray:
	if OS.has_feature("web") and OS.is_debug_build():
		return read_page_options(str(JavaScriptBridge.eval("window.location.search")))
	return OS.get_cmdline_user_args()
