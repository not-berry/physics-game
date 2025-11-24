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
  if(leftkey && !rightkey) vx = -600;
  if(rightkey && !leftkey) vx = 600;
  
  //slow down
  if(!leftkey && !rightkey || leftkey && rightkey) vx *= 0.9;
  
  //jump
  if(upkey && leftplayer.isTouchingBody(rightPlatform) || upkey && leftplayer.isTouchingBody(leftPlatform)) vy = -1000;
  
  //dash velocity
  if(leftkey && leftDash > 0 && !rightkey) vx = -2000;
  if(rightkey && leftDash > 0 && !leftkey) vx = 2000;
  
  //apply
  leftplayer.setVelocity(vx,vy);
}

void moveRightPlayer() {
  float vx = rightplayer.getVelocityX();
  float vy = rightplayer.getVelocityY();
  
  //side movement
  if(leftarrow && !rightarrow) vx = -600;
  if(rightarrow && !leftarrow) vx = 600;
  
  //slow down
  if(!leftarrow && !rightarrow || leftarrow && rightarrow) vx *= 0.9;
  
  //jump
  if(uparrow && rightplayer.isTouchingBody(rightPlatform) || uparrow && rightplayer.isTouchingBody(leftPlatform)) vy = -1000;
  
  //dash velocity
  if(leftarrow && rightDash > 0 && !rightarrow) vx = -2000;
  if(rightarrow && rightDash > 0 && !leftarrow) vx = 2000;
  
  //apply
  rightplayer.setVelocity(vx,vy);
  
}
