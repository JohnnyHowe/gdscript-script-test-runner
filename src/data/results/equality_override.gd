static func equals_operator(a, b) -> bool:
	return a == b


static func equals_operator_type_safe(a, b) -> bool:
	if not are_types_same(a, b):
		return false
	return a == b


static func equals_method(a, b) -> bool:
	return a.equals(b)


static func equals_method_type_safe(a, b) -> bool:
	if not are_types_same(a, b):
		return false
	return a.equals(b)


static func are_types_same(a, b) -> bool:
	return typeof(a) == typeof(b)
