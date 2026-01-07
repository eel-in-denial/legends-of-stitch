extends Node
class_name StateMachine

@export var init_state: State = null

@onready var curr_state: State = (func get_init_state() -> State:
	return init_state if init_state != null else get_child(0)
).call()
var prev_state: State

var state_dict = {}

@onready var character: CharacterBody2D = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for state: State in get_children():
		state_dict[state.name] = state
		state.state_machine = self
	
	await owner.ready
	curr_state._enter()

func _change_state(target_state_path: String, data: Dictionary = {}) -> void:
	if not state_dict.has(target_state_path):
		printerr(owner.name + ": Trying to transition to state " + target_state_path + " but it does not exist.")
		return

	prev_state = curr_state
	curr_state._exit()
	curr_state = state_dict[target_state_path]
	curr_state._enter(data)

func _process(delta: float) -> void:
	curr_state._update(delta)

func _physics_process(delta: float) -> void:
	curr_state._physics_update(delta)

func _unhandled_input(event: InputEvent) -> void:
	curr_state._handle_input(event)
