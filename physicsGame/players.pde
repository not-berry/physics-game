void createPlayer1() {
  leftplayer = new FBox(100,100);
  leftplayer.setPosition(200,400);
  
  //set visuals
  leftplayer.setFillColor(red);
  leftplayer.setNoStroke();
  
  //set physical properties
  leftplayer.setRestitution(0);
  leftplayer.setDensity(10);
  leftplayer.setFriction(0);
  leftplayer.setGrabbable(false);
  leftplayer.setRotatable(true);
  
  //add to world
  world.add(leftplayer);
}

void createPlayer2() {
  rightplayer = new FBox(100,100);
  rightplayer.setPosition(width-200,400);
  
  //set visuals
  rightplayer.setFillColor(blue);
  rightplayer.setNoStroke();
  
  //set physical properties
  rightplayer.setRestitution(0);
  rightplayer.setDensity(10);
  rightplayer.setFriction(0);
  rightplayer.setGrabbable(false);
  rightplayer.setRotatable(true);
  
  //add to world
  world.add(rightplayer);
}

void moveLeftPlayer() {
  float vx = leftplayer.getVelocityX();
  float vy = leftplayer.getVelocityY();
  
  //side movement
  if(leftkey) leftplayer.setVelocity(-600, vy);
  if(rightkey) leftplayer.setVelocity(600, vy);
  
  //slow down
  if(!leftkey && !rightkey) leftplayer.setVelocity(vx*0.9, vy);
  
  //jump
  if(upkey && leftplayer.isTouchingBody(leftPlatform) || upkey && leftplayer.isTouchingBody(rightPlatform)) leftplayer.setVelocity(vx, -1000);
  
  //dash velocity
  if(leftkey && leftDash > 0) leftplayer.setVelocity(-2000, vy);
  if(rightkey && leftDash > 0) leftplayer.setVelocity(2000, vy);
}

void moveRightPlayer() {
  float vx = rightplayer.getVelocityX();
  float vy = rightplayer.getVelocityY();
  
  //side movement
  if(leftarrow) rightplayer.setVelocity(-600, vy);
  if(rightarrow) rightplayer.setVelocity(600, vy);
  
  //slow down
  if(!leftarrow && !rightarrow) rightplayer.setVelocity(vx*0.9, vy);
  
  //jump
  if(uparrow && rightplayer.isTouchingBody(rightPlatform) || uparrow && rightplayer.isTouchingBody(leftPlatform)) rightplayer.setVelocity(vx, -1000);
  
  //dash velocity
  if(leftarrow && rightDash > 0) rightplayer.setVelocity(-2000, vy);
  if(rightarrow && rightDash > 0) rightplayer.setVelocity(2000, vy);
}
