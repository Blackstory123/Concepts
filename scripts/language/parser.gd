class_name Parser
extends RefCounted

var tokens: Array[Token]
var current: int = 0

func _init(p_tokens: Array[Token]) -> void:
	tokens = p_tokens

func parse() -> Array[CallStmt]:
	var statements: Array[CallStmt] = []
	while not _is_at_end():
		var stmt = _parse_call_statement()
		if stmt:
			statements.append(stmt)
		else:
			break
	return statements

func _parse_call_statement() -> CallStmt:
	var name_token = _consume(Token.TokenType.IDENTIFIER, "Function name expected.")
	_consume(Token.TokenType.LPAREN, "'(' expected after the function name.")
	
	var args: Array[String] = []
	if not _check(Token.TokenType.RPAREN):
		var arg_token = _consume(Token.TokenType.IDENTIFIER, "Argument expected.")
		args.append(arg_token.lexeme)
	
	_consume(Token.TokenType.RPAREN, "')' expects arguments.")
	_consume(Token.TokenType.SEMICOLON, "';' is expected at the end of the statement.")
	
	return CallStmt.new(name_token.lexeme, args)

func _consume(type: Token.TokenType, message: String) -> Token:
	if _check(type):
		return _advance()
	push_error("Parse error (line %d): %s" % [tokens[current].line, message])
	return tokens[current]

func _check(type: Token.TokenType) -> bool:
	if _is_at_end(): return false
	return tokens[current].type == type

func _advance() -> Token:
	if not _is_at_end(): current += 1
	return tokens[current - 1]

func _is_at_end() -> bool:
	return tokens[current].type == Token.TokenType.EOF
