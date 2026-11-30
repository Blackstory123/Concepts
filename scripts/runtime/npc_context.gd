class_name NPCContext
extends RefCounted

var adapter: RefCounted

func _init(p_adapter: RefCounted) -> void:
	adapter = p_adapter

func execute_action(action_name: String, args: Array[String]) -> void:
	match action_name:
		"move_towards":
			adapter.move_towards(args[0])
