//ShowHitbox
if (isClicked){
	if (CanPlace){
	draw_sprite_ext(sTHEWizardHitbox,1,x,y,1,1,image_angle,c_lime,0.5);
	}
	else{
	draw_sprite_ext(sTHEWizardHitbox,1,x,y,1,1,image_angle,c_red,0.5);
	}
}

// Inherit the parent event
event_inherited();

if (place_meeting(x, y, oMouse) && keyboard_check(ord("I"))) {
	draw_sprite(sTHEWizardInfo, 0, oMouse.x - sprite_get_width(sTHEWizardInfo), oMouse.y);
}