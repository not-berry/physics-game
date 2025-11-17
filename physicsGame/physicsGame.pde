//to work on:
// -> dive when S/DOWN and not moving to the side (added boolean)
// -> create afterimage for dash/dive
// -> add particles somewhere idk
// -> remove downkey/downarrow

import fisica.*;
import java.util.ArrayList;

//colours but color
color black = #0F0F0F;
color white = 255;
color noStroke = #644949;
color noFill = #5F4444;
color red = #EA4040;
color blue = #405BEA;
color ballc = red;

//key variables
boolean upkey, downkey, leftkey, rightkey, uparrow, downarrow, leftarrow, rightarrow, spacebar;

//score variables
int leftScore, rightScore;

//freeeeeeeeeeeeze
int freezeClock = 100;

//max score
int scoreCap = 7;

//dives/dashes
int leftDash = -10000, rightDash = -10000;
boolean leftDive, rightDive;

//modes
String mode = "intro";

//fisica
FWorld world;
FBox leftplayer, rightplayer;
FPoly leftPlatform, rightPlatform;
FCircle ball;

void setup() {
  size(1200,800);
  
  //initialise world
  makeWorld();
  createPlayer1();
  createPlayer2();
  createBall();
  makeLeftBottomPlatform();
  makeRightBottomPlatform();
}

void draw() {
  if(mode == "game") game();
  else if(mode == "gameover") gameover();
  else if(mode == "intro") intro();
}

void makeWorld() {
  Fisica.init(this);
  world = new FWorld();
  world.setGravity(0, 1800);
  world.setEdges(white);
}
