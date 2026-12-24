extends Area2D

signal player_died
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	body_entered.connect(_on_body_entered)
	 # Replace with function body.

func _on_body_entered(body):
	if Global.traps_on and body.name == 'player':
		show()
		player_died.emit()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
