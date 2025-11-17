void game() {
  background(black);
  
  //movement calcs
  moveRightPlayer();
  moveLeftPlayer();
  
  //game score adds
  addScore();
  
  //ball colour changes
  colorChange();
  
  //freeze players/ball
  freezeClock--;
  
  //dashes time;
  leftDash--;
  rightDash--;
  
  //game over trigger
  if(leftScore == scoreCap || rightScore == scoreCap) mode = "gameover";
  
  //world physics + spawn Fisica objects
  if(freezeClock < 0) world.step();
  world.draw();
  
  //the name kind of says it
  scoreboard();
}
