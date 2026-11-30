class_name Lexer
extends RefCounted

var source: String
var current: int = 0
var line: int = 1

func _init(p_source: String) -> void:
	source = p_source

func tokenize() -> Array[Token]:
	var tokens: Array[Token] = []
	
	while not _is_at_end():
		var c = _advance()
		match c:
			' ', '\r', '\t':
				pass
			'\n':
				line += 1
			'(':
				tokens.append(Token.new(Token.TokenType.LPAREN, "(", line))
			')':
				tokens.append(Token.new(Token.TokenType.RPAREN, ")", line))
			';':
				tokens.append(Token.new(Token.TokenType.SEMICOLON, ";", line))
			_:
				if _is_alpha(c):
					tokens.append(_identifier())
				elif _is_digit(c):
					tokens.append(_number())
				else:
					push_error("Syntaxfehler (Zeile %d): Unbekanntes Zeichen '%s'" % [line, c])
	
	tokens.append(Token.new(Token.TokenType.EOF, "", line))
	return tokens

func _advance() -> String:
	var c = source[current]
	current += 1
	return c

func _peek() -> String:
	if _is_at_end(): return ""
	return source[current]

func _is_at_end() -> bool:
	return current >= source.length()

func _is_alpha(c: String) -> bool:
	return (c >= 'a' and c <= 'z') or (c >= 'A' and c <= 'Z') or c == '_'

func _is_digit(c: String) -> bool:
	return c >= '0' and c <= '9'

func _identifier() -> Token:
	var start = current - 1
	while _is_alpha(_peek()) or _is_digit(_peek()):
		_advance()
	var text = source.substr(start, current - start)
	return Token.new(Token.TokenType.IDENTIFIER, text, line)

func _number() -> Token:
	var start = current - 1
	while _is_digit(_peek()):
		_advance()
	var text = source.substr(start, current - start)
	return Token.new(Token.TokenType.NUMBER, text, line)
