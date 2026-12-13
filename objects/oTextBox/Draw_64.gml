

var draw_text_x = x;
var draw_text_y = y;
var draw_text_width = text_width;

var finished = text_progress == text_length; //Is text finished (for animation and choices)

//Portrait
if (sprite_exists(portrait_sprite)){
	//Shrink the text width by the width the portrait will take up
	draw_text_width -= 0;//portrait_width + portrait_x + padding;
	
	var draw_portrait_x = x;// + portrait_x;
	var draw_portrait_y = y;// + portrait_y;
	var draw_portrait_xscale = 1;
	
	//What side is the portrait on?
	if (portrait_side == PORTRAIT_SIDE.LEFT){
		//Shift the text over when portrait is on the left.
		//draw_text_x += portrait_width + portrait_x + padding;
	}
	else {
		//Shift the portrait itself to the right.
		draw_portrait_x = x + width - portrait_width - portrait_x;
		draw_portrait_xscale = -1; //Faces the left now.
	}
	
	
	//Draw sprite background (unused here but I'm gonna keep it just in case we ever need it)
	//draw_sprite(backgroundsprite,0,draw_portrait_x,draw_portrait_y);
	
	//Animate the portrait when typing.
	var submig = 0;
	if (!finished){
		submig = (text_progress/text_speed) * (sprite_get_speed(portrait_sprite)/game_get_speed(gamespeed_fps));	
	}
	
	draw_sprite_ext(portrait_sprite,submig,draw_portrait_x + portrait_width/2, draw_portrait_y + portrait_height/2, draw_portrait_xscale, 1,0,c_white,1);
}

//Draw the box.
draw_sprite_stretched(sprite_index,0,x,y,width,height);

//Speaker
if (speaker_name != ""){
	//Expand the nameplate if the name is too long.
	var name_w = max(string_width(speaker_name),speaker_width);
	
	if(portrait_side == PORTRAIT_SIDE.LEFT){ //Speaker box is drawn on the same side as the portrait.
		draw_sprite_stretched(sNameBox,0,x+speaker_x, y+speaker_y - speaker_height/2, name_w, speaker_height);
		draw_set_halign(fa_center);
		draw_set_valign(fa_center);
		draw_set_font(fCandara);
		draw_set_colour(speaker_color);
		draw_text(x + speaker_x + name_w / 2, y+speaker_y, speaker_name);
	}
	if(portrait_side == PORTRAIT_SIDE.RIGHT){
		draw_sprite_stretched(sNameBox, 0, x + width - padding - name_w, y+speaker_y - speaker_height/2, name_w, speaker_height);
		draw_set_halign(fa_center);
		draw_set_valign(fa_center);
		draw_set_font(fCandara);
		draw_set_colour(speaker_color);
		draw_text(x + width - padding - name_w + name_w / 2, y+speaker_y, speaker_name);
	}
}

//Text
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(text_font);
draw_set_colour(text_colour);
scrType(draw_text_x+text_x, draw_text_y+text_y,text,text_progress,draw_text_width);


//Options
if (finished && option_count > 0){
	//If portrait is on the right, options will draw on the left;
	if(portrait_side == PORTRAIT_SIDE.RIGHT){
		draw_set_valign(fa_middle);
		draw_set_colour(option_text_color);
		for(var i = 0; i < option_count; ++i){
			var opt_x = x + option_x;
			var opt_y = y + option_y - (option_count - i - 1)*option_spacing;
		
			//Selected option is indented with an arrow.
			if (i == current_option){
				opt_x += option_selection_indent;
				draw_sprite(sArrow, 0, opt_x - 25, opt_y);
			}
		
			draw_sprite_stretched(sOptionBox, 0, opt_x, opt_y - option_height/2, option_width, option_height);
			draw_text(opt_x + option_text_x, opt_y, options[i].text);
		}
	}
	//If portrait is on the right, options will draw on the left;
		if(portrait_side == PORTRAIT_SIDE.LEFT){
		draw_set_valign(fa_middle);
		draw_set_colour(option_text_color);
		for(var i = 0; i < option_count; ++i){
			var opt_x = x + option_x + width - option_width - padding;
			var opt_y = y + option_y - (option_count - i - 1)*option_spacing;
		
			//Selected option is indented with an arrow.
			if (i == current_option){
				opt_x += option_selection_indent;
				draw_sprite(sArrow, 0, opt_x - 25, opt_y);
			}
		
			draw_sprite_stretched(sOptionBox, 0, opt_x, opt_y - option_height/2, option_width, option_height);
			draw_text(opt_x + option_text_x, opt_y, options[i].text);
		}
	}
}