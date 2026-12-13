// Inherit the parent event
event_inherited();

if (place_meeting(x, y, oMouse) && keyboard_check(ord("I"))) {
	draw_sprite(sTHEWizardInfo, 0, oMouse.x - sprite_get_width(sTHEWizardInfo), oMouse.y);
}