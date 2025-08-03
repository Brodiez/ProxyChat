extends Node

var STEAM_APP_ID:int = 480
var STEAM_USERNAME:String = ""
var STEAM_ID:int = 0

var is_lobby_host:bool = false
var lobby_id:int
var lobby_members:Array

func _ready() -> void:
	OS.set_environment("SteamAppID", str(STEAM_APP_ID))
	OS.set_environment("SteamGameID", str(STEAM_APP_ID))
	Steam.steamInit()
	
	STEAM_ID = Steam.getSteamID()
	
	STEAM_USERNAME = Steam.getPersonaName()
	
func _process(delta: float) -> void:
	Steam.run_callbacks()
