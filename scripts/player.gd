
extends CharacterBody2D

@export var speed: float = 220.0
@export var jump_velocity: float = -380.0

var gravity: float = 980.0
var joystick: Control
var jump_requested := false

func _ready():
    call_deferred("connect_mobile_controls")

func connect_mobile_controls():
    joystick = get_tree().get_first_node_in_group("virtual_joystick")

    var controls = get_tree().get_first_node_in_group("combat_controls")

    if controls:
        controls.jump_pressed.connect(request_jump)

func request_jump():
    jump_requested = true

func _physics_process(delta):
    if not is_on_floor():
        velocity.y += gravity * delta

    var direction = Input.get_axis("ui_left", "ui_right")

    if joystick != null:
        var stick = joystick.get_direction()

        if abs(stick.x) > 0.15:
            direction = stick.x

    velocity.x = direction * speed

    if jump_requested and is_on_floor():
        velocity.y = jump_velocity

    jump_requested = false

    move_and_slide()
