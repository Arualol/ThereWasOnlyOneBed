 chars = [oWren, oEverdeen, oFeye, oBurry, oGnomes, oJeremiah, oJingles, oJohn, oRazor, oTHEWizard, oTwins1, oTwins2];
for (var i = 0; i < 12; i++) {
	instance_create_layer(4352, 512 + (1024*i), "Characters", chars[i]);
	show_debug_message("HELLO")
}