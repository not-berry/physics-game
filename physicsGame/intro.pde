void intro() {
  background(black);
  
  //red player
  noStroke();
  fill(red);
  pushMatrix();
  translate(50,650);
  rotate(radians(-30));
  square(0,0, 300);
  popMatrix();
  
  //blue player
  fill(blue);
  pushMatrix();
  translate(width-150,550);
  rotate(radians(20));
  square(0,0, 300);
  popMatrix();
  
  //title
  textSize(200);
  fill(red);
  textAlign(RIGHT,CENTER);
  text("VOLLE", width/2,height/2);
  fill(blue);
  textAlign(LEFT,CENTER);
  text("YBALL", width/2,height/2);
  
  textSize(30);
  fill(red);
  textAlign(RIGHT,CENTER);
  text("(without", width/2,height/2+100);
  fill(blue);
  textAlign(LEFT,CENTER);
  text(" the net)", width/2,height/2+100);
  
  
  //prompt for spacebar
  textSize(50);
  fill(white);
  textAlign(CENTER,CENTER);
  text("spacebar to play", width/2,height/2+250);
  
  //game start
  if(spacebar) {
    mode = "game";
  }
}
