//TODO make input sounds and typing sounds.
//also (probably more important) make options work for both left and right!
//Make the input keys accept multiple inputs.

//Input
confirm_key = vk_space //|| vk_enter; //press to go to next page.
up_key = vk_up //|| ord("W");
down_key = vk_down //|| ord("S");
max_input_delay = 5;
input_delay = max_input_delay;

//Position
margin = 20; //How much space the textbox gets from the edges of the screen.
padding = 25; //How much space things inside the textbox gets.
width = display_get_gui_width() - margin*2; //Width of textbox.
height = sprite_height; //Height of the textbox.

x = (display_get_gui_width()-width)/2;
y = display_get_gui_height() - height - margin;

//Text
text_font = fCandara;
text_colour = c_white;
text_speed = 0.6;
text_x = padding;
text_y = padding;
text_width = width - padding*2;

//Portrait
portrait_x = padding;
portrait_y = padding - 5; //the 5 fixes the position for some reason.

//Speaker
speaker_x = padding;
speaker_y = -48;
speaker_font = fCandara;
speaker_color = #464633;

//Options
option_x = padding;
option_y = padding * -3;
option_spacing = 100;
option_selection_indent = 25;
option_height = 70;
option_width = 400;
option_text_x = 10;
option_text_color = c_white;

//Private properties (Not to be customised)
actions = []; //Contents (text, options, sprites etc...)
current_action = -1; //What page we're on (start with nothing)

text = ""; //What is currently being shown
text_progress = 0; //Progress on text typing (typewriter effect)
text_length = 0; //Length of the text to be typed.


portrait_sprite = -1;
portrait_width = 0;// sprite_get_width(sP_EHappy);
portrait_height = 0; //sprite_get_height(sP_EHappy);
portrait_side = PORTRAIT_SIDE.LEFT;

enum PORTRAIT_SIDE {
	LEFT,
	RIGHT
}

speaker_name = "";
speaker_width = sprite_get_width(sNameBox);
speaker_height = sprite_get_height(sNameBox);

//For options
options = [];
current_option = 0;
option_count = 0;

//Methods (functions created in object)

setTopic = function(topic){
	actions = global.topics[$ topic];
	current_action = -1;
	
	next();
}

//Move to the next action or close textbox if out of actions.
next = function(){
	current_action++;
	if (current_action >= array_length(actions)){
		instance_destroy();	
	}
	else{
		actions[current_action].act(id);	
	}
}

//Set the text to what needs to be typed out.
setText = function(newText){
		text = newText;
		text_length = string_length(newText);
		text_progress = 0;
}