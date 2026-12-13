// Inherit the parent event
event_inherited();
if (place_meeting(x, y, oMouse) && keyboard_check(ord("I"))) {
	draw_sprite(Sprite43, 0, oMouse.x - sprite_get_width(Sprite43), oMouse.y);
}
