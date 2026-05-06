# mods/FastLoad/Main.gd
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
	_lib.hook("loader-loadscene", _loader_LoadScene)
	_lib.hook("loader-loadscenerandom", _loader_LoadSceneRandom)
	_lib.hook("compiler-_ready", _compiler_ready)
	_lib.hook("compiler-_physics_process", _compiler_physics_process)

func _compiler_ready():
	_lib._caller.shaderCache = _lib._caller.cache.instantiate()
	_lib._caller.camera.add_child(_lib._caller.shaderCache)
	_lib._caller.shaderCache.transform.origin.z -= 2.0

	_lib._caller.gameData.isCaching = false
	_lib._caller.camera.global_position = Vector3(0, 2, 0)
	_lib._caller.camera.global_rotation = Vector3.ZERO


	_lib._caller.camera.remove_child(_lib._caller.shaderCache)
	_lib._caller.shaderCache.HideDecals()
	_lib._caller.shaderCache.queue_free()

	
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	_lib._caller.Spawn()

func _compiler_physics_process(delta):
	pass




func _loader_LoadScene(scene):
	_lib.skip_super()


	_lib._caller.gameData.freeze = true


	if scene == "Menu" || scene == "Death":
		_lib._caller.label.hide()
		_lib._caller.circle.hide()
	else:
		_lib._caller.label.show()
		_lib._caller.circle.show()

	if _lib._caller.label.visible:
		_lib._caller.label.text = "Loading " + scene + "..."


	match scene:
		"Menu":
			_lib._caller.scenePath = _lib._caller.Menu
		"Intro":
			_lib._caller.scenePath = _lib._caller.Intro
		"Death":
			_lib._caller.scenePath = _lib._caller.Death
		"Tutorial":
			_lib._caller.scenePath = _lib._caller.Tutorial
			setGameDataFlags(false, false, false, true)
		"Cabin":
			_lib._caller.scenePath = _lib._caller.Cabin
			setGameDataFlags(false, true, false, false)
		"Attic":
			_lib._caller.scenePath = _lib._caller.Attic
			setGameDataFlags(false, true, false, false)
		"Classroom":
			_lib._caller.scenePath = _lib._caller.Classroom
			setGameDataFlags(false, true, false, false)
		"Tent":
			_lib._caller.scenePath = _lib._caller.Tent
			setGameDataFlags(false, true, false, false)
		"Bunker":
			_lib._caller.scenePath = _lib._caller.Bunker
			setGameDataFlags(false, true, false, false)
		"Village":
			_lib._caller.scenePath = _lib._caller.Village
			setGameDataFlags(false, false, false, false)
		"Highway":
			_lib._caller.scenePath = _lib._caller.Highway
			setGameDataFlags(false, false, false, false)
		"School":
			_lib._caller.scenePath = _lib._caller.School
			setGameDataFlags(false, false, false, false)
		"Outpost":
			_lib._caller.scenePath = _lib._caller.Outpost
			setGameDataFlags(false, false, false, false)		
		"Minefield":
			_lib._caller.scenePath = _lib._caller.Minefield
			setGameDataFlags(false, false, false, false)
		"Apartments":
			_lib._caller.scenePath = _lib._caller.Apartments
			setGameDataFlags(false, false, true, false)
		"Terminal":
			_lib._caller.scenePath = _lib._caller.Terminal
			setGameDataFlags(false, false, true, false)
		"Template":
			_lib._caller.scenePath = _lib._caller.Template
			setGameDataFlags(false, false, false, true)
	
	get_tree().change_scene_to_file(_lib._caller.scenePath)


func setGameDataFlags(menuFlag, shelterFlag, permadeathFlag, tutorialFlag):
	_lib._caller.gameData.menu = menuFlag
	_lib._caller.gameData.shelter = shelterFlag
	_lib._caller.gameData.permadeath = permadeathFlag
	_lib._caller.gameData.tutorial = tutorialFlag

func _loader_LoadSceneRandom():
	_lib.skip_super()

	_lib._caller.FadeInLoading()
	_lib._caller.gameData.freeze = true


	_lib._caller.scenePath = _lib._caller.randomScenes.pick_random()


	_lib._caller.label.show()
	_lib._caller.circle.show()
	_lib._caller.label.text = "Loading..."



	_lib._caller.gameData.menu = false
	_lib._caller.gameData.shelter = false
	_lib._caller.gameData.permadeath = false
	_lib._caller.gameData.tutorial = false

	
	get_tree().change_scene_to_file(_lib._caller.scenePath)

