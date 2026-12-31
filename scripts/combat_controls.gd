
extends CanvasLayer

signal jump_pressed
signal attack_pressed
signal dash_pressed
signal block_changed(is_blocking: bool)

func _ready():
    add_to_group("combat_controls")
    create_action_button("JUMP", Vector2(-190, -160), jump_pressed.emit)
    create_action_button("ATTACK", Vector2(-90, -160), attack_pressed.emit)
    create_action_button("DASH", Vector2(-90, -65), dash_pressed.emit)

func create_action_button(label_text: String, button_position: Vector2, callback: Callable):
    var button = Button.new()
    button.text = label_text
    button.custom_minimum_size = Vector2(85, 70)
    button.position = button_position
    button.anchor_left = 1.0
    button.anchor_right = 1.0
    button.anchor_top = 1.0
    button.anchor_bottom = 1.0
    button.offset_left = button_position.x
    button.offset_right = button_position.x + 85
    button.offset_top = button_position.y
    button.offset_bottom = button_position.y + 70
    add_child(button)
    button.pressed.connect(callback)
