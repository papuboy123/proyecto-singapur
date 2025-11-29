extends Node2D

var a = Button.new()
var b = Label.new()
func _ready() -> void: 
	b.text ="pulsa el boton para jugar
	
	"
	add_child(b)
	a.text = "jugar"
	add_child(a)
