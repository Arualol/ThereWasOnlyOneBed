chars = [oBaritone, oEverdeen, oFeye, oGideon, oGnomes, oJeremiah, oJingles, oJohn, oRazor, oTHEWizard, oTwins1, oTwins2];
for (var i = 0; i < 11; i++) {
	instance_create_layer(4190, 400 + (480*i), "Characters", chars[i]);
	show_debug_message("HELLO")
}