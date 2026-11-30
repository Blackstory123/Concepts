class_name Token
extends RefCounted

enum TokenType {
	IDENTIFIER,
	NUMBER,
	LPAREN,
	RPAREN,
	SEMICOLON,
	EOF
}

var type: TokenType
var lexeme: String
var line: int

func _init(p_type: TokenType, p_lexeme: String, p_line: int) -> void:
	type = p_type
	lexeme = p_lexeme
	line = p_line
