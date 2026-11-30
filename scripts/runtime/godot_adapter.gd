class_name GodotAdapter
extends RefCounted

var npc_node: Node2D
var player_node: Node2D

func _init(p_npc: Node2D, p_player: Node2D) -> void:
	npc_node = p_npc
	player_node = p_player

func move_towards(target_name: String) -> void:
	if target_name == "player" and player_node and npc_node:
		var dir = (player_node.global_position - npc_node.global_position).normalized()
		npc_node.global_position += dir * 20.0
		print("NPC bewegt sich in Richtung Spieler:", npc_node.global_position)
