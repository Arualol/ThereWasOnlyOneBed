if (place_meeting(x,y,oTile) || !place_meeting(x,y,oRazor)){
	instance_destroy();
}

if (place_meeting(x,y,oMouse) && mouse_check_button(mb_left)){
	instance_destroy();	
}
