# mods/FastQuit/Main.gd
extends Node

var _lib = null

func _ready():
	if Engine.has_meta("RTVModLib"):
		var lib = Engine.get_meta("RTVModLib")
		if lib._is_ready:
			_on_lib_ready()
		else:
			lib.frameworks_ready.connect(_on_lib_ready)

func _on_lib_ready():
	_lib = Engine.get_meta("RTVModLib")
	_lib.hook("loader-quit", _loader_Quit)
	
func _loader_Quit():
	_lib.skip_super()
	
	print("---------------- loader Quit ------------")

	get_tree().quit()
