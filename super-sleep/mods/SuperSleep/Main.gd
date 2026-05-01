# mods/SuperSleep/Main.gd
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
	_lib.hook("bed-_ready", _bed_ready)
	_lib.hook("bed-interact", _bed_Interact)
	_lib.hook("interface-sleep", _interface_Sleep)
	

func _bed_ready():
	_lib.skip_super()
	
	print("---------------- bed ready ------------")
	
	_lib._caller.canSleep = true
	_lib._caller.randomSleep = 24

func _bed_Interact():
	_lib.skip_super()
	
	print("---------------- bed interact ------------")
	
	if _lib._caller.canSleep:

		_lib._caller.Simulation.simulate = false
		_lib._caller.gameData.isSleeping = true
		_lib._caller.gameData.freeze = true


		_lib._caller.UpdateSimulation(_lib._caller.randomSleep * 100.0)
		_lib._caller.PlayTransition()
		_lib._caller.PlaySleep()

		_lib._caller.gameData.energy -= 20.0
		_lib._caller.gameData.hydration -= 20.0
		_lib._caller.gameData.mental += 20.0


		Loader.Message("You slept " + str(int(_lib._caller.randomSleep)) + " hours", Color.GREEN)


		_lib._caller.Simulation.simulate = true
		_lib._caller.gameData.isSleeping = false
		_lib._caller.gameData.freeze = false
		_lib._caller.canSleep = false


func _interface_Sleep(sleepItem):
	_lib.skip_super()
	
	print("---------------- interface Sleep ------------")
	
	var sleepTime = 24


	Simulation.simulate = false
	_lib._caller.gameData.isSleeping = true
	_lib._caller.gameData.freeze = true


	_lib._caller.UpdateSimulation(sleepTime * 100)
	_lib._caller.PlayTransition()
	_lib._caller.PlaySleep()
	
	if _lib._caller.gameData.isDead: return


	_lib._caller.gameData.energy -= 20.0
	_lib._caller.gameData.hydration -= 20.0
	_lib._caller.gameData.mental += 20.0


	if sleepItem.temperature > 0:
		_lib._caller.gameData.temperature += sleepItem.temperature

	elif !_lib._caller.gameData.shelter && Simulation.season == 2:
		_lib._caller.gameData.temperature -= sleepItem.temperature


	Loader.Message("You slept " + str(sleepTime) + " hours", Color.GREEN)


	Simulation.simulate = true
	_lib._caller.gameData.isSleeping = false
	_lib._caller.gameData.freeze = false
