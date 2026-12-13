chars = [oWren, oEverdeen, oFeye, oBurry, oGnomes, oJeremiah, oJingles, oJohn, oRazor, oTHEWizard, oTwins1, oTwins2];

switch (room) {
	case rNight01:
		chars = [oJingles, oBurry, oJohn]
		break;
	case rNight02:
		chars = [oJingles, oBurry, oJohn]
		break;
	case rNight03:
		chars = [oJingles, oBurry, oJohn]
		break;
	case rNight04:
		chars = [oJingles, oBurry, oJohn, oFeye]
		break;
	case rNight05:
		chars = [oJingles, oBurry, oJohn, oFeye]
		break;
	case rNight06:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren]
		break;
	case rNight07:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren]
		break;
	case rNight08:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren]
		break;
	case rNight09:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah]
		break;
	case rNight10:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah]
		break;
	case rNight11:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	case rNight12:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	case rNight13:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	case rNight14:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins2]
		break;
	case rNight15:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins2]
		break;
	case rNight16:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins2]
		break;
	case rNight17:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	case rNight18:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	case rNight19:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	case rNight20:
		chars = [oJingles, oBurry, oJohn, oFeye, oWren, oRazor, oEverdeen, oJeremiah, oGnomes, oTHEWizard, oTwins1]
		break;
	default:
		show_debug_message("What did you do")
		break;
}

if (room == rNight01) or (room == rNight02) or (room == rNight03) or (room == rNight04) or (room == rNight05) or (room == rNight06) or (room == rNight07) or (room == rNight08) or (room == rNight09) or (room == rNight10){
	xCoords = 4352;
}
else xCoords = 5632;

for (var i = 0; i < array_length(chars); i++) {
	instance_create_layer(xCoords, 512 + (1024*i), "Characters", chars[i]);
}