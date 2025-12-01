extends Control

var game_scene = preload("res://game.tscn")

func _input(event: InputEvent) -> void:
    if Input.is_action_just_pressed("enter"):
        $SubViewportContainer/SubViewport.add_child(game_scene.instantiate())
        $Menu.visible = false
