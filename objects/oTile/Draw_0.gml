draw_self()

if (place_meeting(x,y,oMouse)){
	draw_sprite(sTile_Outline,1,x,y);	
}
//else if (place_meeting(x+256,y,oMouse) || place_meeting(x-256,y,oMouse) || place_meeting(x,y+256,oMouse) || place_meeting(x,y-256,oMouse)){
//	draw_sprite(sTile_Outline,1,x,y);
//}
//else if (place_meeting(x+256,y,oParent_Character) || place_meeting(x-256,y,oParent_Character) || place_meeting(x,y+256,oParent_Character) || place_meeting(x,y-256,oParent_Character)){
//	draw_sprite(sTile_Outline,1,x,y);
//}