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

///THIS IS WHERE THIS GAME'S DIALOGUE STARTS.
//Prologue.
global.topics[$ "Intro"] = [

	SPEAKER("",noone,noone),
	TEXT("A dark king had ruled the land for a long long time..."),

	SPEAKER("",noone,noone),
	TEXT("Terrorizing all across the kingdom of Somnolence."),
	
	SPEAKER("",noone,noone),
	TEXT("Until a trio of friends began a journey to end the king's reign."),
	
	SPEAKER("",noone,noone),
	TEXT("As the sun sets, the trio find themselves in a predicament..."),
	
	GOTOROOM(rDay1Start),
	
];

//Day 1 start.
global.topics[$ "Day1Start"] = [
	SPEAKER("john",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Enough, talents for just... one bed.."),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.RIGHT),
	TEXT("I'm sure we'll make do."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("you're our largest party member! I vote Burry sleeps on the floor."),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.RIGHT),
	TEXT("Jingles!"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("no, no... Jingles, We'll make it work."),
	
	GOTOROOM(rNight01),
];

//Day 1 end.
global.topics[$ "Day1End"] = [
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Well?"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.RIGHT),
	TEXT("Okay, it was alot better than i expected, slept oh so dreamfully."),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Heh, yeah, you took the bed as your personal playground. At one point you grabbed my arm.."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.RIGHT),
	TEXT("Habits! I promise, promise i'll try to probably not do it again... sorry."),
	
	GOTOROOM(rLevelSelect),
];

//Day 2 end.
global.topics[$ "Day2End"] = [
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Hey Doe, I got a itty bitty question."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("What's the matter?"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Why do you wear all that metal even in your sleep, isn't it... uncomfortable?"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("A warrior must be prepared."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("I guess that's a reasonable answer, I won't pry further..."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("Also, donning and doffing this thing takes an hour."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Ah."),
	
	GOTOROOM(rLevelSelect),
];

//Day 3 end.
global.topics[$ "Day3End"] = [
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("We're moving in circles."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Obviously mr captian-companion obvious. We need a map or else we won't reach the castle any time soon and we're all doo-"),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Guys? Look, she seems to know about the area..."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("let's not bother her? We are in no need to bring more people to this ques-"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Oh. Oh! Hello miss pretty wings! Could you maybe possibly help us get out of this maze of a forest! We're quite lost as you se-"),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.RIGHT),
	TEXT("EEK!!!"),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("AH!"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("*What is with people cutting me off today..* Ahem, could you show us the way out of here, miss fairy?"),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.RIGHT),
	TEXT("Oh, hmn. Mayhaps. What's it to you..."),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Well, we're in need of a guide, with a better view. Do you suppose you could guide us on our journey to free somnolence?"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("(sigh) It seems you fit the bill, ma'am."),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.RIGHT),
	TEXT("Ah. I see. I suppose I could be of some use."),
	
	GOTOROOM(rLevelSelect),
];

//Day 4 end.
global.topics[$ "Day4End"] = [
	SPEAKER("Doe",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("Thank you."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Hmm?"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("You helped loosened my armor last night, much nicer. Thank you."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("No worries, it's what family does, plus, the others helped too..."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("Seems our party is growing."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("I wouldn't mind having a bigger family. Miss pretty wings's nice. She told us a bedtime story not long after you passed out last night."),

	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("I'm just worried about bedspace..."),

	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("If you don't mind me asking... is.. is there maybe a reason we only have one room?"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("Let me put this simply. Unfortunately, we are destitute."),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("Pardon me?"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("We're broke."),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("Ah."),
	
	GOTOROOM(rLevelSelect),
];

//Day 5 end.
global.topics[$ "Day5End"] = [
	SPEAKER("",noone,noone),
	TEXT("(The party hears a pleasant melody.)"),
	
	SPEAKER("",noone,noone),
	TEXT("(they cautiously approach its source.)"),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("That's quite the lovely melody you're playing."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("Why thank you. It's just a little tune I've been working on, I play for the people."),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("I'd bet would sound good on the piano too."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("That's... Not a bad idea actually. I'll keep it in mind, thanks."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Hey! We're on our way to defeat the king. our party could use a marvelous music man! I can't be the only one who wants to jive!"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("A lad of culture I see... What's in it for me?"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("We'll make sure you get to keep playing for your people."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("..."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("You've won me over, Where to?"),
	
	GOTOROOM(rLevelSelect),
];

//Day 6 end.
global.topics[$ "Day6End"] = [
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Morning..."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("Mornin, Barry, was it?"),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Its, Burry.. Happy to have you here by the way."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("Oh, haha.. I am happy to be here, it's a pleasure to have an audience.. Since the king took over my village, less and less listen to my playing, 'least now m'not alone anymore."),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("Good morning everyone."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("Morning."),
	GOTOROOM(rLevelSelect),
];

//Day 7 end.
global.topics[$ "Day7End"] = [
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Wren I have a query... How do you manage to sing in your sleep?"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("I take my craft very seriously."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("You know, ever since Wren joined I think my sleep quality increased tenfold!"),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.RIGHT),
	TEXT("You... were somehow dancing in your sleep?"),
	
	GOTOROOM(rLevelSelect),
];

//Day 8 Start.
global.topics[$ "Day8Start"] = [
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("Hey, do you guys mind if we stopped by a tavern tomorrow? I've been itching to play this song in front of a proper audience?"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("I suppose we are overdue for some downtime."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Mind if I join the performance? I can dance!"),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("May I play the piano?"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.RIGHT),
	TEXT("Sure, why not. The more the merrier right?"),
	
	GOTOROOM(rNight08),
];

//Day 8 end.
global.topics[$ "Day8End"] = [
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("Bravo, what a wonderful performance from young buttercups."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("Thank you ma'am."),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.RIGHT),
	TEXT("A bit loud for my taste."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("Good enough distraction for me to nick a copper piece from that merchant over there."),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.RIGHT),
	TEXT("A single copper piece is pathetic even for you mate."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("Everyone's broke nowadays. Why do you think I stick with the two of you?"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("Ah didn't you hear of the hero party planning on taking down the king!"),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.RIGHT),
	TEXT("Pfft, you lot? Please, you won't last a second in that castle. I'd bet I could take you all on right now."),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("Jeremiah! your behaviour is unacceptable, they are friendly young adventurers, im sure you would get along if we came with them, dear?"),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.RIGHT),
	TEXT("Wh- Are you kidding?"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Put your money where your mouth is, you grumpy brazen blockhead Come with us, show us what you've got!"),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.RIGHT),
	TEXT("Fine."),
	
	GOTOROOM(rLevelSelect),
];

//Day 9 Start.
global.topics[$ "Day9Start"] = [
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("Folks say that any who enter a fairy circle become ravenous beasts, completely feral uncannily growing, hunting people sneaking at night.. going CHOMP!"),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("Oh what a thrilling story, dear!"),
	
	SPEAKER("Burry",noone,noone),
	TEXT("Zzzzzz..."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("I can't believe burry is asleep... that was terrifying. Somebody hold me!"),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.RIGHT),
	TEXT("So dramatic.. That was nothing."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Enough, let's go to bed now.."),
	
	GOTOROOM(rNight09),
];

//Day 9 end.
global.topics[$ "Day9End"] = [
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("Last night was simply detestable."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("Oh please, you wouldn't last a day in the thieve's guild."),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("Which is why I'm not a thief."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.RIGHT),
	TEXT("And it wasn't because of the bedtime story?"),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("What?! No..."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("Sure bud, we believe you."),
	
	SPEAKER("",noone,noone),
	TEXT("(Jeremiah makes a face that could only be described as an angry tomato.)"),
	
	GOTOROOM(rLevelSelect),
];

//Day 10 end.
global.topics[$ "Day10End"] = [
	SPEAKER("THE Wizard",sTalkTheWizard,PORTRAIT_SIDE.RIGHT),
	TEXT("Forgive me... Art thou ye assemblage seeking se ende of ye king's tyranny?"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("What?"),
	
	SPEAKER("Greg, Gregory, Gregorius",sTalkGnomes,PORTRAIT_SIDE.RIGHT),
	TEXT("We were tellt tae look for ye lads.\n Guild sent us.\n Sayd ye'd need help with the king an' aw."),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.LEFT),
	TEXT("I suppose more help wouldn't hurt right?"),
	
	SPEAKER("The Twins",sTalkTwins,PORTRAIT_SIDE.RIGHT),
	TEXT("..."),
	
	SPEAKER("John",sTalkRazor,PORTRAIT_SIDE.LEFT),
	TEXT("And those two, look pretty young..?"),
	
	SPEAKER("Greg, Gregory, Gregorius",sTalkGnomes,PORTRAIT_SIDE.RIGHT),
	TEXT("Ah, Dinnae worry bout thae two.\n They're plenty capable.\n Also technically they're 200."),
	
	GOTOROOM(rLevelSelect),
];

//Day 11 end.
global.topics[$ "Day11End"] = [
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.RIGHT),
	TEXT("Our party's grown quite a bit, hasn't it guys? "),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("A bit!? Understatement of the year amirite? But yes, as wren said the more the merrier it just means new friends!"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("I do believe we are at maximal capacity, now. We can't afford to gain or lose anybody."),
	
	GOTOROOM(rLevelSelect),
];

//Day 12 end.
global.topics[$ "Day12End"] = [
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("Oi. The wizard, mate, do you have to sleep with your hat on? It's taking up a lot of space innit?"),
	
	SPEAKER("THE Wizard",sTalkTheWizard,PORTRAIT_SIDE.RIGHT),
	TEXT("THOU DOTH NOT UNDERSTAND THE ESSENTIALITY OF MINE HEADWEAR!"),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("Alright, alright no need to make a fuss about it, okay? Jeez.."),
	
	GOTOROOM(rLevelSelect),
];

//Day 13 Start.
global.topics[$ "Day13Start"] = [
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.LEFT),
	TEXT("I swear Jingles, if you crawl up my leg one more time I'm going to slit your throat."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.RIGHT),
	TEXT("Haha! good one..."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.RIGHT),
	TEXT("Wait, you're joking right?"),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.LEFT),
	TEXT("Sure..."),
	
	
	GOTOROOM(rNight13),
];

//Day 13 end.
global.topics[$ "Day13End"] = [
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("I'm alive! I didn't get killed! Oh thank the heavens, gods and all of creation!"),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("..."),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("Yeah, Razor likes to put up a front but really he's just as nice as the rest of you lot, it's why he's ma' everdeen's favorite."),
	
	SPEAKER("",noone,noone),
	TEXT("(Razor pulls up his trusty knife)"),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("I will get you, Jeremiah..."),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Are they.. going to be okay?"),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.LEFT),
	TEXT("Just a squabble, don't worry about it dear."),
	
	GOTOROOM(rLevelSelect),
];

//Day 14 Start.
global.topics[$ "Day14Start"] = [
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("The twins are lookin weird.."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("Yeah they apparently got into a big fight, wont talk about it. "),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("When do they ever talk really..."),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("Oh dear..."),
	
	SPEAKER("",noone,noone),
	TEXT("(From now on, The twins will be separated)"),
	
	GOTOROOM(rNight14),
];

//Day 15 end.
global.topics[$ "Day15End"] = [
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("Hey Wren. Do you think I could try adding a piano part to your song?"),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("May I play the harp dear?"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("Oh, you play too? That's awesome, come on in."),
	
	GOTOROOM(rLevelSelect),
];

//Day 16 end.
global.topics[$ "Day16End"] = [
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.LEFT),
	TEXT("Ya'll are dirt poor."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.RIGHT),
	TEXT("Could you please not pickpocket us?"),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.LEFT),
	TEXT("Well, I was just checking, there wasn't anything worth taking anyways."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("No need to rub it in."),
	
	GOTOROOM(rLevelSelect),
];

//Day 17 Start.
global.topics[$ "Day17Start"] = [
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("Hey, do you guys know if this mushroom is poisonous, Everdeen wants some in her stew?"),
	
	SPEAKER("Greg, Gregory, Gregorius",sTalkGnomes,PORTRAIT_SIDE.RIGHT),
	TEXT("Jist because we're gnomes disnae mean we ken oor shrooms, mate.\n We're nae aw garden gnomes. Be better.\n I widnae scran that yin, though."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("Aw look at that the twins are back to talkin!"),
	
	SPEAKER("The twins",sTalkTwins,PORTRAIT_SIDE.RIGHT),
	TEXT("..."),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("the twins don't talk, Did you eat any of those mushrooms Wren?"),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("I feel sick.."),
	
	GOTOROOM(rNight17),
];

//Day 18 end.
global.topics[$ "Day18End"] = [
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.LEFT),
	TEXT("Hey guys. Head's up, that shrub in the path is trapped."),
	
	SPEAKER("THE Wizard",sTalkTheWizard,PORTRAIT_SIDE.RIGHT),
	TEXT("I CAST FIREBALL!!!"),
	
	SPEAKER("",noone,noone),
	TEXT("(The path is cleared)"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("HE SAID THE THING!!!!!!"),
	
	GOTOROOM(rLevelSelect),
];

//Day 19 end.
global.topics[$ "Day19End"] = [
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("We're getting close, I can feel it, the air is different, my music's off"),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("I made everyone soup, come dearies, restore your health.."),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.LEFT),
	TEXT("Thank you miss big bee! Just what we needed before we enter the den of evil and horribleness."),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.RIGHT),
	TEXT("No problem dear."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Rest up everyone, let's make sure everyone's in good shape and condition."),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.RIGHT),
	TEXT("We must be vigilant, Overconfidence could get us killed."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.LEFT),
	TEXT("Your hesitation could also get us killed."),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Just watch each other's backs and we'll be fine, we're a team remember?"),
	
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.RIGHT),
	TEXT("Sleep well tonight. We're going to be alright, as long we stay focused."),
	
	GOTOROOM(rLevelSelect),
];

//Day 20 Start.
global.topics[$ "Day20Start"] = [
	SPEAKER("Burry",sTalkBurry,PORTRAIT_SIDE.LEFT),
	TEXT("This is it. The final night, are we ready?"),
	
	SPEAKER("Jingles",sTalkJingles,PORTRAIT_SIDE.RIGHT),
	TEXT("We can do this! We just have to stick together, and defeat the king."),
	
	SPEAKER("Jeremiah",sTalkJeremiah,PORTRAIT_SIDE.LEFT),
	TEXT("Yep, no pressure. At all."),
	
	SPEAKER("Razor",sTalkRazor,PORTRAIT_SIDE.RIGHT),
	TEXT("Dude.. What he means is he believes in us."),
	
	SPEAKER("Wren",sTalkWren,PORTRAIT_SIDE.LEFT),
	TEXT("I have my battle music at the ready!"),
	
	SPEAKER("Feye",sTalkFeye,PORTRAIT_SIDE.RIGHT),
	TEXT("I will make sure to have eyes from above."),
	
	SPEAKER("Everdeen",sTalkEverdeen,PORTRAIT_SIDE.LEFT),
	TEXT("I'll tend to any of your wounds."),
	
	SPEAKER("THE Wizard",sTalkTheWizard,PORTRAIT_SIDE.RIGHT),
	TEXT("MA.. G.. I. C"),
	
	SPEAKER("Greg, Gregory, Gregorius",sTalkGnomes,PORTRAIT_SIDE.LEFT),
	TEXT("We'll beat the king, for shair.\n We juist ken aboot it, thegither we beat thaim. \n Aye, we'll crush evil the morn!"),
	
	SPEAKER("",sTalkTwins,PORTRAIT_SIDE.RIGHT),
	TEXT("(The twins nod in agreement.)"),
	
	SPEAKER("John",sTalkJohn,PORTRAIT_SIDE.LEFT),
	TEXT("Rest well tonight friends, Tomorrow, We defeat the king."),
	
	GOTOROOM(rNight20),
];

global.topics[$ "Day20End"] = [

	SPEAKER("",noone,noone),
	TEXT("And so the brave heroes trekked upon the castle face to face with the king, the battle was dangerous but through perseverance and friendship every one made it out alive."),

	SPEAKER("",noone,noone),
	TEXT("And finally put an end to the dark king's reign."),
	
	
	GOTOROOM(rCredits),
	
];