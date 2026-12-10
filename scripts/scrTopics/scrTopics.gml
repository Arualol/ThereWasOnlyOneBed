global.topics = {};

global.topics[$ "Example"] = [
	SPEAKER("Nicole", sP_EHappy,PORTRAIT_SIDE.LEFT),
	TEXT("This is the dialogue system. (slightly modified version of Mimpy's system)."),
	TEXT("Arua made this file to have a dialogue system template for tavern rats and future projects."),
	
	SPEAKER("Tamie", sP_TDizzy,PORTRAIT_SIDE.RIGHT),
	TEXT("He followed a tutorial and made it into a copyable file??? Dude, that guy is pretty lazy isn't he?"),
	
	SPEAKER("Nicole", sP_EWorry,PORTRAIT_SIDE.LEFT),
	TEXT("Maybe..."), 
	
	SPEAKER("Nicole", sP_EHappy,PORTRAIT_SIDE.LEFT),
	TEXT("Anyway, this system can have branching dialogue, portraits (with animation while typing), and speaker names."), 
	
	SPEAKER("Nicole", sP_EHappy,PORTRAIT_SIDE.LEFT),
	TEXT("There is also a the script macro GOTO which lets the devs just start a different topic (useful to merge dialogue back together for example)."), 
	
	SPEAKER("Nicole", sP_EHappy,PORTRAIT_SIDE.LEFT),
	TEXT("Portraits, speakers, and options/branching dialogue are optional. (They just need to follow the format in scrTopics used for this conversation!)"),
	
	SPEAKER("Tamie", sP_THappy,PORTRAIT_SIDE.RIGHT),
	CHOICE("Do you think the devs even understand whats going on?",
		OPTION("Yes", "Chose Yes"),
		OPTION("No", "Chose No"))
];

global.topics[$ "Chose Yes"] = [
	SPEAKER("Nicole", sP_EHappy,PORTRAIT_SIDE.LEFT),
	TEXT("Of course they do."),
	
	SPEAKER("Tamie", sP_TJoy,PORTRAIT_SIDE.RIGHT),
	TEXT("Yeah!!!"),
	
	GOTO("End")
	
		
];

global.topics[$ "Chose No"] = [
	SPEAKER("Nicole", sP_EWorry,PORTRAIT_SIDE.LEFT),
	TEXT("I don't think so..."),
	
	SPEAKER("Tamie", sP_TDizzy,PORTRAIT_SIDE.RIGHT),
	TEXT("Dude..."),
	
	GOTO("End")
];

global.topics[$ "End"] = [

	SPEAKER("",noone,noone),
	TEXT("[They both turn to you, the developer (hi).]"),

	SPEAKER("Nicole", sP_EHappy,PORTRAIT_SIDE.LEFT),
	TEXT("Well, I hope your project goes well."),

	SPEAKER("Tamie", sP_TJoy,PORTRAIT_SIDE.RIGHT),
	TEXT("Yeah! Best of luck!!!"),
	
	GOTOROOM(rLevelSelect),
	
];