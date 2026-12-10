#macro TEXT new scrTextAction
#macro SPEAKER new scrSpeakerAction
#macro CHOICE new scrChoiceAction
#macro OPTION new scrOptionAction
#macro GOTO new scrGotoAction
#macro GOTOROOM new scrGotoRoom

function scrDialogueAction() constructor{
	act = function() {};	
}

//Define new text to type out
function scrTextAction(_text) : scrDialogueAction() constructor{
	text = _text;
	
	act = function(textbox) {
		textbox.setText(text);	
	}
}

// Set the speaker, optionally its portrait and side the portrait is on.
function scrSpeakerAction(_name, _sprite = undefined, _side = undefined): scrDialogueAction() constructor{
	name = _name;
	sprite = _sprite;
	side = _side;
	
	act = function(textbox){
		textbox.speaker_name = name;
		
		if (!is_undefined(sprite))
			textbox.portrait_sprite = sprite;
		if (!is_undefined(side))
			textbox.portrait_side = side;
			
		textbox.next();
	}
}

//Define a branch in the dialogue
function scrChoiceAction(_text) : scrDialogueAction() constructor {
	text = _text;
	
	//Fill this array with all the arguments after the first one
	options = [];
	for(var i = 1; i < argument_count; ++i)
		array_push(options, argument[i]);
	
	act = function(textbox){
		textbox.setText(text);
		textbox.options = options;
		textbox.option_count = array_length(options);
		textbox.current_option = 0;
	}
}

//Place options within the scrChoiceAction
function scrOptionAction(_text, _topic): scrDialogueAction() constructor {
	text = _text;
	topic = _topic;
	
	act = function(textbox) {
		textbox.setTopic(topic);
	}
}

//Automatically go to a specified topic
function scrGotoAction(_topic): scrDialogueAction() constructor {
	topic = _topic;
	
	act = function(textbox) {
		textbox.setTopic(topic);	
	}
}

//Go to a specified room
function scrGotoRoom(_room): scrDialogueAction() constructor {
	targetroom = _room;
	
	act = function(textbox) {
		room_goto(targetroom);
	}
}