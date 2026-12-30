class_name PlayerCharacter
extends Node2D
## A player's character on a map of the server.

const DATA: PlayerData = preload("res://shared/data/player/player.tres")

var online: OnlineCharacter
var walker: Walker
var sight: Sight = Sight.new()


## [param start] is in metres.
func setup(new_online: OnlineCharacter, start: Vector2) -> void:
	online = new_online
	walker = Walker.new(start, DATA.walking_speed)
	position = WorldScale.to_pixels(start)


func walk(seconds: float) -> void:
	walker.advance(seconds)
	position = WorldScale.to_pixels(walker.position)
