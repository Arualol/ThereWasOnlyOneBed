//Loop through all characters. If all placed, Set Finish to true.
for(var i = 0; i < CharNum; ++i){
	character = instance_find(oParent_Character,i);
	if (character.Placed){
		show_debug_message("PlacedFound");
		if (i != CharNum - 1){
			continue;
		}
	}
	else
	{
		show_debug_message("NotPlacedFound");
		break;
	}
	Finish = true;
	room_goto(rLevelSelect);
}

//TODO: Make a level end screen when Finish = true
//Level complete
//Continue
//Type of thing.