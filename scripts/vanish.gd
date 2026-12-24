extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if Global.traps_on and body.name == "player":
		await get_tree().create_timer(0.5).timeout
		get_parent().hide()
		$"../CollisionShape2D".disabled = true
		await get_tree().create_timer(2.0).timeout
		get_parent().show()
		$"../CollisionShape2D".disabled = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
