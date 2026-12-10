if (!place_meeting(x,y,oParent_Character) && !place_meeting(x,y,oFree)){
	instance_create_layer(x,y,"Mouse",oFree);	
}