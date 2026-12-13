if (place_meeting(x,y,oMouse)){
	room_goto(TargetRoom);	
	audio_stop_all();
	audio_play_sound(sdGameplay, 1, true);
}