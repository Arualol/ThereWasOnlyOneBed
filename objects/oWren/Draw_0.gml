// Inherit the parent event
event_inherited();

if (place_meeting(x, y, oMouse) && keyboard_check(ord("I"))) {
	draw_sprite(sWrenInfo, 0, oMouse.x - sprite_get_width(sWrenInfo), oMouse.y);
}