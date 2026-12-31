
extends CharacterBody2D

@export var speed: float = 220.0
@export var jump_velocity: float = -380.0

var gravity: float = 980.0
var joystick: Control

func _ready():
    joystick = get_tree().get_first_node_in_group("virtual_joystick")

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y += gravity * delta

    var direction = Input.get_axis("ui_left", "ui_right")

    if joystick != null:
        var joystick_direction = joystick.get_direction()
        if abs(joystick_direction.x) > 0.15:
            direction = joystick_direction.x

    velocity.x = direction * speed

    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = jump_velocity

    move_and_slide()
