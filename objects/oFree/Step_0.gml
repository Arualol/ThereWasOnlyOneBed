if (place_meeting(x,y,oParent_Character)){
	instance_destroy();
}

if (!place_meeting(x+1,y,oRazor) && !place_meeting(x-1,y,oRazor) && !place_meeting(x,y+1,oRazor) && !place_meeting(x,y-1,oRazor)){
	instance_destroy();
}