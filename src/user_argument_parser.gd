# null return value means cast failed
static var casting_functions: Array[Callable] = [

	# bool
	func(value: String):
		if value.to_lower() == "true": return true
		if value.to_lower() == "false": return false
		return null,

	# int
	func(value: String):
		var casted := int(value)
		if str(casted) != value:
			return null
		return casted,

	# float
	func(value: String):
		var casted := float(value)
		if str(casted) != value:
			return null
		return casted,

	# Array
	func(value: String):
		if not value.begins_with("["): return null
		if not value.ends_with("]"): return null
		var item_strings := value.substr(1, value.length() - 2).split(",")
		var items_parsed := []
		for item in item_strings:
			items_parsed.append(_parse_value(item))
		return items_parsed,

	# String in quotes
	func(value: String):
		if value.length() <= 2: return null
		if not value.begins_with('"'): return null
		if not value.ends_with('"'): return null
		return value.substr(1, value.length() - 2)
]


## Parses the user args given to Godot (the things after -- in command)
## see README.md
## see https://docs.godotengine.org/en/latest/tutorials/editor/command_line_tutorial.html
static func parse_cmdline_user_args() -> Dictionary:
	return _parse_cmdline_user_args_from_array(OS.get_cmdline_user_args())


static func _parse_cmdline_user_args_from_array(user_args: Array[String]) -> Dictionary:
	var output := {}
	for arg in user_args:
		_parse_and_add_arg(arg, output)
	return output


static func _parse_and_add_arg(arg: String, output: Dictionary) -> void:
	if arg.contains("="):
		var parts = arg.split("=")
		output[parts[0]] = _parse_value(parts[1])
	else:
		output[arg] = true


static func _parse_value(value) -> Variant:
	for cast_func in casting_functions:
		var casted_value = cast_func.call(value)
		if casted_value != null:
			return casted_value

	if value == "null":
		return null
	return value
