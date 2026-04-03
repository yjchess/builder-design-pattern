class_name Unit_Portrait_Builder extends Node2D

enum races {
	HUMAN,
	UNDEAD,
}

var race :races = races.HUMAN
var unit_portrait = load("res://unit_portrait.tscn").instantiate()

func _init():
	pass

func build_at(obj:Object):
	obj.add_child(unit_portrait)
	return self

func add_background(bg_color:Color):
	var bg = unit_portrait.background.get_theme_stylebox("panel")
	bg.set("bg_color", bg_color)
	return self

func add_race(new_race:races):
	self.race = new_race
	unit_portrait.race.text = races.keys()[new_race]
	return self

func add_hat(new_hat:String):
	unit_portrait.hat.text = new_hat
	return self

func reset():
	unit_portrait = load("res://unit_portrait.tscn").instantiate()
	return self
