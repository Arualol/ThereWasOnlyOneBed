CharNum = instance_number(oParent_Character);

//Loop through all characters. If all placed, Set Finish to true.
for(var i = 0; i < CharNum; ++i){
	character = instance_find(oParent_Character,i);
	if (character.Placed){
		if (i != CharNum - 1){
			continue;
		}
	}
	else
	{
		break;
	}
	room_goto(nextroom);
	audio_stop_all();
	audio_play_sound(sdTitle, 1, true);
}

//TODO: Make a level end screen when Finish = true
//Level complete
//Continue
//Type of thing.

//if (Finish = true && !instance_exists(oContinueButton)){
//	instance_create_layer(x,y,"Mouse",oContinueButton);
//}