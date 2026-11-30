class_name Interpreter
extends RefCounted

var context: NPCContext

func _init(p_context: NPCContext) -> void:
	context = p_context

func interpret(statements: Array[CallStmt]) -> void:
	for stmt in statements:
		context.execute_action(stmt.function_name, stmt.args)
