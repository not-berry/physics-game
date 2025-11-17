void addScore() {
  //p1 add score
  if(ballc == red && rightPlatform.isTouchingBody(ball) && freezeClock < 0) {
    leftScore++;
    if(leftScore == scoreCap) mode = "gameover";
    freezeClock = 100;
    softReset(1);
  }
  
  //p2 add score
  if(ballc == blue && leftPlatform.isTouchingBody(ball) && freezeClock < 0) {
    rightScore++;
    if(rightScore == scoreCap) mode = "gameover";
    freezeClock = 100;
    softReset(0);
  }
}

void scoreboard() {
  textSize(100);
  
  //divider
  fill(white);
  textAlign(CENTER,CENTER);
  text(".",width/2,23);
  
  //p1 score
  fill(red);
  textAlign(RIGHT,CENTER);
  text(leftScore,width/2 - 15,50);
  
  //p2 score
  fill(blue);
  textAlign(LEFT,CENTER);
  text(rightScore,width/2 + 15,50);
}

void softReset(int side) {
  //ball
  ball.setVelocity(0,0);
  if(side == 0) {
    ballc = red;
    ball.setPosition(width/2-100, 200);
  }else {
    ballc = blue;
    ball.setPosition(width/2+100, 200);
  }
  
  //player 1
  leftplayer.setVelocity(0,0);
  leftplayer.setPosition(200,400);
  leftplayer.setRotation(radians(0));
  leftplayer.setAngularVelocity(radians(0));
  leftDash = -10000;
  
  //player 2
  rightplayer.setVelocity(0,0);
  rightplayer.setPosition(width-200,400);
  rightplayer.setRotation(radians(0));
  rightplayer.setAngularVelocity(radians(0));
  rightDash = -10000;
}
