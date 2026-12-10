extends Node


var curItemName: String = ""
var playerRef:Player
var rooms:Array[Rect2i]= []
var generatorRooms:Array[Rect2i]= [ Rect2i(Vector2i(0,0), Vector2i(0,0)) , Rect2i(Vector2i(0,0), Vector2i(0,0)) , Rect2i(Vector2i(0,0), Vector2i(0,0))]
