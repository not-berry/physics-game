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
  
  //draw particles
  for(int i = 0; i < particles.size(); i++) {
    particles.get(i).show();
    particles.get(i).act();
    if(particles.get(i).opp <= 0) particles.remove(i);
  }
  
  //world physics + spawn Fisica objects
  if(freezeClock < 0) world.step();
  world.draw();
  
  //the name kind of says it
  scoreboard();
}
