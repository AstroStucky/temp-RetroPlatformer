extends Node

@export var maximum_process_calls: int = 5
@export var maximum_physics_process_calls : int = 5

var _process_calls: int = 0
var _physics_process_calls: int = 0


func _init() -> void:

  print("I have been created. This is like my constructor. I have no name yet.")


func _enter_tree() -> void:
  
  print(name, "- I have entered the SceneTree.")


func _ready() -> void:

  print(name, "- I have been readied.")

  ## Things you might do here:
  # 1. Connect signals that persist through the entire lifetime of the Node.
  # 2. Grab references to nodes (preferably lower in the hierarchy). You can also use @onready.
  # 3. Initialize internal state.


func _process(delta: float) -> void:

  print(name, "- Here I am in the idle frame. I have been here %d times before. The time since my last visit here is %0.3f seconds." % [_process_calls, delta])

  _process_calls += 1
  if _process_calls == maximum_process_calls:
    set_process(false)

  ## Things you might do here:
  # 1. Monitor if something has happened that you need to react to immediately. Check in
  #    documentation that this cannot be done with signals. For instance instead of calculating
  #    distance to an object, use an Area2D/Area3D.
  # 2. Enemy/NPC AI.


func _physics_process(delta: float) -> void:

  print(name, "- Here I am in the physics tick. I have been here %d times before. The time since my last visit here is %0.3f seconds." % [_physics_process_calls, delta])

  _physics_process_calls += 1
  if _physics_process_calls == maximum_physics_process_calls:
    set_physics_process(false)

  ## Things you might do here:
  # 1. Apply the results of player input.
  # 2. Enemy/NPC AI.


func _input(input: InputEvent) -> void:

  print(name, "- Receive the input %s." % input)

  if input.is_pressed() and input.is_action("quit"):

    print(name, "- Quit input received, unloading the current scene.")

    get_tree().unload_current_scene()


func _exit_tree() -> void:

  print(name, "- I am leaving the SceneTree.")


func _notification(what: int) -> void:

  if what == NOTIFICATION_PREDELETE:

    print(name, "- I am being deleted. This is like my destructor.")

    # Member function calls result in an error here, but member variables can be referenced.

  ## Huge number of things you could do in here. Check the NOTIFICATION_ constants under the node
  ## you are extending and its parent's to understand what's possible.



## Brief Versions for the Slides

# func _init() -> void:
#   print("I have been created. This is like my constructor.")

# func _enter_tree() -> void:
#   print("I have entered the SceneTree.")

# func _ready() -> void:
#   print("I have been readied.")

# func _process(delta: float) -> void:
#   print("Here I am in the idle frame.")

# func _physics_process(delta: float) -> void:
#   print("Here I am in the physics tick.")

# func _input(input: InputEvent) -> void:
#   print("Received an input.")

# func _exit_tree() -> void:
#   print("I am leaving the SceneTree.")

# func _notification(what: int) -> void:
#   print("Lots of things may happen here.")
