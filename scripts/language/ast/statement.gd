class_name CallStmt
extends RefCounted

var function_name: String
var args: Array[String]

func _init(p_name: String, p_args: Array[String]) -> void:
	function_name = p_name
	args = p_args
