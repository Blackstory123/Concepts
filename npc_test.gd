extends Sprite2D

@onready var player = %Player

func _ready() -> void:
	var script_file = FileAccess.open("res://scripts/npc_scripts/guard.txt", FileAccess.READ)
	var code = script_file.get_as_text()
	script_file.close()

	# 1. Lexer
	var lexer = Lexer.new(code)
	var tokens = lexer.tokenize()

	# 2. Parser
	var parser = Parser.new(tokens)
	var ast = parser.parse()

	# 3. Semantische Analyse
	var analyzer = SemanticAnalyzer.new()
	if not analyzer.analyze(ast):
		print("Terminated due to semantic errors.")
		return

	# 4. Runtime & Interpreter
	var adapter = GodotAdapter.new(self, player)
	var context = NPCContext.new(adapter)
	var interpreter = Interpreter.new(context)

	interpreter.interpret(ast)
