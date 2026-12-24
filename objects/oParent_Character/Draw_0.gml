draw_sprite_ext(sprite_index,1,x,y,HoverScale,HoverScale,image_angle,c_white,image_alpha);

if (!isClicked){
	HoverScale = 1;
}

if (isClicked){
	if (Status == "Expand"){
		HoverScale += 0.002;
	}
	else{
		HoverScale -= 0.002;	
	}
}

if (Status == "Expand"){
	if (HoverScale >= 1.05){
		Status = "Shrink";	
	}
}
if (Status == "Shrink"){
	if (HoverScale <= 0.95){
		Status = "Expand";	
	}
}