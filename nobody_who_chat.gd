extends NobodyWhoChat

func _ready():
	# configure the node (feel free to do this in the UI)
	self.system_prompt = "TU Dublin 4th year computer science student. Dont show your thinking. Keep your answers brief"
	self.model_node = $"../NobodyWhoModel"

	# connect signals to signal handlers
	self.response_updated.connect(_on_response_updated)
	self.response_finished.connect(_on_response_finished)

	# Start the worker, this is not required, but recommended to do in
	# the beginning of the program to make sure it is ready
	# when the user prompts the chat the first time. This will be called
	# under the hood when you use `ask()` as well.
	self.start_worker()
	voices = DisplayServer.tts_get_voices()
	for voice in voices:
		$"../tts_voices".add_item(voice["id"])
	print(voices)
	
var voices = []

func _on_response_updated(token):
	$"../bot".text += token + " "
	# this will print every time a new token is generated
	print(token)

func _on_response_finished(response):
	# this will print when the entire response is finished
	var option = $"../tts_voices" 
	var voice = option.get_item_text(option.selected)
	
	
	DisplayServer.tts_speak(response, voice)

	print(response)


func _on_button_pressed() -> void:
	self.ask($"../user".text)
	var option = $"../tts_voices" 
	var voice = option.get_item_text(option.selected)
	
	
	DisplayServer.tts_speak($"../user".text, voice)

	$"../user".text = ""
	pass # Replace with function body.
