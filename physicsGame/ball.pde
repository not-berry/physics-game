void createBall() {
  int rand = (int)random(2);
  ball = new FCircle(50);
  if(rand == 0) ball.setPosition(width/2-100, 200);
  else ball.setPosition(width/2+100, 200);

  //set visuals
  ball.setNoStroke();
  if(rand == 0) ballc = red;
  else ballc = blue;

  //set physical properties
  ball.setDensity(5);
  ball.setFriction(5);
  ball.setRestitution(1);
  ball.setGrabbable(false);

  //add to world
  world.add(ball);
}

void colorChange() {
  //change to colour of player ball touches
  if(leftplayer.isTouchingBody(ball)) ballc = red;
  if(rightplayer.isTouchingBody(ball)) ballc = blue;
  ball.setFillColor(ballc);
}
