void gameover() {
  background(black);
  
  //display win
  if(scoreCap == leftScore) fill(red);
  else fill(blue);
  textSize(200);
  textAlign(CENTER,CENTER);
  if(scoreCap == leftScore) text("RED WINS", width/2,height/2);
  else text("BLUE WINS", width/2,height/2);
  
  //prompt for spacebar
  fill(white);
  textSize(50);
  text("spacebar to play again", width/2,height/2+200);
  
  //restart game
  if(spacebar) {
    leftScore = rightScore = 0;
    softReset((int)random(2));
    freezeClock = 100;
    mode = "game";
  }
}
