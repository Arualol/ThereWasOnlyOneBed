//If not placed.
if (!Placed){
	image_alpha = 0.5;
	var amt = oSlider.percentage / 100;
	y = lerp(maxHeight, minHeight, amt);
}

if (Placed){
	image_alpha = 1;
}

//Check if clicked
if (mouse_check_button_pressed(mb_left) && place_meeting(x,y,oMouse)){
	isClicked = true;
	Placed = false;
}

//Check if released.
if(mouse_check_button_released(mb_left)){
	isClicked = false;
	x = round(x/TileSize)*TileSize;
	y = round(y/TileSize)*TileSize;
	
	if(Placed = false){
		x = startingX;
		y = startingY;	
		image_angle = 0;
	}
}

//Follow mouse if clicked.
if(isClicked){
	x = mouse_x;
	y = mouse_y;
	//Move in increments of tile size.
	x = round(x/TileSize)*TileSize;
	y = round(y/TileSize)*TileSize;
}

//Rotation.
if(isClicked && mouse_wheel_up()){
	image_angle += 90;	
}
else if(isClicked && mouse_wheel_down()){
	image_angle -= 90;	
}

//Tile Snapping
x = round(x/TileSize)*TileSize;
y = round(y/TileSize)*TileSize;


///Placement
//Can place
if (place_meeting(x,y,oTile) && !place_meeting(x,y,oBlocker) && !place_meeting(x,y,oParent_Character)
	&& !place_meeting(x+1,y,oFeye) && !place_meeting(x-1,y,oFeye) && !place_meeting(x,y+1,oFeye) && !place_meeting(x,y-1,oFeye)
	&& !place_meeting(x+1,y,oEverdeen) && !place_meeting(x-1,y,oEverdeen) && !place_meeting(x,y+1,oEverdeen) && !place_meeting(x,y-1,oEverdeen)
	&& (instance_number(oFree) > 0)
	){
	CanPlace = true;
}
else {
	CanPlace = false;	
}

//Place
if (mouse_check_button_pressed(mb_right) && isClicked && CanPlace){
	Placed = true;
	isClicked = false;
}