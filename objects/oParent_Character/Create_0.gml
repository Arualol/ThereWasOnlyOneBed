isClicked = false;

TileSize = 256;

//Can it be placed here?
CanPlace = false;

//Has it been placed?
Placed = false;

startingX = x;
startingY = y;

maxHeight = y - 10000;
minHeight = y;

//Scale when held
HoverScale = 1;
//Wether or not its currently expanding or shrinking.
Status = "Expand" //Param: "Expand" "Shrink"