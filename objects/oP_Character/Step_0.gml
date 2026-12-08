

if (mouse_check_button(mb_left) && place_meeting(x,y,oMouse)){
	isClicked = true;
}

if(mouse_check_button_released(mb_left)){
	isClicked = false;
}

if(isClicked){
	x = mouse_x;
	y = mouse_y;
}

if(isClicked && mouse_check_button_pressed(mb_right)){
	image_angle += 90;	
}

//if(place_meeting(x,y,oTile)){
	x = round(x/TileSize)*TileSize+(TileSize/2);
	y = round(y/TileSize)*TileSize;
//}