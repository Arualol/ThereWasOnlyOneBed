if (!place_meeting(x,y,oParent_Character) && !place_meeting(x,y,oFree)
	&& (place_meeting(x+1,y,oRazor) || place_meeting(x-1,y,oRazor) || place_meeting(x,y+1,oRazor) || place_meeting(x,y-1,oRazor))
	){
	instance_create_layer(x,y,"Mouse",oFree);	
}