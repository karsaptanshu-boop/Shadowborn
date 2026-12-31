add_to_group("virtual_joystick")
extends Control

var direction := Vector2.ZERO
var is_pressed := false

var joystick_radius := 65.0
var knob_radius := 27.0

var base: ColorRect
var knob: ColorRect

func _ready():
    custom_minimum_size = Vector2(150, 150)
    base = ColorRect.new()
    base.size = Vector2(130, 130)
    base.position = Vector2(10, 10)
    base.color = Color(0.25, 0.25, 0.3, 0.65)
    add_child(base)

    knob = ColorRect.new()
    knob.size = Vector2(54, 54)
    knob.position = Vector2(48, 48)
    knob.color = Color(0.75, 0.75, 0.8, 0.9)
    add_child(knob)

func _gui_input(event):
    if event is InputEventScreenTouch:
        is_pressed = event.pressed
        if not is_pressed:
            direction = Vector2.ZERO
            knob.position = Vector2(48, 48)

    elif event is InputEventScreenDrag and is_pressed:
        var center = Vector2(75, 75)
        var offset = event.position - center

        if offset.length() > joystick_radius:
            offset = offset.normalized() * joystick_radius

        direction = offset / joystick_radius
        knob.position = center + offset - Vector2(27, 27)

func get_direction() -> Vector2:
    return direction
