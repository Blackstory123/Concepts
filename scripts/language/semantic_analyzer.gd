class_name SemanticAnalyzer
extends RefCounted

const ALLOWED_FUNCTIONS = {
	"move_towards": 1
}

const ALLOWED_SYMBOLS = ["player"]

func analyze(statements: Array[CallStmt]) -> bool:
	var has_errors := false
	for stmt in statements:
		if not ALLOWED_FUNCTIONS.has(stmt.function_name):
			push_error("Semantic error: Unknown function '%s'" % stmt.function_name)
			has_errors = true
			continue
			
		var expected_args = ALLOWED_FUNCTIONS[stmt.function_name]
		if stmt.args.size() != expected_args:
			push_error("Semantic error: ‘%s’ expects %d argument(s), but receives %d" % [stmt.function_name, expected_args, stmt.args.size()])
			has_errors = true
			
		for arg in stmt.args:
			if not ALLOWED_SYMBOLS.has(arg):
				push_error("Semantic error: Undefined symbol '%s'" % arg)
				has_errors = true
				
	return not has_errors
