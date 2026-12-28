class_name CommandLine
extends RefCounted
## Reads options such as [code]--port=9080[/code], given after [code]--[/code] when
## starting the game.


static func get_option(option: String, default: String) -> String:
	return find_option(OS.get_cmdline_user_args(), option, default)


static func find_option(arguments: PackedStringArray, option: String, default: String) -> String:
	var prefix: String = "--%s=" % option
	for argument: String in arguments:
		if argument.begins_with(prefix):
			return argument.trim_prefix(prefix)
	return default
