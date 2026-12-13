// Inherit the parent event
event_inherited();

if (place_meeting(x, y, oMouse) && keyboard_check(ord("I"))) {
	draw_sprite(sTwinsInfo, 0, oMouse.x - sprite_get_width(sTwinsInfo), oMouse.y);
}