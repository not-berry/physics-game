import fisica.*;
import java.util.ArrayList;

color black = 0;
color white = 255;
color noStroke = #644949;
color noFill = #5F4444;
color red = #EA4040;
color blue = #405BEA;
color ballc = red;

boolean upkey, downkey, leftkey, rightkey, uparrow, downarrow, leftarrow, rightarrow;
int score;

//boolean 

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
  background(black);
  
  moveRightPlayer();
  moveLeftPlayer();
  
  colorChange();
  
  world.step();  //get box2D to calculate all the forces and new positions
  world.draw();
  
  textSize(100);
  fill(white);
  textAlign(CENTER,CENTER);
  text(".",width/2,10);
  
  fill(red);
  textAlign(CENTER,CENTER);
  text(".",width/2,10);
  
  fill(blue);
  textAlign(CENTER,CENTER);
  text(".",width/2,10);
  
}

void makeWorld() {
  Fisica.init(this);
  world = new FWorld();
  world.setGravity(0, 1800);
  world.setEdges(white);
}

void createPlayer1() {
  leftplayer = new FBox(100,100);
  leftplayer.setFillColor(red);
  leftplayer.setNoStroke();
  leftplayer.setRestitution(0);
  leftplayer.setPosition(200,400);
  leftplayer.setDensity(5);
  leftplayer.setFriction(0);
  leftplayer.setGrabbable(false);
  leftplayer.setRotatable(false);
  world.add(leftplayer);
}

void createPlayer2() {
  rightplayer = new FBox(100,100);
  rightplayer.setFillColor(blue);
  rightplayer.setNoStroke();
  rightplayer.setRestitution(0);
  rightplayer.setPosition(width-200,400);
  rightplayer.setDensity(5);
  rightplayer.setFriction(0);
  rightplayer.setGrabbable(false);
  rightplayer.setRotatable(false);
  world.add(rightplayer);
}

void makeLeftBottomPlatform() {
  leftPlatform = new FPoly();

  //plot the vertices of this platform
  leftPlatform.vertex(0, height);
  leftPlatform.vertex(width/2, height);
  leftPlatform.vertex(width/2, height-100);
  leftPlatform.vertex(0, height-100);

  // define properties
  leftPlatform.setStatic(true);
  leftPlatform.setFillColor(red);
  leftPlatform.setNoStroke();
  leftPlatform.setFriction(0);
  leftPlatform.setGrabbable(false);

  //put it in the world
  world.add(leftPlatform);
}

void makeRightBottomPlatform() {
  rightPlatform = new FPoly();

  //plot the vertices of this platform
  rightPlatform.vertex(width, height);
  rightPlatform.vertex(width/2, height);
  rightPlatform.vertex(width/2, height-100);
  rightPlatform.vertex(width, height-100);

  // define properties
  rightPlatform.setStatic(true);
  rightPlatform.setFillColor(blue);
  rightPlatform.setNoStroke();
  rightPlatform.setFriction(0);
  rightPlatform.setGrabbable(false);

  //put it in the world
  world.add(rightPlatform);
}

void createBall() {
  ball = new FCircle(50);
  ball.setPosition(width/2, 200);

  //set visuals
  ball.setStroke(0);
  ball.setNoStroke();
  ball.setFillColor(ballc);

  //set physical properties
  ball.setDensity(0.1);
  ball.setFriction(5);
  ball.setRestitution(1);
  ball.setGrabbable(false);

  //add to world
  world.add(ball);
}

void moveLeftPlayer() {
  float vx = leftplayer.getVelocityX();
  float vy = leftplayer.getVelocityY();
  
  if(leftkey) leftplayer.setVelocity(-300, vy);
  if(rightkey) leftplayer.setVelocity(300, vy);
  if(!leftkey && !rightkey) leftplayer.setVelocity(vx*0.9, vy);
  if(upkey && leftplayer.isTouchingBody(leftPlatform) || upkey && leftplayer.isTouchingBody(rightPlatform)) leftplayer.setVelocity(vx, -1000);
}

void moveRightPlayer() {
  float vx = rightplayer.getVelocityX();
  float vy = rightplayer.getVelocityY();
  
  if(leftarrow) rightplayer.setVelocity(-300, vy);
  if(rightarrow) rightplayer.setVelocity(300, vy);
  if(!leftarrow && !rightarrow) rightplayer.setVelocity(vx*0.9, vy);
  if(uparrow && rightplayer.isTouchingBody(rightPlatform) || uparrow && rightplayer.isTouchingBody(leftPlatform)) rightplayer.setVelocity(vx, -1000);
}

void colorChange() {
  if(leftplayer.isTouchingBody(ball)) ballc = red;
  if(rightplayer.isTouchingBody(ball)) ballc = blue;
  
  ball.setFillColor(ballc);
}


















void keyPressed() {
  if(keyCode == 'w' || keyCode == 'W') upkey = true;
  if(keyCode == 's' || keyCode == 'S') downkey = true;
  if(keyCode == 'a' || keyCode == 'A') leftkey = true;
  if(keyCode == 'd' || keyCode == 'D') rightkey = true;
  
  if(keyCode == UP) uparrow = true;
  if(keyCode == DOWN) downarrow = true;
  if(keyCode == LEFT) leftarrow = true;
  if(keyCode == RIGHT) rightarrow = true;
}

void keyReleased() {
  if(keyCode == 'w' || keyCode == 'W') upkey = false;
  if(keyCode == 's' || keyCode == 'S') downkey = false;
  if(keyCode == 'a' || keyCode == 'A') leftkey = false;
  if(keyCode == 'd' || keyCode == 'D') rightkey = false;
  
  if(keyCode == UP) uparrow = false;
  if(keyCode == DOWN) downarrow = false;
  if(keyCode == LEFT) leftarrow = false;
  if(keyCode == RIGHT) rightarrow = false;
}
